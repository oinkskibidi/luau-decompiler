"""Differential tests for call-frame observation, table layout, O2 folding and local/register limits.

python tests/fuzz_r5.py BUILD START COUNT [normal forced roblox] [--configs O,g;O,g]
python tests/fuzz_r5.py --dump SEED

Families (seed % 9):
  frames_unrolled   small loops with constant bounds (unrolled at O2) calling observers through inlined helpers
  frames_factory    factory functions returning closures that observe their own and their caller's frame
  frames_recursion  recursion that O2 inlines one level, observed through debug.info
  frames_head       a helper whose flag-guarded head is folded away when inlined with a constant argument
  tables_ctor       constructors mixing array items, holes, explicit integer keys, records, computed keys and
                    multret tails, followed by indexed stores
  tables_stores     empty or metatable-backed tables filled by constant-key stores, including multi-local forms
  folding_env       builtins replaced through the environment, called on constants, inlined results and
                    captured locals updated after their declaration, optionally near the 200-local limit
  pressure_locals   150-199 live locals with inlined callees, parameter copies and wide concatenations
  pressure_params   190-199 parameters with loops, closures and inlined callees

Observations are printed: debug.info frames (f, a, n, s), stack depth, traceback line counts, #t with holes,
pairs/next order (deterministic for a given table layout), ipairs counts and environment-replaced builtin
results. No addresses, clocks or error positions are printed.
"""
import random

from fuzz_r3a2 import run


FRAME_OBSERVERS = {
    "depth": ['local d = 0', 'while debug.info(d + 1, "f") do', '    d += 1', 'end', 'print(tag, "depth", d)'],
    "name": ['print(tag, "name", debug.info(2, "n"))'],
    "arity": ['local n, va = debug.info(2, "a")', 'print(tag, "arity", n, va)'],
    "source": ['print(tag, "sn", debug.info(2, "sn"))'],
    "trace": ['local _, lines = string.gsub(debug.traceback("", 1), "\\n", "")', 'print(tag, "trace", lines)'],
    "who": ['local who, found = debug.info(2, "f"), "?"', 'for _, item in KNOWN do',
            '    if item[2] == who then found = item[1] end', 'end', 'print(tag, "who", found)'],
}


def block(lines, indent):
    return [" " * indent + line for line in lines]


# Error messages carry source positions, which differ after recompiling; reductions can introduce such errors.
REPORT = ["local function report(ok, ...)", "    if ok then", "        print(ok, ...)", "    else",
          '        print(ok, (string.gsub(tostring((...)), "^[^\\n]-:%d+: ", "")))', "    end", "end"]


def observer(r, name="OBS", prefer=()):
    kinds = r.sample(sorted(FRAME_OBSERVERS), r.randint(1, 2))
    if prefer and not set(kinds) & set(prefer) and r.random() < 0.6:
        kinds[0] = r.choice(prefer)
    head = f"function {name}(tag)" if r.random() < 0.5 else f"local function {name}(tag)"
    body = [line for kind in kinds for line in FRAME_OBSERVERS[kind]]
    return [*REPORT, "local KNOWN = {}", head, *block(body, 4), "end"]


def known(names):
    return [f'table.insert(KNOWN, {{"{n}", {n}}})' for n in names]


