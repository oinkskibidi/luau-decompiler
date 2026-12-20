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
-- The compiler counts both indices even when the first store does not run.
-- Index 2 alone stays in the hash part unless two array slots were reserved.
local z, t = 0, {}
if ... then t[1] = true end
t[2] = true
print(z, #t)
--== DG_F1_ONE_ARRAY_SLOT
-- Unlike a single hash slot, one array slot changes whether inserting index
-- 2 during the RHS triggers a rehash before index 1 has been assigned.
local function g(t)
	t.c = 1
	t.on = 1
	t.name = 1
	t[2] = 1
	return 1
end
local z, t = 0, {}
t[1] = g(t)
for k in pairs(t) do print(z, k) end
--== DG_F2_NUMERIC_FOR
-- Luau counts the loop's constant range even when the store never runs.
local z, t = 0, {}
for i = 1, 10 do
	if c then t[i] = true end
end
t[2] = true
print(z, #t)
--== DG_F2_NUMERIC_FOR_OVER_LIMIT
-- Control: the default-step range exceeds TableShape's 16-slot limit.
local z, t = 0, {}
for i = 1, 17 do
	if c then t[i] = true end
end
t[2] = true
print(z, #t)
--== DG_F2_CAPTURED_STORES
-- The compiler sees stores through an upvalue, even though the enclosing
-- function's own statement list has no field assignments.
local z, t = 0, {}
local function f()
	t.c = "w"
	t.on = "w"
	t.name = 27
end
f()
for k in pairs(t) do print(z, k) end
