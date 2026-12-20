"""prof_r3.py (r3: wrapper uses pcall so error()-based control flow cannot corrupt the stack; r2: hotspot table = EXCLUSIVE self time; a call stack subtracts child time)
prof_r1.py BUILD [--reps N] -- NEW profiler / benchmark (2026 session).

Corpus (deterministic): scale_r1 program k=32 at O2g0 and O1g2, every case of tests/all_r13.luau at O2g2 and O0g0,
fuzz seeds 0..39 at O2g0. Reports
  * total wall time of Decompiler.decompile over the corpus (min of N reps, nothing else should run),
  * phase split from Decompiler._profile (prep / regions / defuse / lift / structure); "print" = total - phases,
  * a function-level hotspot table from a Luau-side sampling hook: every top-level local function of the build is
    wrapped with an os.clock() accumulator (inclusive time, call counts). Wrapping changes timings slightly, so it is
    only used for ranking, never for before/after numbers.
"""
import sys, time, re, pluau
import harness_r3 as H, fuzz_r1 as F, scale_r2 as S

args = sys.argv[1:]
reps = 5
if "--reps" in args:
    i = args.index("--reps"); reps = int(args[i + 1]); del args[i:i + 2]
build = args[0]
src = open(build).read()

corpus = []
for O, g in ((2, 0), (1, 2)):
    corpus.append(H.compile_src(S.program(32), O, g))
for name, s in H.load_cases("tests/all_r13.luau"):
    for O, g in ((2, 2), (0, 0)):
        bc = H.compile_src(s, O, g)
        if bc[:1] != b"\x00":
            corpus.append(bc)
for seed in range(40):
    corpus.append(H.compile_src(F.gen(seed), 2, 0))
nbytes = sum(len(b) for b in corpus)


def run(source, profile):
    L = pluau.Lua()
    L.globals().set("DEC", L.load_chunk(source, name="=dec")()[0])
    f = L.load_chunk("""local list, prof = ...
local P = prof and DEC._profile(true) or nil
local t0 = os.clock()
for i = 1, #list do DEC.decompile(list[i], {header = false}) end
local total = os.clock() - t0
local out = {"total=" .. total}
if P then for k, v in P do table.insert(out, k .. "=" .. v) end end
DEC._profile(false)
return table.concat(out, " ")""")
    lst = L.create_table()
    for i, b in enumerate(corpus):
        lst.set(i + 1, L.create_string(b))
    r = f(lst, profile)[0]
    r = r.as_bytes().decode() if hasattr(r, "as_bytes") else str(r)
    return dict((k, float(v)) for k, v in (x.split("=") for x in r.split()))


best = None
for _ in range(reps):
    r = run(src, False)
    best = r["total"] if best is None else min(best, r["total"])
ph = run(src, True)
print(f"# prof_r1 build={build} corpus={len(corpus)} chunks {nbytes} bytes reps={reps}")
print(f"TOTAL(min of {reps}) {best * 1000:.1f} ms")
tot = ph.pop("total")
acc = 0
for k in ("prep", "regions", "defuse", "lift", "structure"):
    v = ph.get(k, 0); acc += v
    print(f"  phase {k:10s} {v * 1000:8.1f} ms {100 * v / tot:5.1f}%")
print(f"  phase {'print+rest':10s} {(tot - acc) * 1000:8.1f} ms {100 * (tot - acc) / tot:5.1f}%")

# function-level ranking: wrap 'local function NAME(' and 'function Obj:NAME(' definitions
names = re.findall(r"^local function (\w+)\(", src, flags=re.M)
methods = re.findall(r"^function (\w+)[:.](\w+)\(", src, flags=re.M)
inst = src
wrap = ["local __T, __C, __child, __sp = {}, {}, {}, 0",
        "local function __W(n, f) return function(...) __sp += 1 local my = __sp __child[my] = 0 local t = os.clock() "
        "local r = table.pack(pcall(f, ...)) local el = os.clock() - t local ch = __child[my] __sp = my - 1 "
        "if __sp > 0 then __child[__sp] += el end "
        "__T[n] = (__T[n] or 0) + el - ch __C[n] = (__C[n] or 0) + 1 "
        "if not r[1] then error(r[2], 0) end "
        "return table.unpack(r, 2, r.n) end end"]
inst = inst.replace("local Decompiler = {}\n", "local Decompiler = {}\n" + "\n".join(wrap) + "\nDecompiler.__T, Decompiler.__C = __T, __C\n", 1)
for n in set(names):
    # rebinding right after the definition keeps recursion going through the wrapper
    inst = re.sub(r"(^local function %s\(.*?^end\n)" % n, lambda m: m.group(1) + f"{n} = __W('{n}', {n})\n", inst, count=1, flags=re.M | re.S)
for o, m in set(methods):
    inst = re.sub(r"(^function %s[:.]%s\(.*?^end\n)" % (o, m),
                  lambda mm: mm.group(1) + f"{o}.{m} = __W('{o}.{m}', {o}.{m})\n", inst, count=1, flags=re.M | re.S)
L = pluau.Lua()
try:
    L.globals().set("DEC", L.load_chunk(inst, name="=inst")()[0])
except Exception as e:
    print("instrumentation failed:", str(e)[:200]); sys.exit(0)
f = L.load_chunk("""local list = ...
for i = 1, #list do DEC.decompile(list[i], {header = false}) end
local rows = {}
for k, v in DEC.__T do table.insert(rows, {k, v, DEC.__C[k]}) end
table.sort(rows, function(a, b) return a[2] > b[2] end)
local out = {}
for i = 1, math.min(25, #rows) do table.insert(out, string.format("%-34s %9.1f ms %8d calls", rows[i][1], rows[i][2] * 1000, rows[i][3])) end
return table.concat(out, "\\n")""")
lst = L.create_table()
for i, b in enumerate(corpus):
    lst.set(i + 1, L.create_string(b))
r = f(lst)[0]
print("HOTSPOTS (EXCLUSIVE self time, instrumented; ranking only)")
print(r.as_bytes().decode() if hasattr(r, "as_bytes") else r)
print("# COMPLETE")
