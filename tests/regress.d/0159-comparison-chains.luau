--== R159_constant_comparison_chains
-- A chain of comparisons into one register (`return x ~= 0 and x ~= 1 and ...`) collapsed only a short tail; the rest
-- printed as a nested `v = false; if x ~= k then ... end` ladder whose output grew quadratically. Each chain must keep
-- its comparison order and stop at the first comparison that decides it.
local function all(x)
	return x ~= 0 and x ~= 1 and x ~= 2 and x ~= 3 and x ~= 4 and x ~= 5 and x ~= 6 and x ~= 7 and x ~= 8 and x ~= 9
		and x ~= 10 and x ~= 11 and x ~= 12 and x ~= 13
end
local function any(x)
	local v = x == 0 or x == 1 or x == 2 or x == 3 or x == 4 or x == 5 or x == 6 or x == 7 or x == 8 or x == 9
		or x == 10 or x == 11 or x == 12 or x == 13
	return v
end
for _, x in { -1, 0, 7, 13, 14, "a" } do
	print(x, all(x), any(x))
end

--== R159_metamethod_comparison_order
-- Comparisons that call __lt / __le / __eq: every call happens once, in source order, until the chain is decided.
local log = {}
local mt = {}
mt.__lt = function(a, b)
	table.insert(log, "lt " .. tostring(rawget(a, "n")) .. " " .. tostring(rawget(b, "n")))
	return rawget(a, "n") < rawget(b, "n")
end
mt.__le = function(a, b)
	table.insert(log, "le " .. tostring(rawget(a, "n")) .. " " .. tostring(rawget(b, "n")))
	return rawget(a, "n") <= rawget(b, "n")
end
mt.__eq = function(a, b)
	table.insert(log, "eq " .. tostring(rawget(a, "n")) .. " " .. tostring(rawget(b, "n")))
	return rawget(a, "n") == rawget(b, "n")
end
local function V(n)
	return setmetatable({ n = n }, mt)
end
local function f(x, y, z)
	return x < y and y <= z and x ~= y and y ~= z and x < z and z <= z and x ~= z and y < z and x <= y
end
local function g(x, y, z)
	return x == y or y == z or z < x or y < x or z <= x or x == z or y <= x
end
print(f(V(1), V(2), V(3)), g(V(1), V(2), V(3)), f(V(2), V(2), V(3)), g(V(3), V(2), V(1)))
print(table.concat(log, ", "))

--== R159_long_returned_chain
-- A returned chain long enough to exceed the inline depth limit.
local function f(x)
	return x ~= 0 and x ~= 1 and x ~= 2 and x ~= 3 and x ~= 4 and x ~= 5 and x ~= 6 and x ~= 7 and x ~= 8 and x ~= 9
		and x ~= 10 and x ~= 11 and x ~= 12 and x ~= 13 and x ~= 14 and x ~= 15 and x ~= 16 and x ~= 17 and x ~= 18
		and x ~= 19 and x ~= 20 and x ~= 21 and x ~= 22 and x ~= 23 and x ~= 24 and x ~= 25 and x ~= 26 and x ~= 27
		and x ~= 28 and x ~= 29 and x ~= 30 and x ~= 31 and x ~= 32 and x ~= 33 and x ~= 34 and x ~= 35 and x ~= 36
		and x ~= 37 and x ~= 38 and x ~= 39 and x ~= 40 and x ~= 41 and x ~= 42 and x ~= 43 and x ~= 44 and x ~= 45
		and x ~= 46 and x ~= 47 and x ~= 48 and x ~= 49 and x ~= 50 and x ~= 51 and x ~= 52 and x ~= 53 and x ~= 54
		and x ~= 55 and x ~= 56 and x ~= 57 and x ~= 58 and x ~= 59
end
print(f(-1), f(0), f(30), f(59), f(60), select("#", f(1)))

--== R159_if_condition_chain
-- The same comparisons as an if condition (no register result) stay an if statement.
local function f(a)
	if a ~= 1 and a ~= 2 and a ~= 3 and a ~= 4 and a ~= 5 and a ~= 6 and a ~= 7 and a ~= 8 then
		return "none"
	end
	return "hit"
end
print(f(0), f(1), f(8), f(9))

--== R159_adjacent_keys
-- Chains of different kinds next to each other: a comparison chain into one register, one into another register, and
-- an and / or chain tested in its own register. Each keeps its own operands, order and result.
local log = {}
local t = setmetatable({}, { __index = function(_, k)
	table.insert(log, k)
	return k ~= "c"
end })
local function f(x, y)
	local a = x ~= 0 and x ~= 1 and x ~= 2 and x ~= 3
	local b = y == 0 or y == 1 or y == 2 or y == 3
	local c = t.a and t.b and t.c and t.d
	local d = a and b and x ~= y and t.e
	return a, b, c, d
end
print(f(5, 2))
print(f(1, 7))
print(table.concat(log, " "))
