"""class2_remeasure.py -- re-measure the class-2 O2 rows (de-inlining that v17 loses against v16j) on a candidate.

  class2_remeasure.py measure REF MAIN CAND --rows LIST.tsv [LIST.tsv ...] --shard K/N --out F.json [--texts DIR]
  class2_remeasure.py report F.json... --rows LIST.tsv --out R.md --tsv R.tsv

REF is v16j_verified, MAIN is main's v17_wip and CAND is the candidate bundle. The row list holds every O2
program-config where MAIN's local_functions or local_function_calls (readability_r1.measure) is below REF's, with
the values of both (`=` or empty where they agree). measure decompiles the rows of every given list once; report
classifies the rows of one list. Each listed row is decompiled with all three builds and classified:
  recovered  CAND's local_functions and local_function_calls are both at least REF's (readability_r1.measure)
  real gap   CAND prints fewer plain calls to local functions than REF, counting every definition form (`local
             function f`, `local f = function`, `f = function`) and capping REF at the calls the source makes
  other      below REF on a metric, but no call is missing: the function is printed in the anonymous `local f =
             function` form, REF prints a definition that no call uses, REF restores more calls than the source
             makes, names or call shapes differ, or a decompile error
The same pass decompiles every other O2 program-config with REF and CAND and reports those where CAND falls below
REF on either metric (new rows). MAIN and CAND also decompile every input at the other six configs, and a test-only
probe of their build text counts decompileOnce calls per decompile (attempts; 1 = no discarded retry) and tags the
cause at every site that discards an attempt. BQ causes: the coverage check after lifting, and a printer retryOuter
set by a site refusal (refuseInlineSites) or an out-of-scope outer binding. Other causes, recorded independently: a
runtime helper (retryOuter from rtRef), constructor (retryCtor), tail guards, btTargetOnly, buOff, noRt and forced
refusals. The report lists BQ and other discards per config and per row. The report also checks that REF and MAIN still give the listed values, and splits
real gaps into "g0 only" (no real gap at O2g1 or O2g2 for the same input, where debug names are available) and the rest.
Inputs and options are those of readability_r1.py compare at seed scale 100 (coverage_r1.corpora, normal mode).
"""
import sys, re, json, collections, difflib, heapq, time
from pathlib import Path
import harness_r3 as H
from readability_r1 import measure, strip_strings

METRICS = ("local_functions", "local_function_calls")
DEF_FORMS = (
    ("local function", re.compile(r"^[ \t]*local function ([A-Za-z_]\w*)", re.M)),
    ("anonymous", re.compile(r"^[ \t]*local ([A-Za-z_]\w*)[ \t]*=[ \t]*function\b", re.M)),
    ("assigned", re.compile(r"^[ \t]*([A-Za-z_]\w*)[ \t]*=[ \t]*function\b", re.M)),
)
TOP = 40  # real-gap rows per shard whose texts and diffs are kept (the report shows the top 20 overall)


def calls_to(code, name):
    """Plain calls `name(`, `name""` or `name{` (strings already stripped); not `obj.name(` or `function name(`."""
    return len(re.findall(rf"(?<![.:\w])(?<!function ){re.escape(name)}[ \t]*[(\"{{]", code))


def shape(text):
    """{name: definition form}, {name: plain calls} over code without strings and comments."""
    code = strip_strings(text)
    defs = {}
    for form, rx in DEF_FORMS:
        for name in rx.findall(code):
            defs.setdefault(name, form)
    return defs, {name: calls_to(code, name) for name in defs}


def classify(src, ref_text, cand_text, mr, mc):
    """(class, reason, missing calls, names whose calls dropped) for one row."""
    if all(mc[m] >= mr[m] for m in METRICS):
        return "recovered", "", 0, []
    dr, cr = shape(ref_text)
    dc, cc = shape(cand_text)
    _, cs = shape(src)
    ref_calls, cand_calls, src_calls = sum(cr.values()), sum(cc.values()), sum(cs.values())
    cand_code = strip_strings(cand_text)
    lost = sorted(n for n in dr if cr[n] > (cc[n] if n in cc else calls_to(cand_code, n)))
    missing = min(ref_calls, src_calls) - cand_calls
    if missing > 0:
        return "real gap", "fewer restored calls", missing, lost
    if ref_calls > cand_calls:
        return "other", "REF restores more calls than the source makes", 0, lost
    if any(dc.get(n) in ("anonymous", "assigned") for n, form in dr.items() if form == "local function"):
        return "other", "printed in the anonymous `f = function` form", 0, lost
    if any(cr[n] == 0 and n not in dc for n in dr):
        return "other", "REF prints a definition that no call uses", 0, lost
    return "other", "names or call shapes differ", 0, lost


