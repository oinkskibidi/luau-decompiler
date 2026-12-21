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
  pressure_locals   108-200 live locals with inlined callees, parameter copies and wide concatenations
  pressure_params   190-199 parameters with loops, closures and inlined callees

From seed 1000000 the cycle is eight tuned families (seed % 8): frames_head2, tables_ctor2, tables_stores2,
folding_env2, multret_observe (select("#") and table.pack().n through inlined calls), identity_observe
(getmetatable, rawequal and rawlen), coroutine_observe (coroutine.running/isyieldable inside inlined helpers) and
xpcall_observe (a message handler reading debug.info frames). From seed 2000000 the five tuned families that found
nothing are replaced by frames_contexts, multret_inlined, closure_sharing, coroutine_frames and xpcall_inlined.
Earlier seeds keep their programs.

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


PARAM_LIMITS = {"while": 199, "for": 199, "generic": 198}


def pressure_params(r, shape=None, count=None):
    shape = shape or r.choice(["while", "for", "generic"])
    # The generic loop declares two locals; the others declare at most one.
    count = count or r.randint(190, PARAM_LIMITS[shape])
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


WHO = [
    "local KNOWN = {}",
    "local function who(f)",
    "    if f == nil then",
    '        return "nil"',
    "    end",
    "    for _, item in KNOWN do",
    "        if rawequal(item[2], f) then",
    "            return item[1]",
    "        end",
    "    end",
    '    return "?"',
    "end",
    "local function strip(e)",
    '    return (string.gsub(tostring(e), "^[^\\n]-:%d+: ", ""))',
    "end",
]

TABLE_HEADER2 = TABLE_HEADER[:-2] + [
    '    print(tag, #t, rawlen(t), n, tostring((next(t))), table.concat(keys, ","), count)', "end"]


def frames_head2(r):
    lines = observer(r, prefer=("name", "who", "depth"))
    chain = ["local a = t.n * 2", "local b = a + t.n", "local c = b * a + 1", "local d = c - b * 3",
             "local e = d + a * c", "local g = e % 7 + b"][: r.randint(0, 6)]
    last = chain[-1].split()[1] if chain else "t.n"
    head = r.choice(["flag", "mode", "guard"])
    if head == "flag":
        h = ["if mode then", '    OBS("w")', "    t.n += 1", "end"]
    elif head == "mode":
        h = ["if mode == 1 then", '    OBS("one")', "    t.n += 1", "elseif mode == 2 then", '    OBS("two")',
             "    t.n *= 2", "end"]
    else:
        h = ["if not mode then", '    OBS("g")', "    return 0", "end"]
    lines += [r.choice(["local function P(mode, t)", "local P = function(mode, t)"]), *block(h, 4),
              *block(chain, 4), f"    return {last}", "end"]
    body = ["local m, tt = ...", "local acc = 0"]
    for _ in range(r.randint(1, 3)):
        if r.random() < 0.4:
            # A hand-written copy of P's head right before a call whose inlined head folds away.
            body += [line.replace("mode", "m").replace("t.n", "tt.n") for line in h]
        c = r.choice(["true", "false", "nil", "1", "2", "0", "m", "m"])
        body.append(r.choice([f"acc += P({c}, tt)", f"print(P({c}, tt))", f"tt.v = P({c}, tt)",
                              f'if P({c}, tt) > 3 then OBS("cond") end']))
    body.append("return acc, tt.n")
    lines += ["local function q(...)", *block(body, 4), "end"]
    lines += known(["P", "q"])
    lines += ["print(q(true, {n = 1}))", "print(q(false, {n = 2}))", "print(q(2, {n = 3}))",
              "report(pcall(q, 1, {n = 4}))"]
    return lines


