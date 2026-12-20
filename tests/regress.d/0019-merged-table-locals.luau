--== CO_TSHAPE01_merged_local_reassignment_changes_predicted_array_size
-- Passes on v17 at 788b1c8 (triage run 50634762174).
-- Merging disjoint locals can change the predicted array size and the length before an append.
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local F = {}
local O = {v = 0}
function O:add(x) self.v += x return self end
local v4 = #{k1 = 5, nil, k2 = 7, nil, [6] = 0}
local function f5(p6)
	return p6
end
local v7 = f5(3)
if not (0 <= (v7 % 3)) or 1 == 1 then
	local t8 = {}
	t8[2] = 5
	t8[#t8 + 1] = v4
	t8[1] = (v7 * 4)
	log(#t8, t8.k1, t8[2])
end
if v7 <= v4 then
	local t21 = {[5] = -1, k3 = h2(v7), v7}
	t21[2] = v7
end
print(table.concat(Lg, '\n'))
