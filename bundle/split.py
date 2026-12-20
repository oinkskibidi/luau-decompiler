"""split.py -- mechanical split of the single-file decompiler into src/ modules (one-time migration tool).

usage: python bundle/split.py SINGLE.luau [--src DIR] [--label NAME] [--map LINEMAP.tsv]
  writes DIR/<module>.luau (verbatim slices except for shared declaration hoists), DIR/README.md, DIR/modules.txt
  (order + kind) and bundle/out/linemap_<label>.tsv (old line -> module, module line). DIR defaults to src/.
  Module starts are anchored on the file's own section headers (a `-----` line followed by `-- <Title>`), never on
  line numbers, so the same table works for v16j, the WIP line and the kH chain line. Every module must compile on
  its own (proves each cut is a chunk-level statement boundary); the run stops otherwise.
"""
import hashlib, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, HERE)
import luaubc  # noqa: E402
import bundle  # noqa: E402

# module -> section titles (prefixes) it starts with; order = file order. "header" (everything before the first
# section: the doc comment and `local Decompiler = {}`) and "footer" (the final `return Decompiler`) stay at chunk level.
MODULES = [
    ("bytecode", "Opcodes"),
    ("analysis", "Instruction classification"),
    ("expr", "Expression nodes"),
    ("lifter", "Lifter"),
    ("evalorder", "Evaluation-order verification"),
    ("boolsimp", "Boolean / conditional expression simplification"),
    ("valueregions", "Value regions"),
    ("deinline", "v16: de-inlining"),
    ("blocks", "Blocks + per-block lifting"),
    ("structurer", "Structuring"),
    ("naming", "Naming"),
    ("funcctx", "Function printing context"),
    ("printer", "Printer"),
    ("driver", "Driver"),
    ("dispatch", "Fallback for control flow"),
]


def section_starts(lines):
    """title -> 1-based line of the `-----` separator above `-- <title>` (first occurrence)"""
    out = {}
    for i in range(1, len(lines)):
        if re.match(r"^-{20,}\s*$", lines[i - 1]) and lines[i].startswith("-- "):
            out.setdefault(lines[i][3:].strip(), i)
    return out


def plan(text):
    lines = text.split("\n")
    if lines and lines[-1] == "":
        lines = lines[:-1]  # final newline
    secs = section_starts(lines)
    starts = []
    for name, title in MODULES:
        hit = [ln for t, ln in secs.items() if t.startswith(title)]
        if len(hit) != 1:
            raise SystemExit(f"anchor for module {name!r} ({title!r}) found {len(hit)} times")
        starts.append((name, hit[0]))
    if [s for _, s in starts] != sorted(s for _, s in starts):
        raise SystemExit("module anchors are out of order")
    last = len(lines)
    while last > 0 and lines[last - 1].strip() == "":
        last -= 1
    if lines[last - 1].strip() != "return Decompiler":
        raise SystemExit("the file does not end with `return Decompiler`")
    out = [("header", "chunk", 1, starts[0][1] - 1)]
    for (name, s), nxt in zip(starts, [s for _, s in starts[1:]] + [last]):
        out.append((name, "module", s, nxt - 1))
    out.append(("footer", "chunk", last, len(lines)))
    return lines, out


DECL = re.compile(r"^local\s+([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)(.*)$")
HEADER_ANCHOR = "local Decompiler = {}"
SHARED_TEXT = " --[[shared: names several modules assign; see src/README.md]] local "
SHARED_DECL = re.compile(re.escape(SHARED_TEXT) + r"[A-Za-z_]\w*(?:, [A-Za-z_]\w*)*")


def local_refs(ch, li):
    """lines where the main-function local li is read / written after its declaration, in the compiler's view: register
    operands of top-level instructions inside its live range, GETUPVAL / SETUPVAL of closures whose upvalue is rooted at
    it (any depth) -> ({read lines}, {write lines})"""
    mp = ch.protos[ch.main]
    nm, s, e, r = mp.locals[li]
    reads, writes = set(), set()
    for pc, op, a, b, c, d, aux in mp.code:
        if s <= pc < e:
            rd, wr = luaubc.reg_access(op, a, b, c, d, aux)
            if r in rd:
                reads.add(mp.line(pc))
            if r in wr:
                writes.add(mp.line(pc))
    roots = luaubc.upvalue_roots(ch)
    for p in ch.protos:
        if p.id == ch.main:
            continue
        for pc, op, a, b, c, d, aux in p.code:
            if op in (luaubc.OP["GETUPVAL"], luaubc.OP["SETUPVAL"]) and roots.get(p.id, {}).get(b) == (ch.main, li):
                (reads if op == luaubc.OP["GETUPVAL"] else writes).add(p.line(pc))
    return reads, writes


