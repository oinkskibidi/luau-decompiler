--== DT_DAL01_plain_upvalue_item_then_dead_upvalue_arg
-- O2 inlines K but still loads its argument. Printing that load as a
-- statement cuts the constructor before [3], changing its array size and
-- the length across the hole at [2].
local function K(v)
	return 7
end
local a = tonumber("3")
local b = tostring("b")
local ok = pcall(function()
	local t = {id = b, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL02_pairs_order_length_item_then_dead_upvalue_arg
-- Even without a hole, later indexed stores can rehash the named fields.
local function K(v)
	return 7
end
local a = tonumber("3")
local log = {}
local ok = pcall(function()
	local t = {id = #log, name = 0, draw = 7, [1] = 1, [2] = 2, [3] = K(a), [4] = 2}
	local keys = {}
	for k in pairs(t) do
		table.insert(keys, tostring(k))
	end
	print(#t, table.concat(keys, ","))
end)
print(ok)

--== DT_DAL03_call_item_then_dead_upvalue_arg
local function K(v)
	return 7
end
local a = tonumber("3")
local ok = pcall(function()
	local t = {id = tostring(1), [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL04_field_item_then_dead_upvalue_arg
local function K(v)
	return 7
end
local a = tonumber("3")
local cfg = {n = 1}
local ok = pcall(function()
	local t = {id = cfg.n, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL05_g2_named_inlined_parameter
-- At g2 even the single-use parameter can become a separate debug local.
local function K(v)
	return v
end
local a = tonumber("3")
local log = {}
local ok = pcall(function()
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t, t[3])
end)
print(ok)

--== DT_DALG01_constant_items_dead_upvalue_arg_hoisted
local function K(v)
	return 7
end
local a = tonumber("3")
local ok = pcall(function()
	local t = {id = 0, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DALG03_dead_global_import_arg
local function K(v)
	return 7
end
local log = {}
local ok = pcall(function()
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(someglobal)}
	print(#t)
end)
print(ok)

--== DT_DALG06_unused_argument_getter_order
-- A getter can run even without getfenv/setfenv in the program. Its truthy
-- result is ignored, but its position after the other reads is observable.
local function K(v)
	return 7
end
local log = {}
setmetatable(_G, {__index = function(_, k)
	table.insert(log, k)
	if k == "someglobal" then return true end
end})
local ok = pcall(function()
	local t = {id = first, [1] = 1, [2] = missing, [3] = K(someglobal)}
	print(#t, t[3])
end)
print(ok, table.concat(log, ","))
