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

--== CX_SELECT_TRAILING_NILS
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {d = "s", b = (if flag then 2 else select("#", ...)), [K(3)] = (if flag then select("#", ...) else 0), tag = 2.5}
	return t[3], t.d, t.tag
end
print(f(true, 1, nil, nil))
print(f(true))
print(f(false, nil))
print(cnt, table.concat(LOG, " "))

--== CX_SEED42_SHAPE_SELECT_BEFORE_KEY
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function show(v) return type(v) == "function" and "function" or tostring(v) end
local function f2(flag, ...)
	local l2_0 = 5
	local out = {}
	for k, v in pairs({d = "s", b = (if flag then 2 else select('#', ...)), [K(3)] = (if flag then select('#', ...) else #{l2_0}), tag = 2.5}) do
		out[#out + 1] = show(k) .. "=" .. show(v)
	end
	table.sort(out)
	return table.concat(out, ",")
end
print(f2(true, 1, nil, nil))
print(f2(false))
print(cnt, table.concat(LOG, " "))

--== CX_INNER_CTOR_IN_BRANCH
-- fix_62127 CX: the IIFE sits in an inner constructor built inside an if-statement branch of a vararg function
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {d = "s", b = (if flag then 2 else select("#", ...)), [K(3)] = (if flag then {e = "i", c = (if flag then 7 else select("#", ...)), [K(4)] = select("#", ...), z = 1} else 0), tag = 2.5}
	return type(t[3]) == "table" and t[3][4] or t[3], t.d
end
print(f(true, 1, nil, nil))
print(f(true))
print(f(false, 5))
print(cnt, table.concat(LOG, " "))

--== CX_MERGED_NESTED_CTORS
-- fix_62127 CX: one IIFE carries the inlined statements of three nested keys and returns nested constructors that use `...`
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {a = N(flag), [K(3)] = {c = N(1), [K(4)] = {d = N(2), [K(5)] = select("#", ...)}, z = select(2, ...)}, tag = 2.5}
	return t[3][4][5], t[3].z, t.a, t.tag
end
print(f(true, 1, nil, nil))
print(f(false))
print(f(true, "x", "y"))
print(cnt, table.concat(LOG, " "))

--== CX_IIFE_VALUE_FIRST_VARARG
-- fix_62127 CX: the IIFE's value is `(...)` (first vararg, truncated) and `select(2, ...)`
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, ...)
	local t = {a = N(flag), [K("v")] = (...), w = 1, [K("s")] = select(2, ...)}
	return t.v, t.s, t.a
end
print(f(true, "p", "q"))
print(f(false))
print(f(nil, nil, false))
print(cnt, table.concat(LOG, " "))
