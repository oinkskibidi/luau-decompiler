"""class2_remeasure.py -- re-measure the class-2 O2 rows (de-inlining that v17 loses against v16j) on a candidate.

  class2_remeasure.py list REF MAIN --shard K/N --out F.json
  class2_remeasure.py list-merge F.json... --out LIST.tsv
  class2_remeasure.py measure REF MAIN CAND --rows LIST.tsv [LIST.tsv ...] --shard K/N --out F.json [--texts DIR]
  class2_remeasure.py report F.json... --rows LIST.tsv --out R.md --tsv R.tsv [--candidate TEXT]

REF is v16j_verified, MAIN is main's v17_wip and CAND is the candidate bundle. Inputs and options are those of
readability_r1.py compare at seed scale 100 (coverage_r1.corpora, normal mode); the class-2 comparison uses O2 only.

Functions are compared one by one, never by file totals. A function of a decompiled output is a named local function
(`local function f(`, `local f = function(`, or `f = function(` / `function f(` for an `f` declared by an earlier
`local f`) with its plain calls `f(`, `f"..."`, `f{`. Its identity is its source name when the output uses one
(debug names at g1/g2); at g0 it is the source name of the function with the same normalised body in the same build's
O2g1 output, when exactly one has it. Functions are matched by identity, then the rest by the most similar normalised
body (names, numbers and strings replaced; similarity at least 0.8). A function of REF has a shortfall when its match
is called less often than REF calls it (no match: 0 calls), with REF's count capped by the source's calls to the same
source function when known. The source's functions are found anywhere on a line.

`list` writes every O2 program-config where some function of REF has a shortfall in MAIN (one shard; `list-merge`
joins the shards into a row list). `measure` decompiles each listed row with all three builds and classifies it:
  recovered    no function of REF has a shortfall in CAND
  real gap     some function has: missing calls = the sum of the shortfalls (extra calls elsewhere never offset them)
  other        a decompile error
A real gap at O2g0 is "g0 only" when its input has no real gap at O2g1 and O2g2 (all measured, listed or not). The same
pass compares every unlisted O2 program-config of REF and CAND (new rows: a shortfall in CAND) and counts decompile
errors there, and the report checks that REF and MAIN reproduce the list.

MAIN and CAND decompile every input at all nine configs through a test-only probe of their build text that counts
decompileOnce calls per decompile (attempts; 1 = no discarded retry) and tags the cause at every site that discards an
attempt. BQ causes: the coverage check after lifting, and a printer retryOuter set by a site refusal
(refuseInlineSites) or an out-of-scope outer binding. Other causes, recorded independently: a runtime helper
(retryOuter from rtRef), constructor (retryCtor), tail guards, btTargetOnly, buOff, noRt and forced refusals.
"""
import sys, re, json, collections, difflib, heapq, time
from pathlib import Path
import harness_r3 as H
from readability_r1 import strip_strings, declared_locals, calls_to

TOP = 40  # real-gap rows per shard and list whose texts and diffs are kept (the report shows the top 20)
KEYWORDS = set("and break do else elseif end false for function if in local nil not or repeat return then true until "
               "while continue".split())
TOKENS = re.compile(r'""|0x[\da-fA-F_]+|\d[\d_]*(?:\.\d*)?(?:[eE][-+]?\d+)?|[A-Za-z_]\w*|\S')
HEADERS = (
    re.compile(r"^(\s*)local function ([A-Za-z_]\w*)\("),
    re.compile(r"^(\s*)local ([A-Za-z_]\w*) = function\("),
    re.compile(r"^(\s*)([A-Za-z_]\w*) = function\("),
    re.compile(r"^(\s*)function ([A-Za-z_]\w*)\("),
)
SOURCE_DEFS = (
    re.compile(r"\blocal[ \t]+function[ \t]+([A-Za-z_]\w*)[ \t]*\("),
    re.compile(r"\blocal[ \t]+([A-Za-z_]\w*)[ \t]*=[ \t]*function[ \t]*\("),
)
DECLARED_ONLY = (
    re.compile(r"(?<![\w.:])(?<!local )function[ \t]+([A-Za-z_]\w*)[ \t]*\("),
    re.compile(r"(?m)^[ \t]*([A-Za-z_]\w*)[ \t]*=[ \t]*function[ \t]*\("),
)


