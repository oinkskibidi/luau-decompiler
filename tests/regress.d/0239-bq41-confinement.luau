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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f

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
return f, a, b, c, d, e, g, h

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
return bool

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
return weight, flip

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
return weight, bool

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
return offset, missing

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
return item, flip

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
return seen, bool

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
return gap, flip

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
return flip, bool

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
return inner, outer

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
return inner, outer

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
return child, parent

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
return child, parent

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
return child, parent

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
return child, parent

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
return child, parent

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
return observed, bool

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
return observed, bool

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
return observed, bool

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
return weight, bool

--== BQ239_C01_COMPUTED_LEVEL
-- The level is not in a constant operand. Position agreement detects an added
-- Lua frame at only one of the protected calls, even with debug info stripped.
local level = tonumber("2")
local function f(x)
	local k = x * 3
	print(k)
	error("end", level)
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
return f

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
return f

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
return f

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
return f