def gap_diff(ref_text, cand_text, limit=30):
    """Diff hunks (REF → CAND) whose removed lines call REF's local functions more often than the added lines call
    CAND's, largest deficit first (by call counts, so renumbered `fnN` names do not matter)."""
    ref_defs, cand_defs = shape(ref_text)[0], shape(cand_text)[0]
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
        ok, out, _ = dec.decompile(bc, *opts)
        n, causes = count()
        causes = causes.as_bytes().decode() if hasattr(causes, "as_bytes") else str(causes)
        causes = [c for c in causes.split(",") if c]
        bq = sum(1 for c in causes if c in BQ_CAUSES)
        return ok, out, (int(n), bq, ",".join(c for c in causes if c not in BQ_CAUSES))
    return decompile


def load_rows(path):
    """{(corpus, name, config): (functions REF, functions MAIN, calls REF, calls MAIN)}; `=` means REF == MAIN."""
    rows = {}
    for line in Path(path).read_text().splitlines()[1:]:
        corpus, name, config, *vals = line.split("\t")
        rows[(corpus, name, config)] = tuple(v or "=" for v in vals)
    return rows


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
    listed = {key for path in a.rows for key in load_rows(path)}
    ref = H.Decompiler(a.ref)
    main, cand = counted(a.main, "main"), counted(a.cand, "candidate")
    rows, new_rows, seen, top, retries = [], [], [], [], []
    attempts = collections.Counter()
    stats = collections.Counter()
    t0 = time.time()
    for index, (corpus, name, src, modes, opts) in enumerate(corpora(100)):
        if index % n != k or "normal" not in modes:
            continue
        for O, g in H.CONFIGS:
            config = f"O{O}g{g}"
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                continue
            okc, tc, nc = cand(bc, *opts)
            okm, tm, nm = main(bc, *opts)
            attempts[f"{config} program-configs"] += 1
            for who, count in (("candidate", nc), ("main", nm)):
                if count is None:
                    attempts[f"{config} {who} unknown"] += 1
                    continue
                if count[0] > 1:
                    attempts[f"{config} {who} retried"] += 1
                if count[1]:
                    attempts[f"{config} {who} inline"] += 1
                if count[2]:
                    attempts[f"{config} {who} other"] += 1
                for cause in set(count[2].split(",")) - {""}:
                    attempts[f"{config} {who} cause {cause}"] += 1
            if (nc or (1,))[0] > 1 or (nm or (1,))[0] > 1:
                retries.append([corpus, name, config, nm, nc])
            if O != 2:
                continue
            okr, tr, _ = ref.decompile(bc, *opts)
            if (corpus, name, config) not in listed:
                stats["other O2 program-configs"] += 1
                if okr and okc:
                    mr, mc = measure(src, tr), measure(src, tc)
                    if any(mc[m] < mr[m] for m in METRICS):
                        new_rows.append([corpus, name, config, [mr[m] for m in METRICS], [mc[m] for m in METRICS]])
                continue
            seen.append([corpus, name, config])
            if not (okr and okm and okc):
                rows.append([corpus, name, config, None, None, None, "other",
                             f"decompile error (ref {okr}, main {okm}, candidate {okc})", 0, [], nm, nc])
                continue
            mr, mm, mc = measure(src, tr), measure(src, tm), measure(src, tc)
            cls, why, missing, lost = classify(src, tr, tc, mr, mc)
            rows.append([corpus, name, config, [mr[m] for m in METRICS], [mm[m] for m in METRICS],
                         [mc[m] for m in METRICS], cls, why, missing, lost, nm, nc])
            if cls == "real gap":
                item = (missing, len(rows), corpus, name, config, src, tr, tc, lost)
                (heapq.heappush if len(top) < TOP else heapq.heappushpop)(top, item)
        if index % 400 == k:
            print(f"# {index} inputs, {len(seen)} listed rows, {time.time() - t0:.0f}s", flush=True)
    details = []
    texts = Path(a.texts) if a.texts else None
    if texts:
        texts.mkdir(parents=True, exist_ok=True)
    for missing, _, corpus, name, config, src, tr, tc, lost in sorted(top, reverse=True):
        details.append([corpus, name, config, gap_diff(tr, tc)])
        if texts:
            stem = re.sub(r"[^\w.-]", "_", f"{corpus}__{name}__{config}")[:150]
            for suffix, text in (("src", src), ("v16j", tr), ("candidate", tc)):
                (texts / f"{stem}.{suffix}.luau").write_text(text)
    Path(a.out).write_text(json.dumps({"shard": a.shard, "stats": dict(stats), "rows": rows, "new_rows": new_rows,
                                       "seen": seen, "details": details, "attempts": dict(attempts),
                                       "retries": retries}))
    print(f"# shard {a.shard}: {len(seen)} listed rows, {len(new_rows)} new rows, {time.time() - t0:.0f}s", flush=True)


