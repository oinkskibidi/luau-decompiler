--== RD11_r9_inlined_early_return
-- O2 inlines both calls to find. The early return inside the loop used to
-- make check fall back to a state machine in normal mode at O2g2.
local function find(t, x)
	for i, v in ipairs(t) do
		if v == x then
			return i
		end
	end
	return nil
end
local function check(list)
	local a = find(list, 3)
	local b = find(list, 9)
	return a, b
end
print(check({1, 2, 3}))
