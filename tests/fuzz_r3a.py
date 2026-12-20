"""Control-flow/lifetime differential fuzzer; project tests are imported read-only.

python fuzz_r3a.py BUILD SEED_START COUNT [normal forced roblox] [--configs O,g;O,g] [--dump SEED]

Ten randomized grammars deliberately retain joins, dead stores and register pressure.
Loop counters are not in the synchronous writable-variable pool. Delayed closures may
write captured counters only after every generated main/loop has returned. Unordered iteration writes only
per-key results and commutative integer sums; closures are consumed in sorted-key order.
All generated effects are scalar log entries, printed once after both main invocations.
"""
import os, sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import collections
import random
import time
import harness_r3 as H


HEADER = [
    "local LOG = {}",
    "local function log(...)",
    "\tlocal fields = {}",
    "\tfor i = 1, select('#', ...) do",
    "\t\tlocal v = select(i, ...)",
    "\t\tfields[i] = if type(v) == 'number' then string.format('%.17g', v) else tostring(v)",
    "\tend",
    "\tLOG[#LOG + 1] = table.concat(fields, '|')",
    "end",
    "local function tap(tag, value) log(tag, value) return value end",
    "local function many(value) log('many', value) return value - 1, value + 2, value * 3 end",
    "local function seq(n)",
    "\tlocal at = 0",
    "\treturn function() at += 1 if at <= n then return at, at * 3 end end",
    "end",
    "local function coseq(n)",
    "\treturn coroutine.wrap(function() for k = 1, n do coroutine.yield(k, k * 3) end end)",
    "end",
]
HEADER_LINES = len(HEADER)
FAMILIES = (
    "mixed-loop-tree", "nested-scope-joins", "escaping-upvalue-tower",
    "assignment-evaluation", "side-effecting-branches", "register-pressure",
    "unordered-nested-iteration", "loop-exit-lifetimes", "function-valued-joins",
    "random-lifetime-blocks",
)


