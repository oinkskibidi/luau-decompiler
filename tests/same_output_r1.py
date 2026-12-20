"""same_output_r1.py BUILD_A BUILD_B TESTFILE... [--forced] : compare decompiled text of A vs B on every case x 9 configs."""
import sys, harness_r3 as H
args = sys.argv[1:]; extra = ""
if "--forced" in args: args.remove("--forced"); extra = ", forceDispatch=true"
a, b = H.Decompiler(args[0], extra), H.Decompiler(args[1], extra)
n = diff = 0
for path in args[2:]:
    for name, src in H.load_cases(path):
        allowed, opts = H.case_directives(src)
        if ("forced" if extra else "normal") not in allowed:
            continue
        for O, g in H.CONFIGS:
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00": continue
            n += 1
            if a.decompile(bc, *opts) != b.decompile(bc, *opts):
                diff += 1; print("DIFF", name, f"O{O}g{g}", flush=True)
print(f"{n} compared, {diff} differ ({'forced' if extra else 'normal'})")
print("# COMPLETE", flush=True)
