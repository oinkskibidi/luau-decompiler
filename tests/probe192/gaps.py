"""Measurement probe (not for merge): describe the first BQ4.1 gap of each listed row."""
import sys, collections, json
sys.path.insert(0, "tests")
import harness_r3 as H
from coverage_r1 import corpora

want = {}
for line in open("tests/probe192/rows.tsv"):
    c, n, cfg = line.rstrip("\n").split("\t")
    want.setdefault((c, n), []).append(cfg)
L = H.pluau.Lua()
L.globals().set("DEC", L.load_chunk(open("builds/LuauDecompiler_v17_wip.luau").read(), name="=dec")()[0])
f = L.load_chunk("""local bc = ... DEC.probeGap = nil
local ok, r = pcall(DEC.decompile, bc, {header=false})
return tostring(DEC.probeGap)""")
shapes = collections.Counter()
samples = collections.defaultdict(list)
out = open("probe192.tsv", "w")
for corpus, name, src, modes, opts in corpora(100):
    for cfg in want.get((corpus, name), ()):
        bc = H.compile_src(src, 2, int(cfg[-1]))
        r = f(L.create_string(bc))[0]
        r = r.as_bytes().decode() if hasattr(r, "as_bytes") else str(r)
        out.write(f"{corpus}\t{name}\t{cfg}\t{r}\n")
        key = " ".join(x for x in r.split() if not x.startswith(("gsites_here", "line_owners", "g_children")))
        shapes[key] += 1
        if len(samples[key]) < 3:
            samples[key].append((corpus, name, cfg))
out.close()
for k, v in shapes.most_common():
    print(v, k, samples[k])
