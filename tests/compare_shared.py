from collections import Counter
import random
import harness_r3 as H
import fuzz_r3b as F

old = H.Decompiler("base.luau")
new = H.Decompiler("builds/LuauDecompiler_v17_wip.luau")
cases = H.load_cases("tests/all.luau")
for name, src in cases + [(f"seed{i}", F.gen(i)) for i in (2, 6, 45, 61, 64)]:
    if not name.startswith(("R097_CM_V3_", "R104_FGIJ_BAV3_", "R104_FGIJ_BA_r4h_seed38", "RD11_large_shared", "seed")):
        continue
    bc = H.compile_src(src, 2, 2)
    a, b = old.decompile(bc), new.decompile(bc)
    status, detail, _ = H.check(new, src, 2, 2, bc=bc)
    print(name, status, detail[:80], a[1].count("state machine"), b[1].count("state machine"))
stats = Counter()
for k in range(3):
    rng = random.Random(7)
    for name, src in cases[k::3]:
        if "normal" not in H.case_directives(src)[0]:
            continue
        bc = H.compile_src(src, 1, 1)
        if bc[:1] == b"\x00":
            continue
        for _ in range(30):
            rng.randrange(1, len(bc))
            blob = bytearray(bc)
            for _ in range(rng.randint(1, 4)):
                blob[rng.randrange(1, len(blob))] = rng.randrange(256)
            if not name.startswith(("R092_ESCB", "R104_FGIJ_BA_r4h_seed38")):
                continue
            a, b = old.decompile(bytes(blob)), new.decompile(bytes(blob))
            if a != b:
                stats[a[0], b[0], a[1] == b[1], a[1].count("state machine"), b[1].count("state machine")] += 1
print(stats)
