"""closure_fix.py IN.luau OUT.luau -- preserve callback sharing in wrapped bundles (see docs/MODULES.md).

In the unsplit file these callbacks capture only chunk-level, never-written locals, so Luau can share them (DUPCLOSURE: no
allocation per call). Inside a module wrapper those locals are function-level, so each call of the enclosing function
allocates a fresh closure (NEWCLOSURE). The fix caches the callback in a module-level local declared on the enclosing
function's first line, created on first use; every edit stays inside existing lines (line numbers of every statement are
unchanged, the callback body is untouched, its debug name is kept):
    local function NAME(params)            ->  local NAME = NAMEShared if not NAME then function NAME(params)
    end                                    ->  end NAMEShared = NAME end
and for fmtString's anonymous gsub callback:
    string.gsub(s, pattern, function(ch)   ->  string.gsub(s, pattern, fmtStringEsc or (function() fmtStringEsc = function(ch)
    end)                                   ->  end return fmtStringEsc end)())
Reuse is equivalent because every upvalue of these callbacks is a module-level local that is never written (checked by
check_callbacks() on the result). Anchors are matched by content (asserted unique), so the script applies to any build
that contains the same functions (v17 at the switch); it fails loudly otherwise."""
import re, sys

TAG = "-- v16k modsplit: cache the callback (module wrappers lose DUPCLOSURE sharing)"
SITES = [  # (enclosing function's first line, [callback names]); None = fmtString's anonymous gsub callback
    ("local function fmtString(s)", [None]),
    ("local function lateCopyHazard(p, tree)", ["runs"]),
    ("local function diKey2Of(P)", ["plain"]),
    ("function deinline(chunk, p)", ["beginsParamCall"]),
    ("local function rejoinCtors(list, nextTemp, p)", ["rejoinItemTemps"]),
    ("local function moveDispatchCtors(p, split, canSpill)", ["ctorKeyProbe", "dispatchUsedCount", "dispatchRefOpen"]),
    ("function Printer:dispatchBody(p, fctx)", ["runsCode"]),
    ("local function buildBlocks(chunk, p, knownLeaders)", ["?findOrderViolations"]),  # ? = only in chain_d (k55+)
]


def find_one(lines, pred, start, what):
    hits = [i for i in range(start, len(lines)) if pred(lines[i])]
    if not hits:
        raise SystemExit(f"anchor not found: {what}")
    return hits[0]


def block_end(lines, i):
    """index of the `end` closing the block opened at line i (same indentation, first one after it)"""
    ind = re.match(r"^\s*", lines[i]).group(0)
    for k in range(i + 1, len(lines)):
        if lines[k].startswith(ind) and lines[k][len(ind):].startswith("end") and \
                (len(lines[k]) == len(ind) + 3 or not lines[k][len(ind) + 3].isalnum()):
            if re.match(r"^\s*$", lines[k][: len(ind)]) and not lines[k][len(ind) - 1:len(ind)].strip():
                return k
    raise SystemExit(f"no closing end for line {i + 1}")


def patch(text):
    for c in ("fmtStringEsc",) + tuple(n.lstrip("?") + "Shared" for _, ns in SITES for n in ns if n):
        if re.search(r"\b" + c + r"\b", text):
            raise SystemExit(f"name {c} already used in input")
    lines = text.split("\n")
    log = []
    targets = []  # (definition line, debug name or None, parameter count) of every cached callback
    for outer, names in SITES:
        hits = [i for i, l in enumerate(lines) if l == outer]
        if len(hits) != 1:
            raise SystemExit(f"enclosing function {outer!r} found {len(hits)} times")
        f = hits[0]
        fend = block_end(lines, f)
        caches = []
        for name in names:
            if name is None:
                a = find_one(lines, lambda l: l == "\tlocal out = string.gsub(s, pattern, function(ch)", f, "fmtString gsub")
                z = block_end(lines, a)
                if lines[z] != "\tend)" or z > fend:
                    raise SystemExit(f"fmtString callback end not found ({lines[z]!r})")
                lines[a] = "\tlocal out = string.gsub(s, pattern, fmtStringEsc or (function() fmtStringEsc = function(ch)"
                lines[z] = "\tend return fmtStringEsc end)()) " + TAG
                caches.append("fmtStringEsc")
                targets.append((a + 1, None, 1))
                log.append(f"fmtString: lines {a + 1}, {z + 1}")
                continue
            optional = name.startswith("?")
            name = name.lstrip("?")
            hits = [i for i in range(f, fend) if re.match(r"^\s*local function " + name + r"\(", lines[i])]
            if not hits:
                if optional:
                    log.append(f"{name}: absent in this build (optional site)")
                    continue
                raise SystemExit(f"{name} is not inside {outer!r}")
            a = hits[0]
            z = block_end(lines, a)
            ind = re.match(r"^\s*", lines[a]).group(0)
            params = lines[a][len(ind) + len("local function " + name):]
            cache = name + "Shared"
            lines[a] = f"{ind}local {name} = {cache} if not {name} then function {name}{params}"
            lines[z] = f"{ind}end {cache} = {name} end " + TAG
            caches.append(cache)
            targets.append((a + 1, name, None))
            log.append(f"{name}: lines {a + 1}, {z + 1}")
        if caches:
            lines[f] = f"local {', '.join(caches)} {outer} " + TAG
            log.append(f"cache {', '.join(caches)} declared on line {f + 1}")
    return "\n".join(lines), log, targets


def check_callbacks(text, targets):
    """caching is equivalent to Luau's DUPCLOSURE only if every upvalue of a cached callback is a chunk-level local
    that is never written (no register write in its live range, no SETUPVAL): proved on the patched file (O0 g2)"""
    import luaubc as L
    ch = L.Chunk(L.compile(text, 0, 2))
    roots = L.upvalue_roots(ch)
    cw = L.closure_writes(ch, roots)
    m = ch.protos[ch.main]
    bad = []
    for line, name, nparams in targets:
        hits = [p for p in ch.protos if p.linedefined == line and p.debugname == name and
                (nparams is None or p.numparams == nparams)]
        if len(hits) != 1:
            bad.append((name, line, f"{len(hits)} matching functions"))
            continue
        p = hits[0]
        for u in range(p.nups):
            rt = roots.get(p.id, {}).get(u)
            if rt is None or rt[0] != ch.main or L.register_writes(m, rt[1]) or rt in cw:
                bad.append((p.debugname, p.linedefined, p.upnames[u] if u < len(p.upnames) else u))
    return bad


def main():
    src, dst = sys.argv[1], sys.argv[2]
    text = open(src, newline="").read()
    out, log, targets = patch(text)
    assert out.count("\n") == text.count("\n")
    bad = check_callbacks(out, targets)
    if bad:
        raise SystemExit(f"a cached callback has a written / non-chunk-level upvalue: {bad}")
    log.append(f"proof: every upvalue of the {len(targets)} cached callbacks is a never-written chunk-level local")
    with open(dst, "w", newline="") as f:
        f.write(out)
    print("\n".join(log))
    print(f"# wrote {dst}: {len(log)} edits, {out.count(chr(10))} lines (unchanged)")


if __name__ == "__main__":
    main()
