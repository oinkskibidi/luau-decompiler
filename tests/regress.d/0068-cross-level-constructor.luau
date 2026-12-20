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
--== R19_ARRAY_KEY_SINGLE_RESULT
-- A keyed tail consumes one result even when a positional tail would expand.
local function capture(...)
	local t = {label = "value", [1] = ...}
	local u = {label = "value", [1] = string.byte("ab", 1, 2)}
	print(t[1], t[2], u[1], u[2])
end
capture("one", "two")
--== R19_VARIABLE_KEY_OPEN_LIST
-- The open positional tail reserves zero fixed slots. SETLIST disables
-- overwrite tracking, but the computed key still matters for stripped O0.
local function dump(k, ...)
	local t = {[k] = "key", ...}
	local m = {}
	m.c = "w"
	m.on = "w"
	m.name = "name"
	print(t[k], t[1], t[2])
	for key in m do print(key) end
end
dump("field", "one", "two")
