import difflib
import harness_r3 as H
import fuzz_r3b as F

cases = H.load_cases("tests/all.luau")
cases += [(f"seed{k}", F.gen(k)) for k in (3, 5, 10, 12, 18, 34, 48, 66, 67)]
for forced in (False, True):
    extra = ", forceDispatch=true" if forced else ""
    ref = H.Decompiler("builds/LuauDecompiler_v17_wip.luau", extra)
    new = H.Decompiler("candidate.luau", extra)
    for name, src in cases:
        if not name.startswith(("R077_P01", "R092_BQ_NORMAL_AUTOMATIC", "R092_NFB_r3b_8019", "R092_NFB_r3b_8022",
                                "R093_NBS_r3b_8019", "R093_NBS_r3b_8022", "seed", "RD11_short_circuit_")):
            continue
        bc = H.compile_src(src, 2, 2)
        a = ref.decompile(bc)[1]
        b = new.decompile(bc)[1]
        status, detail, _ = H.check(new, src, 2, 2, bc=bc)
        print("CASE", name, forced, status, detail[:80], a.count("state machine"), b.count("state machine"), a != b)
        if a != b:
            delta = [line[:150] for line in difflib.unified_diff(a.splitlines(), b.splitlines(), n=0) if line.startswith(("+","-"))]
            print("LINES", len(delta), *delta[2:12], sep="\n")
