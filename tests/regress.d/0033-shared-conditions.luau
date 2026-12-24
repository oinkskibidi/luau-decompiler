--== DFV_or_and_value
-- DF: shared conditions must not duplicate a test or reorder its side effects.
local function f(x, y, c)
	local v = (x == 1 or c) and y ~= 3
	return v
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, nil), f(1, 2, false))

--== DFV_and_or_value
local function f(x, y, c)
	local v = (x == 1 and c) or y ~= 3
	return v
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, nil), f(1, 2, false))

--== DFV_not_or_and_value
local function f(x, y, c)
	local v = (not (x == 1) or c) and y ~= 3
	return v
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, nil), f(1, 2, false))

--== DFV_or_and_call_arg
local function f(x, y, c)
	return tostring((x == 1 or not c) and y ~= 3)
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, nil), f(1, 2, false))

--== DFV_or_and_locals_value
local function f(a, b, c)
	local v = (a or b) and c
	return v
end
print(f(1, 2, 3), f(nil, 2, 3), f(nil, false, 3), f(false, nil, 3), f(1, nil, nil), f(nil, 2, false))

--== DF2_value_or3_and
local M = setmetatable({}, nil)
function M.f(a, b, c, d)
	return (a or b or c) and d
end
print(M.f(1, nil, nil, 2), M.f(nil, nil, nil, 2), M.f(nil, false, 3, 4), M.f(false, 1, nil, nil), M.f(nil, nil, false, 1))

--== DFR_nan_or_and_value
local function f(x, y, c, z)
	return (x <= y or c) and z > 1
end
local nan = 0 / 0
print(f(nan, 1, false, 2), f(nan, 1, true, 2), f(1, 2, false, 2), f(1, 2, false, 0), f(2, 1, nil, 5), f(2, 1, "s", 5))