def frames_unrolled(r):
    lines = observer(r, prefer=("name", "who", "depth"))
    values = ", ".join(str(r.randint(-4, 25)) for _ in range(r.randint(3, 5)))
    lines.append(f"local D = {{{values}}}")
    n = r.randint(1, 4)
    start, stop, step = r.choice([(1, n, ""), (n, 1, ", -1"), (1, 2 * n, ", 2")])
    # Padding raises the inlining cost so O2 keeps h as a real call while still unrolling its loop.
    padding = ["a = a * 2 + 1"] * r.choice([0, 2, 5, 5, 8])
    shape = r.choice(["early", "always", "helper"])
    if shape == "helper":
        lines += ["local function step(i, a)", "    OBS(i)", f"    return a + i * {r.randint(1, 3)}", "end"]
    lines.append("local function h(a)")
    lines += block(padding, 4)
    if shape == "early":
        lines += [f"    for i = {start}, {stop}{step} do",
                  f"        if a * i > {r.randint(5, 15)} then",
                  "            OBS(i)",
                  "            return i, a",
                  "        end",
                  "    end",
                  f"    return a + {r.randint(90, 110)}"]
    elif shape == "always":
        lines += [f"    for i = {start}, {stop}{step} do", "        OBS(i)", "    end", "    return a, 0"]
    else:
        lines += ["    local s = 0", f"    for i = {start}, {stop}{step} do", "        s += step(i, a)", "    end",
                  "    return s, a"]
    lines.append("end")
    site = r.choice(["return h(v) + 1", "local x = h(v)\n    return x + 1", "local x = h(v)\n    return x + 1",
                     "return h(v)", "local x, y = h(v)\n    return y, x"])
    lines += ["local function caller(v)", *block(site.split("\n    "), 4), "end"]
    names = ["h", "caller"] + (["step"] if shape == "helper" else [])
    lines += known(names)
    lines += ["for _, v in D do", "    report(pcall(caller, v))", "end"]
    if r.random() < 0.5:
        lines += ["report(pcall(h, 1))", "print(h(2))"]
    return lines


def frames_factory(r):
    lines = observer(r)
    op = r.choice(["+", "*", "-", ".."])
    inner = []
    if r.random() < 0.5:
        inner += ['local n, va = debug.info(1, "a")', 'print("self", n, va)']
    if r.random() < 0.5:
        inner += ['local d = 0', 'while debug.info(d + 1, "f") do', '    d += 1', 'end', 'print("depth", d)']
    if not inner or r.random() < 0.5:
        inner.append('OBS("inner")')
    params = r.choice(["y", "y, ...", "y, z"])
    lines += ["local function factory(x)", f"    return function({params})", *block(inner, 8),
              f"        return x {op} y", "    end", "end"]
    lines += ["local function twice(x)", "    local f = factory(x)", "    return f, factory(x + 1)", "end"]
    arg = r.choice(['tonumber("3")', "3", "-2"])
    lines += [f"local f = factory({arg})", "local g, k = twice(5)"]
    lines += known(["factory", "twice", "f", "g", "k"])
    lines += [f'print(f(tonumber("4")))', "print(g(1, nil), k(2))", "report(pcall(f, 6))"]
    return lines


def frames_recursion(r):
    lines = observer(r) if r.random() < 0.5 else [*REPORT, "local KNOWN = {}", "local function OBS(tag) end"]
    values = {
        "self": 'debug.info(1, "f") == f',
        "arity": '(function() local a, va = debug.info(2, "a") return a * 10 + (va and 1 or 0) end)()',
        "depth": '(function() local d = 0 while debug.info(d + 1, "f") do d += 1 end return d end)()',
        "trace": 'select(2, string.gsub(debug.traceback("", 1), "\\n", ""))',
    }
    leaf = values[r.choice(sorted(values))]
    params = r.choice(["n", "n, ...", "n, extra"])
    call = r.choice(["return f(n - 1)", "local v = f(n - 1)\n        return v", "OBS(n)\n        return f(n - 1)"])
    lines += [f"local function f({params})", "    if n > 0 then", *block(call.split("\n        "), 8), "    end",
              f"    return {leaf}", "end"]
    lines += known(["f"])
    depth = r.randint(1, 3)
    lines += [f"print(f({i}))" for i in range(depth + 1)]
    lines.append(f"report(pcall(f, {depth}))")
    return lines


def frames_head(r):
    lines = observer(r)
    chain = ["local a = t.n * 2", "local b = a + t.n", "local c = b * a + 1", "local d = c - b * 3",
             "local e = d + a * c", "local g = e % 7 + b"][: r.choice([6, 6, r.randint(1, 6)])]
    last = chain[-1].split()[1]
    lines += ["local function P(flag, t)", "    if flag then", '        OBS("w")', "        t.n = t.n + 1", "    end",
              *block(chain, 4), f"    return {last}", "end"]
    twin = r.random() < 0.75
    body = ["local f, tt = ..."]
    if twin:
        body += ["if f then", '    OBS("w")', "    tt.n = tt.n + 1", "end"]
    body += [f"local r = P({r.choice(['false', 'false', 'f', 'nil'])}, tt)", "return r"]
    lines += ["local function q(...)", *block(body, 4), "end"]
    lines += known(["P", "q"])
    lines += ["print(q(true, {n = 1}))", "print(q(false, {n = 2}))", "print(P(true, {n = 3}))"]
    return lines


