--== I202_STAGED_COMPARE_LOCAL
-- issue 202: a staged short-circuit flag whose tail is a register holding a comparison printed `cond = not not v`.
-- Structurer:stageCondition now drops the truth conversion only when every definition reaching the branch is a
-- boolean (comparison, `not`, boolean constant, copies of those). Behaviour must stay exact on every path.
local LOG = {}
local function D(s, k)
	local r = string.byte(s, k) == 49
	LOG[#LOG + 1] = tostring(r)
	return r
end
local function f(a, s)
	if a and string.byte(s, 1) == 49 then
		return 1
	end
	return 0
end
local function g(a, s, n)
	local v = string.byte(s, n) == 49
	LOG[#LOG + 1] = tostring(v)
	if a and v then
		LOG[#LOG + 1] = "both"
	elseif D(s, 1) then
		LOG[#LOG + 1] = "d"
	end
	return v
end
print(f(true, "1"), f(true, "0"), f(false, "1"))
for _, a in {true, false} do
	for _, s in {"10", "01", "11", "00"} do
		print(g(a, s, 2))
	end
end
print(table.concat(LOG, ","))

--== I202_STAGED_RAWEQUAL
-- issue 202: rawequal compiled as a builtin FASTCALL always returns a boolean, even for tables with __eq
local mt = { __eq = function()
	return true
end }
local a, b = setmetatable({}, mt), setmetatable({}, mt)
local function h(x, y, z)
	if x and rawequal(y, z) then
		return "same"
	elseif y == z then
		return "eq"
	end
	return "none"
end
print(h(true, a, a), h(true, a, b), h(false, a, b), h(1, 2, 2), h(nil, 2, 2))

--== I202_STAGED_VALUE_KEPT
-- issue 202: a tail value that may be a non-boolean (a parameter, a call result) keeps its truth conversion
local function pick(n)
	if n == 1 then
		return "s"
	elseif n == 2 then
		return 0
	end
	return nil
end
local function k(a, n, v)
	local t = pick(n)
	if a and t then
		return "t", t
	elseif v then
		return "v", v
	end
	return "none"
end
for _, a in {true, false} do
	for n = 1, 3 do
		print(k(a, n, n > 1 and n or nil))
	end
end

--== I202_STAGED_REBOUND_RAWEQUAL
-- issue 202: a program that rebinds rawequal gets no FASTCALL; the call's value can be any type and keeps `not not`
rawequal = function(x, y)
	return x == y and "yes" or nil
end
local function m(a, x, y)
	if a and rawequal(x, y) then
		return 1
	elseif x then
		return 2
	end
	return 3
end
print(m(true, 1, 1), m(true, 1, 2), m(false, 1, 1), m(true, nil, 2))

--== I202_STAGED_PARAM_AND_CAPTURE_KEPT
-- issue 202: a parameter and a register a closure rewrites by reference are not proven booleans
local function k(a, b, n, set)
	local v = n == 1
	local function put(x)
		v = x
	end
	set(put)
	if a and b then
		return "ab", b
	elseif n > 3 and v then
		return "v", v
	elseif a and v then
		return "av", v
	end
	return "none", v
end
print(k(true, 1, 1, function() end))
print(k(true, nil, 2, function(p) p("s") end))
print(k(nil, nil, 5, function(p) p(0) end))
print(k(true, false, 3, function(p) p(nil) end))