def body_key(lines):
    out = []
    for tok in TOKENS.findall("\n".join(lines)):
        if tok in KEYWORDS or not (tok[0].isalnum() or tok[0] == "_" or tok == '""'):
            out.append(tok)
        else:
            out.append("v" if tok[0].isalpha() or tok[0] == "_" else "k")
    return " ".join(out)


def functions(text):
    """{name: (calls, normalised body)} for the named local functions of decompiled output (one statement per line):
    `local function f(`, `local f = function(`, and `f = function(` / `function f(` for an `f` declared by `local f`."""
    code = strip_strings(text)
    lines = code.split("\n")
    declared = declared_locals(code)
    out = {}
    for i, line in enumerate(lines):
        for k, rx in enumerate(HEADERS):
            m = rx.match(line)
            if not m or m[2] in KEYWORDS or (k >= 2 and m[2] not in declared) or m[2] in out:
                continue
            indent, body = m[1], [line[m.end():]]
            if not re.search(r"\bend\)?[,;]?\s*$", line) or line.count("function") > 1:
                for later in lines[i + 1:]:
                    body.append(later)
                    if later.startswith(indent + "end") and not later.startswith(indent + "\t"):
                        break
            out[m[2]] = (calls_to(code, m[2]), body_key(body))
            break
    return out


def source_functions(src):
    """{name: plain calls} for the source's named local functions, wherever they are defined on a line."""
    code = strip_strings(src)
    declared = declared_locals(code)
    names = {n for rx in SOURCE_DEFS for n in rx.findall(code)}
    names |= {n for rx in DECLARED_ONLY for n in rx.findall(code) if n in declared}
    return {n: calls_to(code, n) for n in names - KEYWORDS}


def identities(fns, src_names, g1_fns=None):
    """{name: identity}: ("src", source name) when the name is a source function name, or when the same build's g1
    output has a function with the same normalised body under a source name (g0); else ("body", normalised body)."""
    g1_map = {}
    if g1_fns:
        counts = collections.Counter(key for _, key in g1_fns.values())
        g1_map = {key: n for n, (_, key) in g1_fns.items() if n in src_names and counts[key] == 1}
    return {n: ("src", n) if n in src_names else ("src", g1_map[key]) if key in g1_map else ("body", key)
            for n, (_, key) in fns.items()}


def shortfalls(src_calls, ref, cand):
    """[(REF name, CAND name or None, wanted, got)] for each function of REF called more often than its CAND match.

    ref and cand are (functions, identities). Functions are matched by identity, then the rest of each side by the most
    similar normalised body (ratio >= 0.8). wanted is REF's calls, capped by the source's calls to the matched
    source function when one is known."""
    (rf, rid), (cf, cid) = ref, cand
    by_id = collections.defaultdict(list)
    for n in cf:
        by_id[cid[n]].append(n)
    pair, used = {}, set()
    for n in rf:
        options = [c for c in by_id.get(rid[n], []) if c not in used]
        if options:
            pair[n] = options[0]
            used.add(options[0])
    rest_r = [n for n in rf if n not in pair and rf[n][0] > 0]
    rest_c = [c for c in cf if c not in used]
    scored = []
    for n in rest_r:
        for c in rest_c:
            sm = difflib.SequenceMatcher(None, rf[n][1].split(), cf[c][1].split(), autojunk=False)
            if sm.real_quick_ratio() >= 0.8 and sm.quick_ratio() >= 0.8:
                ratio = sm.ratio()
                if ratio >= 0.8:
                    scored.append((-ratio, n, c))
    for _, n, c in sorted(scored):
        if n not in pair and c not in used:
            pair[n] = c
            used.add(c)
    out = []
    for n, (calls, _) in rf.items():
        c = pair.get(n)
        source = rid[n][1] if rid[n][0] == "src" else (cid[c][1] if c and cid[c][0] == "src" else None)
        want = min(calls, src_calls[source]) if source in src_calls else calls
        got = cf[c][0] if c else 0
        if want > got:
            out.append((n, c, want, got))
    return out


def compare(src, src_fns, texts, debug_g1):
    """[(REF name, CAND name or None, wanted, got)] for REF text vs CAND text at one config.

    texts = (ref_text, cand_text); debug_g1 = (ref O2g1 text, cand O2g1 text) or None (g1/g2 rows)."""
    ref_fns, cand_fns = functions(texts[0]), functions(texts[1])
    g1 = debug_g1 or (None, None)
    rid = identities(ref_fns, src_fns, functions(g1[0]) if g1[0] else None)
    cid = identities(cand_fns, src_fns, functions(g1[1]) if g1[1] else None)
    return shortfalls(src_fns, (ref_fns, rid), (cand_fns, cid))


