"""speedtest_r1.py BUILD [BUILD ...] [--rounds N] [--tests FILE] -- decompile speed of several builds, measured
interleaved in one process (every round runs every build once, order rotating) so machine load affects all builds
alike. Two inputs: an optional local chunk result.txt (x5 per round) and a fixed corpus (every case of
TESTS at O2g2 and O0g0, fuzz_r1 seeds 0-39 at O2g0, the scale_r2 program k=32 at O2g0 and O1g2). Times are in-VM
os.clock (CPU time of the decompiler only). Reports min and median per build and the ratio to the FIRST build.
Also prints the 1-minute load average: with heavy load, trust ratios more than absolute numbers."""
import sys, os, statistics, pluau, harness_r3 as H, fuzz_r1 as F, scale_r2 as S

args = sys.argv[1:]
rounds = 7
tests = "all.luau"
if "--rounds" in args:
    i = args.index("--rounds"); rounds = int(args[i + 1]); del args[i:i + 2]
if "--tests" in args:
    i = args.index("--tests"); tests = args[i + 1]; del args[i:i + 2]
builds = args
here = os.path.dirname(os.path.abspath(__file__))
try:
    with open(os.path.join(here, "..", "results", "bytecode", "result.txt"), "rb") as sample:
        real = sample.read()
except FileNotFoundError:
    real = None
    print("# skipping optional result.txt (not found)")
corpus = [H.compile_src(S.program(32), O, g) for O, g in ((2, 0), (1, 2))]
for name, src in H.load_cases(tests):
    for O, g in ((2, 2), (0, 0)):
        bc = H.compile_src(src, O, g)
        if bc[:1] != b"\x00":
            corpus.append(bc)
corpus += [H.compile_src(F.gen(seed), 2, 0) for seed in range(40)]
keep = []


def mk(build):
    L = pluau.Lua()
    L.globals().set("DEC", L.load_chunk(open(build).read(), name="=dec")()[0])
    f = L.load_chunk("""local list, real = ...
local t0 = os.clock()
for i = 1, #list do DEC.decompile(list[i], {header = false}) end
local t1 = os.clock()
if real then
    for _ = 1, 5 do DEC.decompile(real, {header = false}) end
end
return t1 - t0, (os.clock() - t1) / 5""")
    lst = L.create_table()
    for i, x in enumerate(corpus):
        lst.set(i + 1, L.create_string(x))
    rs = L.create_string(real) if real is not None else False
    keep.append((L, f, lst, rs))
    return lambda: f(lst, rs)


runs = [mk(b) for b in builds]
for r in runs:  # warm-up
    r()
res = [([], []) for _ in builds]
for k in range(rounds):
    order = list(range(len(builds)))
    order = order[k % len(order):] + order[:k % len(order)]
    for j in order:
        c, t = runs[j]()
        res[j][0].append(c)
        res[j][1].append(t)
load = os.getloadavg()[0]
sample_info = f" + result.txt ({len(real)} bytes)" if real is not None else ""
print(f"# speedtest_r1 rounds={rounds} corpus={len(corpus)} chunks{sample_info} "
      f"load1={load:.1f} cpus={os.cpu_count()}")
base = None
for b, (c, t) in zip(builds, res):
    cm, cmed, tm, tmed = min(c) * 1000, statistics.median(c) * 1000, min(t) * 1000, statistics.median(t) * 1000
    if base is None:
        base = (cm, tm)
    sample_time = f"   result.txt min {tm:6.1f} med {tmed:6.1f} ms (x{tm / base[1]:.3f})" if real is not None else ""
    print(f"SPEED {os.path.basename(b):48s} corpus min {cm:8.1f} med {cmed:8.1f} ms (x{cm / base[0]:.3f}){sample_time}")
print("# COMPLETE")
