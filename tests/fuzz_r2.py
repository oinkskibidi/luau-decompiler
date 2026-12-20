"""fuzz_r2.py -- NEW harder random program generator (2026 session).

python fuzz_r2.py BUILD SEED_START COUNT [modes...] [--configs O,g;O,g] [--dump SEED]

Features beyond fuzz_r1: metatables (__index/__newindex/__call/__add/__eq/__lt/__le/__concat/__len), string methods
and formatting, varargs + select/table.pack/table.unpack, multiple assignment / swaps, compound assignment with
side-effecting keys, nested closures 2 levels deep with upvalue writes, local recursion, custom iterator functions,
coroutine.wrap generators, pcall/error with values, numeric for with negative / fractional steps, while loops with
call-heavy and/or conditions, early returns from nested loops, table.insert/remove/sort, integer division / pow /
negative modulo, string comparisons, long elseif chains.
All output is deterministic: pairs() loops only accumulate order-independent results (sum / count / sorted keys).
"""
import sys, random, time
import harness_r3 as H


class Gen:
    def __init__(self, seed):
        self.r = random.Random(seed)
        self.n = 0

    def nm(self, p="x"):
        self.n += 1
        return f"{p}{self.n}"

    def num(self, vs):
        r = self.r
        if vs and r.random() < 0.6:
            return r.choice(vs)
        return str(r.choice([0, 1, 2, 3, 5, 7, -1, -4, 10, 2.5]))

    def cond(self, vs):
        r = self.r
        a, b = self.num(vs), self.num(vs)
        c = f"{a} {r.choice(['<', '<=', '>', '>=', '==', '~='])} {b}"
        k = r.randrange(5)
        if k == 0:
            return f"({c}) and T({self.num(vs)}) ~= nil"
        if k == 1:
            return f"not ({c}) or T(false)"
        if k == 2:
            return f"({c}) == ({self.num(vs)} % 2 == 0)"
        return c

    # ---- statements -------------------------------------------------------------------------------------
    def block(self, vs, depth, ind, inloop, infunc):
        out = []
        vs = list(vs)
        for _ in range(self.r.randint(1, 4 if depth < 2 else 2)):
            out += self.stmt(vs, depth, ind, inloop, infunc)
        return out

    def stmt(self, vs, depth, ind, inloop, infunc):
        r = self.r
        I = "\t" * ind
        k = r.randrange(26 if depth < 3 else 12)
        if k == 0 or not vs:
            v = self.nm()
            vs.append(v)
            return [f"{I}local {v} = {self.num(vs[:-1])}"]
        if k == 1:
            a = r.choice(vs)
            return [f"{I}{a} = ({a} + {self.num(vs)}) % 97"]
        if k == 2:  # swap / multiple assignment
            if len(vs) >= 2:
                a, b = r.sample(vs, 2)
                return [f"{I}{a}, {b} = {b}, {a} + 1", f"{I}log({a}, {b})"]
            return [f"{I}log({vs[0]})"]
        if k == 3:  # compound assignment with side-effecting key: key evaluated once
            return [f"{I}CT[K({r.randint(1, 3)})] += {self.num(vs)}", f"{I}log(CT[1], CT[2], CT[3], KC)"]
        if k == 4:  # arithmetic corners
            a = r.choice(vs)
            return [f"{I}log({a} // 3, {a} % -3, -{a} % 4, 2 ^ ({a} % 4), math.floor({a} / 2))"]
        if k == 5:  # string ops
            a = r.choice(vs)
            return [f"{I}local s{self.n} = string.format('%d-%s', math.floor({a}), tostring({a} > 2))",
                    f"{I}log(s{self.n}:upper(), #s{self.n}, s{self.n}:sub(1, 2) .. '|' .. s{self.n}:rep(2, ','), "
                    f"s{self.n} < 'm')"]
        if k == 6:  # metatable object ops
            a = r.choice(vs)
            return [f"{I}local o{self.n} = V({a}) + V(2)",
                    f"{I}log(o{self.n}.n, #o{self.n}, o{self.n} == V({a} + 2), V(1) < o{self.n}, "
                    f"o{self.n} <= V(1), tostring(o{self.n} .. 'x'), o{self.n}(3), o{self.n}.missing)"]
        if k == 7:  # varargs
            a = r.choice(vs)
            return [f"{I}log(VA({a}, nil, 3))", f"{I}log(select('#', VA()), select(-1, 1, 2, {a}))",
                    f"{I}local p{self.n} = table.pack(VA({a}, {a}))", f"{I}log(p{self.n}.n, table.unpack(p{self.n}, 1, p{self.n}.n))"]
        if k == 8:  # pcall / error
            a = r.choice(vs)
            return [f"{I}local ok{self.n}, e{self.n} = pcall(function(z) if z > 3 then error({{code = z}}) end "
                    f"return z * 2 end, {a})",
                    f"{I}log(ok{self.n}, type(e{self.n}) == 'table' and e{self.n}.code or e{self.n})"]
        if k == 9:  # table library
            t = self.nm("t")
            return [f"{I}local {t} = {{{self.num(vs)}, {self.num(vs)}, {self.num(vs)}}}",
                    f"{I}table.insert({t}, 1, {self.num(vs)})", f"{I}table.insert({t}, {self.num(vs)})",
                    f"{I}log(table.remove({t}), #{t})",
                    f"{I}table.sort({t}, function(a, b) return a > b end)", f"{I}log(table.concat({t}, ','))"]
        if k == 10 and inloop:
            return [f"{I}if {self.cond(vs)} then", f"{I}\t{r.choice(['break', 'continue'])}", f"{I}end"]
        if k == 11 and infunc:
            return [f"{I}if {self.cond(vs)} then", f"{I}\treturn {self.num(vs)}, 'early'", f"{I}end"]
        if k in (10, 11, 12):  # if / long elseif chains
            out = [f"{I}if {self.cond(vs)} then"] + self.block(vs, depth + 1, ind + 1, inloop, infunc)
            for _ in range(r.choice([0, 0, 1, 2, 5])):
                out += [f"{I}elseif {self.cond(vs)} then"] + self.block(vs, depth + 1, ind + 1, inloop, infunc)
            if r.random() < 0.5:
                out += [f"{I}else"] + self.block(vs, depth + 1, ind + 1, inloop, infunc)
            return out + [f"{I}end"]
        if k == 13:  # numeric for with odd steps
            i = self.nm("i")
            a, b, st = r.choice([(1, 3, 1), (3, 1, -1), (0, 1, 0.5), (5, 1, -2), (1, 0, 1)])
            body = self.block(vs + [i], depth + 1, ind + 1, True, infunc)
            return [f"{I}for {i} = {a}, {b}, {st} do"] + body + [f"{I}end"]
        if k == 14:  # while with call-heavy condition
            w = self.nm("w")
            body = self.block(vs + [w], depth + 1, ind + 1, True, infunc)
            return [f"{I}local {w} = 0", f"{I}while T({w} < {r.randint(1, 3)}) and ({w} >= 0 or T(nil)) do",
                    f"{I}\t{w} += 1"] + body + [f"{I}end"]
        if k == 15:  # repeat with body local in until
            w, u = self.nm("w"), self.nm("u")
            body = self.block(vs + [w], depth + 1, ind + 1, False, infunc)
            return [f"{I}local {w} = 0", f"{I}repeat", f"{I}\t{w} += 1", f"{I}\tlocal {u} = {w} * 2"] + body + \
                   [f"{I}until {u} >= {r.randint(2, 6)}"]
        if k == 16:  # nested closures, upvalue writes 2 levels deep
            c = self.nm("c")
            a = r.choice(vs)
            return [f"{I}local {c} = 0",
                    f"{I}local function mk{self.n}(base)",
                    f"{I}\treturn function(d) return function() {c} += d base += 1 return base + {c} end end",
                    f"{I}end",
                    f"{I}local g{self.n} = mk{self.n}({a})(2)",
                    f"{I}log(g{self.n}(), g{self.n}(), {c})"]
        if k == 17:  # local recursion
            f = self.nm("rec")
            return [f"{I}local function {f}(n) if n <= 1 then return 1 end return n * {f}(n - 1) end",
                    f"{I}log({f}({r.randint(1, 6)}))"]
        if k == 18:  # custom iterator
            it = self.nm("it")
            body = self.block(vs + [f"{it}a"], depth + 1, ind + 1, True, infunc)
            return [f"{I}for {it}a, {it}b in RANGE({r.randint(0, 3)}) do", f"{I}\tlog({it}a, {it}b)"] + body + [f"{I}end"]
        if k == 19:  # coroutine generator
            g = self.nm("co")
            return [f"{I}local {g} = coroutine.wrap(function(a) for q = 1, 3 do a = coroutine.yield(a + q) end return 'done' end)",
                    f"{I}log({g}(1), {g}(10), {g}(100), {g}(0))"]
        if k == 20:  # pairs, order-independent
            t = self.nm("h")
            return [f"{I}local {t} = {{a = {self.num(vs)}, b = 2, [3] = 4, {self.num(vs)}}}",
                    f"{I}local sum{self.n}, cnt{self.n} = 0, 0",
                    f"{I}for k, v in pairs({t}) do",
                    f"{I}\tif type(v) == 'number' then sum{self.n} += v end",
                    f"{I}\tcnt{self.n} += 1",
                    f"{I}end",
                    f"{I}log(sum{self.n}, cnt{self.n})"]
        if k == 21:  # ipairs with holes, stops at first nil
            t = self.nm("arr")
            return [f"{I}local {t} = {{1, 2, nil, 4}}", f"{I}for i, v in ipairs({t}) do log('ip', i, v) end",
                    f"{I}for _, v in ipairs({{{self.num(vs)}}}) do log('one', v) end"]
        if k == 22:  # function with nested loops and early return
            f = self.nm("find")
            return [f"{I}local function {f}(lim)",
                    f"{I}\tfor a = 1, 3 do",
                    f"{I}\t\tfor b = 1, 3 do",
                    f"{I}\t\t\tif a * b >= lim then return a, b end",
                    f"{I}\t\tend",
                    f"{I}\tend",
                    f"{I}\treturn nil",
                    f"{I}end",
                    f"{I}log({f}({r.randint(1, 10)}))"]
        if k == 23:  # and/or value expressions
            a, b = r.choice(vs), self.num(vs)
            return [f"{I}log({a} > 2 and 'big' or 'small', T(nil) or {b}, T(false) and 1, ({a} > 0 or nil) and {b})"]
        if k == 24:  # __newindex / __index proxy with logging
            return [f"{I}PX.k{self.n} = {self.num(vs)}", f"{I}log(PX.k{self.n}, rawget(PX, 'k{self.n}'), PL[#PL])"]
        if k == 25:  # string building in loop
            s = self.nm("str")
            return [f"{I}local {s} = ''", f"{I}for q = 1, {r.randint(1, 4)} do {s} ..= tostring(q) end", f"{I}log({s}, #{s})"]
        return [f"{I}log({self.num(vs)})"]

    def program(self):
        hdr = [
            "local LOG = {}",
            "local function log(...)",
            "\tlocal n = select('#', ...)",
            "\tlocal t = {}",
            "\tfor i = 1, n do local v = select(i, ...) t[i] = type(v) == 'number' and string.format('%.6g', v) or tostring(v) end",
            "\tLOG[#LOG + 1] = table.concat(t, ' ')",
            "end",
            "local function T(x) LOG[#LOG + 1] = 'T' .. tostring(x) return x end",
            "local KC = 0",
            "local function K(k) KC += 1 return k end",
            "local CT = {0, 0, 0}",
            "local VM = {}",
            "VM.__index = function(t, k) return 'idx:' .. tostring(k) end",
            "VM.__add = function(a, b) return setmetatable({n = a.n + b.n}, VM) end",
            "VM.__eq = function(a, b) return a.n == b.n end",
            "VM.__lt = function(a, b) return a.n < b.n end",
            "VM.__le = function(a, b) return a.n <= b.n end",
            "VM.__concat = function(a, b) return 'V' .. tostring(a.n) .. tostring(b) end",
            "VM.__len = function(a) return a.n * 10 end",
            "VM.__call = function(a, x) return a.n + x end",
            "local function V(n) return setmetatable({n = n}, VM) end",
            "local function VA(...) return select('#', ...), ... end",
            "local function RANGE(n) local i = 0 return function() i += 1 if i <= n then return i, i * i end end end",
            "local PL = {}",
            "local PX = setmetatable({}, {__newindex = function(t, k, v) PL[#PL + 1] = k rawset(t, k, v) end})",
        ]
        body = []
        for _ in range(self.r.randint(3, 7)):
            body += self.stmt([], 0, 0, False, False)
        # one function wrapper so early returns are exercised
        fn = ["local function main(a0)"] + self.block(["a0"], 0, 1, False, True) + ["\treturn a0", "end",
              "log(main(3))", "log(main(-2))"]
        tail = ["print(table.concat(LOG, '\\n'))"]
        return "\n".join(hdr + body + fn + tail) + "\n"


