--== CJ_NEW9_REJOINED_KEYONLY_CTOR_GAINS_O1_ARRAY_PREDICTION
-- Generator: work/fuzz_tshape.py family named (job gen_r5d-tsk13 on k13: ts-named seed 231 forced O2g0 -> O2g0, one of the
-- 30 groups left UNKNOWN by tri14), reduced with work/autored.py (job gen_r5d-auto8 -> `{tag = nil, [1] = K(nil), [2] =
-- nil, y = nil, x = nil, [2] = 1}`, `#0` -> `#2`) and by hand (work/new8/n9.luau N9A).
-- Oa/ga: O2 with g0, g1 or g2 (tick() is inlined); Ob/gb: O1 or O2, any g; normal, forced and roblox: these 18 of 81
-- pairs fail per mode (O0 destinations pass: Luau folds constant keys only at O1+).
-- Status mismatch: expected `0 name 1`, observed `2 2 1` (#t and next(t)).
-- Builds: 18/81 per mode on WIP k15 8d31dd76, k16 789eb582, v16j 9f81ae72, k23 75b3a3d8, fix_62127 AS7 312ccdf7 and BU1
-- 1be0ae80 and on k15 + NEW7/NEW8B's diagnostics (43de55c4); read2 f69ec510: forced 18, normal and roblox pass;
-- deinline2 BQ4 dac2108d (no restored call at g0 or in forced mode): forced 18, normal and roblox 6 (O2g0). Pass:
-- deinline2 2ebe83cf and the k26 compositions 3bb82541 / a4681585, whose de-inlined `tick(nil)` keeps the constructor
-- whole (logs/new9/n9a-crossopt-<sha8>.txt).
-- Root cause: the inlined `count += 1` ends the lifted constructor after `name`; rejoinCtors (k15 lines 10179-10313)
-- folds the later stores back while its planned shape matches the original NEWTABLE (B=3 aux=0), counting every non-SETLIST
-- keyed store as a hash entry, and cuts at the first matching prefix: k15 normal O2g0 prints `local tbl = {name = "n",
-- [1] = nil, [2] = nil}` + `tbl[2] = 1`. But for a KEY-ONLY literal whose other keys are exactly the ordered constants
-- [1]..[n], Luau (O1+, compileExprTable's indexSize rule, the R016 case) allocates an n-slot array part: the printed
-- literal compiles to B=1 aux=2, the original (its duplicate [2] breaks the sequence) to B=3 aux=0, so `tbl[2] = 1` lands
-- in an array part the original never had. Causal: the same output with the two keys swapped (`[2] = nil, [1] = nil`:
-- no ordered sequence) prints `0 name 1` at all 9 configs (work/new8/N9A_k15_normal_O2g0_{printed,reordered_by_hand}.luau);
-- k15 + work/n9r_patch.py (DIAGNOSTIC only: refuse such a rejoin when the original aux is 0) 568d7445 passes 243/243 and
-- the regress suite's R0* cases 4,554/4,554 per mode (logs/new9/).
local count = 0
local function tick(v)
	count += 1
	return v
end
local function make()
	local t = {name = "n", [1] = tick(nil), [2] = nil, [2] = 1}
	return t
end
local t = make()
print(#t, (next(t)), count)