def tables_ctor2(r):
    lines = TABLE_HEADER2 + ['local b = tostring("b")', "local function K(v)",
                             f"    {r.choice(['return 7', 'return v'])}", "end"]
    shape = r.choice(["long", "reassign", "multi", "nested", "stores", "basic"])
    items, npos = table_items(r)
    if shape == "long":
        items = [r.choice(["nil", str(i), f"tick({i})", "count", "false", "K(a)", f"if flag then {i} else nil", f"{{{i}}}"])
                 for i in range(1, r.randint(15, 70))]
        for _ in range(r.randint(0, 4)):
            items.insert(r.randrange(len(items) + 1), f"{r.choice(TABLE_KEYS)} = {table_value(r)}")
        if r.random() < 0.3:
            items.append(r.choice(["tail(...)", "tail(nil, 8)"]))
        npos = len(items)
    body = [f"local t = {{{', '.join(items)}}}"]
    if shape == "reassign":
        other, _ = table_items(r)
        body += ['show("first", t)', f"t = {{{', '.join(other)}}}"]
    elif shape == "multi":
        other, _ = table_items(r)
        body = [r.choice([f'local n, t = select("#", ...), {{{", ".join(items)}}}',
                          f"local t, u = {{{', '.join(items)}}}, {{{', '.join(other)}}}"])]
        if body[0].startswith("local t, u"):
            body.append('show("u", u)')
    elif shape == "nested":
        other, _ = table_items(r)
        body = [f"local t = {{{{{', '.join(items)}}}, inner = {{{', '.join(other)}}}}}",
                'show("first", t[1])', 'show("inner", t.inner)']
    elif shape in ("stores", "basic"):
        for _ in range(r.randint(1, 5) if shape == "stores" else r.choice([0, 0, 2])):
            body.append(r.choice([f"t.{r.choice(TABLE_KEYS)} = {table_value(r)}",
                                  f"t[{r.randint(1, npos + 3)}] = {table_value(r)}",
                                  f"t[#t + 1] = {table_value(r)}"]))
    return lines + place(r, body, "t")


def tables_stores2(r):
    lines = TABLE_HEADER2 + [
        "local LOG = {}",
        "local MTN = {__newindex = function(s, k, v)",
        '    LOG[#LOG + 1] = "new." .. tostring(k)',
        "    rawset(s, k, v)",
        "end}",
        "local function set(t, k, v)",
        "    t[k] = v",
        "end",
    ]
    base = r.choice(["{}", "{}", "{x = 1}", "{1, 2}", "{[1] = 1, y = 2}", "setmetatable({}, MTN)", "{n = 0, 1}"])
    body = [r.choice([f"local t = {base}", f"local z, t = 0, {base}", f"local t, z = {base}, 0"])]

    def value():
        return r.choice(['"w"', str(r.randint(0, 99)), "flag", 'flag and "w" or "v"', "{}", "count", "nil"])

    for _ in range(r.randint(2, 7)):
        k, k2 = r.sample(TABLE_KEYS, 2)
        n = r.randint(1, 5)
        body.append(r.choice([
            f"t.{k} = {value()}",
            f"t[{r.randint(1, 5)}] = {value()}",
            f'set(t, "{k}", {value()})',
            f"set(t, {r.randint(1, 5)}, {value()})",
            f"t.{k}, t.{k2} = {value()}, {value()}",
            f"for i = 1, {n} do t[i] = i end",
            f"for i = {n}, 1, -1 do t[i] = i end",
            f"if flag then t.{k} = {value()} end",
            f"t[#t + 1] = {value()}",
        ]))
    return lines + place(r, body, "t") + ['print(table.concat(LOG, " "))']


