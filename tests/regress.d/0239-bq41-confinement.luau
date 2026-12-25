--== BQ239_R01_ARITY
-- Both copies see either f's fixed frame or run's vararg frame, never one of each.
local function f(x)
	local k = x * 3
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function run(v, ...)
	local a = f(v)
	local b = f(4)
	return a, b
end
print(pcall(run, 7))
print(type(f))

--== BQ239_R02_NAME
-- Compare names, not their spelling: renaming both frames is harmless, mixing them is not.
local first
local function see(k, ...)
	local name = debug.info(2, "n")
	first = first or name
	print(k, name == first)
end
local function f(x)
	local k = x + 5
	see(k)
	return k * 2
end
local function run(v, ...)
	local a = f(2)
	local b = f(v)
	return a + b
end
print(pcall(run, 9))
print(type(f))

--== BQ239_R03_FUNCTION
-- A constructor holds the folded copy. Both reads must identify the same executing closure.
local first
local function f(x)
	local k = x * 2
	local here = debug.info(1, "f")
	first = first or here
	print(k, here == first)
	return k + 3
end
local function run(v, ...)
	local a = f(v)
	local t = { f(6), a }
	return t[1], t[2]
end
print(pcall(run, 3))
print(type(f))

--== BQ239_R04_LINE
-- All three lines coincide after inlining (or without debug data), otherwise all
-- three differ. Only a partial restoration makes the two comparisons disagree.
local lines = {}
local function f(x)
	local k = x - 3
	lines[k] = debug.info(2, "l")
	return k + 1
end
local function run(v, ...)
	local a = f(v)
	print("first", a)
	local b = f(5)
	print("second", b)
	local c = f(8)
	return a, b, c
end
print(run(10))
print((lines[7] == lines[2]) == (lines[2] == lines[5]))
print(type(f))

--== BQ239_R05_DEPTH
-- A non-inlinable observer counts the complete stack for a generic and an unrolled copy.
local function depth(k, ...)
	local i = 1
	while debug.info(i, "f") do
		i += 1
	end
	print(k, i - 1)
end
local function f(x)
	local k = x * 4
	depth(k)
	return k - 2
end
local function run(v, ...)
	local total = f(v)
	for i = 1, 3 do
		total += f(i)
	end
	return total
end
print(pcall(run, 5))
print(type(f))

--== BQ239_R06_TRACE
-- The traceback length sees the extra restored frame even without any debug names.
local function trace(k, ...)
	local _, lines = string.gsub(debug.traceback(), "\n", "")
	print(k, lines)
end
local function f(x)
	local k = x + 9
	trace(k)
	return k * 3
end
local function run(v, ...)
	local t = { low = f(-2), high = f(v) }
	return t.low, t.high
end
print(pcall(run, 2))
print(type(f))

--== BQ239_R07_THREAD
-- Execute one copy outside and one inside the coroutine; observe thread and frame together.
local main = coroutine.running()
local function see(k, ...)
	print(k, coroutine.running() == main, debug.info(2, "a"))
end
local function f(x)
	local k = x * 5
	see(k)
	return k - 1
end
local function run(v, ...)
	local a = f(v)
	local co = coroutine.create(function(...)
		local b = f(3)
		return b
	end)
	print(a, coroutine.resume(co))
end
run(6)
print(type(f))

--== BQ239_R08_ERROR_LEVEL
-- Level 2 names the Lua caller of f, or pcall's C frame after inlining. The two
-- positions must both be present or both absent, including when debug data is stripped.
local function f(x)
	local k = x * 2
	print(k)
	error("stop", 2)
end
local function generic(v, ...)
	f(v)
end
local function folded(...)
	f(4)
end
local ok, msg = pcall(generic, 8)
local other, second = pcall(folded)
print(ok, other, (msg == "stop") == (second == "stop"))
print(type(f))

--== BQ239_R09_ADD
-- The apparent arithmetic leaf calls __add. Only its offset folds, not the receiver.
-- The observer is in f's dynamic extent even though its source is outside f.
local function add(self, n, ...)
	print(n, debug.info(2, "a"))
	return self.value + n
end
local t = setmetatable({ value = 7 }, { __add = add })
local function f(obj, x)
	local k = x * 3
	return obj + k
end
local function run(obj, v, ...)
	local a = f(obj, v)
	local b = f(obj, 2)
	return a, b
end
print(pcall(run, t, 5))
print(type(f))

--== BQ239_R10_INDEX
-- GETTABLE can also observe its caller, even when the second key becomes a constant index.
local first
local function read(_, key, ...)
	local caller = debug.info(2, "f")
	first = first or caller
	print(key, first == caller)
	return key
end
local t = setmetatable({}, { __index = read })
local function f(obj, x)
	local k = x + 1
	return obj[k]
end
local function run(obj, v, ...)
	local a = f(obj, 3)
	local b = f(obj, v)
	return a + b
end
print(pcall(run, t, 8))
print(type(f))

