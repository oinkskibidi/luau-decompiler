--== CI_NEW8_FORCED_SPLIT_CTOR_SETLIST_EMULATION_CANNOT_REGROW_ARRAY
-- The write to [6] can shrink the sparse five-slot array. The final SETLIST
-- must grow it back, even when both conditionals split the constructor.
local function row(flag)
	local t = {nil, nil, if flag then 3 else {id = 3}, {4}, [6] = "six", if flag then 5 else {id = 5}}
	return t
end
local t = row(false)
print(#t, (next(t)), type(t[5]), t[6])

--== CH_NEW7_FORCED_CUT_CTOR_INT_KEY_DISABLES_PADDING
-- [2] is inside the four positional entries already emitted. It must not
-- suppress the reservation for slots 5..9 after the constructor is cut.
local count = 0
local function tick(v)
	count += 1
	return v
end
local function row(flag)
	local t = {"a", "b", "c", [2] = "B", "d", [1] = if flag then "A" else {id = 1}, tick(nil), count, nil, nil, [4] = if flag then "D" else {id = 4}, "j"}
	return t
end
local t = row(false)
print(#t, type(t[1]), t[2], type(t[4]), t[9], count)

--== CJ_NEW9_REJOINED_KEYONLY_CTOR_GAINS_O1_ARRAY_PREDICTION
-- Cutting before the repeated [2] leaves an ordered [1], [2] prefix,
-- which the optimizing compiler would size as an array instead of a hash.
local count = 0
local function tick(v)
	count += 1
	return v
end
local function make()
	local t = {name = "n", [1] = tick(nil), [2] = nil, [2] = 1}
	return t
end
local t = make()
print(#t, (next(t)), count)

--== CC_READ2_BT_OBSERVED_DECL_EXTRA
-- A live __newindex can insert an additional key. Dead padding keys
-- must not change iteration order after these observed writes.
local calls = 0
local MT = {__newindex = function(t, k, v)
	calls += 1
	collectgarbage("collect")
	rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
	local t = setmetatable({}, MT)
	t.h = 1
	t.id = 2
	t.pos = 3
	local rows = {}
	for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
	print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_EXTRA
-- A conditional temporary before the initializer can reuse its register.
local calls = 0
local MT = {__newindex = function(t, k, v)
	calls += 1
	collectgarbage("collect")
	rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
	local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
	local t = setmetatable({}, MT)
	t.h = 1
	t.id = 2
	t.pos = 3
	local rows = {}
	for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
	print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_EXTRA
-- The same shape is predicted with a separate setmetatable call.
local calls = 0
local MT = {__newindex = function(t, k, v)
	calls += 1
	collectgarbage("collect")
	rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
	local t = {}
	setmetatable(t, MT)
	t.h = 1
	t.id = 2
	t.pos = 3
	local rows = {}
	for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
	print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)
