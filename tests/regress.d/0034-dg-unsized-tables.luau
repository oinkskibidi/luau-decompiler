--== DG_CG1C_MV_SETMT
-- Splitting the declaration makes Luau predict hash slots through setmetatable.
-- The original grows on each raw store, which changes the order seen by pairs.
local mt = {__newindex = function(s, k, v) rawset(s, k, v) end}
local z, t = 0, setmetatable({}, mt)
t.c = "w"
t.on = "w"
t.name = 27
for k in pairs(t) do print(z, k) end
--== DG_CG1C_MV_TABLE
-- A last initializer can look like a standalone local even with debug info.
local z, t = 0, {}
t.c = "w"
t.on = "w"
t.name = 27
for k in pairs(t) do print(z, k) end
--== DG_CG1C_MV_TABLE_FIRST
-- A first initializer's debug lifetime starts only after the other values.
local t, z = {}, 0
t.c = "w"
t.on = "w"
t.name = 27
for k in pairs(t) do print(z, k) end
--== DG_R19_UNKNOWN_MIX
-- No numeric literals: O0 computes the length, O1+ folds the key. Pinning only
-- the second table to O0 when recompiling at O1+ mixes two iteration orders
-- that never occur together in the original program.
local function dump(label, t)
	for key in t do print(label, key) end
end
local t = {pos = {}, z = "z", f = "old", x = false, b = "b",
	h = false, [#"a"] = "one", off = "q"}
t.f = "new"
dump("first", t)
local m = {}
m.c = "w"
m.on = "w"
m.name = "name"
dump("second", m)
--== DG_ONE_SLOT_ESCAPE
-- Only n is predicted. The table escapes before the store; the first insert
-- and subsequent growth must still give the same order with a bare initializer.
local function g(t)
	t[1] = true
	t.a = true
	return true
end
local z, t = 0, {}
t.n = g(t)
for k in pairs(t) do print(z, k) end
--== DG_TWO_SLOTS
-- Two predicted record slots. An alias inserts an array key first, changing
-- when the table rehashes if the records are preallocated.
local z, t = 0, {}
local a = t
a[1] = true
t.c = true
t.on = true
for k in pairs(t) do print(z, k) end