def gen(seed):
    return Gen(seed).program()


def main():
    args = sys.argv[1:]
    cfgs = H.CONFIGS
    if "--configs" in args:
        i = args.index("--configs"); cfgs = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]; del args[i:i + 2]
    if "--dump" in args:
        i = args.index("--dump"); print(gen(int(args[i + 1]))); return
    build, s0, cnt = args[0], int(args[1]), int(args[2])
    modes = args[3:] or ["normal"]
    decs = {m: H.Decompiler(build, ", forceDispatch=true" if m == "forced" else "") for m in modes}
    if "roblox" in modes:
        _keep, offs = H.code_offsets(open(build).read())
    tally = {}
    fallback = 0
    t0 = time.time()
    print(f"# fuzz_r2 build={build} seeds={s0}..{s0 + cnt - 1} modes={modes} configs={len(cfgs)}", flush=True)
    for seed in range(s0, s0 + cnt):
        src = gen(seed)
        for O, g in cfgs:
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                tally["badtest"] = tally.get("badtest", 0) + 1
                print(f"BADTEST seed={seed} compile: {bc[1:120]}", flush=True)
                break
            for m, d in decs.items():
                inp = H.roblox_encode(bc, offs(bc)) if m == "roblox" else None
                st, det, text = H.check(d, src, O, g, bc=bc, decomp_input=inp)
                if m == "normal" and text and "state machine" in text:
                    fallback += 1
                tally[st] = tally.get(st, 0) + 1
                if st != "pass":
                    print(f"FAIL [{m}] seed={seed} O{O}g{g} {st}: {det[:200]}", flush=True)
    print(f"SUMMARY {dict(sorted(tally.items()))} normal-mode state-machine fallbacks={fallback} elapsed={time.time() - t0:.0f}s", flush=True)
    print("# COMPLETE", flush=True)


if __name__ == "__main__":
    main()
