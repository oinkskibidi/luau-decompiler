"""seeds_r1.py BUILD seed... [--modes m,m] -- rerun specific fuzz seeds (all 9 configs)."""
import sys, fuzz_r1 as F, harness_r3 as H
a = sys.argv[1:]; modes = ["normal"]
if "--modes" in a: i = a.index("--modes"); modes = a[i + 1].split(","); del a[i:i + 2]
build = a[0]
ds = {m: H.Decompiler(build, ", forceDispatch=true" if m == "forced" else "") for m in modes}
bad = set()
for s in map(int, a[1:]):
    src = F.gen(s)
    for O, g in H.CONFIGS:
        for m, d in ds.items():
            st, det, _ = H.check(d, src, O, g)
            if st != "pass": bad.add(s); print(f"FAIL seed={s} [{m}] O{O}g{g} {st} {det[:150]}", flush=True)
print("still failing:", sorted(bad)); print("# COMPLETE")