--== BQ239_R11_NEWINDEX
-- A statement-shaped unit has no result register; its store can still invoke a frame observer.
local function write(_, key, value, ...)
	print(key, value, debug.info(2, "a"))
end
local t = setmetatable({}, { __newindex = write })
local function f(obj, x)
	local k = x * 2
	obj.answer = k
end
local function run(obj, v, ...)
	f(obj, v)
	f(obj, 9)
end
print(pcall(run, t, 4))
print(type(f))

--== BQ239_R12_THROW
-- Observe the arithmetic caller before unwinding it. Two protected calls keep both sites live.
local function fail(_, n, ...)
	local _, lines = string.gsub(debug.traceback(), "\n", "")
	print(n, lines)
	error("add", 0)
end
local t = setmetatable({}, { __add = fail })
local function f(obj, x)
	local k = x + 8
	return obj + k
end
local function generic(obj, v, ...)
	return f(obj, v)
end
local function folded(obj, ...)
	return f(obj, 3)
end
print(pcall(generic, t, 5))
print(pcall(folded, t))
print(type(f))

--== BQ239_R13_ALIAS
-- The observer is reached through a table, not a direct debug.info import.
-- Only the lookup of the alias is outside f; invoking it is inside f.
local api = { read = debug.info }
local function f(x)
	local k = x * 6
	local n, vararg = api.read(1, "a")
	print(k, n, vararg)
	return k + 2
end
local function run(v, ...)
	local a = f(1)
	local b = f(v)
	return a, b
end
print(pcall(run, 7))
print(type(f))

--== BQ239_R14_CALLEE_IDENTITY
-- Retain f as a value, then compare it with the actual frame at both sites.
local saved
local function see(k, ...)
	print(k, debug.info(2, "f") == saved)
end
local function f(x)
	local k = x * 7
	see(k)
	return k - 1
end
saved = f
local function run(v, ...)
	local a = f(v)
	local b = f(2)
	return a, b
end
print(saved == f, pcall(run, 3))

--== BQ239_R15_FACTORY
-- f creates closures through a vararg factory. Distinguish fresh captures from their frame keys.
local function make(k, ...)
	local owner = debug.info(2, "f")
	local function get()
		return owner, k
	end
	return get
end
local function f(x)
	local k = x * 3
	local get = make(k)
	return get
end
local function run(v, ...)
	local a = f(v)
	local b = f(4)
	local ownerA, x = a()
	local ownerB, y = b()
	print(a == b, ownerA == ownerB, x, y)
end
run(4)
print(type(f))

--== BQ239_R16_YIELD
-- A suspension separates the copies in time but both frame identities remain observable.
local function pause(k, ...)
	local before = debug.info(2, "f")
	coroutine.yield(k, debug.info(2, "a"))
	print(before == debug.info(2, "f"))
end
local function f(x)
	local k = x + 2
	pause(k)
	return k * 4
end
local function run(v, ...)
	local a = f(v)
	local b = f(1)
	return a, b
end
local co = coroutine.create(run)
print(coroutine.resume(co, 5))
print(coroutine.resume(co))
print(coroutine.resume(co))
print(type(f))

--== BQ239_R17_SIBLINGS
-- Refusing only one caller cannot protect a single trace that executes two sibling closures.
local function f(x)
	local k = x * 2
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 7
end
local function outer(v, ...)
	local function left(x, ...)
		local a = f(x)
		return a
	end
	local function right(...)
		local b = f(6)
		return b
	end
	print(left(v), right())
end
outer(2)
print(type(f))

--== BQ239_R18_CONCAT
-- A constant suffix specializes the concatenation; __concat inspects the caller in both copies.
local function join(_, suffix, ...)
	print(suffix, debug.info(2, "a"))
	return suffix
end
local t = setmetatable({}, { __concat = join })
local function f(obj, s)
	local suffix = s .. "!"
	return obj .. suffix
end
local function run(obj, v, ...)
	local a = f(obj, v)
	local b = f(obj, "b")
	return a, b
end
print(pcall(run, t, "a"))
print(type(f))

--== BQ239_R19_CALL
-- Calling a parameter can enter __call. The arithmetic preceding it folds at only one site.
local t = setmetatable({}, { __call = function(_, n, ...)
	print(n, debug.info(2, "a"))
	return n
end })
local function f(fn, x)
	local k = x * 8
	local result = fn(k)
	return result + 1
end
local function run(fn, v, ...)
	local a = f(fn, v)
	local b = f(fn, 2)
	return a, b
end
print(pcall(run, t, 9))
print(type(f))

--== BQ239_R20_INLINE_DEPTH
-- The leaf is also reached through a chain longer than the O2 inlining depth budget.
-- Distinguish f from any wrapper, not which wrapper the compiler stopped at.
local function see(k, ...)
	local n, vararg = debug.info(2, "a")
	print(k, n == 1 and not vararg)
end
local function f(x)
	local k = x * 2
	see(k)
	return k + 1
end
local function a() return f(7) + 1 end
local function b() return a() + 2 end
local function c() return b() + 3 end
local function d() return c() + 4 end
local function e() return d() + 5 end
local function g() return e() + 6 end
local function h() return g() + 7 end
local function run(v, ...)
	local direct = f(v)
	return direct, h()