def hoist_refusal(mods, di, name):
    """why `name` declared by mods[di] cannot be hoisted with its binding preserved exactly (None: it can). R2: a hoist
    must not capture a genuine global (or another binding) read elsewhere under the same spelling, nor merge shadowed
    declarations; every case the checks below cannot prove is refused."""
    d = mods[di]
    where = f"{name} (declared by {d['name']})"
    if d["kind"] != "module":
        return f"{where}: the declaring file is not a module"
    mp = d["main"]
    tops = [li for li, (nm, s, e, r) in enumerate(mp.locals) if nm == name and e == mp.sizecode]
    if len(tops) != 1:
        lines = [luaubc.decl_line(mp, li) for li in tops]
        return f"{where}: {len(tops)} top-level declarations of {name} in {d['name']} (lines {lines}); shadowed " \
               f"bindings cannot share one hoisted name"
    if name in d["free"]:
        fr = d["free"][name]
        return f"{where}: {d['name']} also uses a global {name} (read lines {fr['r'][:6]}, write lines " \
               f"{fr['w'][:6]}); after hoisting it would bind to the shared {name}"
    for k, m in enumerate(mods):
        if k < di and name in m["top"]:
            return f"{where}: an earlier file {m['name']} also declares {name} at top level"
        if k < di and name in m["free"]:
            fr = m["free"][name]
            return f"{where}: earlier file {m['name']} uses a global {name} (read lines {fr['r'][:6]}, write " \
                   f"lines {fr['w'][:6]}); after hoisting it would bind to the shared {name}"
    return None


