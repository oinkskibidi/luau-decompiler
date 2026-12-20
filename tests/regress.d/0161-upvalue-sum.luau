--== R161_upvalue_sum_order
-- Depth 41 used to spill the partial sum, then every following addition.
-- The next addition runs __add before the final capture is read. Both calls
-- must observe the write through the same shared upvalue.
local function make(...)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11,
		x12, x13, x14, x15, x16, x17, x18, x19, x20, x21, x22, x23,
		x24, x25, x26, x27, x28, x29, x30, x31, x32, x33, x34, x35,
		x36, x37, x38, x39, x40, x41, x42, x43, x44, x45, x46, x47 = ...
	x41 = setmetatable({}, { __add = function(left)
		x47 += left
		return left
	end })
	return function()
		return x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11
			+ x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23
			+ x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35
			+ x36 + x37 + x38 + x39 + x40 + x41 + x42 + x43 + x44 + x45 + x46 + x47
	end
end
local sum = make(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16,
	17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32,
	33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48)
print(sum(), sum())