end
print(pcall(run, 5))
print(type(f), type(a), type(b), type(c), type(d), type(e), type(g), type(h))

--== BQ239_A01_FOLDED_IIFE
-- The inlined function expression has no restorable binding. Keep both independent bool calls.
local function bool(v)
	local opposite = not v
	return not opposite
end
local function run(v, ...)
	local a = bool(v)
	local b = bool(a)
	return a, b
end
local value = (function(n)
	return n * 5
end)(3)
print(value, pcall(run, 0))
print(pcall(run, nil))
print(type(bool))

--== BQ239_A02_ADJACENT
-- A constant copy of weight abuts a generic one. The two flip sites live in another caller.
local function weight(v)
	local w = v * 2
	return w + 1
end
local function same(v, ...)
	return weight(v) == weight(2)
end
local function flip(v)
	local opposite = not v
	local truth = not opposite
	return not truth
end
local function pair(v, ...)
	local a = flip(v)
	local b = flip(a)
	return a, b
end
print(same(2), same(4), pair(false))
print(type(weight), type(flip))

--== BQ239_A03_SHARED_CALLER
-- A folded arithmetic site between two unrelated boolean sites must not invalidate its caller.
local function weight(v)
	local w = v * 2
	return w + 1
end
local function bool(v)
	local opposite = not v
	return not opposite
end
local function run(v, ...)
	local a = bool(v)
	local b = weight(3)
	local c = bool(a)
	return a, b, c
end
print(pcall(run, nil))
print(pcall(run, "yes"))
print(type(weight), type(bool))

--== BQ239_A04_UNROLLED
-- The loop specializes the offset, not the two independent copies of the nil predicate.
local function offset(x, n)
	local w = n * 3
	return x + w
end
local function sum(x, ...)
	for i = 1, 3 do
		x = offset(x, i)
	end
	return x
end
local function missing(v)
	local absent = v == nil
	return absent
end
local function check(x, y, ...)
	local a = missing(x)
	local b = missing(y)
	return a, b
end
print(sum(2), check(false, nil))
print(type(offset), type(missing))

--== BQ239_A05_CONSTRUCTOR
-- A specialized array element still invokes record. Neither retained flip depends on its log.
local function record(n, ...)
	print("record", n)
end
local function item(x)
	local k = x * 5
	record(k)
	return k + 1
end
local function pack(...)
	return { item(3), item(4) }
end
local function flip(v)
	local a = not v
	local b = not a
	return not b
end
local function run(x, y, ...)
	local a = flip(x)
	local b = flip(y)
	return a, b
end
local t = pack()
print(t[1], t[2], run(false, true))
print(type(item), type(flip))

--== BQ239_A06_OBSERVED_GAP
-- Leave the frame-sensitive gap inline. Neither bool copy can invoke the observer.
-- Per-site precision: only folded -> seen executes debug.info, before plain runs.
local function seen(x)
	local k = x * 4
	print(k, debug.info(1, "a"))
	return k + 1
end
local function folded(...)
	local n = seen(2)
	return n
end
local function bool(x)
	local opposite = not x
	return not opposite
end
local function plain(x, ...)
	local a = bool(x)
	local b = bool(a)
	return a, b
end
print(folded(), plain(false))
print(type(seen), type(bool))

--== BQ239_A07_CLOSURE
-- A nested closure contains the specialized copy. Its enclosing scope also defines the safe unit.
local function gap(x, n)
	local k = n * 3
	return x + k
end
local function make(x, ...)
	return function(...)
		return gap(x, 2)
	end
end
local function flip(x)
	local opposite = not x
	local truth = not opposite
	return not truth
end
local function plain(x, ...)
	local a = flip(x)
	local b = flip(a)
	return a, b
end
local get = make(5)
print(get(), plain(nil))
print(type(gap), type(flip))

--== BQ239_A08_TWO_UNITS
-- A folded function expression cannot own either of the two disjoint boolean units.
local function flip(x)
	local opposite = not x
	local truth = not opposite
	return not truth
end
local function bool(x)
	local opposite = not x
	return not opposite
end
local function left(v, ...)
	local a = flip(v)
	local b = flip(a)
	return a, b
end
local function right(v, ...)
	local a = bool(v)
	local b = bool(a)
	return a, b
end
local n = (function(x)
	return x + 9
end)(4)
print(n, pcall(left, nil))
print(pcall(right, 1))
print(type(flip), type(bool))

--== BQ239_N01_FOLDED_CHILD
-- outer's own proto contains a folded inner copy. Restoring only the direct call mixes frames.
local function inner(x)
	local k = x * 3
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function outer(y)
	local a = inner(2)
	return a + y
end
local function run(v, ...)
	local a = outer(v)
	local b = inner(v)
	return a, b
end
print(pcall(run, 5))
print(type(inner), type(outer))

