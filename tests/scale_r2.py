"""Recovered scaling benchmark. python scale.py BUILD [kmax]."""
import sys, time
import pluau
from harness_r3 import compile_src
BLOCK = """
    local a{n} = t[{n}] or {n}
    local b{n} = a{n} * 2 + (t.x or 0)
    if b{n} > 10 and a{n} ~= 3 then
        t[#t + 1] = function() return a{n} + b{n} end
    elseif b{n} < 0 then
        b{n} = -b{n}
    end
    for i = 1, 2 do
        local c = {{b{n}, i, x = a{n}}}
        s = s + #c + (c.x or 0)
    end
    local s{n} = `{{a{n}}}-{{b{n}}}`
    print(s{n}, a{n} and b{n} or nil)
"""
def program(k):
    return "local t, s = {}, 0\nlocal function big()\n" + "".join(BLOCK.format(n=n) for n in range(k)) + "\nend\nbig()\n"
if __name__ == "__main__":
    build = sys.argv[1]
    kmax = int(sys.argv[2]) if len(sys.argv) > 2 else 64
    L = pluau.Lua()
    L.globals().set("DEC", L.load_chunk(open(build).read(), name="dec")()[0])
    f = L.load_chunk("local bc = ... return DEC.decompile(bc, {header=false})")
    prev = {}
    k = 1
    while k <= kmax:
        for O, g in ((2, 0), (1, 2)):
            bc = compile_src(program(k), O, g)
            if bc[0] == 0:
                print(f"k={k}: source too large for the compiler"); sys.exit(0)
            dt = 1e9
            for _ in range(3):
                t0 = time.perf_counter(); f(L.create_string(bc)); dt = min(dt, time.perf_counter() - t0)
            key = (O, g)
            print(f"k={k:4d} O{O}g{g} {dt*1000:8.1f} ms" + (f"  x{dt / prev[key]:.2f}" if key in prev else ""))
            prev[key] = dt
        k *= 2