TABLE_KEYS = ("pos", "z", "f", "x", "b", "h", "off", "name", "on", "c", "id", "kind", "hp", "e", "d", "draw")

TABLE_HEADER = [
    "local count = 0",
    "local log = {}",
    "local cfg = {n = 1}",
    'local a = tonumber("3")',
    "local function tick(v)",
    "    count += 1",
    "    return v",
    "end",
    "local function key(k)",
    "    count += 1",
    "    return k",
    "end",
    "local function tail(...)",
    "    return ...",
    "end",
    "local function show(tag, t)",
    "    local keys = {}",
    "    for k, v in pairs(t) do",
    '        local ty = type(v)',
    '        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))',
    "    end",
    "    local n = 0",
    "    for _ in ipairs(t) do",
    "        n += 1",
    "    end",
    '    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)',
    "end",
]


def table_value(r):
    n = r.randint(1, 9)
    pool = ["nil", str(n), f'"s{n}"', "tick(nil)", f"tick({n})", "K(a)", "missing", "false", f"{{{n}}}", "count",
            "#log", 'select("#", ...)', "cfg.n", f"tostring({n})", "a", "function() return 1 end"]
    branchy = [f"if flag then {n} else {{id = {n}}}", f"flag and {n} or nil", f"if flag then nil else {n}"]
    # Values with control flow force the constructor to be split around them.
    return r.choice(branchy) if r.random() < 0.25 else r.choice(pool)


def table_items(r):
    items = []
    npos = 0
    if r.random() < 0.3:
        # Explicit integer keys in sequence, ending in an inlined call whose argument load is dead (#47).
        if r.random() < 0.5:
            items.append(f"{r.choice(TABLE_KEYS)} = {r.choice(['b', '#log', 'cfg.n', 'tostring(1)', '0'])}")
        run = r.randint(2, 5)
        for i in range(1, run + 1):
            items.append(f"[{i}] = {'K(a)' if i == run else table_value(r)}")
        npos = run
    for _ in range(r.randint(2, 10)):
        kind = r.choices(["pos", "int", "rec", "comp", "bool"], weights=[6, 3, 3, 1, 1])[0]
        if kind == "pos":
            npos += 1
            items.append(table_value(r))
        elif kind == "int":
            items.append(f"[{r.randint(1, npos + 4)}] = {table_value(r)}")
        elif kind == "rec":
            items.append(f"{r.choice(TABLE_KEYS)} = {table_value(r)}")
        elif kind == "comp":
            items.append(f"[key({r.choice([repr(r.choice(TABLE_KEYS)), str(r.randint(1, 6))])})] = {table_value(r)}")
        else:
            items.append(f"[{r.choice(['true', 'false'])}] = {table_value(r)}")
    if r.random() < 0.4:
        items.append(r.choice(["tail(...)", "tail(9, nil)", "tail(nil, 8)", "table.unpack({1, nil, 3}, 1, 3)"]))
    return items, npos


def place(r, body, result):
    """Put a table-building body at top level, in a function, or in a protected closure."""
    where = r.choice(["top", "function", "closure"])
    if where == "top":
        return ["local flag = true", *body, f'show("t", {result})']
    if where == "function":
        return ["local function make(flag, ...)", *block(body, 4), f"    return {result}", "end",
                'show("t1", make(true, 1, nil, 3))', 'show("t2", make(false))']
    return ["local function run(flag, ...)", "    local ok = pcall(function(...)", *block(body, 8),
            f'        show("t", {result})', "    end, ...)", "    print(ok)", "end",
            "run(true, 1, nil, 3)", "run(false)"]


def tables_ctor(r):
    k_body = r.choice(["return 7", "return v"])
    lines = TABLE_HEADER + ['local b = tostring("b")', "local function K(v)", f"    {k_body}", "end"]
    items, npos = table_items(r)
    stores = []
    for _ in range(r.choice([0, 0, r.randint(1, 4)])):
        stores.append(r.choice([
            f"t.{r.choice(TABLE_KEYS)} = {table_value(r)}",
            f"t[{r.randint(1, npos + 5)}] = {table_value(r)}",
            f"table.insert(t, {table_value(r)})",
            f"t[#t + 1] = {table_value(r)}",
        ]))
    body = [f"local t = {{{', '.join(items)}}}"]
    if stores and r.random() < 0.3:
        body.append('show("before", t)')
    return lines + place(r, body + stores, "t")