--== BQ239_N02_UNMATCHED_PARENT
-- Specializing outer's scale leaves the generic child match inside an uncovered outer region.
local function inner(x)
	local k = x * 3
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function outer(y, scale)
	local k = scale * 2
	print("outer", k, debug.info(1, "a"))
	local a = inner(y)
	return a + k
end
local function run(v, ...)
	local a = outer(v, 2)
	local b = inner(v)
	return a, b
end
print(pcall(run, 5))
print(type(inner), type(outer))

--== BQ239_N03_BOTH_DEPTHS
-- A trace through the parent sees the folded child and the independent direct call.
local function trace(n, ...)
	local _, lines = string.gsub(debug.traceback(), "\n", "")
	print(n, lines)
end
local function child(x)
	local k = x + 3
	trace(k)
	return k * 2
end
local function parent(v)
	local a = child(4)
	return a - v
end
local function run(v, ...)
	local a = parent(v)
	local b = child(v)
	return a, b
end
print(pcall(run, 7))
print(type(child), type(parent))

--== BQ239_N04_ONE_LINE_PARENT
-- The parent has no unambiguous line of its own. The child inside it does, but cannot
-- be restored independently when both levels are visible to the observer.
local function see(n, ...)
	print(n, debug.info(2, "a"))
	print("above", debug.info(3, "a"))
end
local function child(x)
	local k = x + 4
	see(k)
	return k * 3
end
local function parent(v) local a = child(v) return a - 1 end
local function run(v, ...)
	local a = parent(v)
	local b = child(2)
	return a, b
end
print(pcall(run, 6))
print(type(child), type(parent))

--== BQ239_N05_META_CHILD
-- The metamethod runs inside a folded child in the parent's proto and in its inlined copy.
local function add(_, n, ...)
	print(n, debug.info(2, "a"))
	return n
end
local t = setmetatable({}, { __add = add })
local function child(obj, x)
	local k = x * 2
	return obj + k
end
local function parent(obj, y)
	local a = child(obj, 3)
	return a + y
end
local function run(obj, v, ...)
	local a = parent(obj, v)
	local b = child(obj, v)
	return a, b
end
print(pcall(run, t, 8))
print(type(child), type(parent))

--== BQ239_N06_SIBLING_COPIES
-- The same parent expands in two callers. Only one specializes the child's argument.
local function child(x)
	local k = x * 5
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function parent(v)
	local a = child(v)
	return a - 1
end
local function left(x, ...)
	local a = parent(x)
	return a
end
local function right(...)
	local a = parent(4)
	return a
end
print(pcall(left, 3))
print(pcall(right))
print(type(child), type(parent))

--== BQ239_N07_UPVALUE_CHILD
-- A GETUPVAL-only child leaves a gap in parent itself, without disqualifying parent's
-- own template. The direct and specialized copies must agree on the observer's caller.
local saved = tonumber("7")
local function child()
	return saved
end
local function see(k, ...)
	print(k, debug.info(2, "a"))
end
local function parent(v)
	local a = child()
	local k = v * 3
	see(k)
	return a + k
end
local function run(v, ...)
	local a = parent(v)
	local b = parent(2)
	return a, b
end
print(pcall(run, 5))
print(type(child), type(parent))

--== BQ239_E01_DIFFERENT_CALLEES
-- Refuse observed(v) because observed(2) is a visible gap. Keep both bool sites
-- in that very caller, one on each side of the observed pair.
local function observed(x)
	local k = x * 3
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function bool(x)
	local opposite = not x
	return not opposite
end
local function run(v, ...)
	local first = bool(v)
	local a = observed(v)
	local b = observed(2)
	local last = bool(first)
	return a, b, first, last
end
print(pcall(run, 5))
print(type(observed), type(bool))

--== BQ239_E02_MAIN_AFTER_CALLS
-- debug.info runs only after the calls return. Inside observed, error level 2 is
-- independently observable; refuse that call, not the two preceding bool calls.
local function observed(x)
	local k = x * 2
	print(k)
	error("stop", 2)
end
local function bool(x)
	local opposite = not x
	return not opposite
end
local function generic(v, ...)
	local a = bool(v)
	local b = bool(a)
	print(a, b)
	observed(v)
end
local function folded(...)
	observed(4)
end
local ok, msg = pcall(generic, 8)
local other, second = pcall(folded)
print(ok, other, (msg == "stop") == (second == "stop"))
print("after", debug.info(1, "a"))
print(type(observed), type(bool))

--== BQ239_E03_OBSERVABLE_CALLER
-- bool returns before its caller reads the frame. Restore both nested bool calls,
-- but not observed(v): observed(2) exposes the missing frame in this same caller.
local function bool(x)
	local opposite = not x
	return not opposite
end
local function observed(x)
	local k = x * 3
	local n, vararg = debug.info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function caller(v, ...)
	local flag = bool(v)
	local other = bool(flag)
	print(flag, other, debug.info(1, "a"))
	local a = observed(v)
	local b = observed(2)
	return a, b
end
print(pcall(caller, 5))
print(type(observed), type(bool))

