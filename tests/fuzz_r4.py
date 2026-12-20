"""Differential tests for interacting effects and bytecode operand boundaries.

python tests/fuzz_r4.py BUILD START COUNT [normal forced roblox] [--configs O,g;O,g]
python tests/fuzz_r4.py --dump SEED
"""
import random
from textwrap import dedent

from fuzz_r3a2 import run


def proxy(r):
    target = r.choice(["base().x", "base()[key()]", "current[key()]", "current.x"])
    op = r.choice(["+", "-", "*", "//", "%", ".."])
    failure = r.choice(["base", "key", "read", "rhs", "write"])
    return f"""\
    local value = {r.randint(-25, -2)}
    local current
    local function touch(tag, stop)
        print(tag, value)
        if tag == stop then error(`stop:{{tag}}:{{value}}`, 0) end
        value += 1
    end
    local function update(stop)
        local other = {{x = {r.randint(3, 9)}}}
        current = setmetatable({{}}, {{
            __index = function(_, k) touch("read", stop) return value end,
            __newindex = function(_, k, v) touch("write", stop) print(k, v) end,
        }})
        local function base() touch("base", stop) return current end
        local function key() touch("key", stop) return "x" end
        local function rhs()
            current = other
            touch("rhs", stop)
            return {r.randint(2, 5)}, nil
        end
        {target} {op}= rhs()
        return other.x, value
    end
    print(pcall(update, "{failure}"))
    print(pcall(update))
    """


def resume(r):
    def args():
        return ", ".join(r.choices(["nil", "false", "7", "'x'", "-3"], k=r.randint(1, 6)))

    rounds = r.randint(2, 5)
    calls = "\n    ".join(f"print(coroutine.resume(co, {args()}, nil))" for _ in range(rounds + 1))
    return f"""\
    local function relay(...)
        local t = table.pack(...)
        print(t.n, select("#", ...), ...)
        return table.unpack(t, 1, t.n)
    end
    local co = coroutine.create(function(...)
        local pending = table.pack(...)
        local saved = {{}}
        for i = 1, {rounds} do
            local before = pending
            saved[i] = function() return i, table.unpack(before, 1, before.n) end
            pending = table.pack(coroutine.yield(i, relay(table.unpack(before, 1, before.n))))
        end
        for _, f in saved do print(f()) end
        return relay(table.unpack(pending, 1, pending.n))
    end)
    {calls}
    print(coroutine.status(co))
    """


def interpolation(r):
    def expr(depth):
        if not depth:
            return r.choice(["obj", "bump()", "false", "'%s'", "nil"])
        return f"(if bump() % {r.randint(2, 4)} == 0 then {expr(depth - 1)} else {expr(depth - 1)})"

    parts = ["{obj}", "{bump()}"] + ["{" + expr(r.randint(1, 3)) + "}" for _ in range(r.randint(2, 6))]
    r.shuffle(parts)
    return f"""\
    local n = {r.randint(0, 8)}
    local function bump()
        n += 1
        print("bump", n)
        return n
    end
    local obj = setmetatable({{}}, {{
        __tostring = function() print("format", n) return `v{{bump()}}` end,
    }})
    for i = 1, 3 do
        print(`{{i}}:{" % ".join(parts)}`, n)
    end
    """


def holes(r):
    values = [r.choice(["nil", "false", str(i)]) for i in range(r.randint(5, 17))]
    start, dest = r.sample(range(1, 5), 2)
    return f"""\
    local function tail(...) return nil, ..., nil end
    local t = {{{", ".join(values)}, tail(9, 8)}}
    print(#t, table.unpack(t, 1, {len(values) + 3}))
    table.move(t, {start}, {len(values)}, {dest})
    print(#t, table.unpack(t, 1, {len(values) + 3}))
    table.insert(t, 1, 42)
    print(table.remove(t, 1), #t)
    for i = 1, {len(values) + 3} do
        if t[i] == nil then continue end
        print(i, t[i])
    end
    """


def constants(r):
    count = r.randint(257, 315)
    keys = [f"'k{i}'" for i in range(count)]
    rows = ",\n        ".join(", ".join(keys[i:i + 12]) for i in range(0, count, 12))
    return f"""\
    local keys = {{
        {rows}
    }}
    local t = {{suffix = {r.randint(-9, -2)}}}
    for i = {r.randint(239, 254)}, #keys do
        t[keys[i]] = i
        t.suffix += i % 3
    end
    print(t.k255, t.k256, t.k{count - 1}, t.suffix, keys[#keys])
    """


def registers(r):
    args = r.choices(["nil", "false", "x", "-x", "x + 1", "x // 2"], k=r.randint(233, 246))
    args[r.randrange(len(args))] = "if x < 0 then x else -x"
    rows = ",\n        ".join(", ".join(args[i:i + 12]) for i in range(0, len(args), 12))
    return f"""\
    local function sink(...)
        print(select("#", ...), ...)
    end
    local function wide(x, ...)
        sink(
            {rows},
            ...
        )
    end
    wide(-3, nil, 7, nil)
    wide(5)
    """


FAMILIES = (proxy, resume, interpolation, holes, constants, registers)


def gen(seed):
    family = FAMILIES[seed % len(FAMILIES)]
    return dedent(family(random.Random(seed)))


if __name__ == "__main__":
    run(gen, "fuzz_r4", [f.__name__ for f in FAMILIES], 0)
