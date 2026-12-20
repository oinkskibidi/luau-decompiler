--== S019_SR1F_01_capbox_closure_one_table_deep
-- BD (forced / dispatch mode): a closure capturing a by-reference local is printed through a wrapper whose box
-- parameter is `capbox<N>`; every render used to leak one number (k5..a66c09b7: capbox2 here, 2^depth)
--@ present: (function(capbox1)
--@ present: return capbox1.v
--@ absent_re: capbox([02-9]|1\d)
local x = 0
local t = { function() return x end, "one" }
x = x + 1
print(t[1](), t[2])

--== S019_SR1F_02_capbox_closure_two_tables_deep
-- BD: k5..a66c09b7 print capbox4 (the closure is rendered 4 times by the tables' second passes)
--@ present: (function(capbox1)
--@ absent_re: capbox([02-9]|1\d)
local x = 0
local t = { { function() return x end, "two" }, 2 }
x = x + 1
print(t[1][1](), t[1][2], t[2])

--== S019_SR1F_03_capbox_closure_four_tables_deep
-- BD: k5..a66c09b7 print capbox16
--@ present: (function(capbox1)
--@ absent_re: capbox([02-9]|1\d)
local x = 0
local t = { { { { function() return x end, "four" }, 0 }, 1 }, 2 }
x = x + 1
print(t[1][1][1][1](), t[1][1][1][2], t[1][1][2], t[1][2], t[2])

--== S019_SR1F_04_capbox_closure_in_call_argument_table
-- BD: a table argument two levels deep (k5..a66c09b7: capbox4)
--@ present: (function(capbox1)
--@ absent_re: capbox([02-9]|1\d)
local x = 0
local function run(list) return list[1][1]() end
local r = run({ { function() return x end } })
x = x + 1
print(r, x)

--== S019_SR1F_05_capbox_sequential_closures_reuse_the_name
-- BD: three wrappers one after the other, each in its own scope: each binds its box as capbox1 (k5..a66c09b7:
-- capbox1, capbox2, capbox3 although every earlier wrapper's scope had ended)
--@ count: 3 (function(capbox1)
--@ absent_re: capbox([02-9]|1\d)
--@ configs: O0g0 O0g1 O0g2 O1g0 O1g1 O1g2
local x = 0
local f1 = function() return x end
local f2 = function() return x * 2 end
local f3 = function() return x * 3 end
x = x + 1
print(f1(), f2(), f3())

--== S019_SR1F_06_capbox_two_boxes_after_a_sibling
-- BD: a wrapper with two boxes after a sibling wrapper: capbox1, capbox2 (k5..a66c09b7: capbox2 / capbox3, capbox4
-- at O0/O1; O2 inlines both closures)
--@ present: (function(capbox1, capbox2)
--@ absent_re: capbox([03-9]|1\d)
--@ configs: O0g0 O0g1 O0g2 O1g0 O1g1 O1g2
local x, y = 0, 10
local gx = function() return x end
local both = function() return x + y end
x = x + 1
y = y + 1
print(gx(), both())

--== S019_SR1F_07_capbox_nested_wrapper_keeps_open_name
-- BD safety: the inner wrapper is printed while the outer wrapper's capbox1 is in scope (the inner closure reads
-- it): the inner box must take another name, never capbox1 again
--@ present: (function(capbox2)
--@ present: capbox1.v + capbox2.v
--@ configs: O0g0 O0g1 O0g2 O1g0 O1g1 O1g2
local x = 0
local outer = function()
	local y = 0
	local inner = function() return x + y end
	y = y + 5
	return inner
end
x = x + 1
print(outer()())

--== S019_SR1F_08_capbox_and_cap_in_one_table
-- BD: a by-value capture (cap<N>, already freed by popScope) next to a by-reference one (capbox<N>) in a nested table
--@ present_re: \(function\((cap1, capbox1|capbox1, cap1)\)
--@ absent_re: capbox([02-9]|1\d)
local k = tonumber("5")
local x = 0
local t = { { function() return x + k end, "mixed" } }
x = x + 1
print(t[1][1](), t[1][2])

--== S019_SR1F_09_source_parameter_named_like_a_released_box
-- BD (rev_read1 review R1: its case BDR13 verbatim, tasks/rev_read1/out/bd_review_tests.luau): a SOURCE parameter
-- named capbox2. k5..a66c09b7 printed it `capbox2_2`: the wrapper's earlier renders had leaked the reservation of the
-- generated name capbox2. With BD only the open wrapper's capbox1 is reserved, so the source name is kept
--@ present: function(capbox2)
--@ absent: capbox2_2
--@ configs: O0g2 O1g2 O2g2
-- A child source parameter shares the allocator's numeric prefix but is not a generated box.
local value = 10
local handlers = {{function(capbox2)
    value += capbox2
    return value
end}}
print(handlers[1][1](3))
print(handlers[1][1](4))

--== S019_SR1F_10_source_parameter_named_like_the_open_box_stays_renamed
-- BD safety: the source parameter has the name of the wrapper's own (open) box parameter, which the closure reads:
-- it must still be renamed (capbox1_2), else `capbox1.v += capbox1` would read the parameter's field
--@ present_re: return function\(capbox1_2\)
--@ absent_re: return function\(capbox1\)
--@ configs: O0g2 O1g2 O2g2
local value = 10
local handlers = {{function(capbox1)
	value += capbox1
	return value
end}}
print(handlers[1][1](3))
print(handlers[1][1](4))