def folding_env2(r):
    mocks = {"math": r.sample(["abs", "floor", "max", "min", "sqrt"], r.randint(1, 4)),
             "bit32": ["band"] if r.random() < 0.5 else [],
             "string": r.sample(["len", "byte"], r.randint(0, 2))}

    def mock(name):
        return f'{name} = function(...) return "{name}?" .. tostring((...)) end'

    libs = {lib: f"setmetatable({{{', '.join(mock(f) for f in fs)}}}, {{__index = base.{lib}}})"
            for lib, fs in mocks.items() if fs}
    globals_ = [g for g in ("type", "typeof") if r.random() < 0.5]
    lines = ['local base = _G[string.reverse("vnefteg")](1)']
    route = r.choice(["setfenv", "store", "rawset", "function"])
    if route in ("setfenv", "function"):
        entries = [f"{lib} = {expr}," for lib, expr in libs.items()] + [mock(g) + "," for g in globals_]
        lines += ["local mine = setmetatable({", *block(entries, 4), "}, {__index = base})"]
        if route == "setfenv":
            lines.append('_G[string.reverse("vneftes")](1, mine)')
    else:
        # The chunk's own environment table, so the harness's global functions stay intact.
        for lib, expr in libs.items():
            lines.append(f"base.{lib} = {expr}" if route == "store" else f'rawset(base, "{lib}", {expr})')
        for g in globals_:
            name, fn = mock(g).split(" = ", 1)
            lines.append(f"base.{name} = {fn}" if route == "store" else f'rawset(base, "{name}", {fn})')
    lines += ["local function f(x)", "    return x", "end", "local function u()", f"    return -{r.randint(2, 9)}",
              "end", f"local K = -{r.randint(2, 9)}"]
    a, b = r.randint(-9, 9), r.randint(1, 9)
    c_lines = r.choice([[f"local c = {a}", f"c {r.choice(['+=', '-=', '*='])} {b}"], ["local c", f"c = {a}"],
                        [f"local c = {a}", "if false then", "    c = 0", "end"],
                        [f"local c = {a}", "for _ = 1, 0 do", "    c = 0", "end"], [f"local c = {a}", "c = c"]])
    args = ["-3", "k", "f(-3)", "K", "(if true then -3 else 4)", "-(3)", "2 ^ 2 - 7", '#"abc" - 9', "u()", "c", "x"]
    calls = []
    for _ in range(r.randint(4, 9)):
        arg = r.choice(args)
        calls.append(r.choice([f"math.abs({arg})", f"math.floor({arg} / 2)", f"math.max({arg}, 1)",
                               f"math.min({arg}, 1)", f"math.sqrt({arg} * {arg})", f"bit32.band({arg}, 7)",
                               f"type({arg})", f"typeof({arg})", 'string.len("ab" .. "c")', 'string.byte("A")']))
    inner = ["local k = -3", *c_lines, "local function getc()", "    return c", "end", f"print({', '.join(calls)})"]
    if r.random() < 0.5:
        inner += [f"for i = -2, {r.randint(-1, 2)} do", "    print(i, math.abs(i), type(i), math.max(i, 0))", "end"]
    inner.append("return getc")
    lines += ["local function make(x)", "    return function()", *block(inner, 8), "    end", "end"]
    if route == "function":
        lines.append('_G[string.reverse("vneftes")](make, mine)')
    lines += [f"local g1 = make({r.randint(-5, -1)})()", f"local g2 = make({r.randint(1, 5)})()", "print(g1(), g2())"]
    return lines


def multret_observe(r):
    lines = [*REPORT,
             "local function two() return 1, nil end",
             "local function none() end",
             "local function pass(...) return ... end",
             "local function tail3(x) return x, nil, nil end",
             "local function wrap(x) return two() end",
             "local function first(...) return (...) end",
             'local function count(...) return select("#", ...) end']

    def producer():
        args = r.choice(["", "1", "nil", "1, nil", "nil, nil", "two()", "none()", "..."])
        return r.choice(["two()", "none()", f"pass({args})", f"tail3({r.choice(['1', 'nil'])})", "wrap(1)",
                         f"first({args})", 'string.byte("ab", 1, 2)', "table.unpack({1, nil, 3}, 1, 3)", "pass()",
                         "..."])

    templates = [
        lambda p: f'print(select("#", {p}))',
        lambda p: f"print(table.pack({p}).n)",
        lambda p: f'print(select("#", ({p})))',
        lambda p: f"do local a, b, c = {p} print(a, b, c) end",
        lambda p: f"print(#{{{p}}}, rawlen({{{p}, nil}}))",
        lambda p: f"print(count({p}), count({p}, nil), count(nil, {p}))",
        lambda p: f'print(select("#", {p}, {producer()}))',
        lambda p: f"print(table.pack(pass({p})).n)",
        lambda p: f"print({p})",
        lambda p: f"report(pcall(select, -1, {p}))",
        lambda p: f"print(count(first({p})))",
    ]
    body = [r.choice(templates)(producer()) for _ in range(r.randint(6, 12))]
    return lines + ["local function main(...)", *block(body, 4), "end", "main()", "main(1, nil)",
                    "main(nil, nil, nil)"]