def tables_stores(r):
    lines = TABLE_HEADER + [
        "local LOG = {}",
        "local MTN = {__newindex = function(s, k, v)",
        '    LOG[#LOG + 1] = "new." .. tostring(k)',
        "    rawset(s, k, v)",
        "end}",
    ]
    base = r.choice(["{}", "{}", "setmetatable({}, MTN)", f"{{{r.choice(TABLE_KEYS)} = 1}}",
                     f"{{{r.choice(TABLE_KEYS)} = 1, [1] = 1}}"])
    decl = r.choice([f"local t = {base}", f"local z, t = 0, {base}", f"local t, z = {base}, 0"])
    body = [decl]
    if r.random() < 0.2:
        body.append("local early = t.zz")
    for _ in range(r.randint(2, 7)):
        value = r.choice(['"w"', str(r.randint(0, 99)), "flag", 'flag and "w" or "v"', "{}", "count"])
        if r.random() < 0.8:
            body.append(f"t.{r.choice(TABLE_KEYS)} = {value}")
        else:
            body.append(f"t[{r.randint(1, 4)}] = {value}")
    return lines + place(r, body, "t") + ['print(table.concat(LOG, " "))']


def folding_env(r):
    replaced = r.sample(["type", "abs", "floor", "len", "max"], r.randint(1, 4))
    entries = []
    if "type" in replaced:
        entries.append('type = function(v) return "custom-" .. tostring(v) end,')
    math_items = [f'{f} = function(...) return "{f}?" .. tostring((...)) end' for f in ("abs", "floor", "max")
                  if f in replaced]
    if math_items:
        entries.append(f"math = setmetatable({{{', '.join(math_items)}}}, {{__index = base.math}}),")
    if "len" in replaced:
        entries.append('string = setmetatable({len = function(s) return "len?" .. s end}, {__index = base.string}),')
    lines = ['local base = _G[string.reverse("vnefteg")](1)', "local mine = setmetatable({",
             *block(entries, 4), "}, {__index = base})", '_G[string.reverse("vneftes")](1, mine)',
             "local function f(x)", "    return x", "end",
             "local function g(p, q)", f"    return p * {r.randint(2, 4)} + q", "end",
             "local function choose(value, ...)", '    return value + select("#", ...)', "end"]
    c0, c1 = r.randint(-9, 9), r.randint(1, 9)
    op = r.choice(["+=", "-=", "*="])
    padding = r.choice([0, 0, r.randint(150, 196)])
    inner = [f"local item{i:03} = choose({i})" for i in range(1, padding + 1)]
    inner += [f"local c = {c0}", f"c {op} {c1}"]
    if r.random() < 0.5:
        inner += [f"c {r.choice(['+=', '-='])} x"]
    inner += ["local function getc()", "    return c", "end"]
    calls = ["math.abs(x)", "math.abs(c)", "math.abs(f(-3))", "type(f(2))", "math.floor(g(1.5, 2))",
             'string.len("abc")', "math.max(c, f(4))", "getc()", "type(c)", "math.abs(-7)"]
    r.shuffle(calls)
    inner.append(f"print({', '.join(calls[: r.randint(3, len(calls))])})")
    for i in range(1, padding + 1, 8):
        inner.append("print(" + ", ".join(f"item{j:03}" for j in range(i, min(i + 8, padding + 1))) + ")")
    inner.append("return getc")
    lines += ["local function make(x)", "    return function()", *block(inner, 8), "    end", "end",
              f"local f1 = make({r.randint(-5, -1)})", f"local f2 = make({r.randint(1, 5)})",
              "local g1 = f1()", "print(g1(), f2()())"]
    return lines


