--== DL_R4A_NEW23_named_handler_registered_through_O2_inlined_helper_g2
-- LETTER DL (lead 2026-11-04; owner fix_p, after DC; read1 ACKs). hunt_r4a instance #10 (probe12/names_n2b.luau N2r1; origin fuzz_r4w seed 41 O2g2). DEBUG-NAME family. At O2 Luau inlines
-- register(); the handler closure's register then carries the inlined parameter's debug-local name `fn` (g2 only), and
-- Printer:assign names the new local from fctx:initDebugName(r, pc) = "fn" instead of the prototype's debug name: v16j
-- printed `local function fn` (debug name "fn"), k53+ `local fn = function` (debug name "", namedDef("fn") false).
-- expected: onClick onClick     actual k61: ` ` (O2g2), v16j: `fn fn`. O0-O2 g0-g1 and O0/O1 g2 pass.
-- VERIFIED: normal O2g2 mismatch on v16j, k61u (probe12/names_n2b.luau); names_min.luau N2 (show(tag, f)) on v16j, WIP
-- k16, k28, k61, k61u (normal + roblox O2g2; forced O0-O2 g1-g2). Pre-existing.
local handlers = {}
local function register(name, fn)
	handlers[name] = fn
end
local function onClick()
	return debug.info(1, "n")
end
register("click", onClick)
print(debug.info(handlers.click, "n"), handlers.click())

--== DL_R4A_NEW23b_closure_passed_to_inlined_helper_param_used_later
-- LETTER DL. hunt_r4a instance #10: NEW23 with the closure also called directly afterwards. expected `f1 f1 / 1`, actual k61
-- `f1  / 1` (O2g2), v16j `f1 f / 1`.
local function show(tag, f)
	print(tag, debug.info(f, "n"))
end
local function f1()
	return 1
end
show("f1", f1)
print(f1())
