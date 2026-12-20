"""speed_r1.py BUILD [--reps N] [--families a,b] -- NEW scaling benchmark (2026 session).

Families of generated programs, each at increasing size k. For every (family, k, O/g config) the bytecode is
decompiled REPS times in one warm VM; the min time (os.clock inside the VM) is reported with bytecode size,
instruction count, output size and ms per 1000 instructions. Growth factor vs the previous k shows scaling
(2.0 for doubled k = linear). Every output is also re-compiled once to confirm it is valid Luau.
"""
import sys, time, pluau, harness_r3 as H, fuzz_r1 as F

args = sys.argv[1:]
reps = int(args[args.index("--reps") + 1]) if "--reps" in args else 3
fams = args[args.index("--families") + 1].split(",") if "--families" in args else None
build = args[0]


def straight(k):           # long straight-line code, locals scoped in do-blocks of 40 (stays under 200 registers)
    out = ["local acc = 0"]
    for i in range(k):
        if i % 40 == 0:
            out.append("do")
        out.append(f"local v{i} = (acc + {i}) * 3 % 7")
        out.append(f"acc = acc + v{i} - math.floor(v{i} / 2)")
        if i % 8 == 7:
            out.append(f"print(acc, v{i})")
        if i % 40 == 39 or i == k - 1:
            out.append("end")
    out.append("return acc")
    return "\n".join(out) + "\n"


def manylocals(k):         # k locals all live at the same time (one scope), k < 200
    out = ["local acc = 0"]
    for i in range(k):
        out.append(f"local v{i} = (acc + {i}) * 3 % 7")
        out.append(f"acc = acc + v{i}")
    out.append("return acc, " + ", ".join(f"v{i}" for i in range(0, k, max(1, k // 8))))
    return "\n".join(out) + "\n"


def branches(k):           # long if/elseif chains with and/or conditions
    out = ["local x, y = ...", "x = x or 3 y = y or 5", "local r = 0"]
    for i in range(k):
        out.append(f"if x > {i} and y ~= {i % 5} then r += {i} elseif x == {i} or y < {i % 3} then r -= 1 "
                   f"else r = r * 2 % 1000 end")
    out.append("return r")
    return "\n".join(out) + "\n"


def nesting(k):            # deep nesting of loops/ifs (k levels)
    body = "s += 1"
    for d in range(k):
        kind = d % 3
        if kind == 0:
            body = f"for i{d} = 1, 2 do\n{body}\nend"
        elif kind == 1:
            body = f"if s % {d + 2} ~= 99 then\n{body}\nend"
        else:
            body = f"local w{d} = 0\nwhile w{d} < 1 do\nw{d} += 1\n{body}\nend"
    return "local s = 0\n" + body + "\nreturn s\n"


def closures(k):           # many loop-captured closures and upvalue writes
    out = ["local F = {}"]
    for i in range(k):
        out.append(f"for i = 1, 2 do local c{i} = i * {i} F[#F + 1] = function() c{i} += 1 return c{i} end end")
    out.append("local s = 0 for _, f in F do s += f() end return s")
    return "\n".join(out) + "\n"


def tables(k):             # table constructors with holes, keyed items, later stores
    out = ["local x = ...", "x = x or 1", "local n = 0"]
    for i in range(k):
        out.append(f"local t{i} = {{x, nil, k = x + {i}, [5] = {i}, x * 2}}")
        out.append(f"t{i}.z = {i} t{i}[3] = x n += #t{i}")
    out.append("return n")
    return "\n".join(out) + "\n"


def functions(k):          # many functions (protos), each with a loop and returns
    out = []
    for i in range(k):
        out.append(f"local function f{i}(a, b)\n\tlocal s = 0\n\tfor j = 1, a do\n\t\tif j % 2 == 0 then s += j "
                   f"else s -= b end\n\tend\n\treturn s, a + {i}\nend")
    out.append("local total = 0")
    for i in range(k):
        out.append(f"total += f{i}({i % 5}, 2)")
    out.append("return total")
    return "\n".join(out) + "\n"


def random_mix(k):         # k concatenated random fuzz programs' bodies (realistic mixed code)
    parts = []
    for s in range(k):
        src = F.gen(10000 + s)
        parts.append(f"do\n{src}\nend")
    return "\n".join(parts)


FAMILIES = {
    "straight": (straight, [25, 50, 100, 200, 400, 800]),
    "manylocals": (manylocals, [12, 25, 50, 100, 190]),
    "branches": (branches, [10, 20, 40, 80, 160, 320]),
    "nesting": (nesting, [6, 12, 24, 48, 96]),
    "closures": (closures, [10, 20, 40, 80, 160]),
    "tables": (tables, [10, 20, 40, 80, 160]),
    "functions": (functions, [5, 10, 20, 40, 80, 160]),
    "random_mix": (random_mix, [1, 2, 4, 8, 16]),
}
CONFIGS = [(2, 0), (1, 2)]

L = pluau.Lua()
L.globals().set("DEC", L.load_chunk(open(build).read(), name="=dec")()[0])
timer = L.load_chunk("""local bc, reps = ...
local best, out = math.huge, nil
for _ = 1, reps do
    local t0 = os.clock()
    out = DEC.decompile(bc, {header = false})
    local dt = os.clock() - t0
    if dt < best then best = dt end
end
local n = 0
local c = DEC.parseChunk(bc, {})
for id = 0, #c.protos do n += c.protos[id].sizecode end
return best, #out, n, out""")

print(f"# speed_r1 build={build} reps={reps} (min of reps, warm VM, os.clock)")
print(f"{'family':11s} {'k':>5s} {'cfg':5s} {'bc KB':>7s} {'insns':>7s} {'out KB':>7s} {'ms':>9s} {'ms/1k ins':>9s} {'x prev':>7s}")
t_all = time.time()
fail = 0
for fam, (gen, ks) in FAMILIES.items():
    if fams and fam not in fams:
        continue
    for O, g in CONFIGS:
        prev = None
        for k in ks:
            src = gen(k)
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                print(f"{fam:11s} {k:5d} O{O}g{g} COMPILE ERROR {bc[1:80]}")
                continue
            dt, outlen, ninsn, out = timer(L.create_string(bc), reps)
            out = out.as_bytes() if hasattr(out, "as_bytes") else str(out).encode()
            ok = H.compile_src(out.decode(errors="replace"), O, g)[:1] != b"\x00"
            fail += not ok
            ms = dt * 1000
            grow = f"{ms / prev:6.2f}" if prev else "     -"
            prev = ms
            print(f"{fam:11s} {k:5d} O{O}g{g}  {len(bc)/1024:7.1f} {ninsn:7d} {outlen/1024:7.1f} {ms:9.1f} "
                  f"{1000 * ms / max(ninsn, 1):9.2f} {grow:>7s}{'' if ok else '  OUTPUT DOES NOT COMPILE'}", flush=True)
print(f"# outputs that failed to recompile: {fail}")
print(f"# wall time {time.time() - t_all:.0f}s")
print("# COMPLETE", flush=True)