class Gen:
    def __init__(self, seed):
        self.seed = seed
        self.r = random.Random(seed)
        self.lines = []
        self.serial = 0

    def emit(self, indent, *lines):
        self.lines.extend("\t" * indent + line for line in lines)

    def name(self, stem):
        self.serial += 1
        return stem + str(self.serial)

    def capture(self, ind, counter, depth=None):
        depth = depth or self.r.randint(2, 3)
        body = self.name("body")
        self.emit(ind, f"local {body} = acc + {counter}")
        self.emit(ind, "F[#F + 1] = function(delta)")
        self.emit(ind + 1, f"local shadow = delta + {body}")
        self.emit(ind + 1, "return function(extra)")
        if depth == 3:
            self.emit(ind + 2, "return function()")
        d = ind + (3 if depth == 3 else 2)
        self.emit(d, f"{body} += delta", "shadow += extra",
                  f"acc += {body} % 3")
        if self.r.random() < .5:
            self.emit(d, f"{counter} += delta")
        self.emit(d, f"return {body} + shadow + {counter}")
        if depth == 3:
            self.emit(ind + 2, "end")
        self.emit(ind + 1, "end")
        self.emit(ind, "end")
        # Every F has the same interface, including the shallower closures.
        self.emit(ind, f"D[#D + 1] = {depth}")

    def small(self, ind, counter):
        r = self.r
        kind = r.randrange(7)
        if kind == 0:
            self.emit(ind, "do", "\tlocal acc = acc + 7",
                      f"\tlocal dead = acc - {r.randint(1, 7)}",
                      "\tdead = 91", "\tdead = acc + 1",
                      "\tlog('shadow', dead)", "end")
        elif kind == 1:
            self.emit(ind, f"acc, carry = carry, acc + {r.randint(1, 4)}")
        elif kind == 2:
            self.emit(ind, f"if {counter} % 2 == 0 then",
                      f"\tcarry = {r.randint(1, 9)}",
                      "\tif arg < 0 then carry = carry + 1 end",
                      "else", "\tacc += 2", "end", "log('join', carry)")
        elif kind == 3:
            self.capture(ind, counter)
        elif kind == 4:
            self.emit(ind, f"acc += (if tap('ifx', {counter} > 1) then "
                      f"(if arg > 0 then 3 else 4) else 2)")
        elif kind == 5:
            self.emit(ind, f"local gone = {counter} + 1",
                      "gone = 100", f"gone = {counter} + 2",
                      "carry = gone", "log('dead', gone)")
        else:
            self.emit(ind, f"log('step', {counter}, acc - carry)")

    def tree(self, ind, depth, outer=None, returns=False):
        r = self.r
        kind = r.randrange(8)
        key, value = self.name("q"), self.name("v")
        if kind == 0:
            a, b, step = r.choice([(1, 2, 1), (2, 1, -1), (0, 1, .5),
                                   (3, 1, -2), (1, 0, 1), (-1, 0, .5)])
            self.emit(ind, f"for {key} = {a}, {b}, {step} do")
        elif kind in (1, 2, 3, 4):
            iterator = {
                1: "ipairs({2, 4, nil, 8})",
                2: "{3, 6}",
                3: f"seq({r.randint(1, 2)})",
                4: f"coseq({r.randint(1, 2)})",
            }[kind]
            self.emit(ind, f"for {key}, {value} in {iterator} do")
        else:
            self.emit(ind, f"local {key} = 0")
            if kind == 5:
                self.emit(ind, f"while {key} < 2 do")
            elif kind == 6:
                self.emit(ind, "while true do")
            else:
                self.emit(ind, "repeat")
            self.emit(ind + 1, f"{key} += 1")
            if kind == 6:
                self.emit(ind + 1, f"if {key} > 2 then break end")
        until_local = self.name("stop")
        if kind == 7:
            self.emit(ind + 1, f"local {until_local} = {key} >= 2")
        self.emit(ind + 1, f"local stamp{self.serial} = {key} + arg")
        self.small(ind + 1, key)
        if depth > 1:
            self.tree(ind + 1, depth - 1, key, returns)
        else:
            self.capture(ind + 1, key)
            self.small(ind + 1, key)
        if returns and r.random() < .5:
            self.emit(ind + 1, f"if arg == {r.choice([3, -2, 50])} and {key} == 2 then",
                      "\treturn acc - arg, carry, F, D", "end")
        self.emit(ind + 1, f"if ({key} + arg) % {r.randint(2, 4)} == 0 then continue end")
        self.emit(ind + 1, f"carry += {key}")
        self.emit(ind + 1, f"if {key} == {r.choice([1, 2, 9])} and carry > 4 then break end")
        self.emit(ind, f"until {until_local}" if kind == 7 else "end")
        self.emit(ind, "log('after-loop', acc, carry)")

    def scope_joins(self, ind):
        r = self.r
        self.emit(ind, f"local joined = {r.randint(20, 40)}", "local partial = -9",
                  "do", "\tlocal joined = tap('old-scope', arg)",
                  "\tlocal spill = joined * 2", "\tlog('spill', spill)", "end",
                  "joined = 400", "joined = -400")
        self.emit(ind, "if tap('choose', arg > 0) then",
                  "\tdo", "\t\tlocal partial = 88", "\t\tlog('inner', partial)", "\tend",
                  "\tjoined = arg + 4", "\tpartial = joined",
                  "elseif tap('choose2', arg == 0) then",
                  "\tjoined = 30", "else", "\tjoined = arg - 5", "end",
                  "log('branch-out', joined, partial)")
        self.emit(ind, "repeat", "\tlocal gate = tap('gate', true)",
                  "\tjoined = arg * 7", "\tif arg < 0 then joined = arg + 11 end",
                  "until gate", "log('repeat-out', joined)")
        self.emit(ind, "while true do", "\tjoined = 72", "\tdo",
                  "\t\tlocal joined = arg + 90", "\t\tlog('shadow2', joined)",
                  "\tend", "\tif arg > 0 then partial = joined break end",
                  "\tjoined = arg * 6", "\tbreak", "end",
                  "for q = 1, (if arg > 0 then 2 else 0) do",
                  "\tif q == 1 then joined = 6 continue end", "\tjoined = 9", "end",
                  "acc, carry = joined, partial", "log('all-joins', acc, carry)")
        self.tree(ind, r.randint(2, 3))

    def upvalue_tower(self, ind):
        r = self.r
        self.emit(ind, "local live = arg", "for q = 1, 3 do",
                  "\tlocal body = q * 10", "\tlocal alias = live",
                  "\tif q % 2 == 0 then", "\t\tlocal live = body",
                  "\t\tF[#F + 1] = function(delta)",
                  "\t\t\treturn function(extra)",
                  "\t\t\t\treturn function()",
                  "\t\t\t\t\tlive += delta", "\t\t\t\t\tbody += extra",
                  "\t\t\t\t\treturn live + body + q", "\t\t\t\tend",
                  "\t\t\tend", "\t\tend", "\t\tD[#D + 1] = 3",
                  "\telse", "\t\tF[#F + 1] = function(delta)",
                  "\t\t\tlocal held = body", "\t\t\treturn function(extra)",
                  "\t\t\t\tlive += delta", "\t\t\t\theld += extra",
                  "\t\t\t\talias += 1", "\t\t\t\treturn held + alias + live + q",
                  "\t\t\tend", "\t\tend", "\t\tD[#D + 1] = 2", "\tend",
                  "\tif q == 1 then live += 2 continue end",
                  f"\tif q == {r.choice([2, 3, 9])} then break end", "end",
                  "do", "\tlocal body, alias = 901, 902",
                  "\tlog('reused', body, alias)", "end")
        self.tree(ind, r.randint(2, 4), returns=True)
        self.emit(ind, "acc += live")

    def assignments(self, ind):
        r = self.r
        self.captured_assign(ind)
        self.emit(ind, "local box = {11, 22, 33}", "local keycalls = 0",
                  "local function key(which)",
                  "\tkeycalls += 1", "\tlog('key', which, keycalls)", "\treturn which", "end",
                  "local function rhs(value)",
                  "\tlog('rhs', value, box[1], box[2])", "\treturn value + keycalls", "end",
                  "local a, b, c = arg, arg + 1, arg + 2")
        for _ in range(r.randint(2, 4)):
            i, j = r.sample([1, 2, 3], 2)
            self.emit(ind, f"box[key({i})], box[key({j})] = box[{j}], box[{i}]",
                      f"box[key({i})] += rhs({r.randint(1, 5)})",
                      "a, b, c = many(a)", "a, b, c = b, c, a + 1",
                      "local idx = 1", "idx, box[idx] = 2, rhs(b)",
                      "log('assign', a, b, c, box[1], box[2], box[3], idx, keycalls)")
        self.tree(ind, r.randint(2, 3))
        self.emit(ind, "acc += a + b + c", "carry += box[1] - box[2]")

    def captured_assign(self, ind):
        r = self.r
        a, b, c = [self.name("cell") for _ in range(3)]
        observe, held, turn = self.name("observe"), self.name("held"), self.name("turn")
        self.emit(ind, f"local {a}, {b}, {c} = arg, arg + {r.randint(1, 4)}, arg + {r.randint(5, 9)}",
                  f"local function {observe}(delta)",
                  f"\tlog('observed-cells', {a}, {b}, {c})")
        if r.random() < .5:
            self.emit(ind + 1, f"{r.choice([a, b, c])} += delta")
        self.emit(ind + 1, f"return {b} + delta")
        self.emit(ind, "end", f"for {turn} = 1, 2 do",
                  f"\tlocal {held} = {r.choice([a, b, c])}",
                  f"\t{b} = {r.randint(6, 12)}",
                  f"\t{c} = {observe}({turn})",
                  f"\t{a} = {held}",
                  f"\tlog('stored-cells', {a}, {b}, {c})", "end",
                  f"acc += {a}", f"carry += {c}")

    def scoped_grid(self, ind):
        r = self.r
        names = [self.name("slot") for _ in range(4)]
        self.emit(ind, "local " + ", ".join(names) + " = arg, arg + 1, arg + 2, arg + 3")
        for _ in range(r.randint(2, 4)):
            a, b, c, d = r.sample(names, 4)
            self.emit(ind, f"{a} = 999", "do",
                      f"\tlocal {a} = {b} + 1", f"\tlog('grid-shadow', {a})", "end",
                      f"if tap('grid-choose', {b} > {r.randint(-1, 4)}) then",
                      f"\t{a}, {c} = {b}, {d} + 1",
                      f"\tif {c} % 2 == 0 then {a} = {c} + 1 end",
                      "else", "\trepeat", "\t\tlocal ready = true",
                      f"\t\t{a} = {c} + {r.randint(1, 4)}",
                      f"\t\t{d} = {a} + 1", "\tuntil ready", "end",
                      f"log('grid-join', {a}, {b}, {c}, {d})")
        self.emit(ind, f"acc += {names[0]}", f"carry += {names[-1]}")

    def branches(self, ind):
        r = self.r
        self.emit(ind, "local joined = arg", "local left = false",
                  "local function test(mark, value)",
                  "\tlog('test', mark, value)", "\treturn value", "end",
                  "for q = 1, 3 do")
        for arm in range(r.randint(5, 8)):
            keyword = "if" if arm == 0 else "elseif"
            value = r.choice([-5, -1, 0, 2, 3, 4, 7, 20])
            self.emit(ind + 1, f"{keyword} test({arm}, arg + q == {value}) then",
                      f"\tjoined = {r.randint(1, 15)}", "\tleft = q == 2")
        self.emit(ind + 1, "else", "\tjoined = q - arg", "end")
        self.emit(ind + 1, "local value = (test('a', left) and tap('b', false)) or "
                  "(test('c', joined > 0) and tap('d', joined)) or tap('e', arg)",
                  "local nextvalue = if test('f', value == arg) then "
                  "(if test('g', q == 2) then joined else arg) "
                  "else (if test('h', value < 0) then q else value)",
                  "if nextvalue > 0 then", "\tdo", "\t\tlocal joined = nextvalue",
                  "\t\tlog('local-join', joined)", "\tend", "\tcarry = nextvalue", "end",
                  "log('bool-out', joined, left, value, nextvalue, carry)")
        self.emit(ind, "end", "acc += joined")
        self.tree(ind, 2)

    def pressure(self, ind):
        n = self.r.randint(166, 180)
        self.emit(ind, "local function crowded(input)")
        for i in range(n):
            self.emit(ind + 1, f"local p{i} = input + {self.r.randint(-9, 19)}")
        self.emit(ind + 1, "local result = 0", "local spare = input",
                  "for outer = 2, 1, -1 do", "\tlocal stamp = outer + input",
                  "\trepeat", "\t\tlocal done = stamp ~= 1000",
                  "\t\tdo", "\t\t\tlocal spare = stamp + 9", "\t\t\tresult += spare",
                  "\t\tend", "\t\tspare = p0 + outer", "\tuntil done",
                  "\tif outer == 2 then spare = p1 continue end",
                  "\tresult += spare", "end")
        # Every local remains live across the entire nested control-flow region.
        for group in range(0, n, 12):
            self.emit(ind + 1, "result += " + " + ".join(f"p{i}" for i in range(group, min(group + 12, n))))
        self.emit(ind + 1, "return result - spare")
        self.emit(ind, "end", "acc = crowded(arg)", "carry = crowded(arg + 1)")

    def unordered(self, ind):
        r = self.r
        loop = r.choice(["pairs(data)", "next, data", "data"])
        self.emit(ind, "local data = {oak = 3, pine = 5, elm = 7}",
                  "local keys = {'elm', 'oak', 'pine'}", "local slots = {}",
                  "local sum = 0", "for outer = 1, 2 do",
                  f"\tfor key, value in {loop} do", "\t\tlocal subtotal = 0",
                  "\t\tfor q, item in ipairs({2, 4, 6}) do",
                  "\t\t\tlocal turn = 0", "\t\t\trepeat", "\t\t\t\tturn += 1",
                  "\t\t\t\tlocal stop = turn == 2", "\t\t\t\tsubtotal += item * value + turn",
                  "\t\t\tuntil stop", "\t\tend", "\t\tsum += subtotal",
                  "\t\tlocal previous = slots[key]", "\t\tlocal body = subtotal + outer",
                  "\t\tslots[key] = function(delta)",
                  "\t\t\tbody += delta",
                  "\t\t\treturn body + value + (if previous then previous(1) else 0)",
                  "\t\tend", "\tend", "end",
                  "for pass = 1, 2 do", "\tfor _, key in ipairs(keys) do",
                  "\t\tlog('unordered-closure', key, slots[key](pass))", "\tend", "end",
                  "log('unordered-sum', sum)", "acc += sum")
        self.tree(ind, 2)

    def exits(self, ind):
        self.emit(ind, "local result = arg", "local partial = -6",
                  "local count = 0", "repeat", "\tcount += 1",
                  "\tlocal untilvalue = count + 1", "\tresult = 90",
                  "\tif count == 1 then result = arg + count continue end",
                  "\tresult = arg * count", "\tif arg < 0 then partial = result break end",
                  "until untilvalue > 3",
                  "log('repeat-join', result, partial)",
                  "local rounds = 0", "while true do", "\trounds += 1",
                  "\tresult = 17", "\tif rounds > 2 then break end",
                  "\tfor inner = 2, 1, -1 do", "\t\tlocal result = inner + rounds",
                  "\t\tif inner == 2 then", "\t\t\tpartial = result", "\t\t\tcontinue",
                  "\t\tend", "\t\tpartial += result", "\tend",
                  "\tif rounds == 1 then result = partial continue end",
                  "\tresult = partial * 2", "end",
                  "log('while-join', result, partial)",
                  "for zero = 1, 0 do result = 100 end",
                  "for outer = 0, 1, 0.5 do", "\tdo", "\t\tlocal result = outer + 3",
                  "\t\tlog('shadowed-result', result)", "\tend",
                  "\tif outer == 0 then result = 8 continue end", "\tresult += outer",
                  "end", "acc, carry = result, partial")
        self.tree(ind, self.r.randint(2, 3), returns=True)

    def function_joins(self, ind):
        self.emit(ind, "local chosen", "local payload = arg",
                  "if arg > 0 then", "\tlocal payload = arg + 4",
                  "\tchosen = function(delta) payload += delta return payload, nil, 'positive' end",
                  "else", "\tchosen = function(delta) payload -= delta return payload, false, 'negative' end",
                  "end", "log('chosen1', chosen(2))", "log('chosen2', chosen(3))",
                  "local function find(limit)",
                  "\tlocal saved", "\tlocal state = -1",
                  "\tfor q = 1, 3 do", "\t\tlocal per = q * 10",
                  "\t\tlocal tick = 0", "\t\twhile tick < 2 do", "\t\t\ttick += 1",
                  "\t\t\tlocal copy = tick", "\t\t\tlocal f",
                  "\t\t\tif tick == 1 then",
                  "\t\t\t\tf = function() per += 1 return per + copy + q end",
                  "\t\t\telse", "\t\t\t\tf = function() per -= 1 return per - copy - q end",
                  "\t\t\tend", "\t\t\tsaved = f", "\t\t\tstate = q + tick",
                  "\t\t\tif state >= limit then return f, state end", "\t\tend", "\tend",
                  "\treturn saved, state", "end",
                  f"local selected, where = find({self.r.choice([2, 3, 4, 8])})",
                  "log('selected', where, selected(), selected(), payload)")
        self.tree(ind, 2, returns=True)

    def random_blocks(self, ind):
        self.emit(ind, "local selected = -1", "local guard = arg")
        for k in range(self.r.randint(3, 6)):
            kind = self.r.randrange(6)
            if kind == 0:
                self.emit(ind, "do", "\tlocal guard = guard + 10",
                          "\tlog('old-web', guard)", "end", f"selected = {k}",
                          "if tap('write?', arg > 0) then",
                          "\tselected = arg + 20", "\tdo",
                          "\t\tlocal guard = selected * 2", "\t\tlog('guard', guard)",
                          "\tend", "else", "\tselected = arg - 20", "end",
                          "log('new-web', selected)")
            elif kind == 1:
                self.emit(ind, "repeat", "\tlocal ready = true", "\tselected = guard + 1",
                          "\tif arg == 3 then guard = selected + 1 end", "until ready",
                          "log('one-trip', selected, guard)")
            elif kind == 2:
                self.tree(ind, self.r.randint(2, 4), returns=True)
            elif kind == 3:
                self.small(ind, "arg")
            elif kind == 4:
                self.captured_assign(ind)
            else:
                self.scoped_grid(ind)
        self.emit(ind, "acc += selected", "carry += guard")

    def program(self):
        self.lines = list(HEADER)
        self.emit(0, f"-- seed {self.seed}; family {FAMILIES[self.seed % len(FAMILIES)]}",
                  "local function main(arg)", "\tlocal acc, carry = arg + 1, arg - 1",
                  "\tlocal F, D = {}, {}")
        family = self.seed % len(FAMILIES)
        if family == 0:
            self.tree(1, self.r.randint(2, 4), returns=True)
        else:
            (self.scope_joins, self.upvalue_tower, self.assignments, self.branches,
             self.pressure, self.unordered, self.exits, self.function_joins,
             self.random_blocks)[family - 1](1)
        self.emit(1, "return acc - arg, carry, F, D")
        self.emit(0, "end", "for _, argument in ipairs({3, -2}) do",
                  "\tlocal result, carry, F, D = main(argument)",
                  "\tlog('returned', argument, result, carry, #F)",
                  "\tlocal ready = {}",
                  "\tfor q = 1, #F do",
                  "\t\tlocal level2 = F[q](q % 3 + 1)",
                  "\t\tif D[q] == 3 then",
                  "\t\t\tready[q] = level2(2)",
                  "\t\telse", "\t\t\tready[q] = function() return level2(2) end", "\t\tend",
                  "\tend",
                  "\tfor round = 1, 2 do",
                  "\t\tfor q = 1, #ready do log('closed', round, q, ready[q]()) end",
                  "\tend", "end", "print(table.concat(LOG, '\\n'))")
        return "\n".join(self.lines) + "\n"