def classify(src, ref_text, cand_text, g1_texts=None):
    """(class, reason, missing calls, [REF names with a shortfall]) for one row."""
    lost = compare(src, source_functions(src), (ref_text, cand_text), g1_texts)
    if not lost:
        return "recovered", "", 0, []
    inline_only = any(c is None for _, c, _, _ in lost)
    reason = "fewer calls to a function" + (", some printed inline only" if inline_only else "")
    return "real gap", reason, sum(w - g for _, _, w, g in lost), [n for n, _, _, _ in lost]


def gap_diff(ref_text, cand_text, limit=30):
    """Diff hunks (REF → CAND) whose removed lines call REF's local functions more often than the added lines call
    CAND's, largest deficit first (by call counts, so renumbered `fnN` names do not matter)."""
    ref_defs, cand_defs = functions(ref_text), functions(cand_text)

    def calls(lines, names):
        code = strip_strings("\n".join(lines))
        return sum(calls_to(code, n) for n in names)
    hunks, hunk = [], []
    for line in list(difflib.unified_diff(ref_text.splitlines(), cand_text.splitlines(), n=1, lineterm=""))[2:] + ["@@"]:
        if line.startswith("@@"):
            if hunk:
                deficit = (calls([h[1:] for h in hunk if h.startswith("-")], ref_defs)
                           - calls([h[1:] for h in hunk if h.startswith("+")], cand_defs))
                if deficit > 0:
                    hunks.append((-deficit, len(hunks), hunk))
            hunk = [line]
        else:
            hunk.append(line[:160])
    out = []
    for _, _, h in sorted(hunks):
        if out and len(out) + len(h) > limit:
            break
        out += h
    return out[:limit]


ATTEMPT_ANCHOR = "local function decompileOnce(bytecode, options, outerSkip, clock0, ctorSkip, forceRefusals)\n"
# Discard sites of decompileOnce (each `return nil` that ends an attempt) and the printer's retryOuter sources. Each
# probe records one cause for the attempt it ends. BQ causes: the coverage check after lifting ("bq coverage") and a
# printer retryOuter from a site refusal or an out-of-scope outer binding ("bq printer"). Other causes: a runtime
# helper (rtRef retryOuter), constructor retries, tail guards, btTargetOnly, buOff, noRt, forced refusals.
DISCARDS = [
    ("\t\touterSkip.noInline, outerSkip.inlineGap = true, chunk.inlineGap\n\t\treturn nil\n", "bq coverage"),
    ("\tif printer.retryOuter or printer.retryCtor then\n\t\treturn nil\n", None),
    ("\tif undo then\n\t\treturn nil\n", "tail guards kept"),
    ("\t\tif again then\n\t\t\treturn nil\n", "tail guards off"),
    ("\t\touterSkip.btTargetOnly = true\n\t\treturn nil\n", "btTargetOnly"),
    ("\t\touterSkip.buOff = true\n\t\treturn nil\n", "buOff"),
    ("\t\touterSkip.noRt = true\n\t\treturn nil\n", "noRt"),
    ("\tif forceRefusals and #forceRefusals.pending > 0 then\n\t\treturn nil\n", "forced refusal"),
]
RETRY_OUTER = [
    ("\t\tif not skip[site.caller][site.pc] then\n\t\t\tskip[site.caller][site.pc] = true\n\t\t\tself.retryOuter = true\n",
     "site"),
    ("\t\tself.chunk.outerSkip.needRt = true\n\t\tself.retryOuter = true\n", "rt"),
    ("\t\tself.retryOuter = true -- this output is discarded; the retry leaves this call site's body inlined\n",
     "outer"),
]
BQ_CAUSES = {"bq coverage", "bq printer"}


def note(cause):
    return f'Decompiler.probeCause("{cause}") '


