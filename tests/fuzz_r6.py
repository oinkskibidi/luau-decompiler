"""Differential tests for literal round trips, evaluated targets and iteration.

python tests/fuzz_r6.py BUILD START COUNT [normal forced roblox] [--configs O,g;O,g]
python tests/fuzz_r6.py --dump SEED
"""
import math
import random
from textwrap import dedent

from fuzz_r3a2 import run


def strings(r):
    data = list(range(32)) + [127, 128, 192, 254, 255] + r.sample(range(129, 254), 8)
    r.shuffle(data)
    escaped = "".join(r.choice([f"\\{b:03d}", f"\\x{b:02x}"]) for b in data)
    marker = rf"\014{r.randrange(100)}\015{r.randrange(100)}\016"
    level = "=" * r.randint(3, 6)
    unit = r.choice(["]] [==[ ]==] ", r"\014\015\016", "%s ` {x} ", "a'\"\\b"])
    long = unit * r.choice([2, 17, 127, 513])
    boundary = "a" * r.choice([1023, 1024, 1025])
    suffix = r.choice(["", marker, r"\u{80}\u{20ac}\u{1f600}", r'\"\\', r"\2550"])
    return rf"""
    local function observe(s)
        local sum, weighted = 0, 0
        for i = 1, #s, 64 do
            local bytes = {{string.byte(s, i, math.min(i + 63, #s))}}
            for j, b in bytes do
                sum += b
                weighted += (i + j - 1) * b
            end
        end
        print(#s, sum, weighted, s)
    end
    local key = "{marker}"
    local values = {{[key] = "{escaped}", ["{escaped}"] = key}}
    observe(values[key])
    observe(values[values[key]])
    observe("{boundary}{suffix}")
    observe("{marker}" .. values[key] .. "{suffix}" .. key)
    observe(`\`\\\{{%s:{marker}:{{key}}:{{values[key]}}\n`)
    observe([{level}[
    ]] [==[ {long}
    {marker}]{level}])
    """


def numbers(r):
    x = math.ldexp(r.uniform(0.5, 1), r.randint(-1021, 1023))
    if r.randrange(2):
        x = -x
    adjacent = math.nextafter(x, math.inf)
    integer = 2**53 + r.randint(1, 4096)
    factor = r.choice(["0.1", "0.5", "1.0000000000000002", "1e-300"])
    nan = r.choice(["0/0", "-(0/0)", "math.huge - math.huge", "math.sqrt(-1)", "math.abs(0/0)"])
    power = r.choice(["-3", "-0.5", "0.5", "3", "1.0000000000000002"])
    return f"""
    local function show(x)
        print(string.format("%.17g", x), string.format("%.17g", 1 / x), x ~= x)
    end
    local function calc(a, b)
        show(a)
        show(b)
        show(b - a)
        print(a == b, a < b)
    end
    calc(-0.0, 0.0)
    calc({x:.17g}, {adjacent:.17g})
    calc(1.7976931348623157e308, 4.9406564584124654e-324)
    calc({integer}, {integer:#x})
    calc(({integer} + {factor}) - {integer}, {integer} * {factor} + 1)
    show({nan})
    show(-1 / math.huge)
    local function powers(base)
        calc(base ^ ({power}), -(base ^ ({power})))
        calc(base * -0.0, base / -0.0)
    end
    powers({x:.17g})
    powers(-0.0)
    powers(-1 / 0)
    """


