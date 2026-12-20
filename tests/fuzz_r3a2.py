"""Harder deterministic control-flow/lifetime generator; the original is unchanged.

CLI: python fuzz_r3a2.py BUILD START COUNT [normal forced roblox]
     python fuzz_r3a2.py --dump SEED

Sixteen families combine bounded 3-4-deep loops, late repeat-condition locals,
side-effecting conditions, escaping closures, nested varargs, observable assignment
order, sparse generalized iteration, scope/register reuse and 150-199 live locals.
No traversal-order-sensitive observations occur in the sparse iteration family.
Delayed closures only write loop counters after main has returned.
Iteration edges include protected/inherited metatables, callable tables, and numeric
string for-loop bounds. gen(seed, safe_edges=True) provides source-side controls for
triage; campaigns never enable it, and original/control traces must be checked.
"""
import sys

sys.dont_write_bytecode = True
import collections
import json
import textwrap
import time
import fuzz_r3a as OLD

H = OLD.H
HEADER = OLD.HEADER + [
    "local function predicate(tag, value) log(tag, value) return value end",
    "local probe = {calls = 0}",
    "function probe:check(tag, value)",
    "\tself.calls += 1",
    "\tlog(tag, value, self.calls)",
    "\treturn value",
    "end",
]
HEADER_LINES = len(HEADER)
FAMILIES = (
    "deep-mixed-control", "late-repeat-locals", "effectful-while",
    "nested-varargs", "observable-assignment", "sparse-generalized-iteration",
    "shadow-register-reuse", "near-local-limit", "long-mixture",
    "early-return-captures", "large-short-circuit", "method-metamethod-conditions",
    "protected-iterator", "inherited-metatable-lookup", "callable-iterator",
    "numeric-for-coercion",
)


