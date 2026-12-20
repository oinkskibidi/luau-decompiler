--== DR_FCI01_two_records_one_local_index_item
-- Passes on v17 at 788b1c8 (triage run 50634762174).
-- Splitting an array item from a full record constructor can change pairs order on rehash.
local i1 = tonumber("10")
local t = {draw = 1, name = 2, [1] = i1}
local keys = {}
for k, v in pairs(t) do
	table.insert(keys, tostring(k) .. "=" .. tostring(v))
end
print(#t, table.concat(keys, ","))

--== DR_FCI02_local_index_item_then_constant_items
-- Passes on v17 at 788b1c8 (triage run 50634762174).
-- Splitting an array item from a full record constructor can change pairs order on rehash.
local cnt = 0
local i = tonumber("1")
local t = {draw = 1, name = 1, [1] = i, [2] = 2, [3] = false, [4] = "s"}
local keys = {}
for k, v in pairs(t) do
	table.insert(keys, tostring(k) .. "=" .. tostring(v))
end
print(#t, cnt, table.concat(keys, ","))

--== DR_FCI03_loop_variable_index_item
-- Passes on v17 at 788b1c8 (triage run 50634762174).
-- Splitting an array item from a full record constructor can change pairs order on rehash.
local cnt = 0
for i = 1, 1 do
	local t = {draw = i, name = 1, [1] = i, [2] = 2, [3] = false, [4] = "s"}
	local keys = {}
	for k, v in pairs(t) do
		table.insert(keys, tostring(k) .. "=" .. tostring(v))
	end
	print(#t, cnt, table.concat(keys, ","))
end

--== DR_FCI04_parameter_index_item
-- Passes on v17 at 788b1c8 (triage run 50634762174).
-- Splitting an array item from a full record constructor can change pairs order on rehash.
local function make(v)
	local t = {draw = 1, name = 2, [1] = v}
	local keys = {}
	for k, w in pairs(t) do
		table.insert(keys, tostring(k) .. "=" .. tostring(w))
	end
	return #t .. " " .. table.concat(keys, ",")
end
print(make(tonumber("3")))