def probe_text(text):
    """The build text with every discard site and retryOuter source tagged, or None without the anchors."""
    if text.count(ATTEMPT_ANCHOR) != 1:
        return None
    for anchor, _ in DISCARDS + RETRY_OUTER:
        if text.count(anchor) != 1:
            return None
    text = text.replace(ATTEMPT_ANCHOR, ATTEMPT_ANCHOR + "\tDecompiler.probeAttempts = (Decompiler.probeAttempts or 0) + 1\n", 1)
    for anchor, cause in DISCARDS:
        if cause is None:
            # Each flag is recorded on its own: one discarded attempt can have several causes.
            tagged = anchor.replace("\t\treturn nil\n", "\t\tlocal o = printer.retryOuter and (printer.probeOuter or {}) or {}\n"
                                    "\t\tif o.bq then " + note("bq printer") + "end\n"
                                    "\t\tif o.rt then " + note("rt helper") + "end\n"
                                    "\t\tif printer.retryOuter and not o.bq and not o.rt then " + note("retryOuter other") + "end\n"
                                    "\t\tif printer.retryCtor then " + note("constructor") + "end\n\t\treturn nil\n")
        else:
            ret = "\t\t\treturn nil\n" if anchor.endswith("\t\t\treturn nil\n") else "\t\treturn nil\n"
            tagged = anchor[:-len(ret)] + ret.replace("return nil", note(cause) + "return nil")
        text = text.replace(anchor, tagged, 1)
    for anchor, kind in RETRY_OUTER:
        flag = "bq = true" if kind != "rt" else "rt = true"
        text = text.replace(anchor, anchor + "\t\tself.probeOuter = self.probeOuter or {} self.probeOuter." + flag + "\n", 1)
    return text


def counted(build, tag):
    """decompile(bc, *opts) -> (ok, text, (attempts, BQ discards, other causes)), or None without the anchors."""
    text = Path(build).read_text()
    probed = probe_text(text)
    if probed is None:
        dec = H.Decompiler(build)
        return lambda bc, *opts: (*dec.decompile(bc, *opts)[:2], None)
    text = probed
    path = Path(".scratch") / f"class2_attempts_{tag}.luau"
    path.parent.mkdir(exist_ok=True)
    path.write_text(text)
    dec = H.Decompiler(str(path))
    dec.L.load_chunk("DEC.probeCause = function(c) table.insert(DEC.probeCauses, c) end")()
    reset = dec.L.load_chunk("DEC.probeAttempts, DEC.probeCauses = 0, {}")
    count = dec.L.load_chunk("return DEC.probeAttempts, table.concat(DEC.probeCauses, ',')")

    def decompile(bc, *opts):
        reset()
        ok, out, warnings = dec.decompile(bc, *opts)
        n, causes = count()
        causes = causes.as_bytes().decode() if hasattr(causes, "as_bytes") else str(causes)
        causes = [c for c in causes.split(",") if c]
        bq = sum(1 for c in causes if c in BQ_CAUSES)
        return ok, out, (int(n), bq, ",".join(c for c in causes if c not in BQ_CAUSES), int(warnings or 0))
    return decompile


def load_rows(path):
    """{(corpus, name, config): missing calls in MAIN} of a row list."""
    rows = {}
    for line in Path(path).read_text().splitlines()[1:]:
        corpus, name, config, missing, *_ = line.split("\t")
        rows[(corpus, name, config)] = int(missing)
    return rows


def o2_texts(dec, src, opts):
    """{g: (ok, text, compiled)} for O2g0-O2g2 with a plain or counted decompiler (counted results are dropped)."""
    out = {}
    for g in (0, 1, 2):
        bc = H.compile_src(src, 2, g)
        if bc[:1] == b"\x00":
            out[g] = (False, bc[1:].decode(errors="replace")[:200], False)
            continue
        res = dec(bc, *opts) if callable(dec) else dec.decompile(bc, *opts)
        out[g] = (res[0], res[1], True)
    return out


def cmd_list(argv):
    import argparse
    from coverage_r1 import corpora
    ap = argparse.ArgumentParser(prog="class2_remeasure.py list")
    ap.add_argument("ref")
    ap.add_argument("main")
    ap.add_argument("--shard", default="0/1")
    ap.add_argument("--out", required=True)
    a = ap.parse_args(argv)
    k, n = map(int, a.shard.split("/"))
    ref, main = H.Decompiler(a.ref), H.Decompiler(a.main)
    rows, stats, t0 = [], collections.Counter(), time.time()
    for index, (corpus, name, src, modes, opts) in enumerate(corpora(100)):
        if index % n != k or "normal" not in modes:
            continue
        src_fns = source_functions(src)
        tr, tm = o2_texts(ref, src, opts), o2_texts(main, src, opts)
        for g in (0, 1, 2):
            if not tr[g][2]:
                stats["compile errors"] += 1
                continue
            stats["program-configs"] += 1
            if not (tr[g][0] and tm[g][0]):
                stats["decompile errors"] += 1
                continue
            g1 = (tr[1][1], tm[1][1]) if g == 0 and tr[1][0] and tm[1][0] else None
            lost = compare(src, src_fns, (tr[g][1], tm[g][1]), g1)
            if lost:
                rows.append([corpus, name, f"O2g{g}", sum(w - x for _, _, w, x in lost), [l[0] for l in lost]])
        if index % 400 == k:
            print(f"# {index} inputs, {len(rows)} rows, {time.time() - t0:.0f}s", flush=True)
    Path(a.out).write_text(json.dumps({"shard": a.shard, "stats": dict(stats), "rows": rows}))
    print(f"# shard {a.shard}: {len(rows)} rows, {dict(stats)}, {time.time() - t0:.0f}s", flush=True)


