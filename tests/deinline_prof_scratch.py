"""Scratch only (not for merge): deinline_methods n=512, stable vs candidate, absolute time per decompile.

1. Uninstrumented totals and analyzeProto phase laps, interleaved: base, base copy, candidate, candidate
   without the BQ4.1 coverage pass, and both builds with de-inlining off (diagnostic, different output).
2. Exclusive time per function (prof_r3.instrument, plus the BQ4.1 closures nested in decompileOnce).
"""
import hashlib
import sys
from pathlib import Path
from statistics import median

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cpugate_r1 import Runner
from harness_r3 import compile_src
from prof_r3 import instrument, MEASURE
from scale_r3 import deinline_methods

N = 512
CONFIGS = ((2, 1), (2, 2))
COPIES = 4
REPS_PLAIN = 15
REPS_WRAPPED = 11

R17 = "\t\t-- v16k deinline2 R17: only this function's own text can witness its identity, never an inner inline body.\n"
UPV = "\tend\n\t-- upvalue u of a function -> the local function it refers to"
NESTED = [
    (R17, "\t\tsourceEnd = __W('bq41.sourceEnd', sourceEnd)\n\t\tancestorsOf = __W('bq41.ancestorsOf', ancestorsOf)\n"
          "\t\townersOf = __W('bq41.ownersOf', ownersOf)\n" + R17),
    ("\t\tend\n" + UPV, "\t\tend\n\t\tchunk.inlineOwnLine = __W('chunk.inlineOwnLine', chunk.inlineOwnLine)\n"
     "\t\tchunk.inlineCoverageComplete = __W('chunk.inlineCoverageComplete', chunk.inlineCoverageComplete)\n" + UPV),
]
ABLATIONS = {
    "cand_nocov": [("\tif next(chunk.inlineCallers) and not chunk.inlineCoverageComplete() then\n", "\tif false then\n")],
}
WATCH = ("Decompiler.decompile", "decompileOnce", "analyzeProto", "deinline", "matchInlined", "snapshotCode",
         "chunk.inlineCoverageComplete", "chunk.inlineOwnLine", "bq41.sourceEnd", "bq41.ancestorsOf", "bq41.ownersOf",
         "bqOwnerIndex", "bqOwnersAt", "bqBoundaryExempt", "bqInlineTail")

PLAIN = """
local chunks, nodi = ...
local laps = DEC._profile(true)
collectgarbage("collect")
local start = os.clock()
for i = 1, #chunks do
    local opts = {header = false}
    if nodi == 1 then opts.deinline = false end
    local text = DEC.decompile(chunks[i], opts)
    if type(text) ~= "string" then
        error("decompile failed at chunk " .. i, 0)
    end
end
local total = os.clock() - start
DEC._profile(false)
local rows, rest = {}, total
for name, v in laps do
    rest -= v
    table.insert(rows, name .. " " .. v)
end
table.insert(rows, "print+rest " .. rest)
table.insert(rows, "TOTAL " .. total)
return table.concat(rows, "\\n")
"""

OUTPUT = """
local bc, nodi = ...
local opts = {header = false}
if nodi == 1 then opts.deinline = false end
local text = DEC.decompile(bc, opts)
return text, DEC.lastErrorCount
"""


def patch(source, edits, label):
    for old, new in edits:
        found = source.count(old)
        if found != 1:
            print(f"NOTE: {label}: anchor found {found} times, skipped: {old[:70]!r}")
            return None
        source = source.replace(old, new)
    return source


def runner(source, code):
    r = Runner(source.encode(), [])
    r.measure = r.vm.load_chunk(code)
    r.output = r.vm.load_chunk(OUTPUT)
    return r


def load(r, bc):
    r.chunks = r.vm.create_table()
    for i in range(1, COPIES + 1):
        r.chunks.set(i, r.vm.create_string(bc))
    r.bc = r.vm.create_string(bc)


def text_of(value):
    return value.as_bytes().decode() if hasattr(value, "as_bytes") else str(value)


def plain(r, nodi):
    return {name: float(v) for name, v in map(str.split, text_of(r.measure(r.chunks, nodi)[0]).splitlines())}


def wrapped(r, _):
    rows = {}
    for line in text_of(r.measure(r.chunks, True)[0]).splitlines():
        name, t, c = line.split()
        rows[name] = (float(t), int(c))
    if rows.get("Decompiler.decompile", (0, 0))[1] != COPIES:
        raise ValueError("incomplete decompile instrumentation")
    return rows


def interleave(items, reps, sample):
    samples = [[] for _ in items]
    for k in range(reps):
        order = list(range(len(items)))
        off = k % len(order)
        order = order[off:] + order[:off]
        for i in (reversed(order) if k % 2 else order):
            r, flag = items[i]
            samples[i].append(sample(r, flag))
    return samples


def us_per_method(seconds):
    return seconds * 1e6 / COPIES / N


