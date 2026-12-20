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

--== CI_SPLIT_LIST_SNAPSHOT_BEFORE_LATER_BRANCH
-- The first list batch reads a captured value and calls a function. Keep
-- its evaluation here, even though the next branch reuses its registers.
local count = 0
local function bump()
	count += 1
	return count, 100
end
local function row(flag)
	local t = {nil, nil, if flag then count else {count}, bump(), [6] = "six", if flag then bump() else {bump()}}
	print(#t, next(t), if flag then t[3] else t[3][1], t[4], if flag then t[5] else t[5][1], t[6], count)
end
row(true)
row(false)
