import sys, re
from pathlib import Path
sys.path.insert(0, str(Path("tests").resolve()))
import harness_r3 as H

src = Path("tests/tmp_verify/aw10.luau").read_text()
d = H.Decompiler("builds/LuauDecompiler_v17_wip.luau")
def strip_hdr(s):
    return re.sub(r"^-- Decompiled in [\d.]+ ms\n", "", s, count=1)

for O, g in H.CONFIGS:
    bc = H.compile_src(src, O, g)
    ok, r = d.decompile(bc)[:2]
    r = strip_hdr(r)
    has_copy = "local print2 = print" in r
    print(f"=== AW10 953e026 O{O}g{g} ok={ok} print2={has_copy} ===")
    print(r)