def identity_observe(r):
    x, y = r.randint(1, 9), r.randint(10, 19)
    lines = [*REPORT,
             "local MT = {__index = function(t, k) return k end}",
             'local Locked = {__metatable = "locked"}',
             "local E = {__eq = function() return true end}",
             f"local K = {r.randint(1, 9)}",
             "local function mk(x) return setmetatable({x}, MT) end",
             "local function same(t) return t end",
             "local function mkf(x) return function() return x end end",
             "local function mkk() return function() return K end end",
             "local function mkc() return function() return 1 end end",
             "local function mkm(x) x += 0 return function() return x end end"]
    obs = [
        f"print(getmetatable(mk({x})) == MT, rawequal(getmetatable(mk({y})), MT))",
        "print(getmetatable(setmetatable({}, Locked)))",
        "report(pcall(setmetatable, setmetatable({}, Locked), MT))",
        f"do local a = mk({x}) local b = same(a) print(rawequal(a, b), a == b, rawequal(a, mk({x})), a[2]) end",
        f"print(rawequal(mkf({x}), mkf({x})), rawequal(mkf({x}), mkf({y})), rawequal(mkc(), mkc()), rawequal(mkk(), mkk()))",
        f"print(rawequal(mkm({x}), mkm({x})))",
        "do local fs = {} for i = 1, 3 do fs[i] = function() return K end end print(rawequal(fs[1], fs[2]), rawequal(fs[2], fs[3])) end",
        "do local fs = {} for i = 1, 3 do fs[i] = function() return i end end print(rawequal(fs[1], fs[2])) end",
        "print(setmetatable({}, E) == setmetatable({}, E), rawequal(setmetatable({}, E), setmetatable({}, E)))",
        "print(rawlen({1, nil, 3}), rawlen({nil, nil, 3}), rawlen({1, 2, nil}), #{n = 1, 1, 2})",
        'print(getmetatable("").__index == string, rawequal(string, getmetatable("x").__index))',
        f"do local t = {{}} local u = t t.x = {x} print(rawequal(t, u), u.x) end",
        "do local function id() return {} end print(rawequal(id(), id())) end",
        "do local function g() return mkc end print(rawequal(g(), mkc), rawequal(g()(), mkc())) end",
    ]
    body = r.sample(obs, r.randint(5, 10))
    if r.random() < 0.5:
        return lines + body
    return lines + ["local function main()", *block(body, 4), "end", "main()", "main()"]


def coroutine_observe(r):
    lines = [*REPORT, *WHO, "local main = coroutine.running()", "local function where(tag)",
             "    local co, ismain = coroutine.running()",
             "    print(tag, ismain, co == main, coroutine.isyieldable(), coroutine.status(co))"]
    if r.random() < 0.6:
        lines.append('    print(tag, "caller", who(debug.info(2, "f")))')
    lines += ["end", "local function helper(x)", '    where("h")', f"    return x + {r.randint(1, 5)}", "end",
              "local function yielder(x)", "    if coroutine.running() ~= main and coroutine.isyieldable() then",
              "        x = coroutine.yield(x) or x", "    end", '    where("y")', "    return x * 2", "end"]
    steps = [r.choice(["x = helper(x)", "x = yielder(x)", 'where("b")', "x += helper(1)", "x = helper(yielder(x))"])
             for _ in range(r.randint(2, 4))]
    lines += ["local function body(x)", *block(steps, 4), "    return x", "end"]
    lines += known(["helper", "yielder", "body", "where"])
    contexts = [
        "print(body(1))",
        "report(pcall(body, 2))",
        "do local co = coroutine.create(body) report(coroutine.resume(co, 3)) report(coroutine.resume(co, 10)) "
        "report(coroutine.resume(co, 20)) print(coroutine.status(co)) end",
        "do local w = coroutine.wrap(function(...) return body(...) end) print(w(4)) end",
        "do local co = coroutine.create(function(x) return pcall(body, x) end) report(coroutine.resume(co, 5)) "
        "report(coroutine.resume(co, 6)) end",
        "do local t = setmetatable({}, {__index = function(_, k) return body(k) end}) report(pcall(function() return t[7] end)) end",
        "do local co = coroutine.create(function() local t = setmetatable({}, {__index = function(_, k) where(\"mm\") "
        "return k end}) return t[8] end) report(coroutine.resume(co)) end",
        "do local co = coroutine.create(function() local t = {3, 1, 2} table.sort(t, function(a, b) where(\"sort\") "
        "return a < b end) return t[1] end) report(coroutine.resume(co)) end",
    ]
    return lines + r.sample(contexts, r.randint(3, 6))