def pressure_locals(r):
    k = r.randint(2, 6)
    n = r.randint(100, 194 - k)
    m = min(r.randint(20, 90), 245 - (n + k + 6))
    g_body = r.choice(["return (a * 2 + b) % 1009", "local t = a * 2 + b\n    return t % 1009", "return a + b, a - b"])
    lines = ["local function g(a, b)", *block(g_body.split("\n    "), 4), "end",
             "local function sink(...)", '    return select("#", ...)', "end",
             "local function run(p, q)", "    local w = p"]
    for i in range(1, k + 1):
        lines += [f"    local y{i} = g(w, q)", "    w += 1"]
    for i in range(1, n + 1, 10):
        names = [f"x{j}" for j in range(i, min(i + 10, n + 1))]
        values = [f"q + {j}" if r.random() < 0.8 else f"g(q, {j})" for j in range(i, min(i + 10, n + 1))]
        lines.append(f"    local {', '.join(names)} = {', '.join(values)}")
    chosen = [f"x{r.randint(1, n)}" for _ in range(m)]
    if r.random() < 0.5:
        joined = ' .. "," .. '.join(chosen[: m // 2 + 1])
        lines.append(f"    local s = {joined}")
    else:
        lines.append(f"    local s = sink({', '.join(chosen)})")
    capture = f"x{r.randint(1, n)}"
    lines += [f"    local function bump(d) {capture} += d return {capture} end"]
    lines.append("    local t = 0")
    for i in range(1, n + 1, 20):
        lines.append("    t += " + " + ".join(f"x{j}" for j in range(i, min(i + 20, n + 1))))
    ys = " + ".join(f"y{i}" for i in range(1, k + 1))
    lines += [f"    return s, t, {ys}, w, bump", "end",
              f"local s, t, y, w, bump = run({r.randint(1, 9)}, {r.randint(1, 9)})",
              "print(s, t, y, w, bump(1), bump(2))", f"print(select(2, run({r.randint(-5, 5)}, 2)))"]
    return lines


def pressure_params(r):
    shape = r.choice(["while", "for", "generic"])
    # The generic loop declares two locals; the others declare at most one.
    count = r.randint(190, 198 if shape == "generic" else 199)
    params = ", ".join(f"p{i}" for i in range(count))
    vararg = r.random() < 0.4 and count < 199
    lines = [*REPORT, "local function g(n)", "    return n // 7", "end",
             "local Iter = setmetatable({}, {__iter = function(t)", "    local i = 0", "    return function()",
             "        i += 1", "        if i <= 3 then", "            return i, i * i", "        end", "    end",
             "end})", "local fs = {}", "local big",
             f"big = function({params}{', ...' if vararg else ''})"]
    if shape == "while":
        lines += ["    p0 = 0", "    while p0 < 4 do", "        p0 += 1",
                  "        if p0 == 9 or (if p3 ~= p0 then p0 else p5) > g(20) then",
                  '            print("then", p0)',
                  f"            fs[#fs + 1] = function() return p{count - 1} + p0 end",
                  "        elseif p0 == 2 then", '            print("elseif", p0)', "        end",
                  f'        print("after", p0, p1 + p{count - 2})', "    end"]
    elif shape == "for":
        lines += ["    for k = p1, p4 do", "        if k == 9 or (if p3 ~= k then k else p5) > g(20) then",
                  '            print("then", k)', "        end", f"        p0 += k + g(p{count - 1})", "    end"]
    else:
        lines += ["    for i, v in Iter do", f"        p0 += i * 2 + g(v)", "        if i == 2 then",
                  f"            fs[#fs + 1] = function() return p{count - 1} + p0 + i end", "        end", "    end"]
    tail = 'select("#", ...), ' if vararg else ""
    lines += [f"    return {tail}p0, p1, p{count - 1}, fs[1] and fs[1]()", "end"]
    args = ", ".join(str(i) for i in range(count))
    extra = ", nil, 7" if vararg else ""
    lines += [f"report(pcall(big, {args}{extra}))", "print(fs[1] and fs[1](), #fs)"]
    return lines


FAMILIES = (frames_unrolled, frames_factory, frames_recursion, frames_head, tables_ctor, tables_stores,
            folding_env, pressure_locals, pressure_params)


def family_for(seed):
    return FAMILIES[seed % len(FAMILIES)]


def gen(seed):
    return "\n".join(family_for(seed)(random.Random(seed))) + "\n"


if __name__ == "__main__":
    run(gen, "fuzz_r5", lambda seed: family_for(seed).__name__, 0)
