"""fbcount.py BUILD S0 N -- how many test cases / fuzz programs fall back to the _pc state machine (normal mode)."""
import sys, harness_r3 as H, fuzz_r1 as F
d = H.Decompiler(sys.argv[1]); s0, n = int(sys.argv[2]), int(sys.argv[3])
hits = []
progs = [(nm, src) for nm, src in H.load_cases("tests/all.luau")] + [(f"seed{s}", F.gen(s)) for s in range(s0, s0 + n)]
tot = 0
for nm, src in progs:
    for O, g in H.CONFIGS:
        bc = H.compile_src(src, O, g)
        if bc[:1] == b"\x00": continue
        tot += 1
        if "state machine" in d.decompile(bc)[1]: hits.append(f"{nm}/O{O}g{g}")
print(f"{len(hits)} of {tot} decompilations use the state machine")
for h in hits[:80]: print(" ", h)