def hoist(mods, log):
    """Names that several modules assign (forward declarations completed later, per-run state) cannot be per-module
    copies: declare them once at the bundle's top level (on header's `local Decompiler = {}` line) and turn their
    original top-level declaration into a plain assignment (`local X = v` -> `X = v`) or a comment (`local X` ->
    `--[[local X: hoisted]]`). Line count and positions are unchanged. The edited line is the one the compiler's debug
    info gives for the binding's declaration; hoist_refusal() refuses every binding whose references could change, and
    after the edit the module is recompiled to prove that exactly the former references of the local (same lines, read /
    write) now name the shared variable. -> list of hoisted names"""
    hoisted = []
    for _round in range(5):
        probs = []
        for m in mods:
            for k in ("top", "free", "late", "imports", "exports"):
                m.pop(k, None)
        errs = bundle.analyze(mods, probs)
        other = [e for e in errs if not (e.startswith("cross-write") or e.startswith("late-write"))]
        if other:
            raise SystemExit("cannot split: " + "; ".join(other))
        if not probs:
            return hoisted
        by_mod = {}
        for pr in probs:
            by_mod.setdefault(pr["definer"], set()).add(pr["name"])
        for mname, names in sorted(by_mod.items()):
            di = next(j for j, mm in enumerate(mods) if mm["name"] == mname)
            m = mods[di]
            for n in sorted(names):
                why = hoist_refusal(mods, di, n)
                if why:
                    raise SystemExit("cannot hoist " + why)
            ch = luaubc.Chunk(luaubc.compile(m["text"], 0, 2))
            mp = ch.protos[ch.main]
            lines = m["text"].split("\n")
            before, edited, targets = {}, {}, {}
            for n in sorted(names):
                li = next(li for li, (nm, s, e, r) in enumerate(mp.locals) if nm == n and e == mp.sizecode)
                before[n] = local_refs(ch, li)
                targets.setdefault(luaubc.decl_line(mp, li), []).append(n)
            for at in sorted(targets):
                ns = targets[at]
                ln = lines[at - 1]
                mt = DECL.match(ln)
                decl = [x.strip() for x in mt.group(1).split(",")] if mt else []
                for n in ns:
                    if n not in decl:
                        raise SystemExit(f"cannot hoist {n} (declared by {mname}): its declaration (line {at}: "
                                         f"{ln.strip()[:80]!r}) is not a one-line `local` statement naming it")
                rest = mt.group(2)
                valued = rest.lstrip().startswith("=")
                for n in ns:
                    edited[n] = (at, valued)
                if valued:
                    if len(decl) != 1:
                        raise SystemExit(f"cannot hoist {ns}: {mname} line {at} declares several names with values")
                    lines[at - 1] = decl[0] + rest
                else:
                    keep = [x for x in decl if x not in ns]
                    lines[at - 1] = ("local " + ", ".join(keep) + rest) if keep else \
                        f"--[[local {', '.join(decl)}: hoisted]]{rest}"
                log.append(f"{mname}:{at}: {ln.strip()[:90]}  ->  {lines[at - 1].strip()[:90]}")
                hoisted.extend(ns)
            new_text = "\n".join(lines)
            try:
                ch2 = luaubc.Chunk(luaubc.compile(new_text, 0, 2))
            except luaubc.CompileError as e:
                raise SystemExit(f"cannot hoist {sorted(names)} in {mname}: the edited module does not compile: {e}")
            fr2 = luaubc.free_names(ch2)
            for n in sorted(names):
                got = fr2.get(n, {"r": [], "w": []})
                r0, w0 = before[n]
                at, valued = edited[n]
                w_expect = set(w0) | ({at} if valued else set())  # `local X = v` became the write `X = v`
                if set(got["r"]) != set(r0) or set(got["w"]) != w_expect:
                    raise SystemExit(f"cannot hoist {n} in {mname}: binding check failed -- the local was read at "
                                     f"{sorted(r0)} / written at {sorted(w_expect)}, the shared name would be read at "
                                     f"{sorted(set(got['r']))} / written at {sorted(set(got['w']))}")
            m["text"] = new_text
        head = next(mm for mm in mods if mm["name"] == "header")
        hl = head["text"].split("\n")
        try:  # the line where the compiler sees `Decompiler` declared at top level (not a look-alike in a comment)
            h0 = luaubc.Chunk(luaubc.compile(head["text"], 0, 2))
        except luaubc.CompileError as e:
            raise SystemExit(f"cannot hoist: the header does not compile: {e}")
        hm0 = h0.protos[h0.main]
        decs = [luaubc.decl_line(hm0, li) for li, (nm, s_, e_, r_) in enumerate(hm0.locals)
                if nm == "Decompiler" and e_ == hm0.sizecode]
        if len(decs) != 1 or not hl[decs[0] - 1].startswith(HEADER_ANCHOR):
            raise SystemExit(f"cannot hoist: unsupported header layout -- need exactly one top-level line starting "
                             f"with `{HEADER_ANCHOR}` (compiler: Decompiler declared on lines {decs})")
        at = decs[0] - 1
        # R4: the declaration goes right after `local Decompiler = {}`, BEFORE anything else on the line (a trailing
        # comment would swallow it); only an empty or comment-only remainder is supported, anything else is refused
        rest = SHARED_DECL.sub("", hl[at], count=1)[len(HEADER_ANCHOR):]
        if rest.strip() and not rest.lstrip().startswith("--"):
            raise SystemExit(f"cannot hoist: unsupported header layout -- code after `{HEADER_ANCHOR}` on header line "
                             f"{at + 1}: {rest.strip()[:60]!r}")
        allh = sorted(set(hoisted))
        hl[at] = HEADER_ANCHOR + SHARED_TEXT + ", ".join(allh) + rest
        new_head = "\n".join(hl)
        try:  # prove the header really declares every shared name (and Decompiler) at top level on that line
            hch = luaubc.Chunk(luaubc.compile(new_head, 0, 2))
        except luaubc.CompileError as e:
            raise SystemExit(f"cannot hoist: the edited header does not compile: {e}")
        hm = hch.protos[hch.main]
        declared = {nm for li, (nm, s_, e_, r_) in enumerate(hm.locals)
                    if e_ == hm.sizecode and luaubc.decl_line(hm, li) == at + 1}
        missing = [n for n in ["Decompiler"] + allh if n not in declared]
        if missing:
            raise SystemExit(f"cannot hoist: the edited header line {at + 1} does not declare {missing} as top-level "
                             f"locals (unsupported header layout)")
        head["text"] = new_head
    raise SystemExit("hoisting did not converge")


