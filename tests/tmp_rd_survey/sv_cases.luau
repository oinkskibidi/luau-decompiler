--== RD_survey_SV01_swap_indexed_targets
-- survey MULTI_assign_split/lost: Luau's multiple assignment to indexed targets prints as temporaries + stores
-- (k23 at every O: `local v1 = t[j]` / `local v2 = t[i]` / `t[i] = v1` / `t[j] = v2`)
--@ configs: O0g2 O1g2 O2g2
--@ present: t[i], t[j] = t[j], t[i]
--@ absent: local v1 = t[j]
local function rev(t)
	local i, j = 1, #t
	while i < j do
		t[i], t[j] = t[j], t[i]
		i += 1
		j -= 1
	end
	return t
end
print(table.concat(rev({ 1, 2, 3, 4, 5 }), ","))

--== RD_survey_SV02_swap_field_targets
-- survey MULTI_assign_split: k23 prints `local y = p.y` / `local x = p.x` / `p.x = y` / `p.y = x`
--@ configs: O0g2 O1g2 O2g2
--@ present: p.x, p.y = p.y, p.x
--@ absent: local y = p.y
local function swap(p)
	p.x, p.y = p.y, p.x
	return p.x, p.y
end
print(swap({ x = 1, y = 2 }))

--== RD_survey_SV03_multi_assign_locals_without_debug_info
-- survey MULTI_assign_lost: without local debug info (g0) k23 splits `a, b = b, a + b` into `local v1 = arg2` /
-- `arg2 = arg1 + arg2` / `return v1, arg2` (g2 keeps it)
--@ configs: O0g0 O1g0 O2g0
--@ present: arg1, arg2 = arg2, arg1 + arg2
--@ absent: local v1 = arg2
local function f(a, b)
	a, b = b, a + b
	return a, b
end
print(f(1, 2))

--== RD_survey_SV04_insertion_sort_swap_O0
-- survey MULTI_assign_split (fuzz_r4b seed 0/6 shape): at O0 the swap also copies the table into temporaries
-- (`local v1 = stack` / `local v2 = stack` ...)
--@ configs: O0g2
--@ present: stack[hi - 1], stack[hi] = stack[hi], stack[hi - 1]
--@ absent: local v1 = stack
local function isort(stack)
	for i = 2, #stack do
		local hi = i
		while hi > 1 and stack[hi - 1] > stack[hi] do
			stack[hi - 1], stack[hi] = stack[hi], stack[hi - 1]
			hi -= 1
		end
	end
	return table.concat(stack, ",")
end
print(isort({ 5, 2, 4, 1, 3 }))

--== RD_survey_SV05_while_loop_before_shared_return
-- survey LOOP_whiletrue_return / ELSEIF: at O1/O2 k23 copies the shared `return n` into the loop exit and prints
-- `while true do if not (n > 0) or n % 7 == 0 then return n end n -= 1 end` (O0 keeps the source shape)
--@ configs: O0g2 O1g2
--@ present: while n > 0 and n % 7 ~= 0 do
--@ absent: while true do
local function f(key, n)
	if key then
		while n > 0 and n % 7 ~= 0 do
			n -= 1
		end
	else
		n = -n
	end
	return n
end
print(f(true, 20), f(false, 3))

--== RD_survey_SV06_repeat_loop_in_elseif_arm
-- survey LOOP_repeat_as_while / ELSEIF_lost: at O1 the if/elseif/else becomes early returns and the repeat loop
-- `while true do ... if whole < 5 or attempt >= 2 then return whole end end`
--@ configs: O0g2 O1g2
--@ present: until whole < 5 or attempt >= 2
--@ present: elseif string.find(key, ".", 1, true) ~= nil then
--@ absent: while true do
local function f(key, whole)
	if key == "a" then
		whole += 1
	elseif string.find(key, ".", 1, true) ~= nil then
		local attempt = 0
		repeat
			attempt += 1
			whole //= 3
		until whole < 5 or attempt >= 2
	else
		whole -= 1
	end
	return whole
end
print(f("a", 100), f("x.y", 100), f("b", 100))