def gen(seed):
    return Gen(seed).program()


def mismatch_excerpt(bc, text, O, g):
    _, expected = H.run_bytecode(bc)
    _, actual = H.run_bytecode(H.compile_src(text, O, g))
    left, right = expected.splitlines(), actual.splitlines()
    for at in range(max(len(left), len(right))):
        a = left[at] if at < len(left) else "<end>"
        b = right[at] if at < len(right) else "<end>"
        if a != b:
            return f"trace line {at + 1}: expected {a!r} got {b!r}"
    return "trace terminator differs"


def main():
    args = sys.argv[1:]
    configs = H.CONFIGS
    if "--configs" in args:
        at = args.index("--configs")
        configs = [tuple(map(int, item.split(","))) for item in args[at + 1].split(";")]
        del args[at:at + 2]
    if "--dump" in args:
        at = args.index("--dump")
        print(gen(int(args[at + 1])), end="")
        return
    build, start, count = args[0], int(args[1]), int(args[2])
    modes = args[3:] or ["normal"]
    if not set(modes) <= {"normal", "forced", "roblox"}:
        raise SystemExit("modes must be normal, forced, roblox")
    decs = {mode: H.Decompiler(build, ", forceDispatch=true" if mode == "forced" else "") for mode in modes}
    if "roblox" in modes:
        keep, offsets = H.code_offsets(open(build).read())
        plain_dec = decs.get("normal") or H.Decompiler(build)
    tallies = {mode: collections.Counter() for mode in modes}
    fallback = 0
    start_time = time.monotonic()
    print(f"# fuzz_r3a build={build} seeds={start}..{start + count - 1} "
          f"configs={configs} modes={modes} header_lines={HEADER_LINES}", flush=True)
    for seed in range(start, start + count):
        src = gen(seed)
        for O, g in configs:
            bc = H.compile_src(src, O, g)
            plain_text = None
            encoded = H.roblox_encode(bc, offsets(bc)) if "roblox" in modes and bc[:1] != b"\0" else None
            for mode in modes:
                status, detail, text = H.check(decs[mode], src, O, g, bc=bc,
                                                decomp_input=encoded if mode == "roblox" else None)
                if mode == "normal":
                    plain_text = text
                    fallback += int(bool(text and "state machine" in text))
                if mode == "roblox" and status == "pass":
                    if plain_text is None:
                        ok, plain_text, _ = plain_dec.decompile(bc)
                    note = "-- note: 24 trailing bytes after the chunk were ignored\n"
                    if text.removeprefix(note) != plain_text:
                        status, detail = "roblox_diff", "encoded output differs from plain"
                tallies[mode][status] += 1
                if status != "pass":
                    if status == "mismatch" and text:
                        detail = mismatch_excerpt(bc, text, O, g)
                    print(f"FAIL [{mode}] seed={seed} O{O}g{g} {status}: {detail[:240]}", flush=True)
        if (seed - start + 1) % 25 == 0:
            print(f"# progress seeds={seed - start + 1}/{count} elapsed={time.monotonic() - start_time:.1f}s", flush=True)
    all_counts = collections.Counter()
    for mode, tally in tallies.items():
        all_counts.update(tally)
        print(f"SUMMARY [{mode}] pass {tally['pass']}/{sum(tally.values())} {dict(sorted(tally.items()))}", flush=True)
    print(f"SUMMARY {dict(sorted(all_counts.items()))} normal-mode state-machine fallbacks={fallback} "
          f"elapsed={time.monotonic() - start_time:.1f}s", flush=True)
    print("# COMPLETE", flush=True)


if __name__ == "__main__":
    main()
