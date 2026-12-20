"""fbwhy.py BUILD S0 N -- reasons the structurer gives up (normal mode), grouped."""
import sys, collections, pluau, harness_r3 as H, fuzz_r1 as F
s = open(sys.argv[1]).read()
s = s.replace("function Structurer:unstructured(out, msg, pc)\n",
  "function Structurer:unstructured(out, msg, pc)\n\tWHY(string.gsub(tostring(msg), '%d+', 'N'))\n", 1)
s = s.replace("\t\t\t\tif regs[w] then\n\t\t\t\t\tself.errors += 1\n", "\t\t\t\tif regs[w] then\n\t\t\t\t\tWHY('repeat-until with continue and a body local in the condition')\n\t\t\t\t\tself.errors += 1\n", 1)
L = pluau.Lua(); reasons = collections.Counter(); cur = [None]; ex = {}
def why(lua, x):
    m = x[0]; m = m.as_bytes().decode() if hasattr(m, "as_bytes") else str(m)
    reasons[m] += 1; ex.setdefault(m, cur[0])
L.globals().set("WHY", L.create_function(why))
L.globals().set("DEC", L.load_chunk(s)()[0])
f = L.load_chunk("pcall(DEC.decompile, ..., {header=false})")
s0, n = int(sys.argv[2]), int(sys.argv[3])
progs = list(H.load_cases("tests/all.luau")) + [(f"seed{k}", F.gen(k)) for k in range(s0, s0 + n)]
for nm, src in progs:
    for O, g in H.CONFIGS:
        bc = H.compile_src(src, O, g)
        if bc[:1] == b"\x00": continue
        cur[0] = f"{nm}/O{O}g{g}"; f(L.create_string(bc))
for m, c in reasons.most_common(): print(f"{c:5d}  {m}   e.g. {ex[m]}")