--== RD_survey_SV07_repeat_loop_with_captured_locals
-- survey LOOP_repeat_as_while (fuzz_r1 seed 1 shape): a repeat loop whose body locals are captured by closures
-- prints as `while true do ... if g >= 2 or u > 7 then break end end`, even at O0
--@ configs: O0g2 O1g2 O2g2
--@ present: until g >= 2 or u > 7
--@ absent: while true do
local F = {}
local g = 0
repeat
	g += 1
	local u = g * 3
	F[#F + 1] = function()
		return u
	end
	local c = #F
	F[#F + 1] = function()
		c += 1
		return c
	end
until g >= 2 or u > 7
print(#F, F[1](), F[2](), F[3](), F[4]())

--== RD_survey_SV08_elseif_chain_with_returning_arms
-- survey ELSEIF_lost: arms that end in `return` lose their `elseif` (k23 prints separate `if ... end` blocks, even at
-- O0)
--@ configs: O0g2 O1g2
--@ present: elseif t == "string" then
--@ present: elseif t == "table" then
local function kind(v)
	local t = type(v)
	if t == "number" then
		if v ~= v then
			return "nan"
		end
		return "n" .. v
	elseif t == "string" then
		return "s:" .. v
	elseif t == "table" then
		return "t" .. #v
	end
	return t
end
print(kind(1), kind("x"), kind({ 1 }), kind(true), kind(0 / 0))

--== RD_survey_SV09_returned_closure_stays_anonymous
-- survey FN_names: a returned anonymous closure that captures by reference prints as `local function fn1(n) ...
-- end return fn1`
--@ configs: O0g2 O1g2 O2g2 O1g1
--@ present: return function(n)
--@ absent: local function fn1
local function memoize(fn)
	local cache = {}
	local hits = 0
	return function(n)
		local v = cache[n]
		if v ~= nil then
			hits += 1
			return v, hits
		end
		v = fn(n)
		cache[n] = v
		return v, hits
	end
end
local sq = memoize(function(n)
	return n * n
end)
print(sq(3), sq(3), sq(4))

--== RD_survey_SV10_empty_if_from_folded_and_or
-- survey EMPTY_if_pure: Luau O1 folds `picked and false or true` to a test of `picked` with both outcomes true;
-- k23 prints `if picked then end` (O0 prints `not picked or true`)
--@ configs: O1g2 O2g2
--@ absent: if picked then
local function g(x)
	local picked = x > 1
	local choice = picked and false or true
	return choice, picked
end
print(g(2), g(0))

--== RD_survey_SV11_compound_assignment_rhs_not_parenthesized
-- survey PAREN_compound: k23 prints `value += (step or 1)`, `total += (a + (b or 0))`
--@ present: value += step or 1
--@ absent: += (
local function bump(value, step, a, b)
	value += step or 1
	local total = 0
	total += a + (b or 0)
	return value, total
end
print(bump(1, nil, 2, nil), bump(1, 5, 2, 3))

--== RD_survey_SV12_interpolated_string_tail_argument
-- survey PAREN_simple: an interpolated string as the last argument keeps the single-result parentheses of the
-- string.format call it compiles to (`log("x", (`...`))`), although the interpolated form always truncates
--@ present: print("id", `n={n}`)
--@ absent: (`n=
local function show(n)
	print("id", `n={n}`)
end
show(3)

--== RD_survey_SV13_forward_declared_local_without_nil
-- survey LOCAL_nil_init: `local fib` prints as `local fib = nil`
--@ configs: O0g2 O1g2
--@ absent: local fib = nil
local fib
fib = function(n)
	if n < 2 then
		return n
	end
	return fib(n - 1) + fib(n - 2)
end
print(fib(10))

--== RD_survey_SV14_nested_function_reuses_loop_name
-- survey NAME_numbered: a nested function's loop variable shadowing an enclosing `i` prints as `i2`, although the
-- nested function never reads the outer `i`
--@ configs: O0g2 O1g2
--@ present: for i = 1, 3 do
--@ absent: i2
for i = 1, 2 do
	local f = function()
		local acc = 0
		for i = 1, 3 do
			acc += i
		end
		return acc
	end
	print(i, f())
end

--== RD_survey_SV15_compound_assignment_on_upvalue_field_O0
-- survey COMPOUND_temp (fuzz_r4b seed 15): at O0 a compound field assignment through an UPVALUE table copies the
-- table into a register; k23 prints `local v1 = self` / `v1.status ..= self.name`
--@ configs: O0g2 O0g1
--@ present: .status ..=
--@ absent: local v1 = self
--@ absent: v1.status ..=
local Obj = {}
Obj.__index = Obj
function Obj:mark()
	local ok = pcall(function()
		self.status ..= self.name
		self.status = self.status:sub(1, 40)
	end)
	return ok, self.status
end
print(setmetatable({ status = "s:", name = "n" }, Obj):mark())

--== RD_survey_SV16_unused_constructor_local_in_branch
-- survey NAME_lost_g2 (fuzz_r4b seed 1: `local labels = {...}` printed `v1 = {...}`, stored into the register of the
-- branch condition's operand `1000 * guard`, now an unrelated variable); read1's RDB1 candidate restores ctor names
--@ configs: O0g2 O1g2
--@ present: local labels = {"a", "b"}
local function bumpLog(s, n)
	return n
end
local function f(guard)
	if guard == 0 then
		print("zero")
	elseif 1000 * guard >= bumpLog("boss", 8) - guard then
		local labels = { "a", "b" }
	else
		local rounds = 0
		repeat
			rounds += 1
		until rounds >= 2
	end
	return guard
end
print(f(1), f(-1), f(0))

--== RD_survey_SV17_unused_local_function_is_printed
-- survey UNUSED_local_function: a local function that is never called is in the bytecode (its function body is a
-- prototype of the chunk) but k23 drops it from the output entirely (r4b: 311 of 315 such functions in 144 of 151
-- programs; suite 44 of 44), leaving `local SEED = 1` without any use
--@ configs: O0g2 O1g2 O2g2
--@ present: local function rand(n)
--@ present: SEED = (SEED * 7 + 3) % 100
local SEED = 1
local function rand(n)
	SEED = (SEED * 7 + 3) % 100
	return SEED % n + 1
end
local function used(x)
	return x * 2
end
print(used(4))

--== RD_survey_SV18_return_call_with_closure_capturing_by_reference
-- survey MULTRET_emu: returning a call while a local is captured by reference makes Luau emit CLOSEUPVALS before
-- RETURN; k23 prints `local v1 = table.pack(run(function() ... end))` / `return table.unpack(v1, 1, v1.n)`
--@ configs: O0g2 O1g2 O2g2
--@ present: return run(function()
--@ absent: table.pack
local function run(g)
	return g() + g(), "two"
end
local function mk()
	local hits = 0
	return run(function()
		hits += 1
		return hits
	end)
end
print(mk())

--== RD_survey_SV19_if_expression_keeps_condition
-- survey IFEXPR_swapped: `if id ~= nil then A else B` prints as `if id == nil then B else A`
--@ configs: O0g2 O1g2
--@ present: if id ~= nil then "T<" .. tostring(id) .. ">" else "T"
local function tag(id)
	return if id ~= nil then "T<" .. tostring(id) .. ">" else "T"
end
print(tag(5), tag(nil))

