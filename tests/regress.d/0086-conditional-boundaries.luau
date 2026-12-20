--== RD11_short_circuit_keeps_value
-- An effectful right operand supplies both the test and the value after the join.
-- Do not evaluate it on the skipped path or turn its result into a boolean.
local function observe(x)
	print("rhs", x)
	return x
end
local function run(a, x, outer)
	local result = if outer then a and observe(x) or -100 else -1
	print(result)
end
run(true, 42, true)
run(true, false, true)
run(false, 42, true)
run(true, 42, false)

--== RD11_short_circuit_nested_join
-- At O2 the inlined operand branches internally before its comparison.
-- Both returns must reach the comparison exactly once and keep the elseif path.
local function choose(x)
	print("choose", x)
	if x > 5 then return x - 2 end
	if x < 1 then return -x end
	return x + 1
end
local function test(skip, x)
	if skip or choose(x) == 3 then
		print("yes", x)
	elseif x < 0 then
		print("negative")
	else
		print("no")
	end
end
for _, x in { -1, 2, 4, 8 } do
	test(true, x)
	test(false, x)
end
