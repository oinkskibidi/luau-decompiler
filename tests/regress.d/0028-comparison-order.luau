--== DAM01_index_metamethod_order_ge
-- DA: comparisons must preserve operand order and branch polarity.
local LOG = {}
local t = setmetatable({}, { __index = function(_, k) LOG[#LOG + 1] = k return #k end })
local function f()
	if t.xx >= t.y then
		return "ge"
	end
	return "lt"
end
print(f(), table.concat(LOG, ","))

--== DAM02_index_metamethod_order_gt_value
local LOG = {}
local t = setmetatable({}, { __index = function(_, k) LOG[#LOG + 1] = k return #k end })
local function f()
	local b = t.xx > t.y
	return b
end
print(f(), table.concat(LOG, ","))

--== DAM03_global_reads_order_ge
local LOG = {}
local env = setmetatable({}, { __index = function(_, k) LOG[#LOG + 1] = k return #k end })
local function f()
	if AAA >= BB then
		return "ge"
	end
	return "lt"
end
setfenv(f, env)
print(f(), table.concat(LOG, ","))

--== DAM04_le_metamethod_args
local LOG = {}
local mt = { __le = function(a, b) LOG[#LOG + 1] = a.n .. "<=" .. b.n return a.n <= b.n end,
	__lt = function(a, b) LOG[#LOG + 1] = a.n .. "<" .. b.n return a.n < b.n end }
local function O(n) LOG[#LOG + 1] = "mk" .. n return setmetatable({ n = n }, mt) end
local r1 = O(1) >= O(2)
local r2 = O(3) > O(4)
local r3 = not (O(5) >= O(6))
print(r1, r2, r3, table.concat(LOG, ","))

--== DAM05_nan
local function N(v) return v end
local nan = 0 / 0
local a = N(nan) >= N(1)
local b = not (N(nan) >= N(1))
local c = N(1) > N(nan)
local d = not (N(1) > N(nan))
local e
if N(nan) >= N(nan) then e = "x" else e = "y" end
print(a, b, c, d, e)
