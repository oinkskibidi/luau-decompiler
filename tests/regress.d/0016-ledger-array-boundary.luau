--== CI_NEW8_FORCED_SPLIT_CTOR_SETLIST_EMULATION_CANNOT_REGROW_ARRAY_LEDGER
-- Generator: work/fuzz_tshape.py families multret / arrkeys / named / reassign (job gen_r5d-tsk13 on k13; 30 groups
-- still UNKNOWN after the NEW7 and NEW8B diagnostics, logs/tsk13-tri14-summary.txt), reduced with work/autored.py (job
-- gen_r5d-auto8, logs/new8/auto8-summary.txt; e.g. ts-multret seed 10 forced O0g0 -> `{nil, nil, if flag then 24 else
-- {x = nil}, {nil, 2}, [6] = nil, if flag then "s" else {x = nil}}`, `#5` -> `#0`) and by hand (work/new8/b2.luau U1).
-- Oa/ga, Ob/gb: every pair (81/81 per build), forced mode only; normal and roblox pass.
-- Status mismatch: expected `6 3 table six`, observed `0 3 table six` (#t).
-- Builds: fails 81/81 forced on k15, v16j, k23, AS7, AB15L, read2 f69ec510 and on every diagnostic (NEW7 P2d/P2d4,
-- NEW8B N8d, AS7 + both).
-- Root cause: k15 prints the cut constructor split: `r1_2 = {nil, nil, nil, nil, nil, _ = nil}` (padded to the original
-- NEWTABLE B=1 aux=5), `table.move({r2, r3, r4, {4}}, 1, 4, 1, r1_2)`, `r1_2[6] = "six"`, `r1_2[5] = r2`
-- (moveDispatchCtors does not take the part after the second cut into the constructor). Lifter:lift1's SETLIST emulation
-- (k15 lines 2727-2800: one value -> `t[i] = v`, constants / registers -> one store each, otherwise table.move) cannot
-- reproduce SETLIST's array growth: Luau inserts key sizearray+1 (`[6]`, in both programs) with a rehash that sizes the
-- array by its non-nil integer keys (here 0); the original's final SETLIST (index 5) grows it again (luaH_resizearray,
-- which also pulls [6] back from the hash: #t = 6), the printed `r1_2[5] = r2` is a plain hash insert (table.move would
-- not grow it either: destination 5 is not contiguous with array size 0). No padding can prevent this.
-- Causal: k15's forced O1g1 output with the same values kept in temporaries and ONE constructor after the last branch
-- prints `6 3 table six` at all 9 configs, the split output `0 3 table six` (work/new8/U1_k15_forced_O1g1_{split,
-- rejoined_by_hand}.luau); work/new8/vm_u1.luau: `{nil, nil, {}, {4}, [6] = "six", {}}` -> 6, padded split + store -> 0.
local function row(flag)
	local t = {nil, nil, if flag then 3 else {id = 3}, {4}, [6] = "six", if flag then 5 else {id = 5}}
	return t
end
local t = row(false)
print(#t, (next(t)), type(t[5]), t[6])

--== CI_NEW8B_NAMED_CLOSURE_SPLITS_CTOR_BEFORE_ITS_SETLIST
-- Variant of NEW8 (same mechanism, normal-mode trigger; the same trigger also produces ledger AU's cases). Generator:
-- work/fuzz_tshape.py families named / reassign / mix (job gen_r5d-tsk13 on k13; the N8d diagnostic fixes 56 of the 87
-- groups still UNKNOWN after NEW7, job gen_r5d-tri13, logs/tsk13-tri13-summary.txt), reduced with work/reduce3.py
-- --also-fail (job gen_r5d-red7: ts-named seed 138 normal O1g1 -> work/new8/red-n138-n-11-11.luau) and by hand
-- (work/new8/b3.luau V1_NAMED).
-- Oa/ga: O1 or O2 with g1 or g2 (the closure has a debug name); Ob/gb: any; normal, forced and roblox: these 36 of 81
-- pairs fail per mode (g0 sources and O0 sources pass).
-- Status mismatch: expected `6 3 table six 1`, observed `0 6 table six 1`.
-- Builds: 36/81 per mode on k15, v16j, k23, AS7, AB15L, read2 f69ec510 and on NEW7's diagnostics.
-- Root cause: markConstructors' v16 rule (k15 lines 981-985: "`function t.name()` ... is a definition, not a constructor
-- field") ends the constructor at `SETTABLEKS t.f = <closure whose debug name is f>` although the constructor's own
-- SETLIST (index 5) follows. k15 normal O1g1 prints `local tbl = {nil, nil, {3}, {4}, nil, _ = nil, _ = nil}`,
-- `function tbl.f()`, `tbl[6] = "six"`, `tbl[5] = {5}`; as in NEW8, `[6]` = sizearray + 1 rehashes (array -> 0) and only
-- the original's SETLIST regrows it. Luau names a constructor field `{f = function() end}` "f" at g1/g2
-- (work/new8/dbg.luau), so keeping the field inline keeps the debug name. Causal: k15 + work/n8d_patch.py (DIAGNOSTIC
-- only: that break disabled) e40b135a passes 243/243; it also passes both AU ledger cases (extra/cases/AU_RK_R3_*:
-- named_closure normal/roblox 5/9 -> 9/9, positional_plus_split forced 5/9 -> 9/9).
local function row()
	local t = {nil, nil, {3}, {4}, f = function() return 1 end, [6] = "six", {5}}
	return t
end
local t = row()
print(#t, (next(t)), type(t[5]), t[6], t.f())
