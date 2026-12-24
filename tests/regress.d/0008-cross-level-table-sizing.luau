--== BT_NEW5_CROSSOPT_SPLIT_CTOR_RELIES_ON_O1_TABLE_SHAPE_PREDICTION
-- A named closure splits this constructor after `on` at O1/O2 with debug
-- names. Replaying it as {} plus stores loses NEWTABLE B=4 at O0, swapping
-- `on` and `hp` in pairs order. The original has B=4 at every level.
local t = {on = 7, e = function() return 1 end, hp = 59, c = 2, name = 0, [true] = 1}
local r = {}
for k in pairs(t) do
	r[#r + 1] = tostring(k)
end
print(table.concat(r, ","))

--== BT_GENUINE_EMPTY_TABLE_STORES
-- The same optimized shape can come from a genuinely empty initializer.
-- Here O0 starts unsized, so either complete original trace is valid.
local t = {}
t.on = 7
function t.e() return 1 end
t.hp = 59
t.c = 2
t.name = 0
t[true] = 1
local r = {}
for k in pairs(t) do
	r[#r + 1] = tostring(k)
end
print(table.concat(r, ","))

--== BT_ONE_LINE_EMPTY_TABLE_STORES
-- At g1 the line evidence matches the literal. Padding is safe because it
-- preserves the optimized input's trace. At g2 the local starts immediately.
local t = {} t.on = 7 function t.e() return 1 end t.hp = 59 t.c = 2 t.name = 0 t[true] = 1
local r = {}
for k in pairs(t) do
	r[#r + 1] = tostring(k)
end
print(table.concat(r, ","))
