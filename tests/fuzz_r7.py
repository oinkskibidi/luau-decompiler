"""Differential tests for operator order, floating-point branches and interpolation.

python tests/fuzz_r7.py BUILD START COUNT [normal forced roblox] [--configs O,g;O,g]
python tests/fuzz_r7.py --dump SEED
"""
import random
from textwrap import dedent, indent

from fuzz_r3a2 import run


HEADER = r"""local function show(x)
    local kind = type(x)
    if kind == "table" or kind == "function" then return kind end
    return tostring(x)
end
local function report(ok, err)
    if ok then
        print("main", ok)
    else
        print("main", ok, (string.gsub(show(err), "^[^\n]-:%d+: ", "")))
    end
end
local function main()
"""


def proxies(r):
    terms = ["not (a < b)", "a <= b", "b >= a", "a == b", "a ~= b",
             "#a <= -b", "(a .. b) == (b .. a)"]
    chain = " ".join(term + " " + r.choice(["and", "or"]) for term in r.sample(terms, 4))
    return f"""
    local log = {{}}
    local function record(op, a, b)
        table.insert(log, op .. ":" .. a.id .. ":" .. (if b then b.id else "-"))
    end
    local mt = {{
        __lt = function(a, b) record("lt", a, b) return a.n < b.n end,
        __le = function(a, b) record("le", a, b) return a.n <= b.n end,
        __eq = function(a, b) record("eq", a, b) return a.n == b.n end,
        __concat = function(a, b) record("concat", a, b) return a.id .. b.id end,
        __len = function(a) record("len", a) return a.n end,
        __unm = function(a) record("unm", a) return -a.n end,
    }}
    local function proxy(id, n) return setmetatable({{id = id, n = n}}, mt) end
    local function choose(a, b)
        if {chain} not (a < b) then return a.id end
        return b.id
    end
    local a, b = proxy("A", {r.randint(-2, 2)}), proxy("B", {r.randint(-2, 2)})
    print(not (a < b), a <= b, b >= a, a == b)
    if #a <= -b or (a .. b) == "AB" then print(a .. b) end
    print(choose(a, b), choose(b, a))
    print(table.concat(log, ","))
    """


def comparisons(r):
    nan = r.choice(["0/0", "math.sqrt(-1)", "math.huge - math.huge"])
    zero = r.choice(["-0.0", "-1 / math.huge", "0 / -1"])
    condition = r.choice(["not (x < y)", "x >= y", "not (y <= x)", "x ~= x", "x == 0"])
    return f"""
    local function selectValue(x, y)
        if {condition} then return x end
        return y
    end
    local function check(x, y)
        local v = selectValue(x, y)
        print(x ~= x, x == y, not (x < y), x >= y, 1 / v)
        if x == 0 then print("zero", 1 / x) end
        if not (x < y) and not (x >= y) then print("unordered", 1 / y) end
    end
    local function walk(first, last, step)
        local count = 0
        for x = first, last, step do
            count += 1
            check(x, last)
            if count >= 8 then break end
        end
        print("count", count)
    end
    local n, z = {nan}, {zero}
    check(z, 0)
    check(0, z)
    check(n, {r.randint(-9, 9)})
    check(z, n)
    walk(n, z, 1)
    walk(z, n, -1)
    walk(z, {r.randint(-3, 3)}, n)
    walk(z, 0, z)
    """


def interpolation(r):
    values = ["nil", "false", "{}", '"%s"', str(r.randint(-99, 99))]
    left, right = r.choice(values), r.choice(values + ["f"])
    parts = ["f()", "g()", "show(f)", "show({})", "wrap(f(), g())", "`inner:{g()}`"]
    nested = "".join("{" + expr + "}" for expr in r.sample(parts, len(parts)))
    return f"""
    local calls = 0
    local function mark(name, value)
        calls += 1
        print(calls, name, show(value))
        return name .. calls .. show(value)
    end
    local function f() return mark("f", {left}) end
    local function g() return mark("g", {right}) end
    local function wrap(a, b) return mark(a, b) end
    local function pair() return `{{f()}}{{g()}}` end
    local t = {{`{{pair()}}:{{f()}}`, label = `prefix%:{nested}`, `{{g()}}{{f()}}`}}
    print(t[1], t.label, t[2])
    print(wrap(`{{f()}}{{g()}}`, `{{pair()}}:{{wrap(g(), f())}}`), calls)
    """


def fractional(r):
    first = 2**53 + r.randint(-12, 4)
    last = first + r.randint(1, 12)
    step = r.choice(["0.1", "0.5", "0.9999999999999999", "1.0000000000000002",
                     "1.25", "1.5", "2.5", "3.5"])
    small = r.randint(-5, 5)
    return f"""
    local function advance(x, delta) return x + delta end
    local function walk(first, last, delta)
        local count = 0
        for x = first, last, delta do
            count += 1
            local nextValue = advance(x, delta)
            print(count, string.format("%.17g", x), nextValue == x, nextValue - x)
            if count >= 16 then break end
        end
        print("count", count)
    end
    walk({first}.0, {last}.0, {step})
    walk({last}.0, {first}.0, -{step})
    walk(-{last}.0, -{first}.0, {step})
    walk({small}.0, {small + 1}.0, 0.1)
    """


FAMILIES = (proxies, comparisons, interpolation, fractional)


def family_for(seed):
    return FAMILIES[seed % len(FAMILIES)]


def gen(seed):
    body = dedent(family_for(seed)(random.Random(seed))).strip()
    return HEADER + indent(body, "    ") + "\nend\nreport(pcall(main))\n"


if __name__ == "__main__":
    run(gen, "fuzz_r7", lambda seed: family_for(seed).__name__, HEADER.count("\n"))
