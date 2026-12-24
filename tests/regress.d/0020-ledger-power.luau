--== CQ_R5C_NEW9_forced_dispatch_register_loses_constant_local_powk_cross_O
-- R5C_NEW9 = ledger letter CQ (owner fix_k; gen_r5c relaunch #7, classification requested by the lead for rev_fix_f's residual "r5c:num seed 75218,
-- forced O0 -> O1/O2"). CROSS-O failure (CONTRACT main clause), NOT a contract-11 quirk: the ORIGINAL prints the same at
-- O0, O1 and O2; the forced decompilation of O0 bytecode recompiled at O1 / O2 matches neither original@O0 nor
-- original@O1/O2. harness_r3 checks only the same config (these cases PASS there); check with
-- `python ../tasks/gen_r5c/work/crosso.py BUILD ../tasks/gen_r5c/out/crosso_powk.luau forced --src 0,0` (and --src 0,2).
-- Observed (logs/powk_crosso.txt; k16 789eb582, v16j 9f81ae72 and trial k40' 7bc8c666 identical): forced, source O0g0
-- and O0g2 -> targets O1 and O2: CROSS. NEW9a prints `nan` instead of `inf`; NEW9b (g2) `-inf` instead of `inf`; NEW9c
-- (g2) / seed 75218 `0.02700000000000001` instead of `0.027000000000000014`. Normal mode: same at O0g0 / O0g1 / O0g2.
-- Mechanism: Luau lowers a run-time `x ^ k` differently per level -- O0: `LOADK k; POW` (VM pow()); O1+: `POWK k`, whose VM
-- fast paths are `^2` -> a*a, `^0.5` -> sqrt(a), `^3` -> a*a*a. The original's operand is a CONSTANT local (`local x =
-- <constant expression>`, never reassigned), which O1/O2 propagate and fold with pow() -- equal to O0's run-time pow(),
-- so the original is O-invariant. The forced (dispatch) printer declares every register up front (`local r0`, ...) and
-- prints the write as an assignment in a state (`r0 = -1 / 0`), so the recompiled text's operand is no longer a
-- compile-time constant and O1/O2 run it through POWK. The printed operations themselves are unchanged (no reordering, no
-- refolding by the decompiler). Root: Printer:dispatchBody's predeclared register locals (forced mode; normal mode only
-- if a function falls back to the state machine -- not observed for O0 sources). Only O0 sources are affected (at O1+
-- the bytecode already holds the folded constant).
local x = -1 / 0
print(x ^ 0.5)

--== CQ_R5C_NEW9b_negzero_sqrt_g2
-- NEW9b: forced O0g2 -> O1 / O2 prints `-inf` (POWK sqrt(-0) = -0) instead of `inf` (pow(-0, 0.5) = +0). (At g0 the
-- forced printer folds the single-use value into the expression, which O1+ folds with pow: same.)
local x = -0
print(1 / (x ^ 0.5))

--== CQ_R5C_NEW9c_cube_g2
-- NEW9c: forced O0g2 -> O1 / O2 prints 0.02700000000000001 (a*a*a) instead of 0.027000000000000014 (pow).
local x = 0.1 + 0.2
print(string.format("%.17g", x ^ 3))

--== CQ_R5C_NEW9d_seed75218_shape
-- NEW9d: the seed-75218 line (r5c num, sha256 1273d1e2): forced O0g0 / O0g2 -> O1 / O2 print `ip {0.02700000000000001a`.
local ix6, is7 = (0.1+0.2), "#ZZ\12"
print("ip", `\{{(if ((#is7) ~= ix6) then (ix6 ^ 3) else (3 // ix6))}a`)

--== CQ_R5C_NEW9_control_runtime_operand_is_quirk
-- Control: with a RUN-TIME operand the original itself differs between O0 and O1/O2 (pow vs POWK), so the cross-O
-- difference is a contract-11 QUIRK (crosso.py: O1=quirk O2=quirk), not this bug. NOTE: this control FAILS same-config
-- at O2 (harness_r3 normal O2g0-g2, forced O2g0-g1): that is R5C_NEW10 = CR (out/found.luau), not R5C_NEW9 = CQ.
local function id(v) return v end
local x = id(0.1 + 0.2)
print(string.format("%.17g", x ^ 3))