def xpcall_observe(r):
    lines = [*REPORT, *WHO, "local function handler(e)", "    local parts = {}",
             f"    for lv = 2, {r.randint(3, 5)} do", '        parts[#parts + 1] = who(debug.info(lv, "f"))', "    end"]
    if r.random() < 0.5:
        lines += ['    local n, va = debug.info(2, "a")', "    parts[#parts + 1] = tostring(n) .. tostring(va)"]
    lines += ['    return table.concat(parts, ",") .. "|" .. (if type(e) == "string" then strip(e) else type(e))', "end",
              "local function check(x)", "    if x < 0 then", '        error("neg", 0)', "    end", "    return x", "end",
              "local function bad(t)", "    return t.x.y", "end",
              "local function cat(a)", '    return "s" .. a', "end",
              "local function lvl(x)", '    error("lvl", 2)', "end",
              "local function deep(x)", "    return check(x) + 1", "end",
              "local function tbl(x)", "    error({code = x})", "end"]
    lines += known(["check", "bad", "cat", "lvl", "deep", "tbl", "handler", "error", "xpcall", "pcall"])

    def v():
        return str(r.randint(-3, 3))

    calls = [
        lambda: f"print(xpcall(check, handler, {v()}))",
        lambda: f"print(xpcall(deep, handler, {v()}))",
        lambda: f"print(xpcall(bad, handler, {r.choice(['nil', '{}', '{x = false}', '{x = {y = 1}}'])}))",
        lambda: f"print(xpcall(cat, handler, {r.choice(['nil', '1', '{}'])}))",
        lambda: "print(xpcall(lvl, handler, 1))",
        lambda: f"print(xpcall(tbl, handler, {v()}))",
        lambda: f"print(xpcall(function(...) return deep(...) end, handler, {v()}))",
        lambda: f"print(xpcall(function() local r = check({v()}) return r * 2 end, handler))",
        lambda: "print(xpcall(function() return xpcall(bad, handler, nil) end, handler))",
        lambda: f"report(pcall(xpcall, check, handler, {v()}))",
    ]
    body = [r.choice(calls)() for _ in range(r.randint(4, 8))]
    lines += ["local function main()", *block(body, 4), "end"]
    lines += known(["main"]) + ["main()"]
    return lines


FAMILIES = (frames_unrolled, frames_factory, frames_recursion, frames_head, tables_ctor, tables_stores,
            folding_env, pressure_locals, pressure_params)


OBSERVE2 = [
    "function OBS(tag)",
    "    local d = 0",
    '    while debug.info(d + 1, "f") do',
    "        d += 1",
    "    end",
    '    print(tag, who(debug.info(2, "f")), d)',
    "end",
]


def inlinable_helpers(r):
    """Small local functions that O2 inlines into fixed-result call sites; each reports its caller."""
    return [
        "local function h1(x)", '    OBS("h1")', f"    return x + {r.randint(1, 5)}", "end",
        "local function h2(x, y)", "    if x > y then", '        OBS("h2a")', "        return x", "    end",
        '    OBS("h2b")', "    return y", "end",
        "local function h3(x)", "    return h1(x) * 2", "end",
        "local function h4(x, y)", f"    local z = x * {r.randint(2, 4)}", '    OBS("h4")', "    return z - y", "end",
    ]


def call_contexts(r):
    calls = ["h1(v)", "h2(v, 2)", "h3(v)", "h4(v, 1)", "h1(h2(v, 0))", "h2(h1(v), h3(v))"]

    def c():
        return r.choice(calls)

    pool = [
        lambda: f"local a = {c()}\n    print(a)",
        lambda: f"local t = {{{c()}, k = {c()}, [{c()}] = 1}}\n    print(#t, t.k)",
        lambda: f'if {c()} > {r.randint(1, 6)} then\n        OBS("then")\n    end',
        lambda: f"acc += {c()}",
        lambda: f"print(`<{{{c()}}}>`)",
        lambda: f"print({c()}, {c()})",
        lambda: f"local b = {c()} and {c()} or {c()}\n    print(b)",
        lambda: f"for i = 1, {r.randint(1, 3)} do\n        acc += h2(i, v)\n    end",
        lambda: f"box.n = {c()}\n    box.n += {c()}",
        lambda: f"local s = {{n = 1}}\n    s.n *= {c()}\n    print(s.n)",
        lambda: f"local q, w = {c()}, {c()}\n    print(q - w)",
        lambda: f"print(-{c()}, not {c()}, #tostring({c()}))",
    ]
    body = ["local acc = 0", "local box = {n = 0}"]
    for _ in range(r.randint(3, 7)):
        body += r.choice(pool)().split("\n    ")
    body.append(r.choice(["return acc + box.n", f"return {c()}", "return h1(acc)"]))
    return body