def cmd_list_merge(argv):
    import argparse
    ap = argparse.ArgumentParser(prog="class2_remeasure.py list-merge")
    ap.add_argument("shards", nargs="+")
    ap.add_argument("--out", required=True)
    a = ap.parse_args(argv)
    rows, stats = [], collections.Counter()
    for path in a.shards:
        d = json.loads(Path(path).read_text())
        rows += d["rows"]
        stats.update(d["stats"])
    rows.sort(key=lambda r: (r[0], r[1], r[2]))
    lines = ["corpus\tname\tconfig\tmissing_calls_main\tfunctions_with_fewer_calls"]
    lines += ["\t".join(map(str, [*r[:4], ",".join(r[4]) or "="])) for r in rows]
    Path(a.out).write_text("\n".join(lines) + "\n")
    print(f"{len(rows)} rows, {len({(r[0], r[1]) for r in rows})} programs; {dict(stats)}")


def cmd_measure(argv):
    import argparse
    from coverage_r1 import corpora
    ap = argparse.ArgumentParser(prog="class2_remeasure.py measure")
    ap.add_argument("ref")
    ap.add_argument("main")
    ap.add_argument("cand")
    ap.add_argument("--rows", required=True, nargs="+")
    ap.add_argument("--shard", default="0/1")
    ap.add_argument("--out", required=True)
    ap.add_argument("--texts", default=None, help="directory for the source and texts of this shard's top real gaps")
    a = ap.parse_args(argv)
    k, n = map(int, a.shard.split("/"))
    lists = {path: set(load_rows(path)) for path in a.rows}
    listed = set().union(*lists.values())
    ref = H.Decompiler(a.ref)
    main, cand = counted(a.main, "main"), counted(a.cand, "candidate")
    rows, seen, retries = [], [], []
    top = {path: [] for path in a.rows}
    attempts, stats = collections.Counter(), collections.Counter()
    t0 = time.time()
    for index, (corpus, name, src, modes, opts) in enumerate(corpora(100)):
        if index % n != k or "normal" not in modes:
            continue
        o2 = {}
        for O, g in H.CONFIGS:
            config = f"O{O}g{g}"
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                if O == 2:
                    o2[g] = None
                    if (corpus, name, config) in listed:
                        rows.append([corpus, name, config, "other", "compile error", 0, [], None, None, None])
                        seen.append([corpus, name, config])
                continue
            okc, tc, nc = cand(bc, *opts)
            okm, tm, nm = main(bc, *opts)
            attempts[f"{config} program-configs"] += 1
            for who, count in (("candidate", nc), ("main", nm)):
                if count is None:
                    attempts[f"{config} {who} unknown"] += 1
                    continue
                if count[1]:
                    attempts[f"{config} {who} inline"] += 1
                if count[2]:
                    attempts[f"{config} {who} other"] += 1
                for cause in set(count[2].split(",")) - {""}:
                    attempts[f"{config} {who} cause {cause}"] += 1
                if count[3] > 0:
                    attempts[f"{config} {who} warnings"] += 1
            if (nc or (1,))[0] > 1 or (nm or (1,))[0] > 1 or nc is None or nm is None:
                retries.append([corpus, name, config, nm, nc])
            if O == 2:
                okr, tr, _ = ref.decompile(bc, *opts)
                o2[g] = (okr, tr, okm, tm, okc, tc, nm, nc)
        src_fns = None
        for g in (0, 1, 2):
            config = f"O2g{g}"
            key = (corpus, name, config)
            if o2.get(g) is None:
                continue
            okr, tr, okm, tm, okc, tc, nm, nc = o2[g]
            if key in listed:
                seen.append(list(key))
            if not (okr and okc and (okm or key not in listed)):
                errs = f"decompile error (ref {okr}, main {okm}, candidate {okc})"
                if key in listed:
                    rows.append([corpus, name, config, "other", errs, 0, [], None, nm, nc])
                else:
                    stats["unlisted decompile errors"] += 1
                continue
            src_fns = src_fns if src_fns is not None else source_functions(src)
            g1 = o2.get(1)
            g1c = (g1[1], g1[5]) if g == 0 and g1 and g1[0] and g1[4] else None
            lost = compare(src, src_fns, (tr, tc), g1c)
            missing = sum(w - x for _, _, w, x in lost)
            main_missing = None
            if key in listed:
                g1m = (g1[1], g1[3]) if g == 0 and g1 and g1[0] and g1[2] else None
                main_missing = sum(w - x for _, _, w, x in compare(src, src_fns, (tr, tm), g1m))
            else:
                stats["unlisted O2 program-configs"] += 1
            cls = "real gap" if lost else "recovered"
            reason = ("fewer calls to a function" + (", some printed inline only"
                      if any(c is None for _, c, _, _ in lost) else "")) if lost else ""
            rows.append([corpus, name, config, cls, reason, missing, [l[0] for l in lost], main_missing, nm, nc])
            if lost and key in listed:
                for path, keys in lists.items():
                    if key in keys:
                        item = (missing, len(rows), corpus, name, config, src, tr, tc)
                        (heapq.heappush if len(top[path]) < TOP else heapq.heappushpop)(top[path], item)
        if index % 400 == k:
            print(f"# {index} inputs, {len(seen)} listed rows, {time.time() - t0:.0f}s", flush=True)
    details, texts = [], Path(a.texts) if a.texts else None
    if texts:
        texts.mkdir(parents=True, exist_ok=True)
    kept = {}
    for items in top.values():
        for item in items:
            kept[item[2:5]] = item
    for missing, _, corpus, name, config, src, tr, tc in sorted(kept.values(), reverse=True):
        details.append([corpus, name, config, gap_diff(tr, tc)])
        if texts:
            stem = re.sub(r"[^\w.-]", "_", f"{corpus}__{name}__{config}")[:150]
            for suffix, text in (("src", src), ("v16j", tr), ("candidate", tc)):
                (texts / f"{stem}.{suffix}.luau").write_text(text)
    Path(a.out).write_text(json.dumps({"shard": a.shard, "stats": dict(stats), "rows": rows, "seen": seen,
                                       "details": details, "attempts": dict(attempts), "retries": retries}))
    print(f"# shard {a.shard}: {len(seen)} listed rows, {time.time() - t0:.0f}s", flush=True)


