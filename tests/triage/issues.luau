--== R19_optimized_to_O0
-- #68
local function dump(label, t)
    for key in t do print(label, key) end
end
local t = {pos = {}, z = "z", f = "old", x = false, b = "b", h = false, [#"a"] = "one", off = "q"}
t.f = "new"
dump("first", t)
local m = {}
m.c = "w"
m.on = "w"
m.name = "name"
dump("second", m)

--== DG_cross_level_stripped_multi_local
-- #69
local z, t = 0, {}
t.c = "w"
t.on = "w"
t.name = 27
for k in pairs(t) do print(z, k) end
