"""class2_gaps.py -- why the candidate's class-2 real-gap rows lose de-inlining (throwaway diagnostic for #192).

  class2_gaps.py measure CAND --rows class2_gap_rows.tsv --shard K/N --out F.json
  class2_gaps.py report F.json... --out R.md --tsv R.tsv

CAND is a build with the BQ4.1 retry code of #225 (7f01924). A test-only text probe of CAND records, per decompile:
the decompileOnce attempts; at the BQ4.1 noInline retry, chunk.inlineGap {caller, pc, line, owner} with the op of
protos[caller].origCode[pc] and the gap line's place in the owner (header = linedefined, last = last source line,
else interior); at a printer retryOuter refusal, which refusal set it (the refuseInlineSites call site, or a runtime helper / out-of-scope outer binding); constructor-only
retries. Categories (a) interior gap line and (b) header/last gap line are candidates only: b1f9b58a hand-samples them. Each row is also
decompiled with deinline=false: output equal to that means the whole chunk's de-inlining was discarded.
"""
import sys, re, json, collections, time
from pathlib import Path
import harness_r3 as H

PROBES = [
    ("local function decompileOnce(bytecode, options, outerSkip, clock0, ctorSkip, forceRefusals)\n",
     "local function decompileOnce(bytecode, options, outerSkip, clock0, ctorSkip, forceRefusals)\n"
     "\tDecompiler.probeAttempts = (Decompiler.probeAttempts or 0) + 1\n"),
    ("\t\touterSkip.noInline, outerSkip.inlineGap = true, chunk.inlineGap\n",
     "\t\tdo\n"
     "\t\t\tlocal g, ev = chunk.inlineGap, { kind = \"gap\" }\n"
     "\t\t\tif g then\n"
     "\t\t\t\tlocal cp, ow = chunk.protos[g.caller], chunk.protos[g.owner]\n"
     "\t\t\t\tlocal ins = cp and cp.origCode and cp.origCode[g.pc]\n"
     "\t\t\t\tev.caller, ev.pc, ev.line, ev.owner = g.caller, g.pc, g.line, g.owner\n"
     "\t\t\t\tev.op = ins and (Decompiler.OPNAMES[ins.rawop or ins.op] or tostring(ins.op)) or \"?\"\n"
     "\t\t\t\tev.ownerName, ev.callerName = ow and ow.debugname or \"\", cp and cp.debugname or \"\"\n"
     "\t\t\t\tev.ownerStart, ev.ownerEnd = ow and ow.linedefined or -1, ow and ow.diMaxLine or -1\n"
     "\t\t\tend\n"
     "\t\t\ttable.insert(Decompiler.probeEvents, ev)\n"
     "\t\tend\n"
     "\t\touterSkip.noInline, outerSkip.inlineGap = true, chunk.inlineGap\n"),
    ("\tif printer.retryOuter then\n\t\touterSkip.noInline = true",
     "\tif printer.retryOuter then\n"
     "\t\ttable.insert(Decompiler.probeEvents, { kind = \"printer\", why = printer.probeWhy or \"?\" })\n"
     "\t\touterSkip.noInline = true"),
    ("\tif printer.retryOuter or printer.retryCtor then\n\t\treturn nil\n",
     "\tif printer.retryCtor and not printer.retryOuter then\n"
     "\t\ttable.insert(Decompiler.probeEvents, { kind = \"ctor\" })\n"
     "\tend\n"
     "\tif printer.retryOuter or printer.retryCtor then\n\t\treturn nil\n"),
    ("\t\tif not skip[site.caller][site.pc] then\n\t\t\tskip[site.caller][site.pc] = true\n\t\t\tself.retryOuter = true\n",
     "\t\tif not skip[site.caller][site.pc] then\n\t\t\tskip[site.caller][site.pc] = true\n\t\t\tself.retryOuter = true\n"
     "\t\t\tself.probeWhy = self.probeWhy or self.probeNext or \"?\"\n"),
    ("\t\tself.chunk.outerSkip.needRt = true\n\t\tself.retryOuter = true\n",
     "\t\tself.chunk.outerSkip.needRt = true\n\t\tself.retryOuter = true\n"
     "\t\tself.probeWhy = self.probeWhy or \"runtime helper needed\"\n"),
    ("\t\tself.retryOuter = true -- this output is discarded; the retry leaves this call site's body inlined\n",
     "\t\tself.retryOuter = true -- this output is discarded; the retry leaves this call site's body inlined\n"
     "\t\tself.probeWhy = self.probeWhy or \"outer local binding not in scope\"\n"),
]
# refuseInlineSites call sites, in build order, by the argument text (and occurrence) at the call.
REFUSALS = [
    ("self:refuseInlineSites(self.chunk.inlineUsers[p.id])", "callee not printed as a structured `local function`"),
    ("self:refuseInlineSites(self.chunk.inlineLiterals[p.id])", "literal callee printed as dispatch"),
    ("self:refuseInlineSites(self.chunk.inlineUsers[var.inlineProto])", "callee binding assigned later"),
    ("self:refuseInlineSites(self.chunk.inlineLiterals[var.inlineProto])", "callee binding assigned later"),
    ("self:refuseInlineSites(self.chunk.inlineUsers[var.inlineProto])", "callee binding in a multiple assignment"),
    ("self:refuseInlineSites(self.chunk.inlineLiterals[var.inlineProto])", "callee binding in a multiple assignment"),
    ("self:refuseInlineSites(self.chunk.inlineCallers[p.id])", "caller printed as dispatch (structuring failed)"),
    ("self:refuseInlineSites(self.chunk.inlineCallers[p.id])", "caller printed as dispatch (forced)"),
]


