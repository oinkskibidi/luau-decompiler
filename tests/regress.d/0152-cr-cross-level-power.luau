--== CR_R5C_NEW10_constant_register_printed_as_literal_power_operand
-- Issue #152: at O0g0/O0g1, reassigned constant bases (a, z, c) lost their
-- reassignments and were printed as compile-time constants while the runtime
-- call result w compiled to POWK at O1/O2, mixing O0 pow() and O1/O2 fast-path
-- power results across optimization levels.
local a = -1 / 0
print("a", a ^ 0.5)
a = 2
local z = -0
print("z", 1 / (z ^ 0.5))
z = 3
local c = 0.1 + 0.2
print("c", string.format("%.17g", c ^ 3))
c = 4
local function id(v) return v end
local w = id(-1 / 0)
print("w", w ^ 0.5)
print(a, z, c)

--== CR_152_region_reassigned_base_with_runtime
-- Issue #152 (value region): the same reassigned constant base read at the
-- start of a collapsed conditional region next to a runtime call result.
local function id(v) return v end
local function run(flag)
	local a = -1 / 0
	local w = id(-1 / 0)
	print("r", if flag then a ^ 0.5 else 7, w ^ 0.5)
	a = 2
	print(a)
end
run(true)
run(false)
