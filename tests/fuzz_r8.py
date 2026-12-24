"""Differential tests aimed at decompiler code the suites and earlier generators never execute.

python tests/fuzz_r8.py BUILD START COUNT [normal forced roblox] [--configs O,g;O,g]
python tests/fuzz_r8.py --dump SEED

Families (seed % 5), from the first coverage map (docs/COVERAGE_R1.md):
  repeat_until     repeat ... until with compound conditions, continue, locals captured in the body and read by the
                   condition (conditional back jumps, until-chains and continue/capture checks)
  reverse_const    constant-left arithmetic `k - x` and `k / x` (SUBRK, DIVRK) in constant chains, captured constants
                   and exponents
  multret_kept     multiple results and varargs kept in a register across later calls and read back in multret
                   positions
  long_linear      one local with 70-90 conditional definitions and 200-250 reads, enough def-use pairs to switch the
                   analysis to its lazy mode
  method_order     method calls on copied receivers and constructors inside value expressions, with observable
                   evaluation order

Every observable is printed through show() (tables, functions and threads print as their type names) or report()
(error positions stripped). Every loop has an iteration cap.
"""
import random

from fuzz_r3a2 import run

PRELUDE = [
    "local function show(...)",
    "    local parts = {}",
    '    for i = 1, select("#", ...) do',
    "        local v = select(i, ...)",
    "        local ty = type(v)",
    '        parts[i] = if ty == "table" or ty == "function" or ty == "thread" or ty == "userdata" then ty else tostring(v)',
    "    end",
    '    print(table.concat(parts, " "))',
    "end",
    "local function report(ok, ...)",
    "    if ok then",
    "        show(ok, ...)",
    "    else",
    '        show(ok, (string.gsub(tostring((...)), "^[^\\n]-:%d+: ", "")))',
    "    end",
    "end",
    "local LOG = {}",
    "local function log(tag, v)",
    "    LOG[#LOG + 1] = tag",
    "    return v",
    "end",
]


def block(lines, n):
    return [" " * n + line for line in lines]


def repeat_until(r):
    lines = list(PRELUDE)
    cap = r.randint(4, 9)
    shape = r.choice(["outer_capture", "while_continue", "repeat_continue", "nested"])
    if shape == "outer_capture":
        # The condition reads an outer local that the body first writes after a continue and a closure captures.
        lines += ["local fs = {}", "local function run(seed)", "    local i, v, w = 0, seed, 0", "    repeat",
                  "        i += 1",
                  f"        if (i + seed) % {r.randint(2, 3)} == 0 then", '            log("skip", i)',
                  "            continue", "        end",
                  f"        v = i * {r.randint(2, 4)} + seed", r.choice(["        w += v", "        w = v % 7"]),
                  r.choice(["        fs[#fs + 1] = function() return v end",
                            "        fs[#fs + 1] = function() return v, w end",
                            "        local function f() v += 1 return v end\n        fs[#fs + 1] = f"]),
                  f"    until {r.choice(['v > ' + str(r.randint(8, 20)), 'w > ' + str(r.randint(5, 30)), 'v + w > 20'])} or i > {cap * 3}",
                  "    return i, v, w", "end"]
    elif shape == "while_continue":
        # A conditional continue is the loop's last live back edge: the code after it leaves the loop.
        exit_stmt = r.choice(["break", "return i, acc"])
        lines += ["local fs = {}", "local function run(seed)", "    local i, acc = 0, seed",
                  f"    while {r.choice(['true', 'i < 50', 'acc ~= nil'])} do", "        i += 1",
                  f"        local v = (i * {r.randint(2, 5)} + seed) % {r.randint(7, 13)}",
                  "        acc += v",
                  r.choice(["        fs[#fs + 1] = function() return v, i end", "        log(\"v\", v)"]),
                  f"        if {r.choice(['v < ' + str(r.randint(3, 9)), 'acc < ' + str(r.randint(10, 40)), 'v % 2 == 1'])} and i < {cap * 3} then",
                  "            continue", "        end", f"        {exit_stmt}", "    end", "    return i, acc", "end"]
    elif shape == "repeat_continue":
        lines += ["local fs = {}", "local function run(seed)", "    local i, acc = 0, seed", "    repeat",
                  "        i += 1", f"        local v = (i + seed) % {r.randint(5, 9)}", "        acc += v",
                  "        fs[#fs + 1] = function() return v end",
                  f"        if v ~= {r.randint(0, 4)} and i < {cap * 3} then", "            continue", "        end",
                  "        break", f"    until {r.choice(['false', 'acc > 1000', 'i > 99'])}", "    return i, acc",
                  "end"]
    else:
        lines += ["local fs = {}", "local function run(seed)", "    local n, m = 0, seed % 3", "    repeat",
                  "        n += 1", "        local a = n", "        repeat", "            m += 1",
                  "            local b = m", "            if b % 2 == 0 then", "                continue",
                  "            end", "            fs[#fs + 1] = function() return a + b end",
                  f"        until b >= a or m > {r.randint(6, 12)}",
                  f"    until (n >= {r.randint(2, 4)} and a + m > 3) or n > 20", "    return n, m", "end"]
    lines += [f"report(pcall(run, {s}))" for s in r.sample(range(-3, 12), 3)]
    lines += ["for k = 1, #fs do", "    show(k, fs[k]())", "end", 'print(table.concat(LOG, ","))']
    return lines


