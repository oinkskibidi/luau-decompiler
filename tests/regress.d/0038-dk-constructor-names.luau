--== DK_named_store_live_key
-- A register holding the function name is still a computed key when read again.
local k = "foo"
local t = {}
local function foo() return debug.info(1, "n") end
t[k] = foo
print(k, debug.info(t.foo, "n"), t.foo())

--== DK_named_item_live_key
-- Folding the value without the key would print [k] = function and lose foo's name.
local k = "foo"
local function foo() return debug.info(1, "n") end
local t = {[k] = foo}
print(k, debug.info(t.foo, "n"), t.foo())

--== DK_large_record_first_named
-- More than 32 fields already require NEWTABLE; bracketing new would strip its name.
local t = {
	new = function() return debug.info(1, "n") end,
	k2 = 2, k3 = 3, k4 = 4, k5 = 5, k6 = 6, k7 = 7, k8 = 8, k9 = 9,
	k10 = 10, k11 = 11, k12 = 12, k13 = 13, k14 = 14, k15 = 15, k16 = 16,
	k17 = 17, k18 = 18, k19 = 19, k20 = 20, k21 = 21, k22 = 22, k23 = 23,
	k24 = 24, k25 = 25, k26 = 26, k27 = 27, k28 = 28, k29 = 29, k30 = 30,
	k31 = 31, k32 = 32, k33 = 33,
}
print(debug.info(t.new, "n"), t.new(), t.k33)

--== DK_split_record_first_named
-- A split computed store leaves a record prefix. Bracket a data field, not the named closure.
local function make(c)
	local t = {
		new = function() return debug.info(1, "n") end,
		a = 1, b = 2,
		[if c then (function() return 1 end)() else 2] = 3,
	}
	print(debug.info(t.new, "n"), t.new(), t.a, t.b, t[2])
end
make(true)
make(false)

--== DK_split_record_only_named
-- The prefix may have no data field available to force sequential insertion.
local function make(c)
	local t = {
		new = function() return debug.info(1, "n") end,
		a = function() return 1 end, b = function() return 2 end,
		[if c then (function() return 1 end)() else 2] = 3,
	}
	print(debug.info(t.new, "n"), t.new(), debug.info(t.a, "n"), debug.info(t.b, "n"), t[2])
end
make(true)
make(false)
