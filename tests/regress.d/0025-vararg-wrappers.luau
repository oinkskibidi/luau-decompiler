--== CX_NESTED_IIFE
-- CX: wrapping a vararg expression must preserve its argument list and result count.
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(...)
	local t = {a = 1, z = select("#", ...), [K("b")] = {c = select("#", ...), [K("d")] = select("#", ...), e = (...)}, f = select(2, ...)}
	return t.b.d, t.b.e, t.f
end
print(f(7, 8, nil))
print(f())
print(table.concat(LOG, " "))

--== CX_NESTED_CLOSURE_VARARG_NO_TRIGGER
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(flag)
	local t = {a = 1, b = tostring(flag), [K("g")] = function(...) return select("#", ...) end, h = flag}
	return t.g(1, nil, nil), t.h
end
local function v(...)
	local t = {a = 1, m = select("#", ...), [K("g")] = function(...) return ... end, n = select("#", ...)}
	return t.g(4, 5), t.n
end
print(f(true))
print(v(1, nil))
print(table.concat(LOG, " "))

--== CXG_NONVARARG_IIFE
-- fix_62127 CX guard: an evaluation-order IIFE in a NON-vararg function must stay `(function() .. end)()` (no `...`)
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, a, b)
	local t = {d = N(flag), b = (if flag then 2 else a), [K(3)] = (if flag then b else 0), tag = 2.5}
	return t[3], t.b, t.d
end
print(f(true, 1, 2))
print(f(false, nil, 3))
print(cnt, table.concat(LOG, " "))

--== CXG_VARARG_FN_IIFE_WITHOUT_VARARG
-- fix_62127 CX guard: an IIFE inside a vararg function whose body does not use `...` stays `(function() .. end)()`
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, ...)
	local n = select("#", ...)
	local t = {d = N(flag), b = (if flag then 2 else n), [K(3)] = (if flag then n else 0), tag = 2.5}
	return t[3], t.b, t.d
end
print(f(true, 1, nil, nil))
print(f(false))
print(cnt, table.concat(LOG, " "))

--== CX_R5_3361_VARARG_CONSTRUCTOR
-- At O2 the constructor wrapper put ... inside a non-vararg function
-- (fuzz_r5 seeds 3361, 4000 and 5845). Keep the key calls observable.
local count, a = 0, "value"
local function key(k)
	count += 1
	return k
end
local function make(flag, ...)
	local t = {
		[key(5)] = false, [true] = a, [key(5)] = if flag then nil else 9,
		[key("id")] = select("#", ...), off = count, kind = if flag then 5 else {id = 5},
	}
	return t
end
local function show(t)
	print(t[5], t[true], t.id, t.off, type(t.kind), if type(t.kind) == "table" then t.kind.id else t.kind, count)
end
show(make(true, 1, nil, 3))
show(make(false))