def main():
    base_path, cand_path = sys.argv[1:3]
    base, cand = Path(base_path).read_text(), Path(cand_path).read_text()
    for label, path in (("base", base_path), ("candidate", cand_path)):
        print(f"{label} {path} sha256 {hashlib.sha256(Path(path).read_bytes()).hexdigest()}")
    print(f"deinline_methods n={N} copies={COPIES} reps plain={REPS_PLAIN} wrapped={REPS_WRAPPED}", flush=True)

    variants = [("base", base, 0), ("base_copy", base, 0), ("cand", cand, 0)]
    for name, edits in ABLATIONS.items():
        src = patch(cand, edits, name)
        if src is not None:
            variants.append((name, src, 0))
    variants += [("base_nodi", base, 1), ("cand_nodi", cand, 1)]
    plain_items = [(runner(src, PLAIN), nodi) for _, src, nodi in variants]

    nested = patch(cand, NESTED, "nested BQ4.1 closures")
    wrapped_items = [(runner(instrument(base), MEASURE), 0), (runner(instrument(base), MEASURE), 0),
                     (runner(instrument(nested or cand), MEASURE), 0)]

    for o, g in CONFIGS:
        bc = compile_src(deinline_methods(N), o, g)
        if not bc or not bc[0]:
            raise SystemExit(f"compile failed: {bc[1:200]!r}")
        print(f"\n######## O{o}g{g} bytecode {len(bc)} bytes sha256 {hashlib.sha256(bc).hexdigest()[:16]}", flush=True)
        for r, _ in plain_items + wrapped_items:
            load(r, bc)

        hashes = {}
        for (name, _, nodi), (r, _) in zip(variants, plain_items):
            res = list(r.output(r.bc, nodi))
            out = res[0].as_bytes()
            errors = res[1] if len(res) > 1 else None
            hashes[name] = hashlib.sha256(out).hexdigest()
            same = [ref for ref in ("base", "cand", "base_nodi") if ref in hashes and ref != name
                    and hashes[ref] == hashes[name]]
            print(f"output {name:12} {len(out):7} bytes sha256 {hashes[name][:16]} errors {errors}"
                  f" same as {','.join(same) or '-'}")

        for r, flag in plain_items:
            plain(r, flag)
        samples = interleave(plain_items, REPS_PLAIN, plain)
        ref = [(a["TOTAL"] + b["TOTAL"]) / 2 for a, b in zip(samples[0], samples[1])]
        cand_tot = [s["TOTAL"] for s in samples[2]]
        print(f"\n=== uninstrumented total per decompile (median of {REPS_PLAIN}); delta per method vs base and vs cand")
        print(f"{'variant':12} {'ms':>9} {'q vs base':>10} {'us/method':>10} {'vs cand':>9}")
        for (name, _, _), s in zip(variants, samples):
            tot = [x["TOTAL"] for x in s]
            print(f"{name:12} {median(tot) * 1000 / COPIES:9.2f} {median(t / b for t, b in zip(tot, ref)):10.4f}"
                  f" {median(us_per_method(t - b) for t, b in zip(tot, ref)):+10.2f}"
                  f" {median(us_per_method(t - c) for t, c in zip(tot, cand_tot)):+9.2f}")
        print(f"noise (base_copy - base): {median(us_per_method(b['TOTAL'] - a['TOTAL']) for a, b in zip(samples[0], samples[1])):+.2f} us/method")

        phases = sorted({p for s in samples for x in s for p in x if p != "TOTAL"})
        names = [v[0] for v in variants]
        print(f"\n=== analyzeProto phase laps, ms per decompile (median); cand-base us/method")
        print(f"{'phase':12} " + " ".join(f"{n:>11}" for n in names) + f" {'cand-base':>10} {'noise':>7}")
        for p in phases:
            cols = [median(x.get(p, 0) for x in s) * 1000 / COPIES for s in samples]
            chg = median(us_per_method(c.get(p, 0) - (a.get(p, 0) + b.get(p, 0)) / 2)
                         for a, b, c in zip(samples[0], samples[1], samples[2]))
            noise = median(us_per_method(b.get(p, 0) - a.get(p, 0)) for a, b in zip(samples[0], samples[1]))
            print(f"{p:12} " + " ".join(f"{c:11.2f}" for c in cols) + f" {chg:+10.2f} {noise:+7.2f}")

        for r, flag in wrapped_items:
            wrapped(r, flag)
        wsamples = interleave(wrapped_items, REPS_WRAPPED, wrapped)
        fnames = {n for s in wsamples for x in s for n in x}
        table = []
        for fn in fnames:
            per = [[x.get(fn, (0, 0))[0] for x in s] for s in wsamples]
            change = median(us_per_method(z - (x + y) / 2) for x, y, z in zip(*per))
            noise = median(us_per_method(y - x) for x, y, z in zip(*per))
            calls = [median(x.get(fn, (0, 0))[1] for x in s) / COPIES for s in wsamples]
            table.append((change, fn, median(per[0]) * 1000 / COPIES, median(per[2]) * 1000 / COPIES, noise, calls))
        table.sort(reverse=True)
        tot = [[sum(t for t, _ in x.values()) for x in s] for s in wsamples]
        print(f"\n=== exclusive time per function, instrumented (median of {REPS_WRAPPED}): base"
              f" {median(tot[0]) * 1000 / COPIES:.2f} ms, cand {median(tot[2]) * 1000 / COPIES:.2f} ms,"
              f" change {median(us_per_method(z - (x + y) / 2) for x, y, z in zip(*tot)):+.2f} us/method")
        head = f"{'function':34} {'base ms':>9} {'cand ms':>9} {'us/method':>10} {'noise':>7}  calls/decompile b -> c"

        def show(rows):
            for change, fn, b, c, noise, calls in rows:
                print(f"{fn:34} {b:9.3f} {c:9.3f} {change:+10.2f} {noise:+7.2f}  {calls[0]:9.1f} -> {calls[2]:9.1f}")

        print("top 25 increases:\n" + head)
        show(table[:25])
        print("most negative 10:")
        show(table[-10:])
        print("watch list:")
        show([row for row in table if row[1] in WATCH])
        only_c = sum(row[0] for row in table if row[5][0] == 0)
        only_b = sum(row[0] for row in table if row[5][2] == 0)
        print(f"sum of changes: functions only called in cand {only_c:+.2f} us/method,"
              f" only called in base {only_b:+.2f} us/method", flush=True)


if __name__ == "__main__":
    main()
