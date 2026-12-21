--== DT_DAL01_plain_upvalue_item_then_dead_upvalue_arg_LEDGER
-- rev_deinline2 relaunch #10 (2026-11-05 01:4x UTC). PRE-EXISTING, SAME CONFIG, all three modes (normal / forced / roblox), O2g0 O2g1 O2g2
-- (DAL05: O2g2 only). Fails identically on stable v16j 9f81ae72, WIP ab49921a (k16ct+CZ), deinline2 2602f095 and gen_r5d's chain base
-- k26_cx_p52 18619b7f (16/54 per mode on this file); guards out/guards_dead_arg_load_cut.luau pass 45/45 x3 on all four.
-- Found by my CJ-b fuzzer work/cjb/gen_cjb.py seed 22 (DAL06), then reduced by hand (work/cjb/dl*_probe.luau).
-- SHAPE: O2 inlines K(a) where K ignores its parameter and `a` is an UPVALUE of the function building the literal: Luau still evaluates the
-- argument into the parameter register (dead GETUPVAL, never read). An EARLIER constructor item reads memory or may run code (`b` upvalue,
-- `#log`, `cfg.n`, `tostring(1)`).
-- ROOT CAUSE (Lifter, 2602f095 lines): Lifter:set (2070) cannot inline the dead value (no use) and emits `R2 = upvalue a` as a statement;
-- Lifter:emit (1930) puts the pending constructor into `must` because `conflict = ... (effects.mem and (pe.sum.mem or pe.sum.side))` (two
-- memory reads keep their order: "reads of tables/globals can run metamethods") and Lifter:tryCtorBuffer refuses (`assign` with a `reg`
-- target) -> materialize(): the literal is written out at the inlined call (`local tbl = {id = v2, [1] = 1, [2] = missing}` +
-- `local v3 = v1` + `tbl[3] = 7`). The recompiled literal has aux 2 instead of 3 (array part sized for fewer items), so the later index
-- store goes through the hash / rehash: #t of a table with a nil hole and pairs order differ at the SAME config.
-- The ordering constraint is unnecessary here: an upvalue read cannot run code, and a DEAD read's value is unobservable.
-- CONTROLS (guards file): constant / import items only (DALG01: no conflict, the dead load is printed before the literal, which stays
-- whole), dead MOVE argument (DALG02: no memory read), dead global argument (DALG03: GETIMPORT = import, not mem), constant argument
-- (DALG04: no load), inlined call as the last item (DALG05).
-- O2g0 normal: expected '3\ntrue' got '1\ntrue' (printed `{id = v2, [1] = 1, [2] = missing}` + `local v3 = v1` + `tbl[3] = 7`).
local function K(v)
	return 7
end
local a = tonumber("3")
local b = tostring("b")
local ok = pcall(function()
	local t = {id = b, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL02_pairs_order_length_item_then_dead_upvalue_arg_LEDGER
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g0 normal: expected '4\t1,2,3,4,id,name,draw' got '4\t1,2,3,4,draw,name,id' (no hole needed: the cut index items rehash the records).
local function K(v)
	return 7
end
local a = tonumber("3")
local log = {}
local ok = pcall(function()
	local t = {id = #log, name = 0, draw = 7, [1] = 1, [2] = 2, [3] = K(a), [4] = 2}
	local keys = {}
	for k in pairs(t) do
		table.insert(keys, tostring(k))
	end
	print(#t, table.concat(keys, ","))
end)
print(ok)

--== DT_DAL03_call_item_then_dead_upvalue_arg_LEDGER
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g0 normal: expected '3\ntrue' got '1\ntrue' (earlier item = a call).
local function K(v)
	return 7
end
local a = tonumber("3")
local ok = pcall(function()
	local t = {id = tostring(1), [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL04_field_item_then_dead_upvalue_arg_LEDGER
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g0 normal: expected '3\ntrue' got '1\ntrue' (earlier item = a field read).
local function K(v)
	return 7
end
local a = tonumber("3")
local cfg = {n = 1}
local ok = pcall(function()
	local t = {id = cfg.n, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DAL05_g2_named_inlined_parameter_LEDGER
-- same root cause as DAL01 (Lifter:emit orders the dead argument load after a memory-reading item; constructor cut).
-- O2g2 only, normal: expected '3\ntrue' got '1\ntrue': K USES its parameter, but at g2 the inlined parameter has a debug local, so the
-- Lifter keeps `local v = a` as a statement -> same conflict and cut (`t[3] = v`). O2g0/g1 pass (the load is inlined into the item).
local function K(v)
	return v
end
local a = tonumber("3")
local log = {}
local ok = pcall(function()
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DALG01_constant_items_dead_upvalue_arg_hoisted_LEDGER
-- guard: constant / import items before the dead upvalue load -> no conflict; the literal stays whole (passes on every build).
local function K(v)
	return 7
end
local a = tonumber("3")
local ok = pcall(function()
	local t = {id = 0, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t)
end)
print(ok)

--== DT_DALG02_dead_move_arg_no_memory_read
-- guard: dead MOVE argument (reassigned local) -> no memory read, no cut (passes on every build).
local function K(v)
	return 7
end
local log = {}
local ok = pcall(function()
	local a = tonumber("3")
	a = a + 1
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(a)}
	print(#t, a)
end)
print(ok)

--== DT_DALG03_dead_global_import_arg_LEDGER
-- guard: dead global argument (GETIMPORT is an import, not mem) -> no cut (passes on every build).
local function K(v)
	return 7
end
local log = {}
local ok = pcall(function()
	local t = {id = #log, [1] = 1, [2] = missing, [3] = K(someglobal)}
	print(#t)
end)
print(ok)

--== DT_DALG04_constant_argument
-- guard: constant argument, nothing loaded (passes on every build).
local function K(v)
	return 7
end
local ok = pcall(function()
	local t = {[1] = 1, [2] = missing, [3] = K(3)}
	print(#t)
end)
print(ok)

--== DT_DALG05_no_items_after_inline
-- guard: the inlined call is the last item, nothing to cut (passes on every build).
local function K(v)
	return 7
end
local a = tonumber("3")
local function build()
	return {name = 0, id = 0, draw = 7, [1] = 1, [2] = 2, [3] = 3, [4] = K(a)}
end
local t = build()
local keys = {}
for k, v in pairs(t) do
	table.insert(keys, tostring(k) .. "=" .. tostring(v))
end
print(#t, table.concat(keys, ","))