def reverse_const(r):
    lines = list(PRELUDE)
    k1, k2 = r.randint(1, 255), r.randint(1, 255)
    # Exponents of exactly 2, 0.5 or 3 written as `k - x` or `k / x` (SUBRK / DIVRK) select the constant-exponent
    # paths; x is sometimes reassigned so it is no compile-time constant of the source.
    target = r.choice([2, 0.5, 3])
    x = r.randint(1, 9)
    exp = r.choice([f"{x + int(target)} - x" if target != 0.5 else f"{x} / (x * 2)",
                    f"{x * int(target)} / x" if target != 0.5 else f"{x} / (x + x)"])
    xdecl = r.choice([f"local x = {x}", f"local x = {x}\n    x = x", f"local x = {x}\n    if false then x = 0 end",
                      f"local x = {x}\n    local function setx(v) x = v end"])
    base = r.choice([f"{k1} - x", f"{k2} / x", "b0", f"({k1} - x) * 2", "x"])
    body = xdecl.split("\n    ") + [f"local b0 = {r.randint(2, 9)}", f"local e = {exp}", f"local b = {base}",
                                    "local y = b ^ e", f"local z = ({k1} - x) ^ e", f"local w = b ^ ({exp})",
                                    f"local u = {k2} / x - {k1} - x", "show(e, y, z, w, u, b)"]
    if r.random() < 0.5:
        body += ["local function get() return b ^ e, e end", "show(get())"]
    if r.random() < 0.5:
        body += [f"for i = 1, {r.randint(2, 3)} do", f"    show(({k1} - i) ^ e, {k2} / i)", "end"]
    lines += ["local function run()", *block(body, 4), "end", "run()", "report(pcall(run))"]
    return lines


def multret_kept(r):
    lines = list(PRELUDE)
    lines += ["local function many(n)", "    if n <= 0 then", "        return", "    end",
              "    return n, nil, n * 2, nil", "end",
              'local function bump(...) log("bump", 0) return select("#", ...) end',
              "local function pass(...) return ... end"]
    shapes = [
        ["local a = many(n)", "bump()", "show(a, pass(many(n)))"],
        ["local t = {many(n)}", "bump(many(n))", "show(#t, select(\"#\", many(n)))"],
        ["local a, b, c, d = many(n)", "bump(...)", "show(a, b, c, d, ...)"],
        ["local packed = table.pack(...)", "bump(many(n))", "show(packed.n, pass(...))"],
        ["local x = ...", "bump()", "show(x, select(\"#\", ...), pass(...))"],
        ["local a, b = ...", "local c = many(n)", "bump(a, b)", "show(a, b, c, ...)"],
        ["local f = many", "local r = {f(n)}", "bump(r)", "show(#r, pass(table.unpack(r, 1, 4)))"],
        ["local a = (many(n))", "local b = pass(many(n))", "bump()", "show(a, b, many(n))"],
        ["local v = ...", "if v then", "    bump(...)", "end", "show(v, ...)"],
        ["local s = select(2, ...)", "bump(...)", "show(s, select(-1, ...))"],
    ]
    depth = r.randint(41, 60)
    shapes.append(["show(" + "pass(" * depth + "many(n), ..." + ")" * depth + ")"])
    shapes.append(["local d = {" + "pass(" * depth + "..." + ")" * depth + "}", "show(#d, d[1], d[2])"])
    body = []
    picks = r.sample(shapes, r.randint(2, 4))
    if not any(len(p) == 1 or p[0].startswith("local d =") for p in picks):
        picks.append(shapes[r.choice([-1, -2])])
    for shape in picks:
        body += ["do", *block(shape, 4), "end"]
    body.append("return many(n)")
    lines += ["local function run(n, ...)", *block(body, 4), "end"]
    for n in r.sample([0, 1, 2, 3], 2):
        args = r.choice(["", "nil", "1, nil", "nil, nil, 3", "'a', 'b'"])
        lines.append(f"report(pcall(run, {n}{', ' if args else ''}{args}))")
    lines += ["report(pcall(run, 2, nil))", 'print(table.concat(LOG, ","))']
    return lines