--== BQ239_E04_MAIN_ONLY
-- No dynamic observer at any site or gap. Main's later debug call must not
-- suppress either bool or the generic weight site next to its specialized copy.
local function weight(x)
	local k = x * 2
	return k + 1
end
local function bool(x)
	local opposite = not x
	return not opposite
end
local function run(v, ...)
	local a = weight(v)
	local b = weight(3)
	local c = bool(v)
	local d = bool(c)
	return a, b, c, d
end
print(pcall(run, 5))
print("after", debug.info(1, "a"))
print(type(weight), type(bool))

--== BQ239_C02_ERROR_VALUE
-- The error import is outside f. Passing it through a vararg selector preserves
-- the level-2 channel at the eventual invocation, not at the selector call.
local function pick(...)
	return select(2, ...)
end
local raise = pick(false, error)
local function f(x)
	local k = x + 3
	print(k)
	raise("end", 2)
end
local function generic(v, ...)
	f(v)
end
local function folded(...)
	f(4)
end
local ok, msg = pcall(generic, 8)
local other, second = pcall(folded)
print(ok, other, (msg == "end") == (second == "end"))
print(type(f))

--== BQ239_C03_DYNAMIC_LIBRARY
-- Neither the library name nor the frame API is imported. Resolve the field
-- from the environment at runtime, then call it in the two copies of f.
local lib = rawget(_G, table.concat({ "de", "bug" }))
local info = lib[table.concat({ "in", "fo" })]
local function f(x)
	local k = x * 3
	local n, vararg = info(1, "a")
	print(k, n, vararg)
	return k + 1
end
local function run(v, ...)
	local a = f(v)
	local b = f(4)
	return a, b
end
print(pcall(run, 7))
print(type(f))

--== BQ239_C04_LATE_INDEX
-- Install the method after both the receiver and f exist. The read inside f
-- invokes it even though no debug access appears in the arithmetic template.
local mt = {}
local t = setmetatable({}, mt)
local function f(obj, x)
	local k = x * 2
	return obj[k]
end
local function run(obj, v, ...)
	local a = f(obj, v)
	local b = f(obj, 4)
	return a, b
end
mt.__index = function(_, key, ...)
	print(key, debug.info(2, "a"))
	return key
end
print(pcall(run, t, 7))
print(type(f))

--== BQ239_X01_UPVALUE_ALIAS
-- The only debug reference is a top-level alias; F reaches it through a vararg observer.
local INFO = debug.info
local function depth(...)
	local d = 0
	while INFO(d + 1, "f") do
		d += 1
	end
	return d
end
local function F(x)
	local k = x * 2
	local observed = depth()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X02_TABLE_ALIAS
-- debug.info is stored in a table slot and called through it.
local T = { debug.info }
local function who(...)
	return T[1](2, "a")
end
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X03_VARARG_ALIAS
-- The info function enters a closure only through varargs and select.
local function mk(...)
	local fn = select(1, ...)
	return function(...)
		return fn(2, "a")
	end
end
local who = mk(debug.info)
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X04_SELECT_MIDDLE
-- select picks the function out of the middle of an argument list.
local fn = select(2, 0, debug.info, 0)
local function who(...)
	return fn(2, "a")
end
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X05_G_STRING_KEY
-- The library is fetched through _G with a concatenated key.
local D = _G["de" .. "bug"]
local function who(...)
	return D.info(2, "a")
end
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X06_RAWGET_REVERSED
-- rawget on _G with a reversed string; no 'debug' token anywhere.
local D = rawget(_G, string.reverse("gubed"))
local function who(...)
	return D.info(2, "a")
end
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X08_LATE_INDEX
-- __index is installed after F is defined; F's field read observes the frame.
local INFO = debug.info
local obj = {}
local function F(x)
	local k = x * 2
	return obj.v + k