def cmd_report(argv):
    import argparse
    ap = argparse.ArgumentParser(prog="class2_remeasure.py report")
    ap.add_argument("shards", nargs="+")
    ap.add_argument("--rows", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--tsv", required=True)
    ap.add_argument("--candidate", default="", help="candidate line for the report header")
    a = ap.parse_args(argv)
    listed = load_rows(a.rows)
    stats, all_rows, seen, details = collections.Counter(), [], set(), {}
    attempts, retries = collections.Counter(), []
    for path in a.shards:
        d = json.loads(Path(path).read_text())
        stats.update(d["stats"])
        all_rows += d["rows"]
        seen |= {tuple(x) for x in d["seen"]}
        details.update({tuple(x[:3]): x[3] for x in d["details"]})
        attempts.update(d.get("attempts", {}))
        retries += d.get("retries", [])
    progs = lambda items: len({tuple(r[:2]) for r in items})
    rows = sorted((r for r in all_rows if tuple(r[:3]) in listed), key=lambda r: tuple(r[:3]))
    unlisted = [r for r in all_rows if tuple(r[:3]) not in listed]
    new_rows = [r for r in unlisted if r[3] == "real gap"]
    unlisted_errors = stats["unlisted decompile errors"] + sum(1 for r in unlisted if r[3] == "other")
    # g0 only: an O2g0 real gap whose input has no real gap at O2g1 or O2g2 (listed or not)
    gap_g12 = {tuple(r[:2]) for r in all_rows if r[3] == "real gap" and r[2] != "O2g0"}
    for r in rows:
        if r[3] == "real gap" and r[2] == "O2g0" and tuple(r[:2]) not in gap_g12:
            r[4] += ", g0 only"
    unmeasured = sorted(set(listed) - seen)
    drift = [r for r in rows if r[7] is not None and r[7] != listed[tuple(r[:3])]]
    errors = [r for r in rows if r[3] == "other"]
    fmt = lambda x: "" if x is None else f"{x[0]}/{x[1]}" + (f" ({x[2]})" if x[2] else "")

    tsv = ["corpus\tname\tconfig\tclass\treason\tmissing_calls_candidate\tmissing_calls_main\tlisted_missing_main"
           "\tfunctions_with_fewer_calls\tattempts_main\tattempts_candidate"]
    for r in rows:
        tsv.append("\t".join(map(str, [*r[:5], r[5], "" if r[7] is None else r[7], listed[tuple(r[:3])],
                                       ",".join(r[6]), fmt(r[8]), fmt(r[9])])))
    Path(a.tsv).write_text("\n".join(tsv) + "\n")

    classes = ("recovered", "real gap", "other")
    by = {c: [r for r in rows if r[3] == c] for c in classes}
    out = ["# Class-2 O2 re-measure", ""]
    if a.candidate:
        out += [a.candidate, ""]
    out += [f"Listed rows: {len(listed)} ({progs(list(listed))} programs). Measured: {len(rows)} "
            f"({progs(rows)} programs). Not measured: {len(unmeasured)}.",
            f"MAIN reproduces the listed missing calls in {len(rows) - len(drift) - len(errors)} of {len(rows)} rows "
            f"({len(drift)} differ, {len(errors)} with a decompile or compile error).", ""]
    if unmeasured or drift:
        out += ["**Warning:** the list does not match this measurement (rows not measured or not reproduced; see the "
                "end of the report).", ""]
    out += ["| Class | Rows | % of listed rows | Programs | Missing calls |", "|---|---|---|---|---|"]
    for c in classes:
        out.append(f"| {c} | {len(by[c])} | {100 * len(by[c]) / max(len(listed), 1):.1f}% | {progs(by[c])} | "
                   f"{sum(r[5] for r in by[c])} |")
    g0 = [r for r in by["real gap"] if r[4].endswith("g0 only")]
    g0_ids = {id(r) for r in g0}
    out.append(f"\nReal gaps without the g0-only rows: {len(by['real gap']) - len(g0)} rows "
               f"({100 * (len(by['real gap']) - len(g0)) / max(len(listed), 1):.1f}% of listed rows), "
               f"{progs([r for r in by['real gap'] if id(r) not in g0_ids])} programs.")
    out += ["", "| Class | Reason | Rows | Programs |", "|---|---|---|---|"]
    for c in classes:
        for why, count in collections.Counter(r[4] for r in by[c]).most_common():
            out.append(f"| {c} | {why or '-'} | {count} | {progs([r for r in by[c] if r[4] == why])} |")
    out.append(f"\nNew rows (unlisted O2 program-configs where a function of REF has a shortfall in the candidate): "
               f"{len(new_rows)} program-configs, {progs(new_rows)} programs, of {stats['unlisted O2 program-configs']} "
               f"measured. Unlisted decompile errors: {unlisted_errors}.")
    configs = sorted({k.split()[0] for k in attempts})
    one = [r for r in by["recovered"] if r[9] and r[9][0] == 1]
    unknown_rec = sum(1 for r in by["recovered"] if r[9] is None)
    out.append(f"Recovered with one attempt (no discarded retry): {len(one)} rows, {progs(one)} programs"
               + (f"; attempts unknown for {unknown_rec}" if unknown_rec else "") + ".")
    out += ["", "## Retries (decompileOnce calls per decompile, every input, all nine configs)", "",
            "Program-configs with an attempt discarded for a de-inlining (BQ) cause: the coverage check after lifting, "
            "or a printer site refusal / out-of-scope outer binding; and with an attempt discarded for any other cause "
            "(runtime helper, constructor, tail guards, btTargetOnly, buOff, noRt, forced refusals). A program-config "
            "can have both. \"unknown\": the build has no probe anchors.",
            "", "| Config | Program-configs | Main BQ | Candidate BQ | Main other | Candidate other | Unknown (main / "
            "candidate) |", "|---|---|---|---|---|---|---|"]
    for cfg in [*configs, "all"]:
        get = lambda kind: (sum(attempts[f"{c} {kind}"] for c in configs) if cfg == "all" else attempts[f"{cfg} {kind}"])
        out.append(f"| {cfg} | {get('program-configs')} | {get('main inline')} | {get('candidate inline')} | "
                   f"{get('main other')} | {get('candidate other')} | {get('main unknown')} / "
                   f"{get('candidate unknown')} |")
    causes = sorted({k.split(" cause ", 1)[1] for k in attempts if " cause " in k})
    out.append(f"\nOutputs with decompiler warnings (lastErrorCount > 0): main "
               f"{sum(attempts[f'{c} main warnings'] for c in configs)}, candidate "
               f"{sum(attempts[f'{c} candidate warnings'] for c in configs)}.")
    out += ["", "| Other cause | Main | Candidate |", "|---|---|---|"]
    for cause in causes:
        out.append(f"| {cause} | {sum(attempts[f'{c} main cause {cause}'] for c in configs)} | "
                   f"{sum(attempts[f'{c} candidate cause {cause}'] for c in configs)} |")
    bq = lambda x: x is not None and x[1] > 0
    other = lambda x: x is not None and bool(x[2])
    for title, test in (("BQ", bq), ("other", other)):
        either = [x for x in retries if test(x[3]) or test(x[4])]
        cand_hit = [x for x in either if test(x[4])]
        worse = [x for x in cand_hit if not test(x[3])]
        ordered = sorted(worse, key=lambda x: x[:3]) + sorted((x for x in either if x not in worse), key=lambda x: x[:3])
        out += ["", f"{title} discards in main or the candidate: {len(either)} program-configs; candidate "
                f"{len(cand_hit)} ({len({tuple(x[:2]) for x in cand_hit})} programs), {len(worse)} where main has none. "
                f"First 30, candidate-only first (attempts/BQ discards (other causes), main → candidate):", ""]
        out += [f"- {c} {nm} {cfg}: {fmt(m) or 'unknown'} → {fmt(n) or 'unknown'}" for c, nm, cfg, m, n in ordered[:30]]
    for title, col in (("config", 2), ("corpus", 0)):
        out += ["", f"## By {title}: rows [programs]", "", f"| {title} | " + " | ".join(classes) + " |",
                "|---" * (len(classes) + 1) + "|"]
        for key in sorted({r[col] for r in rows}):
            cells = [[r for r in by[c] if r[col] == key] for c in classes]
            out.append(f"| {key} | " + " | ".join(f"{len(x)} [{progs(x)}]" for x in cells) + " |")
    gaps = sorted(by["real gap"], key=lambda r: (-r[5], *r[:3]))[:20]
    out += ["", f"## Top {len(gaps)} real gaps (most missing calls first)", ""]
    for r in gaps:
        saved = details.get(tuple(r[:3]))
        hunk = saved if saved else (["(no single diff hunk loses calls)"] if saved is not None
                                    else ["(diff not kept: outside this shard's top rows)"])
        out += [f"### {r[0]} {r[1]} {r[2]}: {r[5]} missing calls (main {r[7]})",
                f"functions with fewer calls: {', '.join(r[6][:12]) or '-'}", "", "```diff", *hunk, "```", ""]
    if new_rows:
        out += ["## New rows (first 60): missing calls, functions with fewer calls", ""]
        out += [f"- {r[0]} {r[1]} {r[2]}: {r[5]}, {', '.join(r[6][:8])}" for r in sorted(new_rows)[:60]]
    if errors:
        out += ["", "## Listed rows with errors", ""] + [f"- {' '.join(r[:3])}: {r[4]}" for r in errors[:40]]
    if drift:
        out += ["", "## Listed missing calls not reproduced by MAIN (first 40)", ""]
        out += [f"- {' '.join(r[:3])}: listed {listed[tuple(r[:3])]}, measured {r[7]}" for r in drift[:40]]
    if unmeasured:
        out += ["", "## Listed rows not measured (first 40)", ""] + [f"- {' '.join(u)}" for u in unmeasured[:40]]
    Path(a.out).write_text("\n".join(out) + "\n")
    print("\n".join(out[:24]))
    if unmeasured or drift:
        print(f"::warning::{a.rows}: {len(unmeasured)} listed rows not measured, {len(drift)} not reproduced by main")


def main():
    args = sys.argv[1:]
    commands = {"list": cmd_list, "list-merge": cmd_list_merge, "measure": cmd_measure, "report": cmd_report}
    if not args or args[0] not in commands:
        raise SystemExit(__doc__)
    commands[args[0]](args[1:])


if __name__ == "__main__":
    main()
