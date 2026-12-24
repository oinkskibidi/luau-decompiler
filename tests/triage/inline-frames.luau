--== CA_R16A_unrolled_loop_callee_inlined_after_recompile
-- R16 (rev_deinline2, 2026-11-03; found in fuzz_r3b seed 10351 O2g1 via work/lckind.py): REVERSE of BQ -- a call the
-- original keeps as a real call at O2 is inlined after recompiling the decompiled text (one frame fewer).
-- Config/mode: O2g1 and O2g2, normal and roblox (forced: dispatch frames differ anyway).
-- Expected (original O2): GT reports its caller frame "h6" (`2 h6`, `1 h6`); actual: `2 caller`, `1 caller`.
-- Root cause: Luau unrolls h6's constant-trip loop `for i = 1, 3` inside h6's own proto at O2 but does NOT inline h6
-- into caller (cost model: loop body x trip count + per-iteration cost); the decompiler prints the unrolled body
-- (`if arg1 * 1 > 10 then GT(1) return 1 end` x3), whose cost is below the inline threshold, so the recompiler inlines
-- h6 into caller. Printer/lifter decision: printing the unrolled straight-line form of a proto whose source had a loop.
-- Fails: v16j 9f81ae72 (stable), k12 4709b18e, b2e4b910, dac2108d (pre-existing; not caused by de-inlining).
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_R16B_depth_observer_all_debug_levels
-- R16 variant observable without debug names (O2g0 too): the traceback taken in GT counts one frame fewer when h6 is
-- inlined into caller. Expected (original O2): depth with the h6 frame; actual: one less.
local D = {3, -2, 7, 20}
function GT(tag)
	local n = 0
	for _ in string.gmatch(debug.traceback("", 1), "\n") do
		n += 1
	end
	print(tag, n)
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA01_unrolled_loop_name_observer
-- CA (= R16A, out/found_R16.luau): h6 keeps a real call at O2 (loop cost); the unrolled printed body is inlined after
-- recompiling -> GT names caller instead of h6 (O2g1/g2)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA02_unrolled_loop_depth_observer
-- CA (= R16B): traceback depth, observable at g0 too
local D = {3, -2, 7, 20}
function GT(tag)
	local n = 0
	for _ in string.gmatch(debug.traceback("", 1), "\n") do
		n += 1
	end
	print(tag, n)
end
local function h6(a)
	for i = 1, 3 do
		if a * i > 10 then
			GT(i)
			return i
		end
	end
	return a + 100
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA03_break_in_unrolled_body
-- CA guard (re-roller correctness; does not trigger CA on k12): break inside the unrolled body
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 3 do
		GT(i)
		if a * i > 10 then
			r = i
			break
		end
	end
	return r + a
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA04_continue_in_unrolled_body
-- CA guard: continue inside the unrolled body (copies jump to the next copy)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 4 do
		if a * i < 0 then
			continue
		end
		GT(i)
		r += i
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA05_folded_loop_var_expressions
-- CA guard: the loop variable inside folded expressions (i * 2, i + 1 as a table index) -> per-copy constants
-- that are not the loop value itself
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local t = {}
	for i = 1, 3 do
		t[i + 1] = a * (i * 2)
		GT(i * 2)
	end
	return t[2] + t[4]
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA06_step_two_and_negative
-- CA guard: step 2 and step -1 loops
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 5, 2 do
		r += a * i
		GT(i)
	end
	for j = 3, 1, -1 do
		r -= j
		GT(-j)
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA07_nested_unrolled_loops
-- CA guard: nested constant loops (2 x 2 copies)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = 0
	for i = 1, 2 do
		for j = 1, 2 do
			r += a * i + j
			GT(i * 10 + j)
		end
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA08_loop_var_captured
-- CA guard: the loop variable captured by a closure created in the body
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local fs = {}
	for i = 1, 3 do
		fs[i] = function()
			return i * a
		end
		GT(i)
	end
	return fs[1]() + fs[2]() + fs[3]()
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA09_structural_difference
-- CA variant: `if i == 2` folds differently per copy (copies are not one template after folding); tuned (one padding
-- statement) so that the original keeps the h6 call while the unrolled print is inlined
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	a = a * 2 + 1
	local r = a
	for i = 1, 3 do
		if i == 2 then
			GT(i)
		end
		r = r * 2 + i
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA10_trip_count_one
-- CA guard: trip count 1 (a single copy; h6 is inlined in the original)
local D = {3, -2, 7, 20}
function GT(tag)
	print(tag, debug.info(2, "n"))