def cmd_report(argv):
    import argparse
    ap = argparse.ArgumentParser(prog="class2_remeasure.py report")
    ap.add_argument("shards", nargs="+")
    ap.add_argument("--rows", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--tsv", required=True)
    a = ap.parse_args(argv)
    listed = load_rows(a.rows)
    stats, rows, new_rows, seen, details = collections.Counter(), [], [], set(), {}
    attempts, retries = collections.Counter(), []
    for path in a.shards:
        d = json.loads(Path(path).read_text())
        stats.update(d["stats"])
        rows += d["rows"]
        new_rows += d["new_rows"]
        seen |= {tuple(x) for x in d["seen"]}
        details.update({tuple(x[:3]): x[3] for x in d["details"]})
        attempts.update(d.get("attempts", {}))
        retries += d.get("retries", [])
    # Rows of the other lists count as other O2 program-configs of this one.
    for r in rows:
        if tuple(r[:3]) not in listed:
            stats["other O2 program-configs"] += 1
            if r[3] is not None and any(r[5][i] < r[3][i] for i in range(2)):
                new_rows.append([*r[:3], r[3], r[5]])
    rows = sorted((r for r in rows if tuple(r[:3]) in listed), key=lambda r: tuple(r[:3]))
    gap_elsewhere = {tuple(r[:2]) for r in rows if r[6] == "real gap" and r[2] != "O2g0"}
    for r in rows:
        if r[6] == "real gap" and r[2] == "O2g0" and tuple(r[:2]) not in gap_elsewhere:
            r[7] = "fewer restored calls, g0 only"
    unmeasured = sorted(set(listed) - seen)
    progs = lambda items: len({tuple(r[:2]) for r in items})

    drift = []
    for r in rows:
        if r[3] is None:
            continue
        fr, fm, cr, cm = listed[tuple(r[:3])]
        for i, (vr, vm) in enumerate(((fr, fm), (cr, cm))):
            want = [r[3][i], r[3][i]] if vr == "=" else [int(vr), int(vm)]
            if [r[3][i], r[4][i]] != want:
                drift.append((*r[:3], METRICS[i], want, [r[3][i], r[4][i]]))

    fmt = lambda x: "" if x is None else f"{x[0]}/{x[1]}" + (f" ({x[2]})" if x[2] else "")
    tsv = ["corpus\tname\tconfig\tfunctions_v16j\tfunctions_main\tfunctions_candidate\tcalls_v16j\tcalls_main"
           "\tcalls_candidate\tclass\treason\tmissing_calls\tnames_with_fewer_calls\tattempts_main\tattempts_candidate"]
    for r in rows:
        vals = [""] * 6 if r[3] is None else [r[j][i] for i in range(2) for j in (3, 4, 5)]
        tsv.append("\t".join(map(str, [*r[:3], *vals, r[6], r[7], r[8], ",".join(r[9]), fmt(r[10]), fmt(r[11])])))
    Path(a.tsv).write_text("\n".join(tsv) + "\n")

    classes = ("recovered", "real gap", "other")
    by = {c: [r for r in rows if r[6] == c] for c in classes}
    total = len(rows)
    out = ["# Class-2 O2 re-measure", "",
           f"Listed rows: {len(listed)} ({progs(list(listed))} programs). Measured: {total} ({progs(rows)} programs). "
           f"Not measured: {len(unmeasured)}.",
           f"REF and MAIN reproduce the listed values in {total - len({d[:3] for d in drift})} of {total} rows "
           f"({len(drift)} metric mismatches).", "",
           "| Class | Rows | % of listed rows | Programs |", "|---|---|---|---|"]
    for c in classes:
        out.append(f"| {c} | {len(by[c])} | {100 * len(by[c]) / max(len(listed), 1):.1f}% | {progs(by[c])} |")
    g0 = [r for r in by["real gap"] if r[7].endswith("g0 only")]
    g0_ids = {id(r) for r in g0}
    out.append(f"\nReal gaps without the g0-only rows: {len(by['real gap']) - len(g0)} rows "
               f"({100 * (len(by['real gap']) - len(g0)) / max(len(listed), 1):.1f}% of listed rows), "
               f"{progs([r for r in by['real gap'] if id(r) not in g0_ids])} programs.")
    out += ["", "| Class | Reason | Rows | Programs |", "|---|---|---|---|"]
    for c in classes:
        for why, count in collections.Counter(r[7] for r in by[c]).most_common():
            out.append(f"| {c} | {why or '-'} | {count} | {progs([r for r in by[c] if r[7] == why])} |")
    one = [r for r in by["recovered"] if r[11] and r[11][0] == 1]
    out.append(f"\nRecovered with one attempt (no discarded retry): {len(one)} rows, {progs(one)} programs.")
    configs = sorted({k.split()[0] for k in attempts})
    out += ["", "## Retries (decompileOnce calls per decompile, every input, all nine configs)", "",
            "Program-configs with an attempt discarded for a de-inlining (BQ) cause: the coverage check after lifting, or a "
            "printer site refusal / out-of-scope outer binding; and with an attempt discarded for any other cause "
            "(runtime helper, constructor, tail guards, btTargetOnly, buOff, noRt, forced refusals). A program-config can "
            "have both.",
            "", "| Config | Program-configs | Main de-inlining | Candidate de-inlining | Main other | Candidate other |",
            "|---|---|---|---|---|---|"]
    for cfg in [*configs, "all"]:
        get = lambda kind: (sum(attempts[f"{c} {kind}"] for c in configs) if cfg == "all" else attempts[f"{cfg} {kind}"])
        unknown = get("candidate unknown")
        out.append(f"| {cfg} | {get('program-configs')} | {get('main inline')} | {get('candidate inline')}"
                   f"{f' ({unknown} unknown)' if unknown else ''} | {get('main other')} | {get('candidate other')} |")
    causes = sorted({k.split(" cause ", 1)[1] for k in attempts if " cause " in k})
    out += ["", "| Other cause | Main | Candidate |", "|---|---|---|"]
    for cause in causes:
        out.append(f"| {cause} | {sum(attempts[f'{c} main cause {cause}'] for c in configs)} | "
                   f"{sum(attempts[f'{c} candidate cause {cause}'] for c in configs)} |")
    inline = lambda x: x is not None and x[1] > 0
    other = lambda x: x is not None and bool(x[2])
    for title, test in (("de-inlining", inline), ("other", other)):
        hit = sorted((x for x in retries if test(x[4])), key=lambda x: (-x[4][0], x[:3]))
        worse = [x for x in hit if not test(x[3])]
        out += ["", f"Candidate {title} retries: {len(hit)} program-configs ({len({tuple(x[:2]) for x in hit})} programs); "
                f"{len(worse)} where main has none. First 30 (attempts/BQ discards (other causes), main → candidate):", ""]
        out += [f"- {c} {nm} {cfg}: {fmt(m)} → {fmt(n)}" for c, nm, cfg, m, n in (worse + [x for x in hit if x not in worse])[:30]]
    out.append(f"\nNew rows (outside the list, candidate below v16j on either metric): {len(new_rows)} program-configs, "
               f"{progs(new_rows)} programs, of {stats['other O2 program-configs']} other O2 program-configs.")
    for title, col in (("config", 2), ("corpus", 0)):
        out += ["", f"## By {title}: rows [programs]", "", f"| {title} | " + " | ".join(classes) + " |",
                "|---" * (len(classes) + 1) + "|"]
        for key in sorted({r[col] for r in rows}):
            cells = [[r for r in by[c] if r[col] == key] for c in classes]
            out.append(f"| {key} | " + " | ".join(f"{len(x)} [{progs(x)}]" for x in cells) + " |")
    gaps = sorted(by["real gap"], key=lambda r: (-r[8], *r[:3]))[:20]
    out += ["", f"## Top {len(gaps)} real gaps (most missing calls first)", ""]
    for r in gaps:
        out += [f"### {r[0]} {r[1]} {r[2]}: {r[8]} missing calls",
                f"functions v16j {r[3][0]}, main {r[4][0]}, candidate {r[5][0]}; calls v16j {r[3][1]}, main {r[4][1]}, "
                f"candidate {r[5][1]}; names with fewer calls: {', '.join(r[9][:10]) or '-'}", "", "```diff",
                *(details.get(tuple(r[:3])) or ["(no single diff hunk loses calls)"]), "```", ""]
    if new_rows:
        out += ["## New rows (first 60): functions v16j → candidate, calls v16j → candidate", ""]
        out += [f"- {c} {nm} {cfg}: {fr[0]} → {fc[0]}, {fr[1]} → {fc[1]}" for c, nm, cfg, fr, fc in sorted(new_rows)[:60]]
    if drift:
        out += ["", "## Listed values not reproduced (first 40)", ""]
        out += [f"- {c} {nm} {cfg} {m}: listed {w}, measured {v}" for c, nm, cfg, m, w, v in drift[:40]]
    if unmeasured:
        out += ["", "## Listed rows not measured (first 40)", ""] + [f"- {' '.join(u)}" for u in unmeasured[:40]]
    Path(a.out).write_text("\n".join(out) + "\n")
    print("\n".join(out[:20]))


def main():
    args = sys.argv[1:]
    if not args or args[0] not in ("measure", "report"):
        raise SystemExit(__doc__)
    {"measure": cmd_measure, "report": cmd_report}[args[0]](args[1:])


if __name__ == "__main__":
    main()
