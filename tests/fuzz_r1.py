"""fuzz_r1.py -- NEW random program generator + differential checker (2026 session).
Reconstructed after sandbox reset from the conversation (final version: size 14, read-only loop counters).

python fuzz_r1.py BUILD SEED_START COUNT [modes...] [--size N] [--configs O,g;O,g] [--dump SEED]

Programs are deterministic and terminating (bounded loops; loop counters are read-only, type "c"), exercise:
locals / shadowing, closures capturing loop locals (read + write), CLOSEUPVALS on break/continue/return, nested
loops, repeat-until whose condition reads a body local, and/or value regions, comparisons, tables with holes + #t,
constructors split by side effects, multiple returns / varargs, method calls, string interpolation, upvalue writes.
Every observable effect goes through a log that is printed at the end.
"""
import sys, random, time
import harness_r3 as H


class Gen:
    def __init__(self, seed, size):
        self.r = random.Random(seed)
        self.size = size
        self.n = 0
        self.fns = []          # helper function names (number -> number)
        self.mfns = []         # multret function names

    def name(self, p="v"):
        self.n += 1
        return f"{p}{self.n}"

    def num(self, scope):
        r = self.r
        nums = [v for v, t in scope if t in ("n", "c")]
        c = r.randrange(10)
        if nums and c < 5:
            return r.choice(nums)
        if c < 7:
            return str(r.randint(-3, 9))
        if c == 7 and self.fns:
            return f"{r.choice(self.fns)}({self.num_shallow(scope)})"
        if c == 8 and nums:
            return f"({r.choice(nums)} {r.choice(['+', '-', '*', '%'])} {r.randint(1, 5)})"
        if c == 9 and self.mfns:
            return f"(select('#', {r.choice(self.mfns)}({self.num_shallow(scope)})))"
        return str(r.randint(0, 4))

    def num_shallow(self, scope):
        nums = [v for v, t in scope if t in ("n", "c")]
        return self.r.choice(nums) if nums and self.r.random() < 0.6 else str(self.r.randint(0, 5))

    def cond(self, scope):
        r = self.r
        a, b = self.num(scope), self.num(scope)
        base = f"{a} {r.choice(['<', '<=', '>', '>=', '==', '~='])} {b}"
        c = r.randrange(6)
        if c == 0:
            return f"({base}) and ({self.num_shallow(scope)} > {r.randint(0, 4)})"
        if c == 1:
            return f"not ({base}) or {self.num_shallow(scope)} == {r.randint(0, 3)}"
        if c == 2:
            return f"({base}) == ({self.num_shallow(scope)} % 2 == 0)"
        return base

    def value(self, scope):
        r = self.r
        c = r.randrange(8)
        if c == 0:
            return f"({self.cond(scope)}) and {self.num(scope)} or {self.num(scope)}"
        if c == 1:
            return f"if {self.cond(scope)} then {self.num(scope)} else {self.num(scope)}"
        if c == 2:
            return f"#{self.table_expr(scope)}"
        return self.num(scope)

    def table_expr(self, scope):
        r = self.r
        items = []
        for _ in range(r.randint(0, 5)):
            c = r.randrange(5)
            if c == 0:
                items.append("nil")
            elif c == 1:
                items.append(f"k{r.randint(1, 3)} = {self.num(scope)}")
            elif c == 2:
                items.append(f"[{r.randint(1, 6)}] = {self.num(scope)}")
            else:
                items.append(self.num(scope))
        if self.mfns and r.random() < 0.3:
            items.append(f"{r.choice(self.mfns)}({self.num_shallow(scope)})")
        return "{" + ", ".join(items) + "}"

    def block(self, scope, depth, ind, loop):
        out = []
        scope = list(scope)
        for _ in range(self.r.randint(1, max(1, self.size // (depth + 1)))):
            out += self.stmt(scope, depth, ind, loop)
        return out

    def stmt(self, scope, depth, ind, loop):
        r = self.r
        I = "\t" * ind
        nums = [v for v, t in scope if t == "n"]
        c = r.randrange(17 if depth < 3 else 8)
        if c <= 1 or not nums:
            v = self.name()
            scope.append((v, "n"))
            return [f"{I}local {v} = {self.value(scope[:-1])}"]
        if c == 2:
            return [f"{I}{r.choice(nums)} = {self.value(scope)}"]
        if c == 3:
            return [f"{I}{r.choice(nums)} += {self.num(scope)}"]
        if c == 4:
            return [f"{I}log({self.value(scope)})"]
        if c == 5:  # closure capturing a local, stored in F
            v = r.choice(nums)
            w = "w" if r.random() < 0.5 else "r"
            body = f"{v} += 1 return {v}" if w == "w" else f"return {v}"
            return [f"{I}F[#F + 1] = function() {body} end"]
        if c == 6:  # table with holes / ctor split by side effects
            t = self.name("t")
            lines = [f"{I}local {t} = {self.table_expr(scope)}"]
            for _ in range(r.randint(0, 3)):
                k = r.choice([f"{r.randint(1, 6)}", f"\"k{r.randint(1, 3)}\"", f"#{t} + 1"])
                lines.append(f"{I}{t}[{k}] = {self.num(scope)}")
            lines.append(f"{I}log(#{t}, {t}.k1, {t}[2])")
            return lines
        if c == 7 and loop:
            kind = r.choice(["break", "continue"]) if loop != "repeat_nocont" else "break"
            return [f"{I}if {self.cond(scope)} then", f"{I}\t{kind}", f"{I}end"]
        if c in (7, 8):
            lines = [f"{I}if {self.cond(scope)} then"] + self.block(scope, depth + 1, ind + 1, loop)
            for _ in range(r.randint(0, 2)):
                lines += [f"{I}elseif {self.cond(scope)} then"] + self.block(scope, depth + 1, ind + 1, loop)
            if r.random() < 0.5:
                lines += [f"{I}else"] + self.block(scope, depth + 1, ind + 1, loop)
            return lines + [f"{I}end"]
        if c == 9:
            i = self.name("i")
            a, b = r.randint(-1, 2), r.randint(0, 4)
            step = r.choice(["", ", 1", ", 2", ", -1"])
            if step == ", -1":
                a, b = b, a
            inner = scope + [(i, "c")]
            body = self.block(inner, depth + 1, ind + 1, "for")
            if r.random() < 0.6:
                cv = self.name("c")
                body = [f"{I}\tlocal {cv} = {i} * 2", f"{I}\tF[#F + 1] = function() {cv} += {i} return {cv} end"] + body
            return [f"{I}for {i} = {a}, {b}{step} do"] + body + [f"{I}end"]
        if c == 10:
            g = self.name("g")
            n = r.randint(1, 4)
            lines = [f"{I}local {g} = 0", f"{I}while {g} < {n} do", f"{I}\t{g} += 1"]
            lines += self.block(scope + [(g, "c")], depth + 1, ind + 1, "while")
            return lines + [f"{I}end"]
        if c == 11:
            g = self.name("g")
            u = self.name("u")
            n = r.randint(1, 4)
            lines = [f"{I}local {g} = 0", f"{I}repeat", f"{I}\t{g} += 1", f"{I}\tlocal {u} = {g} * 3"]
            if r.random() < 0.5:
                lines.append(f"{I}\tF[#F + 1] = function() return {u} end")
            lines += self.block(scope + [(g, "c"), (u, "n")], depth + 1, ind + 1, "repeat_nocont")
            return lines + [f"{I}until {g} >= {n} or {u} > {r.randint(6, 14)}"]
        if c == 12:
            k, v = self.name("k"), self.name("x")
            body = self.block(scope + [(k, "c"), (v, "n")], depth + 1, ind + 1, "for")
            return [f"{I}for {k}, {v} in {{{self.num(scope)}, {self.num(scope)}, {self.num(scope)}}} do"] + body + [f"{I}end"]
        if c == 13:  # local function with early return in a loop
            f = self.name("f")
            p = self.name("p")
            lines = [f"{I}local function {f}({p})", f"{I}\tfor j = 1, 3 do",
                     f"{I}\t\tlocal q = {p} + j", f"{I}\t\tF[#F + 1] = function() return q end",
                     f"{I}\t\tif q % {r.randint(2, 4)} == 0 then return q, j end", f"{I}\tend",
                     f"{I}\treturn {p}", f"{I}end"]
            v = self.name()
            scope.append((v, "n"))
            return lines + [f"{I}local {v} = {f}({self.num(scope[:-1])})", f"{I}log({f}({self.num(scope[:-1])}))"]
        if c == 14:
            a, b = self.name(), self.name()
            mf = r.choice(self.mfns) if self.mfns else None
            if not mf:
                return [f"{I}log({self.value(scope)})"]
            scope += [(a, "n"), (b, "n")]
            return [f"{I}local {a}, {b} = {mf}({self.num(scope[:-2])})", f"{I}{a} = {a} or 0", f"{I}{b} = {b} or 0",
                    f"{I}log(select('#', {mf}({self.num(scope)})), {mf}({self.num(scope)}))"]
        if c == 15:
            v = r.choice(nums)
            return [f"{I}do", f"{I}\tlocal {v} = {v} + 1", f"{I}\tlog(`s{{{v}}}`)",
                    f"{I}\tF[#F + 1] = function() return {v} end", f"{I}end"]
        if c == 16:
            return [f"{I}O:add({self.num(scope)}):add({self.num(scope)})", f"{I}log(O.v)"]
        return [f"{I}log({self.num(scope)})"]

    def program(self):
        hdr = ["local Lg = {}", "local function log(...)",
               "\tlocal n = select('#', ...)", "\tlocal t = {}",
               "\tfor i = 1, n do t[i] = tostring((select(i, ...))) end",
               "\tLg[#Lg + 1] = table.concat(t, ' ')", "end",
               "local F = {}", "local O = {v = 0}", "function O:add(x) self.v += x return self end"]
        lines = []
        for _ in range(self.r.randint(1, 2)):
            f = self.name("h")
            self.fns.append(f)
            lines += [f"local function {f}(a)", f"\tif a > {self.r.randint(0, 5)} then return a - 1 end",
                      f"\treturn a * 2 + {self.r.randint(0, 3)}", "end"]
        m = self.name("m")
        self.mfns.append(m)
        lines += [f"local function {m}(a, ...)", f"\tif a % 2 == 0 then return a, nil, ... end",
                  "\treturn a + 1, ...", "end"]
        body = self.block([], 0, 0, None)
        tail = ["for i = 1, #F do", "\tlog('F', i, F[i]())", "end",
                "for i = 1, #F do", "\tlog('G', i, F[i]())", "end",
                "print(table.concat(Lg, '\\n'))"]
        return "\n".join(hdr + lines + body + tail) + "\n"


def gen(seed, size=14):
    return Gen(seed, size).program()


def main():
    args = sys.argv[1:]
    size = 14
    cfgs = H.CONFIGS
    if "--size" in args:
        i = args.index("--size"); size = int(args[i + 1]); del args[i:i + 2]
    if "--configs" in args:
        i = args.index("--configs"); cfgs = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]; del args[i:i + 2]
    if "--dump" in args:
        i = args.index("--dump"); print(gen(int(args[i + 1]), size)); return
    build, s0, cnt = args[0], int(args[1]), int(args[2])
    modes = args[3:] or ["normal"]
    decs = {m: H.Decompiler(build, ", forceDispatch=true" if m == "forced" else "") for m in modes}
    if "roblox" in modes:
        _keep, offs = H.code_offsets(open(build).read())
    tally = {}
    t0 = time.time()
    print(f"# fuzz_r1 build={build} seeds={s0}..{s0 + cnt - 1} size={size} modes={modes} configs={len(cfgs)}", flush=True)
    for seed in range(s0, s0 + cnt):
        src = gen(seed, size)
        for O, g in cfgs:
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                tally["badtest"] = tally.get("badtest", 0) + 1
                print(f"BADTEST seed={seed} compile: {bc[1:120]}", flush=True)
                break
            for m, d in decs.items():
                inp = H.roblox_encode(bc, offs(bc)) if m == "roblox" else None
                st, det, _ = H.check(d, src, O, g, bc=bc, decomp_input=inp)
                tally[st] = tally.get(st, 0) + 1
                if st != "pass":
                    print(f"FAIL [{m}] seed={seed} O{O}g{g} {st}: {det[:200]}", flush=True)
    print(f"SUMMARY {dict(sorted(tally.items()))} elapsed={time.time() - t0:.0f}s", flush=True)
    print("# COMPLETE", flush=True)


if __name__ == "__main__":
    main()
