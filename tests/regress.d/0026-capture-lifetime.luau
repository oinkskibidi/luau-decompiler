--== CY_branch_capture_after_folded_initializer
-- Folding the first table into keys leaves no printed local for acc. The closure
-- captures the outer cell, so it must observe the post-branch length 3, not 1.
local Lg = {}
local function log(...)
	local t = {}
	for i = 1, select("#", ...) do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, " ")
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ",")
end
local D = {3, 1, 4}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
log(keys(acc))
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
print(table.concat(Lg, "\n"))
--== CY_loop_capture_after_folded_initializer
-- Both iterations capture the same cell. The final write must reach both
-- readers even though the surrounding function never reads acc again.
local Lg = {}
local function log(...)
	local t = {}
	for i = 1, select("#", ...) do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, " ")
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ",")
end
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
log(keys(acc))
local readers = {}
for i = 1, 2 do
	acc = {G.f(i)}
	readers[i] = function() return #acc, acc[1] end
end
acc = {3, 2, 1}
log(readers[1]())
log(readers[2]())
print(table.concat(Lg, "\n"))
