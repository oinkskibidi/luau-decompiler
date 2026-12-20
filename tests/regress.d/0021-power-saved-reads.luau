--== R_CR_runtime_power_base
-- A reassigned base uses the VM's POWK fast paths. Printing it as a literal
-- lets the compiler fold with pow instead, changing infinity, zero and rounding.
local a = -1 / 0
print(a ^ 0.5)
a = 2
local z = -0
print(1 / (z ^ 0.5))
z = 3
local c = 0.1 + 0.2
print(string.format("%.17g", c ^ 3))
c = 4
print(a, z, c)

--== R_CQ_dispatch_constant_base
-- O0 -> O1/O2: a mutable dispatch register loses the constant local and
-- selects a runtime square root instead of folding the power.
local x = -1 / 0
print(x ^ 0.5)

--== R_CS_saved_upvalue
-- O2 can inline run into the owner of acc. A compound assignment then
-- reads the updated register after h instead of using the saved value.
local acc = 1
local function h()
	acc = acc * 10
	return 2
end
local function run()
	local before = acc
	acc = before + h()
	return acc
end
local first = run()
local second = run()
print(first, second)

--== R_CR_deep_mutable_exponent
-- Both a direct POW and one inside a value region must keep the runtime
-- exponent even beyond twelve arithmetic definitions.
local function run(x, flag)
	local e0 = 0.5
	local e1 = e0 + 0
	local e2 = e1 + 0
	local e3 = e2 + 0
	local e4 = e3 + 0
	local e5 = e4 + 0
	local e6 = e5 + 0
	local e7 = e6 + 0
	local e8 = e7 + 0
	local e9 = e8 + 0
	local e10 = e9 + 0
	local e11 = e10 + 0
	local e12 = e11 + 0
	local e13 = e12 + 0
	local direct = x ^ e13
	local conditional = if flag then x ^ e13 else 7
	e13 = 3
	print(direct, conditional, e13)
end
run(-1 / 0, true)
run(4, false)

--== R_CR_mixed_exponents
-- A never-reassigned exponent and its literal twin must follow the same
-- optimization endpoint across the entire trace.
local function run(x)
	local exponent = 0.5
	local first = x ^ exponent
	return first, x ^ 0.5, exponent
end
print(run(-1 / 0))

--== R_CR_store_before_exponent_reassignment
-- A single earlier store can consume the old value of the same local.
-- Folding the exponent but not the base changes pow(-inf, 0.5) into sqrt.
local t = {}
local e = 3
t.v = e
e = 0.5
local x = -1 / 0
print(x ^ e)
x = 2

--== R_CR_both_operands_reassigned
-- Each register has one reaching constant, but neither is a constant local.
local x = -1 / 0
local e = 0.5
print(x ^ e)
x = 2
e = 3

--== R_CR_region_reassigned_operands
-- The same distinction applies to register reads in a collapsed value region.
local function run(flag)
	local x = -1 / 0
	local e = 0.5
	print(if flag then x ^ e else 7)
	x = 2
	e = 3
end
run(true)

--== R_CQ_shared_nonconstant_dag
-- A failed constant proof for a shared operand must not be expanded as a tree.
local function f(x)
	local a = x
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	a = a+a; a = a+a; a = a+a; a = a+a; a = a+a
	return a ^ 0.5
end
print(f(2))

--== R_CR_captured_base_mutable_exponent
-- A closure can change the base despite a single reaching register definition.
local b = 1
local function change()
	b = -1 / 0
end
change()
local e = 0.5
print(b ^ e)
e = 3

--== R_CS_recursive_saved_upvalue
-- The nested invocation writes the cell before its caller consumes the copy.
local acc = 1
local function run(n)
	if n == 0 then
		acc = acc * 10
		return 2
	end
	local a = acc
	acc = a + run(n - 1)
	return acc
end
print(run(1))