class Gen(OLD.Gen):
    def __init__(self, seed, safe_edges=False):
        super().__init__(seed)
        self.safe_edges = safe_edges

    def block(self, ind, source, **values):
        source = textwrap.dedent(source).strip("\n")
        for key, value in values.items():
            source = source.replace("~" + key + "~", str(value))
        for line in source.splitlines():
            spaces = len(line) - len(line.lstrip(" "))
            assert spaces % 4 == 0, line
            self.emit(ind + spaces // 4, line.lstrip(" "))

    def hard_tree(self, ind, depth=4, returns=False):
        r = self.r
        kind = r.randrange(7)
        key, value = self.name("turn"), self.name("item")
        if kind == 0:
            self.emit(ind, f"for {key} = 1, {r.choice([2, 3])} do")
        elif kind == 1:
            self.emit(ind, f"for {key} = 3, 1, -1 do")
        elif kind in (2, 3, 4):
            expr = {2: "ipairs({2, 4})", 3: "seq(2)", 4: "coseq(2)"}[kind]
            self.emit(ind, f"for {key}, {value} in {expr} do")
        else:
            self.emit(ind, f"local {key} = 0")
            if kind == 5:
                self.emit(ind, f"while probe:check(`while={{{key}}}`, {key} < 2) do")
            else:
                self.emit(ind, "repeat")
            self.emit(ind + 1, f"{key} += 1")
        self.emit(ind + 1, f"local shadow = shadow + {key}",
                  f"if {key} % 2 == 0 then",
                  "\tdo", "\t\tlocal shadow = shadow + 100",
                  "\t\tlog('nested-shadow', shadow)", "\tend",
                  "\tcarry += 1", "else", "\tacc -= 1", "end")
        stop = self.name("late")
        if kind == 6:
            self.emit(ind + 1, f"local {stop} = {key} >= 2")
        self.capture(ind + 1, key, depth=3)
        if depth > 1:
            self.hard_tree(ind + 1, depth - 1, returns)
        else:
            self.emit(ind + 1, "acc, carry = carry, acc + shadow",
                      "log('leaf', acc, carry, shadow)")
        if returns and r.random() < .55:
            self.emit(ind + 1, f"if arg == {r.choice([3, -2, 99])} and {key} == 2 then",
                      "\treturn acc, carry, F, D", "end")
        self.emit(ind + 1, f"if ({key} + arg) % {r.choice([3, 4, 5])} == 0 then continue end",
                  f"carry += {key}",
                  f"if {key} == {r.choice([2, 3, 90])} and shadow > 0 then break end")
        self.emit(ind, f"until probe:check('late-until', {stop})" if kind == 6 else "end")
        self.emit(ind, "log('deep-exit', acc, carry)")

    def late_repeat(self, ind):
        self.block(ind, """
            local count = 0
            repeat
                count += 1
                local shadow = arg + count
                if predicate('before-late', count % 2 == 0) then
                    if arg > 0 then
                        shadow += 7
                    else
                        local shadow = shadow - 20
                        log('repeat-shadow', shadow)
                    end
                else
                    carry = shadow
                end
                local ready = count >= ~limit~
                local body = shadow
                F[#F + 1] = function(delta)
                    local shadow = body + delta
                    return function(...)
                        local extra = select(1, ...)
                        return function()
                            body += extra
                            shadow += delta
                            ready = not ready
                            return body + shadow + count + (if ready then 1 else 0)
                        end
                    end
                end
                D[#D + 1] = 3
                if count == 1 then continue end
                acc += body
                if count == 8 then break end
            until probe:check(`repeat {count}`, ready) and predicate('until-tail', body ~= 9000)
            do
                local ready, body, shadow = 90, 91, 92
                log('reused-late', ready, body, shadow)
            end
            carry += count
        """, limit=self.r.choice([2, 3, 4]))

    def effectful_while(self, ind):
        self.block(ind, """
            local calls, cursor = 0, 0
            local function advance(mark, max)
                calls += 1
                cursor += 1
                log(mark, calls, cursor)
                if cursor > max then return nil end
                return cursor
            end
            while (arg > 0 and advance('left', ~limit~) or advance('right', ~limit~))
                and probe:check(`cursor {cursor}`, cursor < 7) do
                local body = cursor + carry
                if predicate('while-if', cursor % 2 == 0) then
                    local shadow = body + 5
                    carry += shadow
                elseif probe:check(`elseif {cursor}`, arg < 0) then
                    carry -= body
                end
                F[#F + 1] = function(delta)
                    return function(extra)
                        return function()
                            body += delta
                            calls += extra
                            return body + calls + cursor
                        end
                    end
                end
                D[#D + 1] = 3
                for middle = 1, 2 do
                    local round = 0
                    repeat
                        round += 1
                        if round == 1 then
                            local body = middle + cursor
                            acc += body
                        end
                        local ready = round == 2
                        if middle == 1 then continue end
                        acc -= round
                    until ready
                    if middle == 1 then continue end
                    carry += middle
                end
                if cursor == 1 then continue end
                if cursor == 5 then break end
                log('while-body', body)
            end
            log('while-final', calls, cursor, acc, carry)
        """, limit=self.r.choice([2, 3, 4]))

    def nested_varargs(self, ind):
        self.block(ind, """
            local function outer(first, ...)
                local saved = table.pack(...)
                local shadow = select('#', ...)
                log('outer-argc', shadow, select(2, ...))
                return function(delta, ...)
                    local more = table.pack(...)
                    local count = select('#', ...)
                    local body = first + delta
                    log('middle-argc', count, ...)
                    return function(extra, ...)
                        local shadow = shadow + select('#', ...)
                        first += extra
                        body += count
                        saved[1] = saved[1] + extra
                        more[2] = (more[2] or 0) + delta
                        log('inner-argc', shadow, select('#', ...), ...)
                        return body + first, saved.n, more.n, nil, more[2], ...
                    end
                end
            end
            local stage = outer(arg, 8, nil, 'outer-tail', nil)
            local chosen = stage(~delta~, nil, 5, false, nil)
            local a, n, m, hole, value = chosen(2, false, nil, 'first', nil)
            log('five-results', a, n, m, hole, value)
            log('all-results', chosen(3, nil, 'second', nil))
            local function relay(...)
                local n = select('#', ...)
                if n > 2 then
                    return select(2, ...)
                end
                return ...
            end
            local packed = {arg, nil, relay(90, arg, nil, ~delta~)}
            packed[7] = arg + 9
            log('sparse-varargs', #packed, packed[1], packed[3], packed[4], packed[5], packed[7])
            log('relay-count', select('#', relay(false, nil, 7, nil)))
            acc += a + value
            carry += n + m
        """, delta=self.r.randint(1, 6))

    def observable_assignment(self, ind):
        self.captured_assign(ind)
        self.block(ind, """
            local a, b, c = arg, arg + 2, arg + 4
            local effects = 0
            local storage = {10, 20, 30}
            local box = setmetatable({}, {
                __index = function(_, key)
                    effects += 1
                    log('read-field', key, a, b, c, effects)
                    return storage[key]
                end,
                __newindex = function(_, key, value)
                    effects += 1
                    log('write-field', key, value, a, b, c, effects)
                    storage[key] = value
                end,
            })
            local function key(index)
                effects += 1
                log('lvalue-key', index, a, b, c, effects)
                return index
            end
            local function values(delta)
                log('observe-assignment', a, b, c)
                ~cell~ += delta
                return b + delta, c - delta, nil
            end
            for turn = 1, 2 do
                a, box[key(1)], c = b, values(turn), a
                box[key(2)], b, box[key(3)] = values(turn + 1)
                a, b, c = b, values(turn + 2)
                box[key(1)] += values(turn)
                local old = a
                c = values(turn + 3)
                a = old
                log('assignment-done', a, b, c, storage[1], storage[2], storage[3], effects)
            end
            acc += a + b + c
            carry += effects
        """, cell=self.r.choice(["a", "b", "c"]))

    def sparse_iteration(self, ind):
        iterator = self.r.choice(["data", "pairs(data)", "next, data"])
        self.block(ind, """
            local data = {[1] = arg, [3] = arg + 2, [7] = arg + 5, red = 4, blue = 9}
            local keys = {'blue', 'red', 1, 3, 7}
            local slots = {}
            local total = 0
            for outer = 1, 2 do
                for key, value in ~iterator~ do
                    local body = value
                    for inner = 2, 1, -1 do
                        local count = 0
                        while count < 2 do
                            count += 1
                            local shadow = value + count + inner
                            if count == 1 then
                                body += shadow
                                continue
                            end
                            body -= shadow
                        end
                    end
                    total += body
                    local previous = slots[key]
                    slots[key] = function(delta)
                        body += delta
                        value += 1
                        return body + value + outer + (if previous then previous(1) else 0)
                    end
                end
            end
            for round = 1, 2 do
                for _, key in ipairs(keys) do
                    log('sparse-closed', key, slots[key](round))
                end
            end
            log('sparse-total', total, #data)
            data[2] = arg
            data[6] = arg
            log('sparse-length', #data, data[4], data[7])
            acc += total
        """, iterator=iterator)

    def scope_reuse(self, ind):
        r = self.r
        for turn in range(r.randint(9, 16)):
            self.emit(ind, "do", f"\tlocal shadow = arg + {turn}",
                      "\tlocal dead = -100", "\tdead = 100")
            slots = [self.name("reuse") for _ in range(r.randint(12, 19))]
            for at, slot in enumerate(slots):
                self.emit(ind + 1, f"local {slot} = shadow + {at}")
            self.emit(ind + 1, f"dead = {slots[-1]}", "if shadow % 2 == 0 then",
                      "\tlocal shadow = dead + 1", "\tlog('scope-shadow', shadow)",
                      "else", "\tdead = shadow - 1", "end")
            self.capture(ind + 1, "dead", depth=3)
            for group in range(0, len(slots), 6):
                self.emit(ind + 1, "acc += " + " + ".join(slots[group:group + 6]))
            self.emit(ind + 1, "carry += dead")
            self.emit(ind, "end")
        self.emit(ind, "do", "\tlocal dead, shadow = 71, 72",
                  "\tlog('final-reuse', dead, shadow)", "end")

    def near_limit(self, ind):
        r = self.r
        high = r.random() < .45
        n = r.randint(190, 197) if high else r.randint(150, 181)
        self.emit(ind, f"-- pressure: {n} p-locals plus input/result; high={high}",
                  "local function crowded(input)")
        for at in range(n):
            self.emit(ind + 1, f"local p{at} = input + {r.randint(-20, 20)}")
        self.emit(ind + 1, "local result = 0")
        if high:
            self.emit(ind + 1, "if input > 0 then", "\tresult = p0", "else",
                      f"\tresult = p{n - 1}", "end")
        else:
            self.block(ind + 1, """
                local pending = {}
                for outer = 1, 2 do
                    local shadow = outer + input
                    for key, value in ipairs({3, 5}) do
                        local count = 0
                        repeat
                            count += 1
                            if count == 1 then
                                local shadow = value + outer
                                result += shadow
                            end
                            local ready = count >= 2
                            local body = p~last~ + count
                            pending[#pending + 1] = function(delta)
                                body += delta
                                return p0 + p~middle~ + body + key + shadow + outer
                            end
                            if key == 1 then continue end
                            result += value
                        until ready
                        if key == 1 then continue end
                        result += shadow
                    end
                end
                for _, closed in ipairs(pending) do result += closed(1) end
            """, last=n - 1, middle=n // 2)
        for at in range(0, n, 10):
            self.emit(ind + 1, "result += " + " + ".join(f"p{i}" for i in range(at, min(at + 10, n))))
        self.emit(ind + 1, "return result")
        self.emit(ind, "end", "acc += crowded(arg)", "carry += crowded(arg + 1)")

    def early_returns(self, ind):
        self.block(ind, """
            local shared = arg
            local function search(limit, ...)
                local saved = table.pack(...)
                for outer = 1, 3 do
                    local body = outer * 10
                    for key, value in ipairs({2, 4}) do
                        local count = 0
                        repeat
                            count += 1
                            if key == 2 then
                                local body = count + value
                                log('return-shadow', body)
                            end
                            local ready = count == 2
                            local shadow = body + count
                            local function closed(delta)
                                return function(extra)
                                    return function()
                                        shared += delta
                                        body += extra
                                        shadow += saved.n
                                        return shared + body + shadow + key + count + outer
                                    end
                                end
                            end
                            if outer + key + count >= limit then
                                return closed, saved.n, nil, body
                            end
                            if count == 1 then continue end
                            if key == 1 then break end
                        until ready
                        if key == 1 then continue end
                        shared += value
                    end
                end
                return function(delta)
                    return function(extra)
                        return function() shared += delta + extra return shared end
                    end
                end, saved.n, false, -1
            end
            local chosen, n, hole, body = search((if arg > 0 then ~limit~ else 90), 1, nil, 3, nil)
            F[#F + 1] = chosen
            D[#D + 1] = 3
            log('early-return', n, hole, body, shared)
            acc += shared
        """, limit=self.r.choice([3, 4, 5, 6, 7]))

    def short_circuit(self, ind):
        r = self.r
        self.block(ind, """
            local effects = 0
            local function decide(mark, value)
                effects += 1
                log('decide', mark, effects, value)
                if value == 1 then return 0 end
                if value == 2 then return '' end
                if value == 3 then return nil end
                return value ~= 4
            end
            for turn = 1, 3 do
                if (arg > 0 or decide('or', turn)) and
                    (turn == 1 or probe:check(`short {turn}`, decide('and', turn + 1))) then
        """)
        for at in range(r.randint(10, 17)):
            self.emit(ind + 2, f"acc += {r.randint(1, 7)}",
                      f"log('big-then-{at}', acc, effects)")
        self.capture(ind + 2, "turn", depth=3)
        self.emit(ind + 1, "elseif decide('elseif', turn + 2) or arg < 0 then")
        for at in range(r.randint(9, 14)):
            self.emit(ind + 2, f"carry -= {r.randint(1, 5)}",
                      f"log('big-else-{at}', carry, effects)")
        self.emit(ind + 1, "else", "\tlog('neither', effects)", "end",
                  "if turn == 1 then continue end", "acc += effects")
        self.emit(ind, "end", "log('short-final', acc, carry, effects)")

    def method_conditions(self, ind):
        self.block(ind, """
            local effects = 0
            local methods = {}
            function methods:accept(mark, value, ...)
                effects += 1
                log('method', mark, value, select('#', ...), effects, ...)
                return value, nil, effects
            end
            local object = setmetatable({base = arg}, {
                __index = function(self, key)
                    effects += 1
                    log('method-lookup', key, effects)
                    return methods[key]
                end,
                __tostring = function(self)
                    effects += 1
                    log('stringify', self.base, effects)
                    return `object={self.base}`
                end,
                __len = function(self)
                    effects += 1
                    log('object-length', effects)
                    return self.base + 10
                end,
                __add = function(self, value)
                    effects += 1
                    log('object-add', value, effects)
                    return self.base + value
                end,
            })
            for turn = 1, 3 do
                if object:accept(`a {turn} {object}`, arg > 0, nil, turn)
                    and object:accept(`b {object}`, turn == ~turn~, false, nil)
                    or object:accept(`c {turn}`, turn > 1, nil) then
                    local shadow = #object
                    acc += object + shadow
                    log('method-then', acc, effects)
                else
                    carry += #object
                end
                log('method-results', object:accept('results', true, nil, false, nil))
            end
            log('method-final', effects, acc, carry)
        """, turn=self.r.choice([1, 2, 3]))

    def iterator_observations(self, ind, expression="iterable"):
        self.emit(ind, "local seen, total = 0, 0",
                  f"for key, value in {expression} do",
                  "\tlocal body = value + arg",
                  "\tseen += 1", "\ttotal += body",
                  "\tif key == 1 then", "\t\tlocal shadow = body + 20",
                  "\t\tlog('iterator-shadow', shadow)", "\tend")
        self.capture(ind + 1, "key", depth=3)
        self.emit(ind + 1, "if key == 1 then continue end",
                  "carry += body")
        self.emit(ind, "end", "log('iterator-total', seen, total)", "acc += total")

    def protected_iterator(self, ind):
        protection = self.r.choice(["'locked'", "false",
                                    "{__iter = function() return next, {100} end}"])
        self.block(ind, """
            -- edge-family: protected-iterator
            local function step(_, key)
                key = (key or 0) + 1
                if key <= ~limit~ then return key, arg + key * 3 end
            end
            local iterable = setmetatable({}, {
                __iter = function(self)
                    log('protected-iter-enter', arg)
                    return step, self
                end,
                __metatable = ~protection~,
            })
        """, limit=self.r.choice([2, 3, 4]),
                   protection="nil" if self.safe_edges else protection)
        self.iterator_observations(ind)

    def inherited_metatable(self, ind):
        self.block(ind, """
            -- edge-family: inherited-metatable-lookup
            local function inherited(_, key)
                log('inherited-meta-read', key)
                return function() return next, {~fake~} end
            end
            local meta = ~meta~
            local iterable = setmetatable({arg, arg + 2}, meta)
        """, fake=self.r.randint(40, 70),
                   meta="{}" if self.safe_edges else "setmetatable({}, {__index = inherited})")
        self.iterator_observations(ind)

    def callable_iterator(self, ind):
        self.block(ind, """
            -- edge-family: callable-iterator
            local cursor = 0
            local iterable = setmetatable({}, {
                __call = function(self, state, previous)
                    cursor += 1
                    log('callable-iter', cursor)
                    if cursor <= ~limit~ then return cursor, arg + cursor * 2 end
                end,
            })
        """, limit=self.r.choice([2, 3, 4]))
        expression = "(function(...) return iterable(...) end)" if self.safe_edges else "iterable"
        self.iterator_observations(ind, expression)
        self.emit(ind, "log('callable-final', cursor)")

    def numeric_coercion(self, ind):
        values = self.r.choice([(1, 3, 1), (3, 1, -1), (0, 1, .5)])
        mask = self.r.randint(1, 7)
        headers = []
        for at, value in enumerate(values):
            expr = repr(str(value)) if mask & (1 << at) else str(value)
            expr = f"tap('numeric-header-{at}', {expr})"
            if self.safe_edges:
                expr = f"tonumber({expr})"
            headers.append(expr)
        self.emit(ind, "-- edge-family: numeric-for-coercion",
                  "local count = 0",
                  f"for turn = {', '.join(headers)} do",
                  "\tcount += 1", "\tlocal body = turn + arg",
                  "\tlocal inner = 0", "\twhile inner < 2 do",
                  "\t\tinner += 1", "\t\tif inner == 1 then continue end",
                  "\t\tcarry += body", "\tend")
        self.capture(ind + 1, "turn", depth=3)
        self.emit(ind + 1, "if count == 1 then continue end",
                  "acc += body", "if count == 4 then break end")
        self.emit(ind, "end", "log('numeric-count', count)")

    def long_mixture(self, ind):
        if self.r.random() < .75:
            self.emit(ind, "do")
            self.r.choice([self.protected_iterator, self.inherited_metatable,
                           self.callable_iterator, self.numeric_coercion])(ind + 1)
            self.emit(ind, "end")
        choices = [self.late_repeat, self.effectful_while, self.nested_varargs,
                   self.observable_assignment, self.sparse_iteration,
                   self.early_returns, self.short_circuit, self.method_conditions,
                   self.scope_joins, self.function_joins]
        for action in self.r.sample(choices, self.r.randint(4, 6)):
            self.emit(ind, "do")
            action(ind + 1)
            self.emit(ind, "end")
        self.hard_tree(ind, depth=3, returns=True)

    def program(self):
        self.lines = list(HEADER)
        family = self.seed % len(FAMILIES)
        self.emit(0, f"-- seed {self.seed}; family {FAMILIES[family]}",
                  "local function main(arg, ...)",
                  "\tlocal acc, carry = arg + 1, arg - 1",
                  "\tlocal F, D = {}, {}",
                  "\tlocal shadow = arg",
                  "\tlog('main-argc', select('#', ...), ...)")
        if family == 0:
            self.hard_tree(1, self.r.choice([3, 4]), returns=True)
        else:
            (self.late_repeat, self.effectful_while, self.nested_varargs,
             self.observable_assignment, self.sparse_iteration, self.scope_reuse,
             self.near_limit, self.long_mixture, self.early_returns,
             self.short_circuit, self.method_conditions, self.protected_iterator,
             self.inherited_metatable, self.callable_iterator, self.numeric_coercion)[family - 1](1)
        self.emit(1, "return acc - arg, carry, F, D")
        self.block(0, """
            end
            for _, argument in ipairs({3, -2}) do
                local result, carry, F, D = main(argument, nil, argument + 1, 'tail', nil)
                log('returned', argument, result, carry, #F)
                local ready = {}
                for q = 1, #F do
                    local level2 = F[q](q % 3 + 1)
                    if D[q] == 3 then
                        ready[q] = level2(2)
                    else
                        ready[q] = function() return level2(2) end
                    end
                end
                for round = 1, 2 do
                    for q = 1, #ready do log('closed', round, q, ready[q]()) end
                end
            end
            print(table.concat(LOG, '\\n'))
        """)
        return "\n".join(self.lines) + "\n"


def gen(seed, safe_edges=False):
    return Gen(seed, safe_edges=safe_edges).program()


def run(generator, name, family_name, header_lines):
    args = sys.argv[1:]
    if "--dump" in args:
        print(generator(int(args[args.index("--dump") + 1])), end="")
        return
    configs = H.CONFIGS
    if "--configs" in args:
        at = args.index("--configs")
        configs = [tuple(map(int, item.split(","))) for item in args[at + 1].split(";")]
        del args[at:at + 2]
    build, start, count = args[0], int(args[1]), int(args[2])
    modes = args[3:] or ["normal"]
    assert set(modes) <= {"normal", "forced", "roblox"}
    decs = {mode: H.Decompiler(build, ", forceDispatch=true" if mode == "forced" else "") for mode in modes}
    if "roblox" in modes:
        keep, offsets = H.code_offsets(open(build).read())
        plain_dec = decs.get("normal") or H.Decompiler(build)
    tallies = {mode: collections.Counter() for mode in modes}
    fallback = collections.Counter()
    start_time = time.monotonic()
    print(f"# {name} build={build} seeds={start}..{start + count - 1} "
          f"configs={configs} modes={modes} header_lines={header_lines}", flush=True)
    for seed in range(start, start + count):
        src = generator(seed)
        for O, g in configs:
            bc = H.compile_src(src, O, g)
            plain_text = None
            encoded = H.roblox_encode(bc, offsets(bc)) if "roblox" in modes and bc[:1] != b"\0" else None
            for mode in modes:
                status, detail, text = H.check(decs[mode], src, O, g, bc=bc,
                                              decomp_input=encoded if mode == "roblox" else None)
                if mode == "normal":
                    plain_text = text
                    if text and "state machine" in text:
                        fallback[f"O{O}g{g}"] += 1
                        print(f"FALLBACK seed={seed} O{O}g{g} family={family_name(seed)}", flush=True)
                if mode == "roblox" and status == "pass":
                    if plain_text is None:
                        _, plain_text, _ = plain_dec.decompile(bc)
                    note = "-- note: 24 trailing bytes after the chunk were ignored\n"
                    if text.removeprefix(note) != plain_text:
                        status, detail = "roblox_diff", "encoded output differs from plain"
                tallies[mode][status] += 1
                if status != "pass":
                    if status == "mismatch" and text:
                        detail = OLD.mismatch_excerpt(bc, text, O, g)
                    print(f"FAIL [{mode}] seed={seed} O{O}g{g} {status}: {detail[:300]}", flush=True)
        if (seed - start + 1) % 10 == 0:
            print(f"# progress seeds={seed - start + 1}/{count} elapsed={time.monotonic() - start_time:.1f}s", flush=True)
    total = collections.Counter()
    for mode, tally in tallies.items():
        total.update(tally)
        print(f"SUMMARY [{mode}] pass {tally['pass']}/{sum(tally.values())} {dict(sorted(tally.items()))}", flush=True)
    print(f"SUMMARY {dict(sorted(total.items()))} normal-mode state-machine fallbacks={sum(fallback.values())} "
          f"elapsed={time.monotonic() - start_time:.1f}s", flush=True)
    print("FALLBACK_CONFIGS " + json.dumps(dict(sorted(fallback.items()))), flush=True)
    print("# COMPLETE", flush=True)


def main():
    run(gen, "fuzz_r3a2", lambda seed: FAMILIES[seed % len(FAMILIES)], HEADER_LINES)


if __name__ == "__main__":
    main()
