"""bench_r2.py (r2: r1 had an order bias -- the first-measured build ran slower. r2 warms both builds up
twice, alternates AB/BA order every round and reports min and median per build)
bench_r1.py BUILD_A BUILD_B [rounds] -- A/B benchmark on a fixed 220-chunk corpus (scale k=32 O2g0/O1g2, every
test case O2g2+O0g0, fuzz seeds 0-39 O2g0); builds run alternately, min per build. Nothing else may run."""
import sys, pluau, harness_r3 as H, fuzz_r1 as F, scale_r2 as S
a, b = sys.argv[1], sys.argv[2]; rounds = int(sys.argv[3]) if len(sys.argv) > 3 else 5
tests = sys.argv[4] if len(sys.argv) > 4 else "tests/all_r13.luau"
corpus = [H.compile_src(S.program(32), O, g) for O, g in ((2, 0), (1, 2))]
for name, s in H.load_cases(tests):
    for O, g in ((2, 2), (0, 0)):
        bc = H.compile_src(s, O, g)
        if bc[:1] != b"\x00": corpus.append(bc)
corpus += [H.compile_src(F.gen(seed), 2, 0) for seed in range(40)]
keep = []
def mk(build):
    L = pluau.Lua(); L.globals().set("DEC", L.load_chunk(open(build).read())()[0])
    f = L.load_chunk("local list = ... local t0 = os.clock() for i = 1, #list do DEC.decompile(list[i], {header = false}) end return os.clock() - t0")
    lst = L.create_table()
    for i, x in enumerate(corpus): lst.set(i + 1, L.create_string(x))
    keep.append((L, f, lst))
    return lambda: f(lst)[0]
import statistics
ra, rb = mk(a), mk(b)
for _ in range(2): ra(); rb()
A, B = [], []
for k in range(rounds):
    if k % 2 == 0: A.append(ra()); B.append(rb())
    else: B.append(rb()); A.append(ra())
ma, mb = min(A), min(B); da, db = statistics.median(A), statistics.median(B)
print(f"corpus={len(corpus)} rounds={rounds}  A {a}: min {ma*1000:.1f} med {da*1000:.1f} ms   "
      f"B {b}: min {mb*1000:.1f} med {db*1000:.1f} ms   B/A min {mb/ma:.3f} med {db/da:.3f}")
