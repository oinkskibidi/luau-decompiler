--== DY_R4A_NEW25_capturedVal_set_in_copied_merge_tail_turns_sibling_writes_into_new_locals
-- hunt_r4a instance #11 (2026-11-05), from metamorphic mutant R086_RR1_17_..._F__esc (job hr4a_mut69: gen_r5b exprs seed 3934
-- = regress R086 RR1_17 with an escaping capture of F's parameters; the unmutated case passes 9/9), reduced by reduce3 +
-- hand (probe14/esc_D0.luau). WRONG VALUE, normal + roblox O2g0 / O2g1 / O2g2 (forced passes), PRE-EXISTING on EVERY build:
-- stable v16j 9f81ae72, k5 e4a24fcc, WIP ab49921a, integ k28 3f0e8871, chain_d k61 728cc49d, k69 b27f6417, k70 9e38e49d,
-- fix_scopes k69_dp 71ca08ea, fix_gij exp_bb2 f721fd2c.
-- expected (every config): `` / `` / `g1=9 g1=9`; printed program at O2: `g1=nil g1=nil`.
-- At O2 log / F / R / M1 are inlined into run. Bytecode (O2g0, run): R2 = the and/or value, written on three paths
-- (pc 8 `t.x`, pc 11 `9`, pc 15 M1's inlined `2`), read by the inlined log at pc 22-23, then REUSED for the inlined F's
-- parameter v (pc 32 = R(..)'s result) which F's closure captures BY VALUE (pc 40). The structurer copies the merge tail
-- (pc 16-42) into the `if v1 then` branch of the first path (JUMPIF R2 -> 16) and prints the rest after the if.
-- Printed (k69 O2g0): `local v1; if a < b then if b < t.y then v1 = t.x; if v1 then <copied tail: log(v1); v1 = R(..);
-- closure captures v1; return> end end; local v2 = 9 else local v2 = t[1]; local v3 = 2 end; log(v1) ..` -> the writes of
-- the two other paths become block-local `local`s and the log after the if reads v1 = nil.
-- ROOT CAUSE: Printer:capNames (k69 L11131-11146; v16j L7538) sets var.capturedVal = true PERMANENTLY, in PRINT order, when a
-- closure captures the variable by value ("a later write is a new local"); FuncCtx:activeVar (k69 L9838) / Printer:assign
-- (L13467: `if var and var.capturedVal then var = nil`) then refuse every later-PRINTED write -- including writes in
-- SIBLING branches that execution can never reach after the capture (here the capture is in a copied merge tail ending in
-- `return`). The printer already undoes the analogous per-branch state for closes (Printer:stmt `if`: fix_close's
-- closeLog / undoBranch, ledger AX); capturedVal has no such undo (cf. AH: read1's splitStaysInBlock for the g2 dead flag).
-- TRIAGE (not a fix): dbg/triage_k69_capval_62d66380.luau = k69 + capturedVal logged in capNames and undone per if-branch,
-- re-applied after the if only for branches that can reach later code (normal / break / continue): this case 27/27.
local ESC = {}
local events = {}
local function log(tag, v)
	events[#events + 1] = tag .. "=" .. tostring(v)
end
local function F(tag, v)
	ESC[#ESC + 1] = function() return tag, v end
end
local function R(tag, ...)
end
local t = {x = 1, y = 2, 5, 6, 7}
local function M1(v)
	return 2
end
local function run(p1, p2)
	log("g1", (p2 > p1) and (p2 < t.y and t.x or 9) or M1(t[1]))
	F("f1", R("r1", 1))
end
print(run(4, 7))
print(run(1, 2))
print(table.concat(events, " "))
