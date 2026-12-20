"""fbcount_r2.py BUILD S0 N [--gen fuzz_r1|fuzz_r2] [--tests FILE] -- how many decompilations (normal mode, 9 configs)
fall back to the _pc state machine: every case of FILE (default all.luau, relative to cwd) + generator seeds
S0..S0+N-1. r2 of fbcount.py: path relative to cwd, selectable generator, per-source totals."""
import sys, harness_r3 as H
args = sys.argv[1:]
gen = "fuzz_r1"
tests = "all.luau"
if "--gen" in args:
    i = args.index("--gen"); gen = args[i + 1]; del args[i:i + 2]
if "--tests" in args:
    i = args.index("--tests"); tests = args[i + 1]; del args[i:i + 2]
G = __import__(gen)
d = H.Decompiler(args[0])
s0, n = int(args[1]), int(args[2])
groups = {"tests": [(nm, src) for nm, src in H.load_cases(tests)], gen: [(f"seed{s}", G.gen(s)) for s in range(s0, s0 + n)]}
hits = []
for grp, progs in groups.items():
    tot = cnt = 0
    for nm, src in progs:
        allowed, opts = H.case_directives(src)
        if "normal" not in allowed:
            continue
        for O, g in H.CONFIGS:
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                continue
            tot += 1
            if "state machine" in d.decompile(bc, *opts)[1]:
                cnt += 1
                hits.append(f"{grp}:{nm}/O{O}g{g}")
    print(f"{grp}: {cnt} of {tot} decompilations use the state machine ({100.0 * cnt / max(tot, 1):.2f}%)")
# The gate needs every suite key to distinguish known from new fallbacks.
for i, h in enumerate(hits):
    if i < 80 or h.startswith("tests:"):
        print(" ", h)
print(f"{len(hits)} decompilations use the state machine (total)")
print("# COMPLETE", flush=True)