def frames_contexts(r):
    lines = [*REPORT, *WHO, *OBSERVE2, *inlinable_helpers(r)]
    lines += ["local function m(v)", *block(call_contexts(r), 4), "end"]
    if r.random() < 0.5:
        lines += ["local function outer(v)", "    local function inner(w)", "        return m(w) + h1(w)", "    end",
                  "    return inner(v)", "end"]
    else:
        lines += ["local function outer(v)", "    return m(v)", "end"]
    lines += known(["h1", "h2", "h3", "h4", "m", "outer"])
    lines += [f"report(pcall(outer, {r.randint(-2, 4)}))", f"print(m({r.randint(-3, 5)}))"]
    return lines


def multret_inlined(r):
    lines = [*REPORT,
             "local function pair(x)", "    return x, x + 1", "end",
             "local function maybe(x)", "    if x > 0 then", "        return x, nil, 3", "    end",
             "    return nil, nil, nil", "end",
             "local function one(x)", "    return x", "end",
             "local function none(x)", "    x += 1", "end",
             "local function swap(a, b)", "    return b, a", "end"]
    producers = ["pair(v)", "maybe(v)", "one(v)", "none(v)", "swap(v, nil)", "swap(nil, v)", "pair(one(v))",
                 "maybe(pair(v))"]

    def p():
        return r.choice(producers)

    pool = [
        lambda: f"local a, b, c = {p()}\n    print(a, b, c)",
        lambda: f"local a, b = {p()}, {p()}\n    print(a, b)",
        lambda: f'print(select("#", {p()}), select("#", ({p()})))',
        lambda: f"print(table.pack({p()}).n, table.pack({p()}, {p()}).n)",
        lambda: f"local t = {{{p()}, {p()}}}\n    print(#t, rawlen(t), t[1], t[2], t[3])",
        lambda: f"print({p()})",
        lambda: f"print(({p()}))",
        lambda: f"local x = ({p()} or 0) + 1\n    print(x)",
        lambda: f"local a, b = swap({p()})\n    print(a, b)",
        lambda: f'print(select("#", swap({p()})), select("#", one({p()})))',
        lambda: f"do\n        local a, b, c, d = {p()}, {p()}\n        print(a, b, c, d)\n    end",
    ]
    body = []
    for _ in range(r.randint(5, 10)):
        body += r.choice(pool)().split("\n    ")
    return lines + ["local function m(v)", *block(body, 4), "end", "m(1)", "m(-1)", "m(0)"]


def closure_sharing(r):
    """Closures that capture only never-reassigned locals may be shared (DUPCLOSURE); others are fresh."""
    decls = [
        ("local k = {v}", True),
        ("local k\n    k = {v}", False),
        ("local k = {v}\n    k = k", False),
        ("local k = nil\n    if flag then\n        k = {v}\n    else\n        k = -{v}\n    end", False),
        ("local k = if flag then {v} else -{v}", True),
        ("local j, k = 0, {v}", True),
        ("local k = {v}\n    k += 0", False),
        ("local k = one({v})", True),
        ("local k\n    do\n        k = {v}\n    end", False),
        ("local k = {v}\n    if false then\n        k = 1\n    end", False),
        ("local k = {v}\n    local function set(x)\n        k = x\n    end", False),
    ]
    decl, _ = r.choice(decls)
    decl = decl.replace("{v}", str(r.randint(1, 9)))
    shape = r.choice(["loop", "factory", "twice"])
    lines = [*REPORT, "local function one(x)", "    return x", "end"]
    body = decl.split("\n    ")
    if shape == "loop":
        body += ["local fs = {}", f"for i = 1, {r.randint(2, 4)} do",
                 r.choice(["    fs[i] = function() return k end", "    fs[i] = function() return k + 1 end",
                           "    local c = k\n        fs[i] = function() return c end",
                           "    local c = i // 9\n        fs[i] = function() return c, k end"]), "end",
                 "print(rawequal(fs[1], fs[2]), fs[1]() == fs[2](), #fs)"]
    elif shape == "factory":
        body += ["local function make()", "    return function()", "        return k", "    end", "end",
                 "local a, b = make(), make()", "print(rawequal(a, b), a(), b())"]
    else:
        body += ["local got = {}", "for i = 1, 2 do", "    got[i] = function(x)", "        return x + k", "    end",
                 "end", "print(rawequal(got[1], got[2]), got[1](1), got[2](2))"]
    lines += ["local function run(flag)", *block([x for line in body for x in line.split("\n    ")], 4), "end",
              "run(true)", "run(false)", "print(rawequal(run, run))"]
    return lines