def probe(build_text):
    text = build_text
    for old, new in PROBES:
        assert text.count(old) == 1, f"probe anchor not unique: {old[:60]!r}"
        text = text.replace(old, new, 1)
    lines = text.split("\n")
    used = collections.Counter()
    sites = {needle: [i for i, l in enumerate(lines) if l.strip() == needle] for needle, _ in REFUSALS}
    for needle, label in REFUSALS:
        hits = sites[needle]
        assert len(hits) == sum(1 for x, _ in REFUSALS if x == needle), f"refusal sites changed: {needle}"
        i = hits[used[needle]]
        used[needle] += 1
        indent = lines[i][:len(lines[i]) - len(lines[i].lstrip())]
        lines[i] = f'{indent}self.probeNext = "{label}"; {lines[i].lstrip()}'
    return "\n".join(lines)


def load_rows(path):
    rows = {}
    for line in Path(path).read_text().splitlines()[1:]:
        corpus, name, config, missing, g0 = line.split("\t")
        rows[(corpus, name, config)] = (int(missing), g0)
    return rows


def position(ev):
    try:
        line, start = int(ev["line"]), int(ev["ownerStart"])
    except (KeyError, ValueError):
        return "?"
    if line == start:
        return "header"
    if ev.get("ownerEnd", "").isdigit() and line == int(ev["ownerEnd"]):
        return "last"
    return "interior"


def cmd_measure(argv):
    import argparse
    from coverage_r1 import corpora
    ap = argparse.ArgumentParser(prog="class2_gaps.py measure")
    ap.add_argument("cand")
    ap.add_argument("--rows", required=True)
    ap.add_argument("--shard", default="0/1")
    ap.add_argument("--out", required=True)
    a = ap.parse_args(argv)
    k, n = map(int, a.shard.split("/"))
    listed = load_rows(a.rows)
    text = probe(Path(a.cand).read_text())
    probe_path = Path(".scratch/class2_gaps_probe.luau")
    probe_path.parent.mkdir(exist_ok=True)
    probe_path.write_text(text)
    dec = H.Decompiler(str(probe_path))
    reset = dec.L.load_chunk("DEC.probeAttempts = 0 DEC.probeEvents = {}")
    dump = dec.L.load_chunk(
        "local out = {} for _, e in DEC.probeEvents do local parts = {} for key, v in e do "
        "table.insert(parts, key .. '\\1' .. tostring(v)) end table.insert(out, table.concat(parts, '\\2')) end "
        "return DEC.probeAttempts, table.concat(out, '\\3')")
    plain = H.Decompiler(a.cand)
    rows, t0 = [], time.time()
    for index, (corpus, name, src, modes, opts) in enumerate(corpora(100)):
        if index % n != k or "normal" not in modes:
            continue
        for g in (0, 1, 2):
            key = (corpus, name, f"O2g{g}")
            if key not in listed:
                continue
            bc = H.compile_src(src, 2, g)
            reset()
            ok, out, _ = dec.decompile(bc, *opts)
            attempts, raw = dump()
            raw = raw.as_bytes().decode(errors="replace") if hasattr(raw, "as_bytes") else str(raw)
            events = [dict(part.split("\1", 1) for part in e.split("\2")) for e in raw.split("\3") if e]
            okp, out_plain, _ = plain.decompile(bc, *(opts[0] if opts else None, False))
            okc, out_cand, _ = plain.decompile(bc, *opts)
            source_line = ""
            gap = next((e for e in events if e["kind"] == "gap"), None)
            if gap and gap.get("line"):
                src_lines = src.splitlines()
                ln = int(gap["line"])
                source_line = src_lines[ln - 1].strip()[:160] if 0 < ln <= len(src_lines) else ""
            rows.append({"corpus": corpus, "name": name, "config": key[2], "missing": listed[key][0],
                         "g0_only": listed[key][1], "attempts": int(attempts), "events": events,
                         "same_as_noinline": okc and okp and out_cand == out_plain, "probe_equal": out == out_cand,
                         "source_line": source_line, "source_len": len(src)})
        if index % 400 == k:
            print(f"# {index} inputs, {len(rows)} rows, {time.time() - t0:.0f}s", flush=True)
    Path(a.out).write_text(json.dumps({"shard": a.shard, "rows": rows}))
    print(f"# shard {a.shard}: {len(rows)} rows, {time.time() - t0:.0f}s", flush=True)


