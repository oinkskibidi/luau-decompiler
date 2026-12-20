--== R19_SINGLE_ARRAY_KEY
-- Optimized input reserves the array slot and folds the second table's
-- stores. Hashing [1] at O0 must not mix two different original traces.
local t = {pos = {}, z = "z", f = "old", x = false, b = "b",
	h = false, [1] = "one", off = "q"}
t.f = "new"
for k in t do print("first", k) end
local m = {}
m.c = "w"
m.on = "w"
m.name = "name"
for k in m do print("second", k) end