def coroutine_frames(r):
    lines = [*REPORT, *WHO, *OBSERVE2, *inlinable_helpers(r)]
    steps = r.sample(["v = h1(v)", "v = h2(v, 2)", "v = h3(v)", "v = h4(v, 1)", 'OBS("body")',
                      "v = coroutine.yield(h1(v)) or v", "v = coroutine.yield(h2(v, 0), v) or v"], r.randint(3, 5))
    lines += ["local function body(v)", *block(steps, 4), "    return v, h1(v)", "end"]
    lines += known(["h1", "h2", "h3", "h4", "body"])
    lines += ["local co = coroutine.create(body)"]
    lines += [f"report(coroutine.resume(co, {r.randint(-2, 4)}))" for _ in range(4)]
    lines += ["local w = coroutine.wrap(function(v)", "    local a = h1(v)", "    coroutine.yield(a)",
              "    return h2(a, v)", "end)", f"print(w({r.randint(0, 3)}), w())"]
    return lines


def xpcall_inlined(r):
    lines = [*REPORT, *WHO,
             "local function handler(e)", "    local parts = {}",
             f"    for lv = 1, {r.randint(3, 5)} do", '        parts[#parts + 1] = who(debug.info(lv, "f"))', "    end",
             '    return table.concat(parts, ",") .. "|" .. (if type(e) == "string" then strip(e) else type(e))',
             "end",
             "local function check(x)", "    if x < 0 then", '        error("neg", 0)', "    end", "    return x",
             "end",
             "local function plus(x)", "    return check(x) + 1", "end",
             "local function idx(t)", "    return t.x", "end",
             "local function lvl(x)", "    if x > 1 then", '        error("big", 2)', "    end", "    return x",
             "end"]
    calls = ["check(v)", "plus(v)", "idx(v > 0 and {x = v} or nil)", "lvl(v)", "plus(plus(v))", "check(lvl(v))"]
    body = [f"local r{i} = {r.choice(calls)}" for i in range(r.randint(1, 3))]
    body.append(f"return r0 + {r.randint(1, 4)}")
    lines += ["local function run(v)", *block(body, 4), "end",
              "local function wrap(v)", "    return run(v)", "end"]
    lines += known(["check", "plus", "idx", "lvl", "run", "wrap", "handler", "xpcall", "error"])
    for v in r.sample(range(-2, 4), 3):
        lines.append(r.choice([f"print(xpcall(wrap, handler, {v}))", f"print(xpcall(run, handler, {v}))",
                               f"print(xpcall(function() return run({v}) end, handler))"]))
    return lines


# Seeds from TUNED_START use tuned and new families; earlier seeds keep their original programs.
TUNED_START = 1_000_000
TUNED = (frames_head2, tables_ctor2, tables_stores2, folding_env2, multret_observe, identity_observe,
         coroutine_observe, xpcall_observe)


# Round 2 keeps the productive tuned families and replaces those that found nothing on main.
ROUND2_START = 2_000_000
ROUND2 = (frames_contexts, tables_ctor2, tables_stores2, folding_env2, multret_inlined, closure_sharing,
          coroutine_frames, xpcall_inlined)


def family_for(seed):
    if seed >= ROUND2_START:
        return ROUND2[seed % len(ROUND2)]
    if seed >= TUNED_START:
        return TUNED[seed % len(TUNED)]
    return FAMILIES[seed % len(FAMILIES)]


def gen(seed):
    return "\n".join(family_for(seed)(random.Random(seed))) + "\n"


if __name__ == "__main__":
    run(gen, "fuzz_r5", lambda seed: family_for(seed).__name__, 0)