end
local function h6(a)
	local r = a
	for i = 1, 1 do
		r = r * 3 + i
		GT(i)
		r = r * 3 - i
		GT(-i)
		r = r * 3 + i
	end
	return r
end
local function caller(v)
	return h6(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA11_twin_handwritten_copies_lines
-- CA TWIN: hand-written copies on separate lines; W is inlined at O2 (its loop form would NOT be: tuned with the
-- compiler) -> a re-roller that turns these copies into a loop adds a W frame (GT names W instead of caller)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1)
	GT(2)
	GT(3)
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA12_twin_handwritten_copies_one_line
-- CA TWIN: the same copies on ONE line (same line info as an unrolled one-line loop at g1/g2)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1) GT(2) GT(3)
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA13_twin_loop_control
-- CA control for CA11/12: the same W written as a loop is NOT inlined at O2 (W frame expected)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	for i = 1, 3 do
		GT(i)
	end
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end

--== CA_CA14_loop_callee_real_call_sites
-- CA: W's source has a loop (unrolled in W's proto); W stays a real call at both the fixed-result site A and the
-- multret site B (`return W(v)`; W returns two values, so B is never inlined); the unrolled print is inlined at A after recompiling (frame lost) unless re-rolled
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	for i = 1, 3 do
		GT(i)
	end
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end

--== CA_CA15_twin_copies_inlined_A_multret_B
-- CA TWIN for a real-CALL constraint: W = hand-written copies (separate lines), INLINED at site A (cost under the
-- threshold) and a real call only at the multret site B (W returns two values: B is never inlined, whatever the cost). Re-rolling W because of
-- the real call at B makes W too expensive to inline at A (a restored A call or the A trace gains a W frame)
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1)
	GT(2)
	GT(3)
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end

--== CA_CA16_twin_copies_one_line_inlined_A_multret_B
-- CA TWIN as CA15 with the copies on one line (same line repetition as an unrolled one-line loop)
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1) GT(2) GT(3)
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end