end
setmetatable(obj, { __index = function(t, key)
	print("index from", INFO(2, "a"))
	return 1
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X09_LATE_CALL
-- A late __call sees the frame of the apparent parameter call.
local INFO = debug.info
local obj = {}
local function F(x)
	local k = x * 2
	local r = obj(k)
	return r + 1
end
setmetatable(obj, { __call = function(self, a)
	print("call from", INFO(2, "a"))
	return a * 2
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X10_LATE_EQ
-- A shared __eq installed on both operands can observe F during comparison.
local INFO = debug.info
local a, b = {}, {}
local function F(x)
	local k = x * 2
	local same = a == b
	return same and k or -k
end
local mt = { __eq = function(p, q)
	print("eq from", INFO(2, "a"))
	return true
end }
setmetatable(a, mt)
setmetatable(b, mt)
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X11_LATE_LEN
-- The length read enters __len installed after F was defined.
local INFO = debug.info
local obj = {}
local function F(x)
	local k = x * 2
	return #obj + k
end
setmetatable(obj, { __len = function()
	print("len from", INFO(2, "a"))
	return 4
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X12_LATE_CONCAT
-- The concatenation enters __concat installed after F was defined.
local INFO = debug.info
local obj = {}
local function F(x)
	local k = x * 2
	return obj .. k
end
setmetatable(obj, { __concat = function(p, q)
	print("concat from", INFO(2, "a"))
	return "c"
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X13_LATE_ITER
-- Luau generalized iteration: __iter observes F through a vararg helper.
local INFO = debug.info
local obj = {}
local function iterate(t, sum, ...)
	for _, v in t do
		sum += v
	end
	return sum
end
local function F(x)
	local k = x * 2
	return iterate(obj, k) + 1
end
setmetatable(obj, { __iter = function(t)
	print("iter from", INFO(3, "a"))
	return next, { 1, 2 }
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X14_LATE_TOSTRING
-- A builtin tostring can reach a late observer through __tostring.
local INFO = debug.info
local obj = {}
local function F(x)
	local k = x * 2
	local s = tostring(obj)
	return s .. k
end
setmetatable(obj, { __tostring = function()
	print("tostring from", INFO(3, "a"))
	return "obj"
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X15_COWRAP_MAIN_THREAD
-- Count suspended frames, not names, so renaming locals cannot affect the trace.
local INFO = debug.info
local MAIN = coroutine.running()
local function peek(...)
	coroutine.wrap(function()
		local level = 1
		while INFO(MAIN, level, "f") do
			level += 1
		end
		print("main", level - 1)
	end)()
end
local function F(x)
	local k = x * 2
	peek()
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X16_XPCALL_HANDLER
-- The xpcall handler counts frames before the error unwinds them.
local INFO = debug.info
local function fail(...)
	error("boom")
end
local function handler(e)
	local level = 1
	while INFO(level, "f") do
		level += 1
	end
	return level - 1
end
local function F(x)
	local k = x * 2
	local ok, depth = xpcall(fail, handler)
	print(k, ok, depth)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X17_ERROR_COMPUTED_LEVEL
-- The level is not a constant, so a syntactic 0/1 check cannot clear it.
local lv = tonumber("2")
local function F(x)
	local k = x * 2
	print(k)
	error("boom", lv)
end
local function generic(v, ...)
	F(v)
end
local function folded(...)
	F(4)
end
local ok, msg = pcall(generic, 7)
local other, second = pcall(folded)
print(ok, other, (msg == "boom") == (second == "boom"))
print(type(F))

--== BQ239_X18_ERROR_MULTRET_LEVEL
-- The observer sees the extra frame through raise. The level arrives through
-- a multiple-return call: error has one syntactic argument.
local function pair(...)
	return "boom", 3
end
local function raise(...)
	error(pair())
end
local function F(x)
	local k = x * 2
	print(k)
	raise()
end
local function generic(v, ...)
	F(v)
end
local function folded(...)
	F(4)
end
local ok, msg = pcall(generic, 7)
local other, second = pcall(folded)
print(ok, other, (msg == "boom") == (second == "boom"))
print(type(F))

--== BQ239_X19_ERROR_VARARG_FORWARD
-- error(...) in a vararg helper; F passes level 3, counting the helper too.
local function raise(...)
	error(...)
end
local function F(x)
	local k = x * 2
	print(k)
	raise("boom", 3)
end
local function generic(v, ...)
	F(v)
end
local function folded(...)
	F(4)
end
local ok, msg = pcall(generic, 7)
local other, second = pcall(folded)
print(ok, other, (msg == "boom") == (second == "boom"))
print(type(F))

--== BQ239_X20_ERROR_LOCAL_ALIAS
-- The callee is a local alias of error rather than a direct global read.
local E = error
local function F(x)
	local k = x * 2
	print(k)
	E("boom", 2)
end
local function generic(v, ...)
	F(v)
end
local function folded(...)
	F(4)
end
local ok, msg = pcall(generic, 7)
local other, second = pcall(folded)
print(ok, other, (msg == "boom") == (second == "boom"))
print(type(F))

--== BQ239_X21_ERROR_TABLE_SLOT
-- The level-2 error is reached via a table field.
local T = { raise = error }
local function F(x)
	local k = x * 2
	print(k)
	T.raise("boom", 2)
end
local function generic(v, ...)
	F(v)
end
local function folded(...)
	F(4)
end
local ok, msg = pcall(generic, 7)
local other, second = pcall(folded)
print(ok, other, (msg == "boom") == (second == "boom"))
print(type(F))

--== BQ239_X22_PCALL_ERROR_VALUE
-- error is only a pcall argument; level 3 counts pcall, F and run.
local function F(x)
	local k = x * 2
	local ok, msg = pcall(error, "boom", 3)
	print(k, ok)
	return msg == "boom"
end
local function run(v, ...)
	local a = F(v)
	local b = F(4)
	return a == b
end
print(pcall(run, 7))
print(type(F))

--== BQ239_X23_UNPACK_ERROR
-- Both the callable and the argument list come from a table.
local args = { error, "boom", 3 }
local function raise(...)
	args[1](table.unpack(args, 2))
end
local function F(x)
	local k = x * 2
	print(k)
	raise()
end
local function generic(v, ...)
	F(v)
end
local function folded(...)
	F(4)
end
local ok, msg = pcall(generic, 7)
local other, second = pcall(folded)
print(ok, other, (msg == "boom") == (second == "boom"))
print(type(F))

--== BQ239_X24_DEBUG_AS_ARGUMENT
-- debug appears only as an argument value (never as debug.<field>).
local D = table.pack(string.format("%s", "x"), debug)[2]
local function who(...)
	return D.info(2, "a")
end
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X26_G_INDEX_ABSENT_LIBRARY
-- _G gets __index late; F only reads an absent Roblox-style global ('task').
local INFO = debug.info
local function F(x)
	local k = x * 2
	local t = task
	return k + (t and 1 or 0)
end
setmetatable(_G, { __index = function(_, key)
	print("global", key, "from", INFO(2, "a"))
	return nil
end })
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X27_LIBRARY_MEMBER_REPLACED
-- An allow-listed root ('string') with a member replaced by an observer.
local INFO = debug.info
string.rep = function(s, n)
	print("rep from", INFO(2, "a"))
	return s
end
local function F(x)
	local k = x * 2
	local s = string.rep("a", k)
	return s .. k
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X28_GSUB_CALLBACK
-- A library call can run a callback inside F's dynamic extent.
local INFO = debug.info
local function cb(c)
	print("cb from", INFO(3, "a"))
	return c
end
local function F(x)
	local k = x * 2
	local s = string.gsub("ab", "a", cb)
	return s .. k
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X29_SORT_COMPARATOR
-- The sort comparator observes its Lua caller through the C frame.
local INFO = debug.info
local function cmp(a, b)
	print("cmp from", INFO(3, "a"))
	return a < b
end
local function F(x)
	local k = x * 2
	local t = { 3, 1, k }
	table.sort(t, cmp)
	return t[1]
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X30_GLOBAL_OBSERVER
-- A user global function holds the only observation.
function OBS(...)
	return debug.info(2, "a")
end
local function F(x)
	local k = x * 2
	local observed = OBS()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X33_RUNTIME_ERROR_MESSAGE
-- Control: a runtime error inside F keeps F's line, so it is not a frame channel.
local function F(t)
	local a = t.a
	return a.b + 1
end
local function run(v, ...)
	return F(v) * 2
end
local ok, m = pcall(run, {})
print(ok, (type(m) == "string" and (m:find("^t:%d+:") and "pos" or "nopos") or tostring(m)))
print(type(F))

--== BQ239_X34_ERROR_LEVEL_ONE
-- Control: level 1 reports F's own line, which an inlined copy keeps.
local function F(x)
	if x > 0 then
		error("boom", 1)
	end
	return x
end
local function run(v, ...)
	return F(v) + 1
end
local ok, m = pcall(run, 1)
print(ok, (type(m) == "string" and (m:find("^t:%d+:") and "pos" or "nopos") or tostring(m)))
print(type(F))

--== BQ239_X35_LIBRARY_ALIAS_MUTATION
-- The library member is replaced through a local alias; no 'string.' write appears.
local INFO = debug.info
local S = string
S.upper = function(s)
	print("upper from", INFO(2, "a"))
	return s
end
local function F(x)
	local k = x * 2
	local s = string.upper("a")
	return s .. k
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X36_STRING_METATABLE_METHOD
-- The shared string metatable's __index is replaced; F's method call reaches the observer.
local INFO = debug.info
getmetatable("").__index = { upper = function(s)
	print("method from", INFO(2, "a"))
	return s
end }
local function F(x)
	local k = x * 2
	local s = ("a"):upper()
	return s .. k
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X37_LOADSTRING_OBSERVER
-- The observer is compiled at run time from a built string.
local who = loadstring("return function(...) return " .. "de" .. "bug.info(2, 'a') end")()
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function run(v, other, ...)
	local a = F(v)
	local b = F(4)
	return a, b
end
print(pcall(run, 7, 3))
print(type(F))

--== BQ239_X38_RECURSIVE_SCC_NO_NAME
-- Control for X31 without overflow: same recursion, bounded, no channel; must restore.
local count = 0
local down
local function F(n)
	count += 1
	local nextN = n + 1
	local r = down(nextN)
	return r + 1
end
down = function(n, ...)
	if n > 50 then
		return 0
	end
	return 1 + F(n)
end
print(down(0), count)
print(type(F))

--== BQ239_X39_SAFE_SIBLING_ALIAS
-- Per-site: F reaches the aliased observer and must be refused; G is pure and must be restored.
local INFO = debug.info
local function who(...)
	return INFO(2, "a")
end
local function F(x)
	local k = x * 2
	local observed = who()
	print(k, observed)
	return k + 1
end
local function G(x)
	local k = x * 3
	return k - 1
end
local function run(v, other, ...)
	local a = G(v)
	local b = F(a)
	local c = F(4)
	return G(b), c
end
print(pcall(run, 7, 3))
print(type(F), type(G))

--== BQ239_X40_SAFE_SIBLING_LATE_META
-- Per-site: the late __index observer is reached only by F's field read; G never indexes obj.
local INFO = debug.info
local obj = {}
local function F(x)
	local k = x * 2
	return k + obj.v
end
setmetatable(obj, { __index = function()
	print("index from", INFO(2, "a"))
	return 1
end })
local function G(x)
	local k = x * 3
	return k - 1
end
local function run(v, other, ...)
	local a = G(v)
	local b = F(a)
	local c = F(4)
	return G(b), c
end
print(pcall(run, 7, 3))
print(type(F), type(G))

--== BQ239_S01_SPLIT_RETURN_INDEX
-- S01-S06 compare name agreement: both keep and f are named, or neither is
-- (both inline, or stripped input). Synthesized names need not match the source.
-- The discarded first result still invokes __index. Its line is part of
-- f's split return, not caller glue. The two observed keep calls must stay inline.
local log = {}
local function onIndex()
	table.insert(log, tostring(debug.info(2, "n")))
	return 5
end
local mt = {}
mt.__index = onIndex
mt.__mul = onIndex
local function keep(v)
	local w = v * 2
	return w
end
local function f(t, k)
	return t[
		k], k
end
local function use(x)
	local p = keep(x)
	local q = keep(x)
	f(x, "s")
	return p, q
end
print(use(setmetatable({}, mt)))
print(#log, log[1] == log[2], (log[1] == "keep") == (log[3] == "f"))
return use

--== BQ239_S02_HEADER_UPVALUES
-- The captured locals are already registers in outer. The inlined addition
-- takes the header line that only loads upvalues in f's own proto.
local log = {}
local function onOp()
	table.insert(log, tostring(debug.info(2, "n")))
	return 3
end
local mt = {}
mt.__mul = onOp
mt.__add = onOp
local function keep(v)
	local w = v * 2
	return w
end
local function outer(x, y)
	local function f() local r = x +
	y end
	local p = keep(x)
	local q = keep(x)
	f()
	return p, q
end
print(outer(setmetatable({}, mt), 1))
print(#log, log[1] == log[2], (log[1] == "keep") == (log[3] == "f"))
return outer

--== BQ239_S03_HEADER_MINUS
-- No instruction in f uses its header line, but its inlined unary minus does.
-- __unm and the two __mul calls expose different callers if only keep is restored.
local log = {}
local function onOp()
	table.insert(log, tostring(debug.info(2, "n")))
	return 3
end
local mt = {}
mt.__unm = onOp
mt.__mul = onOp
local function keep(v)
	local w = v * 2
	return w
end
local function outer(x)
	local function f() local r = -
	x end
	local p = keep(x)
	local q = keep(x)
	f()
	return p, q
end
print(outer(setmetatable({}, mt)))
print(#log, log[1] == log[2], (log[1] == "keep") == (log[3] == "f"))
return outer

--== BQ239_S04_ADD_NIL_CLASS
-- The split addition invokes __add even though its result is dead. The last
-- line of f has only an implicit return in the standalone body.
local log = {}
local function onOp()
	table.insert(log, tostring(debug.info(2, "n")))
	return 3
end
local mt = {}
mt.__mul = onOp
mt.__add = onOp
mt.__index = onOp
local function keep(v)
	local w = v * 2
	return w
end
local function f(a, b) local r = a +
b end
local function use(x)
	local p = keep(x)
	local q = keep(x)
	f(x, "s")
	return p, q
end
print(use(setmetatable({}, mt)))
print(#log, log[1] == log[2], (log[1] == "keep") == (log[3] == "f"))
return use

--== BQ239_S05_INDEX_NIL_CLASS
-- The implicit return shares f's last line with the closing bracket. An
-- inlined lookup on that line can still invoke __index.
local log = {}
local function onOp()
	table.insert(log, tostring(debug.info(2, "n")))
	return 3
end
local mt = {}
mt.__mul = onOp
mt.__add = onOp
mt.__index = onOp
local function keep(v)
	local w = v * 2
	return w
end
local function f(t, k) local v = t[
k] end
local function use(x)
	local p = keep(x)
	local q = keep(x)
	f(x, "s")
	return p, q
end
print(use(setmetatable({}, mt)))
print(#log, log[1] == log[2], (log[1] == "keep") == (log[3] == "f"))
return use

--== BQ239_S06_INDEX_GLUE_CLASS
-- Returning the local on the closing line changes its classification, not
-- the observable lookup. Discarding v must not hide the __index call.
local log = {}
local function onOp()
	table.insert(log, tostring(debug.info(2, "n")))
	return 3
end
local mt = {}
mt.__mul = onOp
mt.__add = onOp
mt.__index = onOp
local function keep(v)
	local w = v * 2
	return w
end
local function f(t, k) local v = t[
k] return v end
local function use(x)
	local p = keep(x)
	local q = keep(x)
	f(x, "s")
	return p, q
end
print(use(setmetatable({}, mt)))
print(#log, log[1] == log[2], (log[1] == "keep") == (log[3] == "f"))
return use
