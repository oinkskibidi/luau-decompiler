--== CH_NEW7_FORCED_CUT_CTOR_INT_KEY_DISABLES_PADDING_LEDGER
-- Generator: work/fuzz_tshape.py family multret (job gen_r5d-tsk13 on WIP k13 c180fff2: ts-multret seed 80, forced,
-- O0g0 -> O0g0; stage-C triage UNKNOWN), reduced with work/reduce2.py --same-config (job gen_r5d-red6 ->
-- work/newctor/red-m80-f-00-00-k13.luau), work/itemred.py and by hand (work/new7/final.luau T1_A). The NEW7 diagnostic
-- explains 24 of the 111 stage-C UNKNOWN tsk13 groups (job gen_r5d-tri12, logs/tsk13-tri12-summary.txt).
-- Oa/ga, Ob/gb: every pair (81/81 per build), forced mode only; normal and roblox pass (the if-expressions print inline).
-- Status mismatch: expected `9 table B table j 1`, observed `6 table B table j 1` (#t).
-- Builds: fails 81/81 forced on WIP k15 8d31dd76, stable v16j 9f81ae72, integ k23 75b3a3d8, fix_62127 AS7 312ccdf7 and
-- AB15L ac221623, read2 f69ec510 (logs/new8/entries-crossopt-<sha8>.txt).
-- Root cause: keyed items whose values are if-expressions with a table branch (`{id = 1}` = DUPTABLE + store, not one
-- expression) and an effect between them (tick(), count) cut the constructor in forced mode, so k15 prints it split:
-- `r1_2 = {"a", "b", "c", [2] = "B", "d"}`, `r1_2[1] = r11`, `table.move({cap1(nil), capbox2.v, nil, nil}, 1, 4, 5, r1_2)`,
-- `r1_2[4] = r11`, `r1_2[9] = "j"` (original NEWTABLE B=3 aux=9). Printer:expr (t == "table", k15 lines 8783-8822) keeps
-- the original sizes of such a split NEWTABLE with trailing nils and `_ = nil` items (v11/v12 padding, regress R010,
-- R013), but its v12 `intKeys` guard (regress R016) disables BOTH paddings when any constant number key is in the
-- printed constructor, although `[2]` (<= np = 4) cannot be overwritten by the padded slots 5..9; the split-off stores
-- then land in a 4-slot array part and #t differs. Causal: k15 + work/p2d_patch.py (DIAGNOSTIC only: padding refused only
-- for an integer key in np+1..ntAux) passes 81/81 (500cf0a9 array padding; c29731e8 = --hash --exact0); regress R016
-- still passes 27/27 on c29731e8.
local count = 0
local function tick(v)
	count += 1
	return v
end
local function row(flag)
	local t = {"a", "b", "c", [2] = "B", "d", [1] = if flag then "A" else {id = 1}, tick(nil), count, nil, nil, [4] = if flag then "D" else {id = 4}, "j"}
	return t
end
local t = row(false)
print(#t, type(t[1]), t[2], type(t[4]), t[9], count)