def summarize(r):
    """(category, reason, position, op) for one row."""
    first = next((e for e in r["events"] if e["kind"] in ("gap", "printer")), None)
    if first is None:
        ctor = any(e["kind"] == "ctor" for e in r["events"])
        return "(c) no discard", "constructor retry only" if ctor else "no retry", "-", "-"
    if first["kind"] == "printer":
        return "(d) printer refusal", first["why"], "-", "-"
    pos = position(first)
    cat = "(b) false-gap candidate" if pos in ("header", "last") else "(a) true-gap candidate"
    return cat, "BQ4.1 gap", pos, first.get("op", "?")


def cmd_report(argv):
    import argparse
    ap = argparse.ArgumentParser(prog="class2_gaps.py report")
    ap.add_argument("shards", nargs="+")
    ap.add_argument("--out", required=True)
    ap.add_argument("--tsv", required=True)
    a = ap.parse_args(argv)
    rows = []
    for path in a.shards:
        rows += json.loads(Path(path).read_text())["rows"]
    rows.sort(key=lambda r: (r["corpus"], r["name"], r["config"]))
    for r in rows:
        r["cat"], r["reason"], r["pos"], r["op"] = summarize(r)
        gap = next((e for e in r["events"] if e["kind"] == "gap"), {})
        r["gap"] = gap
    progs = lambda items: len({(r["corpus"], r["name"]) for r in items})
    cats = ["(a) true-gap candidate", "(b) false-gap candidate", "(c) no discard", "(d) printer refusal"]
    tsv = ["corpus\tname\tconfig\tmissing_calls\tattempts\tcategory\treason\tposition\top\tgap_caller\tgap_pc"
           "\tgap_line\tgap_owner\towner_lines\tsame_as_deinline_false\tsource_line"]
    for r in rows:
        g = r["gap"]
        tsv.append("\t".join(map(str, [r["corpus"], r["name"], r["config"], r["missing"], r["attempts"], r["cat"],
                                       r["reason"], r["pos"], r["op"],
                                       f"{g.get('caller', '')}:{g.get('callerName', '')}" if g else "",
                                       g.get("pc", ""), g.get("line", ""),
                                       f"{g.get('owner', '')}:{g.get('ownerName', '')}" if g else "",
                                       f"{g.get('ownerStart', '')}-{g.get('ownerEnd', '')}" if g else "",
                                       "yes" if r["same_as_noinline"] else "no", r["source_line"].replace("\t", " ")])))
    Path(a.tsv).write_text("\n".join(tsv) + "\n")

    out = ["# Class-2 real-gap rows: why de-inlining is lost", "",
           f"Rows: {len(rows)} ({progs(rows)} programs). Probe output differs from the plain candidate in "
           f"{sum(1 for r in rows if not r['probe_equal'])} rows (must be 0).", ""]
    for title, sel in (("O2g1 and O2g2", [r for r in rows if r["config"] != "O2g0"]),
                       ("O2g0", [r for r in rows if r["config"] == "O2g0"])):
        out += [f"## {title}: {len(sel)} rows, {progs(sel)} programs", "",
                "| Category | Rows | Programs | Whole-chunk (= deinline=false) | Partial | O2g1 | O2g2 |",
                "|---|---|---|---|---|---|---|"]
        for c in cats:
            items = [r for r in sel if r["cat"] == c]
            same = [r for r in items if r["same_as_noinline"]]
            out.append(f"| {c} | {len(items)} | {progs(items)} | {len(same)} [{progs(same)}] | "
                       f"{len(items) - len(same)} [{progs([r for r in items if not r['same_as_noinline']])}] | "
                       f"{sum(1 for r in items if r['config'] == 'O2g1')} | "
                       f"{sum(1 for r in items if r['config'] == 'O2g2')} |")
        same = [r for r in sel if r["same_as_noinline"]]
        out += ["", f"Whole-chunk (output == deinline=false): {len(same)} rows [{progs(same)} programs]; partial: "
                f"{len(sel) - len(same)} rows [{progs([r for r in sel if not r['same_as_noinline']])} programs].", ""]
    g12 = [r for r in rows if r["config"] != "O2g0"]
    shapes = collections.defaultdict(list)
    for r in g12:
        shapes[(r["attempts"], r["reason"], r["pos"], r["op"])].append(r)
    out += ["## O2g1/O2g2 rows by (attempts, reason, position, op)", "",
            "| Attempts | Reason | Position | Op | Rows | Programs | Whole-chunk |", "|---|---|---|---|---|---|---|"]
    for key, items in sorted(shapes.items(), key=lambda kv: -len(kv[1]))[:40]:
        out.append(f"| {key[0]} | {key[1]} | {key[2]} | {key[3]} | {len(items)} | {progs(items)} | "
                   f"{sum(1 for r in items if r['same_as_noinline'])} |")
    top = collections.defaultdict(list)
    for r in g12:
        top[(r["reason"], r["pos"], r["op"])].append(r)
    out += ["", "## Top 10 shapes (reason, position, op), smallest example each", ""]
    for key, items in sorted(top.items(), key=lambda kv: -len(kv[1]))[:10]:
        ex = min(items, key=lambda r: (r["source_len"], r["corpus"], r["name"], r["config"]))
        g = ex["gap"]
        out.append(f"### {key[0]} / {key[1]} / {key[2]}: {len(items)} rows, {progs(items)} programs")
        out.append(f"Example {ex['corpus']} {ex['name']} {ex['config']} ({ex['source_len']} bytes, "
                   f"{ex['attempts']} attempts, {ex['missing']} missing calls, whole-chunk "
                   f"{'yes' if ex['same_as_noinline'] else 'no'})")
        if g:
            out.append(f"gap: caller {g.get('caller')} `{g.get('callerName', '')}` pc {g.get('pc')} {g.get('op')}, "
                       f"source line {g.get('line')} in owner {g.get('owner')} `{g.get('ownerName', '')}` "
                       f"(lines {g.get('ownerStart')}-{g.get('ownerEnd')}): `{ex['source_line']}`")
        out.append("")
    whole = sorted((r for r in g12 if r["same_as_noinline"] and r["gap"]), key=lambda r: r["source_len"])
    picks, seen = [], set()
    for r in whole:
        if (r["corpus"], r["name"]) not in seen and r["corpus"] not in {p["corpus"] for p in picks[-2:]}:
            seen.add((r["corpus"], r["name"]))
            picks.append(r)
        if len(picks) == 5:
            break
    out += ["## Five whole-chunk samples with the uncovered line", ""]
    for r in picks:
        g = r["gap"]
        out.append(f"- {r['corpus']} {r['name']} {r['config']}: {r['missing']} missing calls; {g.get('op')} at caller "
                   f"{g.get('caller')} `{g.get('callerName', '')}` pc {g.get('pc')}, line {g.get('line')} ({r['pos']} "
                   f"of `{g.get('ownerName', '')}`, lines {g.get('ownerStart')}-{g.get('ownerEnd')}): "
                   f"`{r['source_line']}`")
    Path(a.out).write_text("\n".join(out) + "\n")
    print("\n".join(out[:40]))


def main():
    args = sys.argv[1:]
    if not args or args[0] not in ("measure", "report"):
        raise SystemExit(__doc__)
    {"measure": cmd_measure, "report": cmd_report}[args[0]](args[1:])


if __name__ == "__main__":
    main()
