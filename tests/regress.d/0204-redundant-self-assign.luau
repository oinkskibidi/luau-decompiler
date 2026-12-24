--== RD_204_value_region_self_assign
-- Issue #204: Lifter:liftPseudo and coalesced MOVEs emitted redundant
-- `vN = vN` self-assignments absent from the original source (seen in fuzz_r3b
-- seeds 31, 43, 85, 119, 138, 193 at O2g0/O2g1).
--@ absent_re: \b([A-Za-z_]\w*)\s*=\s*\1\s*$
local function f(a, b, c)
	local x = #(tostring(a) .. "x") + a
	local y = b
	local z = (if x <= x then if x == y then y else x else 0.2) % (-3)
	if c > 0 then
		local t = x + x
		local w = if t < 5 then 5 - t else #(tostring(b) .. "x") + b
		return z + w
	end
	return z
end
print(f(1, 2, 1), f(3, 3, -1), f(0, 5, 1))

--== RD_204_loop_move_self_assign
-- Issue #204: a MOVE coalesced onto the same active variable before a
-- compound update must not print `vN = vN`.
--@ absent_re: \b([A-Za-z_]\w*)\s*=\s*\1\s*$
local function g(n, step, flag)
	local acc = 0
	for i = 1, n do
		if flag then
			acc = if i < 2 then -2.25 else i
		else
			acc = i
		end
		print("T", acc)
		acc = (acc + step * 1) % 1000
		if not (acc > 20) then
			acc = (acc + step * 2) % 1000
		end
	end
	return acc
end
print(g(3, 4, true), g(3, 4, false))

--== RD_204_const_local_guard
-- Issue #204 guard: a local that can fold into a compile-time constant still
-- keeps its write when nonConstDefs or fixfFolds requires it.
local function h()
	local a = -1 / 0
	print(a ^ 0.5)
	a = 2
	local c = -4
	c = c
	print(a, math.floor(c / 2))
end
h()