def main():
    args = sys.argv[1:]
    src_dir = os.path.join(HERE, "..", "src")
    label = None
    mp = None
    if "--map" in args:
        i = args.index("--map"); mp = args[i + 1]; del args[i:i + 2]
    if "--src" in args:
        i = args.index("--src"); src_dir = args[i + 1]; del args[i:i + 2]
    if "--label" in args:
        i = args.index("--label"); label = args[i + 1]; del args[i:i + 2]
    single = args[0]
    raw = open(single, "rb").read()
    text = raw.decode("utf-8")
    sha = hashlib.sha256(raw).hexdigest()
    label = label or os.path.splitext(os.path.basename(single))[0]
    lines, mods = plan(text)
    final_nl = text.endswith("\n")
    os.makedirs(src_dir, exist_ok=True)
    parts = []
    for i, (name, kind, s, e) in enumerate(mods):
        body = "\n".join(lines[s - 1:e])
        if i < len(mods) - 1 or final_nl:
            body += "\n"
        try:
            luaubc.compile(body, 0, 2)
        except luaubc.CompileError as err:
            raise SystemExit(f"module {name} (lines {s}-{e}) does not compile alone: {err}")
        parts.append(body)
    if "".join(parts) != text:
        raise SystemExit("internal error: modules do not concatenate to the input")
    ms = [{"name": name, "kind": kind, "text": body} for (name, kind, s, e), body in zip(mods, parts)]
    log = []
    hoisted = hoist(ms, log)
    parts = [m["text"] for m in ms]
    for (name, kind, s, e), body in zip(mods, parts):
        with open(os.path.join(src_dir, name + ".luau"), "w", newline="") as f:
            f.write(body)
    with open(os.path.join(src_dir, "modules.txt"), "w") as f:
        f.write("# module order for bundle/bundle.py (one per line: <name> <kind>; file = <name>.luau)\n"
                "# kind chunk  = emitted at the bundle's top level (header: doc + `local Decompiler = {}`; footer: return)\n"
                "# kind module = nested function with its own 200-local limit and lexical access to earlier modules\n"
                f"# split from {os.path.basename(single)} sha256 {sha[:8]} by bundle/split.py\n"
                f"# label {label}\n")
        for name, kind, s, e in mods:
            f.write(f"{name} {kind}\n")
    with open(os.path.join(src_dir, "README.md"), "w") as f:
        f.write("# Decompiler modules\n\n"
                "Edit the `.luau` files here in the order defined by `modules.txt`. "
                "The header and footer share the main chunk; each module is a nested function, "
                "not a standalone `require` target. See [module rules](../docs/MODULES.md).\n\n"
                "From the repository root, run `python build.py` and commit the regenerated "
                "`builds/LuauDecompiler_v17_wip.luau` with the source changes. Never hand-edit the bundle.\n")
    mp = mp or os.path.join(HERE, "out", f"linemap_{label}.tsv")
    os.makedirs(os.path.dirname(os.path.abspath(mp)), exist_ok=True)
    with open(mp, "w") as f:
        f.write(f"# linemap {os.path.basename(single)} sha256 {sha}\n# module\tfirst_old_line\tlast_old_line"
                "\t(module line = old line - first_old_line + 1)\n")
        for name, kind, s, e in mods:
            f.write(f"{name}\t{s}\t{e}\n")
    for name, kind, s, e in mods:
        print(f"{name:13s} {kind:6s} lines {s:6d}-{e:6d} ({e - s + 1})")
    print(f"# hoisted to the bundle top level ({len(hoisted)}): {', '.join(sorted(hoisted))}")
    for l in log:
        print("#   " + l)
    with open(mp, "a") as f:
        f.write("# hoisted: " + " ".join(sorted(hoisted)) + "\n")
        for l in log:
            f.write("# edit " + l + "\n")
    print(f"# wrote {len(mods)} files to {os.path.normpath(src_dir)}, map {os.path.normpath(mp)}")


if __name__ == "__main__":
    main()
