--== CU_R4A_NEW21_O2_elseStart_dup_path_prints_then_range_past_region_break_of_one_shot_repeat_lost
-- hunt_r4a instance #8 (r4z1: fuzz_r4i --size 0 seed 6264 O2g0-g2 on k43''; isolate.py, reduce3.py (reduce_r3 + drift guard +
-- fixed tail), then by hand). In a one-shot `repeat .. until true` (no loop in the bytecode), an `and not` chain of
-- O2-INLINED statement-bearing helper calls guards `do break end` (a forward JUMP to the function's CLOSEUPVALS + RETURN;
-- the dead `x = x + 1` after it makes the later closure capture x by reference), followed by an `elseif` arm. The chain's
-- fall-through exit is resolved through that jump-only block to ft = the exit block, PAST the region end e, and
-- Structurer:conditionalBody's elseStart duplication path (v4n d4d5ef03 ~7058-7072: `other == ctx.elseStart and other >= e
-- and ctx.elseFor == e`) prints thenB = range(ft, e) = range(exit, e) = NOTHING -> the break path falls to the merge and
-- registers the closure it should skip.
-- expected (V2 driver): 0 true 1 82 / 10 true 0 82 83 / 11 true 1 82 83 / 1 true 0 82 83     actual: the "10" / "1"
-- schedules register the closure (#CL 1)
-- VERIFIED (results/hr4a_r4ac1/v21_*.txt, all 3 NEW21 entries): normal + roblox O2g0-O2g2 mismatch (18/27) on v16j, k5,
-- WIP k16, integ k23 / k28 / trials k38'' cbe90ad7 / k43'' f273b9e4, fix_gij v4n d4d5ef03, fix_close k26+a7 57e349e6;
-- forced 27/27. Pre-existing. Rung dbg/triage_v4n_new21.luau 0c850ec7 (= v4n + in that path, when ft > e, the jump is
-- emitted with Structurer:jumpTo -- here the exit block's `return`): 27/27 x3; tests/regress.luau (normal + forced) and
-- found.luau fail sets identical to v4n; fuzz_r4i --size 0 6000-6299 2700/2700 (v4n: only 6264 fails).
local LOG = {}
local CL = {}
local ON = true
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
	until true
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== CU_R4A_NEW21b_generator_shape_constant_conditions_until_ON
-- hunt_r4a instance #8: NEW21 in the generator's shape (constant-false first arm, `until ON` with a constant local).
local LOG = {}
local CL = {}
local ON = true
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if (-1) < 2 and (-1) > 3 then
		elseif D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 or ON then
		end
		CL[#CL + 1] = function() return x end
	until ON
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== CU_R4A_NEW21c_fuzz_r4i_6264_origin_reduced
-- hunt_r4a instance #8: the origin (fuzz_r4i --size 0 seed 6264, f17), reduced with tools/reduce3.py at O2g0 on v4n.
local LOG = {}
local CL = {}
local SCHED, POS, FUEL = "", 0, 0
local ON, OFF = true, false
local LIST = {4, 5, 6}
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		local v = t[i]
		if type(v) == "function" then
			v = "fn"
		elseif type(v) == "table" then
			v = "tbl"
		end
		t[i] = tostring(v)
	end
	LOG[#LOG + 1] = table.concat(t, " ", 1, t.n)
end
local function D(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	POS = POS % #SCHED + 1
	local r = string.byte(SCHED, POS) == 49
	log("D", k, r)
	return r
end
local function T(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	log("T", k)
	return k
end
local function KT()
	return true
end
local function KF()
	return false
end
local function IT(n)
	local i = 0
	return function()
		i += 1
		FUEL -= 1
		if FUEL < 0 then
			error("fuel", 0)
		end
		log("it", i)
		if i <= n then
			return i
		end
		return nil
	end
end
local function RUN(name, f, a)
	for _, s in {"0", "1", "10", "01", "110", "001", "1101", "0010", "100110", "011001", "1110100", "0001011"} do
		SCHED, POS, FUEL = s, 0, 40
		table.clear(CL)
		log("R", name, a, s, pcall(f, a))
		for i, c in CL do
			log("c", i, pcall(c))
		end
	end
end
local function f17(a)
	local x = a
	local j18 = 1
	repeat
		if (-1) < 2 and (-1) > 3 then
		elseif D(82) and not D(83) then
			do break end
			x = T(114) + x
		elseif (x >= 1 and j18 >= 1 or false) or ON then
		end
		CL[#CL + 1] = function() return x end
	until ON
end
RUN("f17", f17, 3)
print(table.concat(LOG, "\n"))
return #LOG