--== DC_FRI01_factory_closure_arity
-- PRE-EXISTING (CA class, owner fix_p): at O2 Luau inlines factory(); the returned closure is created in main and called through
-- the local f (a REAL call: f's initializer is a call, so Luau cannot inline it). Every build prints `local function fn1(arg1)`
-- + `fn1(...)`, which Luau inlines when the text is recompiled at O2: debug.info(1, "a") then reports main's arity.
-- Expected (original O2): `nested 1 false`; decompiled + recompiled O2: `nested 0 true` (same-config O2g0-g2, normal + roblox).
local function factory(x) return function(y)
    local n, v = debug.info(1, "a")
    print("nested", n, v)
    return x + y
end end
local f = factory(tonumber("3"))
print(f(tonumber("4")))

--== DC_FRI02_factory_closure_depth
-- PRE-EXISTING (CA class): FRI01 observed through the stack depth instead of the arity (one frame fewer after re-inlining)
local function depth(...)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	return d
end
local function factory(x)
	return function(y)
		print("depth", depth())
		return x * y
	end
end
local f = factory(tonumber("3"))
print(f(tonumber("4")))

--== DZ_HF_N1_recursion_refused_call_reinlined
-- rev_fix_p hunt (lead 2026-11-05 02:4x) NEW N1 "recursion-refused call re-inlined" (CA family, new mechanism: Luau's
-- no-recursive-inlining rule, not cost drift). Config: normal + roblox O2g0 / O2g1 / O2g2 (forced passes: registers are written).
-- expected `false	true`, actual `false	false` on stable v16j 9f81ae72, WIP ab49921a, integ k71 49019597 (and k71 + DL2).
-- Root cause: at O2 Luau inlines the single-result call `f(1)` one level; inside that copy the recursive call `f(0)` stays a real
-- CALL (Luau refuses to inline f inside its own inline frame). The decompiler prints the copy in main (`local r1 = f(0)`) and f
-- as `local function f` (Printer:assign new-local closure path; CP's namedDef keeps the named form): at the O2 recompile that call
-- site is no longer inside an inline frame of f, so Luau inlines it -> debug.info(1, "f") runs in main. Fuzz witnesses (fuzz_dlr,
-- work/dl/tools): seeds 30041 / 30202 / 30225 / 30347 O2g0 and 30076 O2g1 (pass on WIP only by accident: WIP merges the closure
-- into an older live variable, `function v2(...)`, which is written and never inlined).
local function f(n)
	if n > 0 then
		return f(n - 1)
	end
	return debug.info(1, "f")
end
local r0 = f(0)
local r1 = f(1)
print(r0 == f, r1 == f)

--== DZ_HF_N1b_recursion_refused_call_reinlined_arity
-- N1 observed through debug.info(1, "a") only (no identity, no names). Normal + roblox O2g0-g2; expected `1	10`, actual `1	1` on
-- v16j, WIP, k71. Same root cause as HF_N1.
local function f(n)
	if n > 0 then
		return f(n - 1)
	end
	local a, va = debug.info(1, "a")
	return a * 10 + (va and 1 or 0)
end
local x0 = f(0)
local x1 = f(1)
print(x0, x1)

--== DC_30_two_parameter_factory
-- #30: the last argument is an open call to a returned function. Inlining it
-- on recompile reports the caller's arity instead of the two parameters.
local function factory(x)
	return function(y, z)
		local n, va = debug.info(1, "a")
		print("self", n, va)
		return x + y
	end
end
local f = factory(tonumber("3"))
print(f(tonumber("4")))

--== DZ_53_shared_recursive_local
-- #53: the recursive call in the inline copy is real, but making f written
-- would allocate a fresh closure every time the vararg outer function runs.
local function outer(...)
	local function f(n)
		if n > 0 then
			return f(n - 1)
		end
		return n
	end
	local result = f(1)
	print(result)
	return f
end
print(outer() == outer())

--== DZ_53_shared_loop_capture
-- #53: the repeated closure captures f. Even though f is created once,
-- changing its binding must not turn the loop's DUPCLOSURE into NEWCLOSURE.
local function f(n)
	if n > 0 then
		return f(n - 1)
	end
	return n
end
local result = f(1)
local callbacks = {}
for i = 1, tonumber("2") do
	callbacks[i] = function() return f end
end
print(result, callbacks[1] == callbacks[2], callbacks[1]() == f)

--== DC_30_CA11_twin_handwritten_copies_lines
-- CA TWIN: hand-written copies on separate lines; W is inlined at O2 (its loop form would NOT be: tuned with the
-- compiler) -> a re-roller that turns these copies into a loop adds a W frame (GT names W instead of caller)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1)
	GT(2)
	GT(3)
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end


--== DC_30_CA12_twin_handwritten_copies_one_line
-- CA TWIN: the same copies on ONE line (same line info as an unrolled one-line loop at g1/g2)
local D = {3, -2, 7}
function GT(t)
	print(t, debug.info(2, "n"))
end
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1) GT(2) GT(3)
	return x
end
local function caller(v)
	return W(v) + 1
end
for _, v in D do
	print(pcall(caller, v))
end


--== DC_30_CA15_twin_copies_inlined_A_multret_B
-- CA TWIN for a real-CALL constraint: W = hand-written copies (separate lines), INLINED at site A (cost under the
-- threshold) and a real call only at the multret site B (W returns two values: B is never inlined, whatever the cost). Re-rolling W because of
-- the real call at B makes W too expensive to inline at A (a restored A call or the A trace gains a W frame)
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1)
	GT(2)
	GT(3)
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end


--== DC_30_CA16_twin_copies_one_line_inlined_A_multret_B
-- CA TWIN as CA15 with the copies on one line (same line repetition as an unrolled one-line loop)
local D = {3, -2, 7}
local function gt_impl(t)
	print(t, debug.info(2, "n"), debug.info(3, "n"))
end
GT = gt_impl
local function W(x)
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	x = x * 2 + 1
	GT(1) GT(2) GT(3)
	return x, 0
end
local function siteA(v)
	local r = W(v)
	return r + 1
end
local function siteB(v)
	return W(v)
end
for _, v in D do
	print(pcall(siteA, v))
	print(pcall(siteB, v))
end
