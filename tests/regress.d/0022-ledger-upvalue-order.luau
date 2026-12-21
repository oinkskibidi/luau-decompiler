--== CS_R5B_NEW6_crossO_folded_upvalue_copy_is_read_late_after_O2_inlines_the_function_into_the_upvalue_owner
-- gen_r5b NEW6 = ledger CS (letter assigned by the lead 2026-11-04 ~01:55 UTC; owner fix_k). CROSS-O ENTRY: harness_r3 (same config) passes by design -- verify with
-- `cd tests && PYTHONPATH=$PWD python ../tasks/gen_r5b/work/xcheck.py BUILD ../tasks/gen_r5b/out/found.luau normal forced
-- --filter R5B_NEW6` (own checker, CONTRACT item 11: a decompilation of Ox bytecode recompiled at Oy must print
-- original@Ox or original@Oy) or gen_r5d's crossopt.py (copy tasks/gen_r5b/work/crossopt_r5d.py, oracle contract11-v1).
-- Found by: hand probes for the new cross-O test dimension of my generator (`fuzz_r5b.py --cross`), tasks/gen_r5b/work/
-- probes_r7/probe13-15.luau (`xcheck.py`), set work/new6_set.luau (6 cases); this entry = 3 of them in do-blocks.
-- Original (O-invariant: prints `3 5 / 6 9 / 2 100` at all nine configs): a function copies an upvalue into a local,
-- then combines the copy with a call that writes the upvalue: `local a = acc  acc = a + h()`, the loop accumulator
-- `local before = total  total = before + step(i)`, and `local a = u  local r = a - h()`; the functions are local
-- functions called with fixed result counts (inlinable at O2).
-- Decompiled from O0/O1 x g0/g1 (k16 O0g0): the copy is folded -- `v1 += fn1()`, `v4 += fn3(i)`, `return v7 - fn5(),
-- v7` -- which is right at O0/O1, but recompiled at O2 Luau inlines fn2 / fn4 / fn6 into the chunk, where v1 / v4 / v7
-- are REGISTERS: a register operand of an arithmetic op is read at the op, i.e. after the inlined fn1 / fn3 / fn5 wrote
-- it -> `12 122 / 12 18 / 99 100`. (Inside the printed function the upvalue is copied by GETUPVAL before the call --
-- early; only the inlining changes it.) The original keeps its explicit copy (`MOVE` before the inlined write) at O2.
-- Observed: xcheck normal O0g0/O0g1/O1g0/O1g1 -> O2: crossO, expected `3 5 / 6 9 / 2 100`, got `12 122 / 12 18 / 99 100`
-- (crossopt: normal and roblox, sources O0/O1 x g0/g1 -> targets O2g0-g2; forced passes; g2 keeps the named local;
-- O2 sources pass: the callee is already inlined there).
-- Root cause: Lifter:lift1 OP.GETUPVAL (k16 2540) keeps the read `{t = "upval"}` pending (summarize: mem only), the call
-- is pending too, and the binary op consumes both through Lifter:get in bytecode order, so stmtOrder / evalOrder /
-- findOrderViolation see read-before-call and accept the fold; the order model treats a printed upvalue read as
-- evaluated at its position, which holds for the function's own GETUPVAL at any O-level but not once the recompiler
-- inlines the printed function into the upvalue's owner (register operand read at the operator, after the call). The
-- source is O-invariant and the printed twin (`acc = acc + h()`) is not, so this is no AMBIG limitation (CONTRACT).
-- Fails identically on every build tested (normal + forced: 4/54 crossO for this entry; logs/new6-builds.txt for the
-- 6-case set: 24 crossO / 324): stable v16j 9f81ae72, k5 e4a24fcc, WIP k16 789eb582, integ k23 75b3a3d8, fix_k a22
-- 09d9d86b, fix_r4a_cdeh 92a904fa, fix_gij v4n d4d5ef03, gij-bb3e-allexp2 d505fb61, fix_close a6 08848f9f.
-- Not AK (same-config RETURN list read of a captured REGISTER; AK's fix a17/a22 is in a22, which fails here too).
-- More positions (tasks/gen_r5b/work/cs_variants.luau, logs/cs-variants-k16.txt; k16 normal 20 crossO / 216): indexed
-- table object `local t = tbl; local v = t[h()]`, store target `t[h()] = 1`, `a < h()` value, `if a == h() then`, loop
-- accumulator with `hits * 2`; pass: concat `p .. h()`, while condition, `a % h()` / `//` / `^` with three copies.
do
	local acc = 1
	local function h()
		acc = acc * 10
		return 2
	end
	local function run()
		local a = acc
		acc = a + h()
		return acc
	end
	local r1 = run()
	local r2 = run()
	print(r1, r2)
end
do
	local total = 0
	local function step(i)
		total = total + i
		return i
	end
	local function sum(n)
		for i = 1, n do
			local before = total
			total = before + step(i)
		end
		return total
	end
	local s1 = sum(3)
	local s2 = sum(2)
	print(s1, s2)
end
do
	local u = 3
	local function h()
		u = 100
		return 1
	end
	local function run()
		local a = u
		local r = a - h()
		return r, u
	end
	local r1, r2 = run()
	print(r1, r2)
end
