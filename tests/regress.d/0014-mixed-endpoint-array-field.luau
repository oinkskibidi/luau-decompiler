--== CG_R9G_MIXED_ENDPOINTS_PREEXISTING
-- #14: at O1/O2 -> O0, printing [1] as a positional field kept the first
-- table in optimized order while the setmetatable local followed O0.
-- Both orders and the __newindex log must match one complete original trace.
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local function order(name, t)
	local r = {}
	for k, v in pairs(t) do r[#r + 1] = tostring(k) .. "=" .. (type(v) == "table" and "tbl" or tostring(v)) end
	print(name, #t, table.concat(r, ","))
end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function f0()
	local t = {pos = {}, z = 1, f = 2, x = false, b = 5, h = false, [1] = 1, off = "q"}
	t.f = 0
	order("t", t)
end
local function f2(flag)
	local m1 = setmetatable({}, MTN)
	m1.c = flag and "w" or "v"
	m1.on = "w"
	m1.name = 27
	order("m1", m1)
end
f0()
f2(true)
f2(false)
print(table.concat(LOG, " "))

--== CG_CGH_READ_BEFORE_STORES_SMT
-- #14: sizing must not move stores ahead of an observable __index read.
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end, __index = function(s, k) L("idx." .. tostring(k)) return nil end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(a, b)
	local m = setmetatable({}, MTN)
	L(tostring(m.zz))
	m.off = a
	m.kind = b
	m.d = 87
	m.h = a .. b
	m.z = 1
	return m
end
for _, x in {{"p", "q"}, {"r", "s"}} do
	local m = f(x[1], x[2])
	print(keys(m))
end
print(table.concat(LOG, " "))