def compound(r):
    target = r.choice(["t[k()]", "a.b[k()]", "base()[k()]", "a[k()].c"])
    op = r.choice(["+", "-", "*", "//", "%"])
    rhs = r.choice(["v()", "(if k() == 'c' then v() else v() + 1)", "(v() + v())"])
    return f"""
    local reads, writes, keys, calls = 0, 0, 0, 0
    local store = {{c = {r.randint(-30, -1)}, b = {r.randint(1, 9)}}}
    local function proxy(id)
        return setmetatable({{}}, {{
            __index = function(_, key)
                reads += 1
                print("read", id, key, reads, store[key])
                return store[key]
            end,
            __newindex = function(_, key, value)
                writes += 1
                print("write", id, key, writes, value)
                store[key] = value
            end,
        }})
    end
    local t, other = proxy(1), proxy(2)
    local a = {{b = t, c = t}}
    local function base() print("base", calls) return a.b end
    local function k()
        keys += 1
        print("key", keys)
        return if keys % 2 == 1 then "c" else "b"
    end
    local function v()
        calls += 1
        store.c += {r.randint(1, 5)}
        t, other = other, t
        a.b = t
        print("rhs", calls, store.c)
        return calls + {r.randint(1, 7)}, nil
    end
    for i = 1, {r.randint(2, 5)} do
        {target} {op}= {rhs}
    end
    a.b.c ..= v()
    print(reads, writes, keys, calls, store.b, store.c)
    """


def iteration(r):
    values = ", ".join(str(r.randint(-19, 19)) for _ in range(r.randint(4, 10)))
    step = r.choice(["0.1", "0.25", "0.75", "1.5", "2.5"])
    start = r.choice(["-1.25", "1e12", "4503599627370496", "9007199254740992"])
    loops = []
    for iterator in r.sample(["pairs(t)", "ipairs(t)", "next, t", "wrapped"], 4):
        loops.append(f"""for k, n, extra in {iterator} do
            t[k] = n + k
            saved[k] = function() return k, n, extra, t[k] end
            if k % {r.randint(2, 4)} == 0 then continue end
            total += n * k
        end
        for i = 1, #t do print(saved[i]()) end
        print(total, table.unpack(t))""")
    body = "\n        ".join(loops)
    # At large magnitudes a fractional increment can round back to the same value.
    return f"""
        local t = {{{values}}}
        local saved = {{}}
        local total = 0
        local wrapped = setmetatable({{}}, {{
            __iter = function()
                print("iter", total)
                return function(state, i)
                    if i > 1 then return i - 1, state[i - 1], i % 2 == 0 end
                end, t, #t + 1
            end,
        }})
        {body}
        local function walk(first, last, delta)
            local count = 0
            for x = first, last, delta do
                count += 1
                print(count, string.format("%.17g", x))
                if count >= 12 then break end
            end
        end
        walk({start}, {start} + 4, {step})
        walk({start} + 4, {start}, -{step})
    """


def overlap(r):
    values = ", ".join(str(r.randint(1, 99)) for _ in range(4))
    updates = [
        "a, b = b, a",
        "t[i], t[j] = t[j], t[i]",
        "i, t[i] = i + 1, 20",
        "t, t[j] = u, t[i]",
        "t[i], t[i], a = b, a, t[i]",
        "i, t[i], t[j], j = j, t[j], t[i], i",
        "t[key(i)], t[key(j)], a = swap(t[j], t[i], b)",
        "a, t[i], b, t[j] = t[j], b, t[i], a",
        "t[key(i)], t, t[key(j)] = replace(t[j], old, t[i])",
    ]
    r.shuffle(updates)
    lines = [
        f"local t = {{{values}}}", "local old, u = t, {4, 3, 2, 1}",
        f"local i, j = {r.randint(1, 2)}, {r.randint(1, 3)}",
        "local a, b = t[1], t[4]",
        'local function key(n) print("key", n, t[n]) return n end',
        'local function swap(...) print("rhs", ...) return ... end',
        "local function replace(...)",
        "    i, j = j, i",
        "    t = if t == old then u else old",
        '    print("replace", i, j, t == old)',
        "    return ...",
        "end",
    ]
    for update in updates:
        lines.extend([update, "print(i, j, a, b, t == old, table.unpack(t))"])
    lines.extend(["print(table.unpack(old))", "print(table.unpack(u))"])
    return "\n".join(lines)


FAMILIES = (strings, numbers, compound, iteration, overlap)


def family_for(seed):
    return FAMILIES[seed % len(FAMILIES)]


def gen(seed):
    return dedent(family_for(seed)(random.Random(seed))).strip() + "\n"


if __name__ == "__main__":
    run(gen, "fuzz_r6", lambda seed: family_for(seed).__name__, 0)
