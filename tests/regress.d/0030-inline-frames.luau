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