def long_linear(r):
    # Many definitions of one local reaching many reads push the def-use count past the eager budget
    # (8 per instruction + 4096), which switches the analysis to its lazy mode.
    lines = list(PRELUDE)
    defs, reads = r.randint(70, 90), r.randint(200, 250)
    body = ["local x, s, w = 0, 0, 0", "local t = {}", "for k = 1, 16 do", "    t[k] = (k * 7) % 11", "end"]
    if r.random() < 0.5:
        body.append("local function peek() return x, s, w end")
    for k in range(defs):
        body.append(r.choice([f"if t[{k % 16 + 1}] > {r.randint(2, 9)} then x = {k} end",
                              f"if s > {k} then x = {k} end",
                              f"if t[{k % 16 + 1}] == {r.randint(0, 10)} then x = x + {k} end"]))
    for k in range(reads):
        body.append(r.choice(["s = s + x", "w = (w + x) % 1000", f"t[{k % 16 + 1}] = x", "s = s - x % 3"]))
    if "local function peek() return x, s, w end" in body:
        body.append("show(peek())")
    body.append("return x, s, w, t[1], t[16]")
    lines += ["local function run()", *block(body, 4), "end", "show(run())"]
    return lines


def method_order(r):
    lines = list(PRELUDE)
    lines += ["local n = 0",
              "local function tick(tag)", "    n += 1", '    LOG[#LOG + 1] = tag .. n', "    return n", "end",
              "local Obj = {}", "Obj.__index = Obj",
              "function Obj.new(v)", "    return setmetatable({v = v}, Obj)", "end",
              'function Obj:m(a, b) LOG[#LOG + 1] = "m" .. self.v return self.v + (a or 0) + (b or 0) end',
              'function Obj:get() LOG[#LOG + 1] = "get" .. self.v return self end',
              "local obj, other = Obj.new(1), Obj.new(2)"]
    exprs = [
        'local o = obj\n    obj = other\n    local v = o:m(tick("a"), tick("b"))',
        'local o = obj\n    local v = if tick("c") > 1 then o:m(tick("d")) else {tick("e"), k = tick("f")}',
        'local o = obj\n    local v = o:get():m(tick("g"))\n    obj = other',
        'local v = {obj:m(tick("h")), obj:get().v, [tick("i")] = obj:m()}',
        'local o = obj\n    local v = o:m(o:m(tick("j")), (function() obj = other return tick("k") end)())',
        'local v = obj:m(tick("l")) + ({tick("m")})[1] * obj:get():m()',
        'local o = obj\n    local v = tick("n") > 0 and o:m(tick("o")) or {o:m()}',
        'local t = {x = obj}\n    local v = t.x:m(tick("p"), (function() t.x = other return 1 end)())',
        'local o = obj\n    local v = (tick("q") > 1 and o:m(tick("r"))) or o:m(tick("s"))',
        'local o = obj\n    local v = if o.v > 1 then o:m(tick("t"), ({tick("u")})[1]) else o:get():m()',
        'local o = obj\n    local v = (o.v > 2 or tick("w") > 0) and {o:m(), k = tick("x")} or nil',
        'local o = obj\n    local v = not tick("y") or o:m(tick("z"), tick("aa"))',
    ]
    body = []
    for e in r.sample(exprs, r.randint(2, 4)):
        body += ["do", *block(e.split("\n    "), 4), "    show(type(v) == \"table\" and #v or v)", "end"]
    lines += ["local function run()", *block(body, 4), "end", "run()", "obj, other = Obj.new(3), Obj.new(4)", "run()",
              'print(table.concat(LOG, ","))']
    return lines


FAMILIES = (repeat_until, reverse_const, multret_kept, long_linear, method_order)


def family_for(seed):
    return FAMILIES[seed % len(FAMILIES)]


def gen(seed):
    return "\n".join(family_for(seed)(random.Random(seed))) + "\n"


if __name__ == "__main__":
    run(gen, "fuzz_r8", lambda seed: family_for(seed).__name__, 0)
