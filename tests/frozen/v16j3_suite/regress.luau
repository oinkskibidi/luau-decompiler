--== R001_dispatch_close_before_return_inlined_call
-- v9 forced-dispatch bug (found 2026 session): rebox emitted before a return whose inlined call mutates the box
local function outer()
	local a = 1
	local f = function() a += 1 return a end
	return f(), a
end
print(outer())
--== R002_dispatch_close_before_return_closure_value
local function outer()
	local a = 1
	local f = function() a += 1 return a end
	return function() return a end, f
end
local g, f = outer()
f()
print(g())
--== R003_dispatch_close_before_return_upvalue_chain
local function outer()
	local a = 1
	local function mid()
		local b = 2
		return function() a += 1 b += 1 return a + b end
	end
	local f = mid()
	return f(), f(), a
end
print(outer())
--== R004_store_after_ctor_not_folded_holes
-- v9 bug: SETTABLEN after NEWTABLE with hash size 0 was folded into the constructor, changing #t
local u = {1, 2}
u[4] = 4
local v = {}
v[1] = 1 v[2] = 2 v[4] = 4
local w = {1, 2}
w[3] = 3 w[5] = 5
print(#u, #v, #w)
--== R005_hash_capacity_slack_store
local t = {a = 1, b = 2, c = 3}
t[1] = 1
t[2] = 2
t[4] = 4
local d = {x = 1}
d.y = 2
d[1] = 1
d[3] = 3
print(#t, #d, t.c, d.y)
--== R006_duptable_extra_keys
local t = {a = 1, b = 2}
t[1] = 1
t[2] = 2
t[4] = 4
t.c = 3
print(#t, t.c)
--== R007_hash_count_includes_numeric_keys
-- v10/v11a bug (fuzz seed 26): [n]= entries were not counted toward the declared hash size, so a later keyed
-- store was folded into the constructor and changed #t
local v3 = 3
local t4 = {nil, k1 = v3, v3 * 2, nil, [5] = (v3 + 1)}
t4["k3"] = 8
local t5 = {[2] = 1, [3] = 2}
t5.z = 1
t5[1] = 0
print(#t4, #t5)
--== R008_repeat_until_close_in_condition_fresh_capture
-- v11a/b bug (fuzz seed 65, O2g2): CLOSEUPVALS of a repeat loop lives in the until/back-edge blocks, so
-- freshLoopRegs saw no close; an inlined temp sharing the register became the captured variable
local F = {}
local function h2(a)
	return a * 2 + 1
end
local v4 = 2
v4 = if v4 >= (v4 % 3) then v4 else v4
for k41, x42 in {6, nil, h2(v4)} do
	local g43 = 0
	repeat
		g43 += 1
		local u44 = g43 * 3
		F[#F + 1] = function() return u44 end
	until g43 >= 2 or u44 > 7
end
print(F[1](), F[2](), F[3](), F[4]())
--== R009_ctor_numeric_key_from_local_then_multret
-- v11 bug (fuzz seed 5, O1/O2): SETTABLEN whose value is a local below the table register ended the
-- constructor; the multret SETLIST was then emulated with table.move -> different allocation, #t 0 instead of 2
local function m3(a, ...) return a + 1, ... end
for i = 1, 2 do
	local t67 = {nil, [6] = i, m3(2)}
	print(#t67, t67[2], t67[6])
end
local x = ...
local u = {nil, [6] = x, select(1, 2, 3)}
print(#u)
--== R010_ctor_cut_by_inlined_branch_multi_setlist
-- v11 bug (fuzz seed 67, O2): an inlined call leaves JUMP + dead code inside a constructor; the multi-value
-- SETLIST after the cut was emitted as table.move (not rejoinable) -> smaller array part, #t 0 instead of 3
local function h1(a)
	if a > 0 then return a - 1 end
	return a * 2 + 3
end
local v = ...
v = v or 0
local t = {[1] = h1(v), nil, [2] = v, v, h1(1)}
print(#t, t[1], t[2], t[3])
--== R011_break_block_after_cond_not_routed_through
-- v11 bug (fuzz seed 194, O1/O2): conditional() resolved the fall-through past the region end; range(ft, e)
-- was empty and the break vanished (hang)
function h1(a) return a + 1 end
v3 = 0
v4 = v4 or 0
v5 = v5 or 0
local g7 = 0
repeat
	local u8 = g7 * 3
	if (v5 >= 3) == (4 % 2 == 0) then
	elseif (g7 > u8) == (1 % 2 == 0) then
		if (g7 >= (v4 - 4)) and (4 > 1) then
			break
		end
	elseif (u8 ~= h1(u8)) and (v3 > 2) then
	end
	v4 += h1(3)
	u8 += v5
until g7 >= 4 or u8 > 11
print(v4, v5)
--== R012_forin_var_captured_by_ref_written_in_body
-- v10/v11k bug (fuzz seed 147, all configs): freshLoopRegs ran after the for-in variables were declared and
-- marked them dead (body closes the loop var's register), so 'x += x' became a new local
local F = {}
for k, x in {8, 1} do
	local g = 0
	repeat
		g += 1
		x += x
		F[#F + 1] = function() return x end
	until g >= 2
end
local r = {}
for i = 1, #F do r[i] = F[i]() end
print(table.concat(r, " "))
local G = {}
for i = 1, 2 do
	i += 10
	G[#G + 1] = function() i += 1 return i end
end
for k, v in pairs({a = 1}) do
	k = k .. "!"
	v *= 3
	G[#G + 1] = function() return k .. v end
end
print(G[1](), G[1](), G[2](), G[3]())
--== R013_split_ctor_keeps_hash_capacity_dispatch
-- v11k/v12a bug (fuzz seed 597, O2, dispatch fallback): a constructor split by an inlined branch was printed
-- with its array size but no hash capacity; the later keyed stores rehashed and shrank the array part (#t 0 vs 3)
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function h1(a)
	if a > 1 then return a - 1 end
end
local v3 = 6
v4 = #{nil, nil, v4}
local v5 = v4
local g6 = 0
repeat
	local u7 = g6 * 3
	if v5 >= 0 then
		break
	end
	F[#F + 1] = function() u7 += 1 return u7 end
until g6 >= 1 or u7 > 9
u12 = #{nil, nil, k3 = h1(5), k2 = g11, v3}
v3 += u12
log(v3)
print(table.concat(Lg, '\n'))
--== R014_rejoin_stops_at_completed_ctor_shape
-- v12b bug (fuzz seed 436, O2): the store after the constructor (t[1] = 0) was counted into the rejoin plan,
-- the shape check failed and the split constructor kept the wrong allocation (#t 1 vs 3)
local function h2(a)
	if a > 1 then return a - 1 end
end
local v = ...
v = v or 7
local t = {v, [5] = v, nil, h2(2), k3 = v}
t[1] = 0
print(#t, t[2], t[5])
--== R015_loop_local_captured_by_value_reuses_outer_temp
-- v12d bug (fuzz seed 329, O2 g0/g1): a per-iteration local captured BY VALUE (no CLOSEUPVALS) shared its register
-- with an earlier inlined temp; the decompiler reused that variable, so all closures saw the last value
local F = {}
local function h1(a)
	if a > 2 then return a - 1 end
end
local v4 = if h1(4) < h1(4) then 5 else h1(2)
local g = 0
repeat
	g += 1
	local u = g * 3
	F[#F + 1] = function() return u end
until g >= 4 or u > 14
print(F[1](), F[2](), F[3](), F[4]())
local G = {}
local t = (...) or 3
t = t + 1
for i = 1, 3 do
	local w = i * 2
	G[i] = function() return w end
end
local k = 0
while k < 3 do
	k += 1
	local z = k + 100
	G[#G + 1] = function() return z end
end
print(G[1](), G[2](), G[3](), G[4](), G[6]())
--== R016_int_key_ctor_array_predicted_no_overwrite
-- v12e bug (fuzz seed 832, O1/O2): the compiler puts leading [1],[2].. keys into the array part (aux); the
-- decompiler counted them as hash, split the constructor and padded with a positional nil that overwrote [1]
local x = ...
local v4 = 3
local t = {[1] = v4, k2 = x}
local u = {[1] = 7, [2] = v4, k = x}
print(#t, t[1], #u)
--== R017_no_ctor_items_after_final_setlist
-- v12f bug (fuzz seed 1045, all configs): a keyed store after the constructor's final (multret) SETLIST fit the
-- encoded hash size and was folded in, moving it before the SETLIST array resize (#t 2 vs 4)
local function m2(a, ...)
	if a % 2 == 0 then return a, nil, ... end
end
local v4 = 3
local t5 = {nil, k1 = 5, [4] = v4, [6] = v4, m2(0)}
t5["k2"] = 1
print(#t5, t5[2], t5[4], t5[6])
--== R018_int_keys_are_hash_when_ctor_has_positional_items
-- v12f/g bug (fuzz seed 67 again, O2): [k] keys were treated as array-predicted although the constructor has
-- positional items (the compiler only predicts for key-only constructors): the shape check failed, #t 0 vs 3
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function h1(a)
	if a > 0 then return a - 1 end
	return a * 2 + 3
end
local v53 = #{k2 = v3}
if -3 == v53 then
	local function f60(p61)
	end
	local v62 = f60(h1(v53))
	v62 = #{}
	F[#F + 1] = function() return v62 end
end
local t81 = {[1] = h1(v53), nil, [2] = v53, v53, h1(1)}
log(#t81, t81.k1, t81[2])
print(table.concat(Lg, '\n'))
--== R019_rejoin_with_trailing_multret_setlist
-- v12i bug (fuzz seed 1215, O2): constructor cut by an inlined branch ends with a multret SETLIST (table.move
-- emulation); rejoin refused multret items, the split table had the wrong allocation (#t 0 vs 3)
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function h2(a)
	if a > 0 then return a - 1 end
end
local function m3(a, ...)
end
local g39 = 0
local u40 = g39 * 3
local v41 = if u40 > 5 then h1(g39) else -2
local t54 = {[2] = h2(1), k2 = (v41 - 1), nil, [3] = u40, m3(4)}
log(#t54, t54.k1, t54[2])
print(table.concat(Lg, '\n'))
--== R020_keyed_item_after_flushed_setlist_belongs_to_ctor
-- v12g-j bug (fuzz seed 1242, O2g2): Luau flushes positional items before a later keyed item ({.., x, [4] = y}),
-- so keyed stores after a non-multret SETLIST still belong to the constructor (R017 rule now multret-only)
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local F = {}
local function h1(a)
	return a * 2 + 2
end
local function m2(a, ...)
end
local v3 = if (select('#', m2(0))) <= (select('#', m2(1))) then 7 else 6
F[#F + 1] = function() v3 += 1 return v3 end
local t31 = {k2 = h1(v3), (select('#', m2(v3))), (v3 - 3), [4] = (v3 * 2)}
log(#t31, t31.k1, t31[2])
print(table.concat(Lg, '\n'))
--== R021_fresh_debug_local_multiple_names_same_pc
-- v11/v12 bug (fuzz seed 1529, O2g2): two debug locals of one register start at the same pc (inlined param 'a'
-- and 'v75'); the fresh-local check fired on the non-matching one and split the merged if/else value
local function h1(a)
	return a * 2 + 1
end
local function h2(a)
end
local function m3(a, ...)
end
v4 = 8
v12 = v4
local v31 = v12
v45 = 3
local v75 = if ((v45 * 1) == (v31 - 4)) and (v45 > 0) then h2(v45) else (select('#', m3(v12)))
local v76 = h1(v75)
print(v76)
--== R022_dispatch_ctor_move_keeps_multret_item
-- v12k bug (fuzz seed 1566, O2, forced): moveDispatchCtors put a multret constructor item into a temporary
-- (truncated to one value), changing the table (#t 4 vs 1)
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function h1(a)
	if a > 4 then return a - 1 end
end
local function m2(a, ...)
	if a % 2 == 0 then return a, nil, ... end
end
local v3 = -3
local v26 = (v3 * 1)
local t27 = {(v26 - 4), nil, [3] = (v26 % 5), nil, m2(2)}
t27["k2"] = h1(5)
log(#t27, t27.k1, t27[2])
print(table.concat(Lg, '\n'))
--== R023_close_stmt_printer_ends_loop_capture_scope
-- mutation-coverage test (2026 session): fails if the CLOSEUPVALS statement printer is disabled (mutant m2);
-- reduced from fuzz seed 74. The loop-captured local's register is reused by a later multi-assignment.
local F = {}
local function m2(a, ...) end
for i64 = 0, 0 do
	local c66 = i64 * 2
	F[#F + 1] = function() c66 += i64 return c66 end
end
local v67, v68 = m2(5)
v67 = 40
print(F[1](), F[1](), v67, v68)
--== R024_fresh_loop_regs_close_based_scope_reset
-- mutation-coverage test: fails if freshLoopRegs' CLOSEUPVALS-based reset is disabled (mutant m3);
-- reduced from fuzz seed 62 (O2g2).
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local F = {}
local function h1(a)
	return a * 2 + 1
end
local function m2(a, ...)
end
local g25 = 0
g25 += 1
local v26 = #{[3] = (select('#', m2(v3))), k1 = 5, h1(g25), g25}
local g27 = 0
while g27 < 3 do
	g27 += 1
	local v28 = #{k1 = h1(g25), nil, v26, v26}
	F[#F + 1] = function() v28 += 1 return v28 end
end
for i = 1, #F do
	log('G', i, F[i]())
end
print(table.concat(Lg, '\n'))
--== R025_dispatch_ctor_not_moved_into_loop
-- v12l bug (fuzz seed 2361, forced, all configs): moveDispatchCtors moved 'F = {}' into its first user block,
-- which lies inside a loop -> a new table every iteration (call of nil). Never move into a block on a cycle.
local F = {}
local g5 = 0
repeat
	g5 += 1
	local u6 = g5 * 3
	for k in {1} do
	end
	F[#F + 1] = function() u6 += 1 return u6 end
until g5 >= 3 or u6 > 8
print(F[1](), F[2](), F[3](), F[1]())
--== R026_dispatch_ctor_move_allowed_when_creation_in_same_loop
-- v12m self-inflicted regression (seeds 436/1215/1529): the R025 cycle check also rejected moves where the
-- creation block is inside the same loop (table re-created every iteration anyway) -> wrong #t (forced 6/9)
local function h2(a)
	if a > 1 then return a - 1 end
end
local v = ...
v = v or 7
for i = 1, 2 do
	local t = {v, [5] = v, nil, h2(2), k3 = v}
	print(#t, t[2], t[5])
end
--== R027_scoped_locals_over_200_need_do_blocks
-- v13a bug (speed_r1 'straight' k=200, O1g2): the source scopes 200 locals in do-blocks of 40; the decompiler
-- dropped the do-blocks and declared all 200+ locals at top level -> output exceeds Luau's 200-local limit.
local acc = 0
do
local v0 = (acc + 0) * 3 % 7
acc = acc + v0 - math.floor(v0 / 2)
local v1 = (acc + 1) * 3 % 7
acc = acc + v1 - math.floor(v1 / 2)
local v2 = (acc + 2) * 3 % 7
acc = acc + v2 - math.floor(v2 / 2)
local v3 = (acc + 3) * 3 % 7
acc = acc + v3 - math.floor(v3 / 2)
local v4 = (acc + 4) * 3 % 7
acc = acc + v4 - math.floor(v4 / 2)
local v5 = (acc + 5) * 3 % 7
acc = acc + v5 - math.floor(v5 / 2)
local v6 = (acc + 6) * 3 % 7
acc = acc + v6 - math.floor(v6 / 2)
local v7 = (acc + 7) * 3 % 7
acc = acc + v7 - math.floor(v7 / 2)
local v8 = (acc + 8) * 3 % 7
acc = acc + v8 - math.floor(v8 / 2)
local v9 = (acc + 9) * 3 % 7
acc = acc + v9 - math.floor(v9 / 2)
local v10 = (acc + 10) * 3 % 7
acc = acc + v10 - math.floor(v10 / 2)
local v11 = (acc + 11) * 3 % 7
acc = acc + v11 - math.floor(v11 / 2)
local v12 = (acc + 12) * 3 % 7
acc = acc + v12 - math.floor(v12 / 2)
local v13 = (acc + 13) * 3 % 7
acc = acc + v13 - math.floor(v13 / 2)
local v14 = (acc + 14) * 3 % 7
acc = acc + v14 - math.floor(v14 / 2)
local v15 = (acc + 15) * 3 % 7
acc = acc + v15 - math.floor(v15 / 2)
local v16 = (acc + 16) * 3 % 7
acc = acc + v16 - math.floor(v16 / 2)
local v17 = (acc + 17) * 3 % 7
acc = acc + v17 - math.floor(v17 / 2)
local v18 = (acc + 18) * 3 % 7
acc = acc + v18 - math.floor(v18 / 2)
local v19 = (acc + 19) * 3 % 7
acc = acc + v19 - math.floor(v19 / 2)
local v20 = (acc + 20) * 3 % 7
acc = acc + v20 - math.floor(v20 / 2)
local v21 = (acc + 21) * 3 % 7
acc = acc + v21 - math.floor(v21 / 2)
local v22 = (acc + 22) * 3 % 7
acc = acc + v22 - math.floor(v22 / 2)
local v23 = (acc + 23) * 3 % 7
acc = acc + v23 - math.floor(v23 / 2)
local v24 = (acc + 24) * 3 % 7
acc = acc + v24 - math.floor(v24 / 2)
local v25 = (acc + 25) * 3 % 7
acc = acc + v25 - math.floor(v25 / 2)
local v26 = (acc + 26) * 3 % 7
acc = acc + v26 - math.floor(v26 / 2)
local v27 = (acc + 27) * 3 % 7
acc = acc + v27 - math.floor(v27 / 2)
local v28 = (acc + 28) * 3 % 7
acc = acc + v28 - math.floor(v28 / 2)
local v29 = (acc + 29) * 3 % 7
acc = acc + v29 - math.floor(v29 / 2)
local v30 = (acc + 30) * 3 % 7
acc = acc + v30 - math.floor(v30 / 2)
local v31 = (acc + 31) * 3 % 7
acc = acc + v31 - math.floor(v31 / 2)
local v32 = (acc + 32) * 3 % 7
acc = acc + v32 - math.floor(v32 / 2)
local v33 = (acc + 33) * 3 % 7
acc = acc + v33 - math.floor(v33 / 2)
local v34 = (acc + 34) * 3 % 7
acc = acc + v34 - math.floor(v34 / 2)
local v35 = (acc + 35) * 3 % 7
acc = acc + v35 - math.floor(v35 / 2)
local v36 = (acc + 36) * 3 % 7
acc = acc + v36 - math.floor(v36 / 2)
local v37 = (acc + 37) * 3 % 7
acc = acc + v37 - math.floor(v37 / 2)
local v38 = (acc + 38) * 3 % 7
acc = acc + v38 - math.floor(v38 / 2)
local v39 = (acc + 39) * 3 % 7
acc = acc + v39 - math.floor(v39 / 2)
end
do
local v40 = (acc + 40) * 3 % 7
acc = acc + v40 - math.floor(v40 / 2)
local v41 = (acc + 41) * 3 % 7
acc = acc + v41 - math.floor(v41 / 2)
local v42 = (acc + 42) * 3 % 7
acc = acc + v42 - math.floor(v42 / 2)
local v43 = (acc + 43) * 3 % 7
acc = acc + v43 - math.floor(v43 / 2)
local v44 = (acc + 44) * 3 % 7
acc = acc + v44 - math.floor(v44 / 2)
local v45 = (acc + 45) * 3 % 7
acc = acc + v45 - math.floor(v45 / 2)
local v46 = (acc + 46) * 3 % 7
acc = acc + v46 - math.floor(v46 / 2)
local v47 = (acc + 47) * 3 % 7
acc = acc + v47 - math.floor(v47 / 2)
local v48 = (acc + 48) * 3 % 7
acc = acc + v48 - math.floor(v48 / 2)
local v49 = (acc + 49) * 3 % 7
acc = acc + v49 - math.floor(v49 / 2)
local v50 = (acc + 50) * 3 % 7
acc = acc + v50 - math.floor(v50 / 2)
local v51 = (acc + 51) * 3 % 7
acc = acc + v51 - math.floor(v51 / 2)
local v52 = (acc + 52) * 3 % 7
acc = acc + v52 - math.floor(v52 / 2)
local v53 = (acc + 53) * 3 % 7
acc = acc + v53 - math.floor(v53 / 2)
local v54 = (acc + 54) * 3 % 7
acc = acc + v54 - math.floor(v54 / 2)
local v55 = (acc + 55) * 3 % 7
acc = acc + v55 - math.floor(v55 / 2)
local v56 = (acc + 56) * 3 % 7
acc = acc + v56 - math.floor(v56 / 2)
local v57 = (acc + 57) * 3 % 7
acc = acc + v57 - math.floor(v57 / 2)
local v58 = (acc + 58) * 3 % 7
acc = acc + v58 - math.floor(v58 / 2)
local v59 = (acc + 59) * 3 % 7
acc = acc + v59 - math.floor(v59 / 2)
local v60 = (acc + 60) * 3 % 7
acc = acc + v60 - math.floor(v60 / 2)
local v61 = (acc + 61) * 3 % 7
acc = acc + v61 - math.floor(v61 / 2)
local v62 = (acc + 62) * 3 % 7
acc = acc + v62 - math.floor(v62 / 2)
local v63 = (acc + 63) * 3 % 7
acc = acc + v63 - math.floor(v63 / 2)
local v64 = (acc + 64) * 3 % 7
acc = acc + v64 - math.floor(v64 / 2)
local v65 = (acc + 65) * 3 % 7
acc = acc + v65 - math.floor(v65 / 2)
local v66 = (acc + 66) * 3 % 7
acc = acc + v66 - math.floor(v66 / 2)
local v67 = (acc + 67) * 3 % 7
acc = acc + v67 - math.floor(v67 / 2)
local v68 = (acc + 68) * 3 % 7
acc = acc + v68 - math.floor(v68 / 2)
local v69 = (acc + 69) * 3 % 7
acc = acc + v69 - math.floor(v69 / 2)
local v70 = (acc + 70) * 3 % 7
acc = acc + v70 - math.floor(v70 / 2)
local v71 = (acc + 71) * 3 % 7
acc = acc + v71 - math.floor(v71 / 2)
local v72 = (acc + 72) * 3 % 7
acc = acc + v72 - math.floor(v72 / 2)
local v73 = (acc + 73) * 3 % 7
acc = acc + v73 - math.floor(v73 / 2)
local v74 = (acc + 74) * 3 % 7
acc = acc + v74 - math.floor(v74 / 2)
local v75 = (acc + 75) * 3 % 7
acc = acc + v75 - math.floor(v75 / 2)
local v76 = (acc + 76) * 3 % 7
acc = acc + v76 - math.floor(v76 / 2)
local v77 = (acc + 77) * 3 % 7
acc = acc + v77 - math.floor(v77 / 2)
local v78 = (acc + 78) * 3 % 7
acc = acc + v78 - math.floor(v78 / 2)
local v79 = (acc + 79) * 3 % 7
acc = acc + v79 - math.floor(v79 / 2)
end
do
local v80 = (acc + 80) * 3 % 7
acc = acc + v80 - math.floor(v80 / 2)
local v81 = (acc + 81) * 3 % 7
acc = acc + v81 - math.floor(v81 / 2)
local v82 = (acc + 82) * 3 % 7
acc = acc + v82 - math.floor(v82 / 2)
local v83 = (acc + 83) * 3 % 7
acc = acc + v83 - math.floor(v83 / 2)
local v84 = (acc + 84) * 3 % 7
acc = acc + v84 - math.floor(v84 / 2)
local v85 = (acc + 85) * 3 % 7
acc = acc + v85 - math.floor(v85 / 2)
local v86 = (acc + 86) * 3 % 7
acc = acc + v86 - math.floor(v86 / 2)
local v87 = (acc + 87) * 3 % 7
acc = acc + v87 - math.floor(v87 / 2)
local v88 = (acc + 88) * 3 % 7
acc = acc + v88 - math.floor(v88 / 2)
local v89 = (acc + 89) * 3 % 7
acc = acc + v89 - math.floor(v89 / 2)
local v90 = (acc + 90) * 3 % 7
acc = acc + v90 - math.floor(v90 / 2)
local v91 = (acc + 91) * 3 % 7
acc = acc + v91 - math.floor(v91 / 2)
local v92 = (acc + 92) * 3 % 7
acc = acc + v92 - math.floor(v92 / 2)
local v93 = (acc + 93) * 3 % 7
acc = acc + v93 - math.floor(v93 / 2)
local v94 = (acc + 94) * 3 % 7
acc = acc + v94 - math.floor(v94 / 2)
local v95 = (acc + 95) * 3 % 7
acc = acc + v95 - math.floor(v95 / 2)
local v96 = (acc + 96) * 3 % 7
acc = acc + v96 - math.floor(v96 / 2)
local v97 = (acc + 97) * 3 % 7
acc = acc + v97 - math.floor(v97 / 2)
local v98 = (acc + 98) * 3 % 7
acc = acc + v98 - math.floor(v98 / 2)
local v99 = (acc + 99) * 3 % 7
acc = acc + v99 - math.floor(v99 / 2)
local v100 = (acc + 100) * 3 % 7
acc = acc + v100 - math.floor(v100 / 2)
local v101 = (acc + 101) * 3 % 7
acc = acc + v101 - math.floor(v101 / 2)
local v102 = (acc + 102) * 3 % 7
acc = acc + v102 - math.floor(v102 / 2)
local v103 = (acc + 103) * 3 % 7
acc = acc + v103 - math.floor(v103 / 2)
local v104 = (acc + 104) * 3 % 7
acc = acc + v104 - math.floor(v104 / 2)
local v105 = (acc + 105) * 3 % 7
acc = acc + v105 - math.floor(v105 / 2)
local v106 = (acc + 106) * 3 % 7
acc = acc + v106 - math.floor(v106 / 2)
local v107 = (acc + 107) * 3 % 7
acc = acc + v107 - math.floor(v107 / 2)
local v108 = (acc + 108) * 3 % 7
acc = acc + v108 - math.floor(v108 / 2)
local v109 = (acc + 109) * 3 % 7
acc = acc + v109 - math.floor(v109 / 2)
local v110 = (acc + 110) * 3 % 7
acc = acc + v110 - math.floor(v110 / 2)
local v111 = (acc + 111) * 3 % 7
acc = acc + v111 - math.floor(v111 / 2)
local v112 = (acc + 112) * 3 % 7
acc = acc + v112 - math.floor(v112 / 2)
local v113 = (acc + 113) * 3 % 7
acc = acc + v113 - math.floor(v113 / 2)
local v114 = (acc + 114) * 3 % 7
acc = acc + v114 - math.floor(v114 / 2)
local v115 = (acc + 115) * 3 % 7
acc = acc + v115 - math.floor(v115 / 2)
local v116 = (acc + 116) * 3 % 7
acc = acc + v116 - math.floor(v116 / 2)
local v117 = (acc + 117) * 3 % 7
acc = acc + v117 - math.floor(v117 / 2)
local v118 = (acc + 118) * 3 % 7
acc = acc + v118 - math.floor(v118 / 2)
local v119 = (acc + 119) * 3 % 7
acc = acc + v119 - math.floor(v119 / 2)
end
do
local v120 = (acc + 120) * 3 % 7
acc = acc + v120 - math.floor(v120 / 2)
local v121 = (acc + 121) * 3 % 7
acc = acc + v121 - math.floor(v121 / 2)
local v122 = (acc + 122) * 3 % 7
acc = acc + v122 - math.floor(v122 / 2)
local v123 = (acc + 123) * 3 % 7
acc = acc + v123 - math.floor(v123 / 2)
local v124 = (acc + 124) * 3 % 7
acc = acc + v124 - math.floor(v124 / 2)
local v125 = (acc + 125) * 3 % 7
acc = acc + v125 - math.floor(v125 / 2)
local v126 = (acc + 126) * 3 % 7
acc = acc + v126 - math.floor(v126 / 2)
local v127 = (acc + 127) * 3 % 7
acc = acc + v127 - math.floor(v127 / 2)
local v128 = (acc + 128) * 3 % 7
acc = acc + v128 - math.floor(v128 / 2)
local v129 = (acc + 129) * 3 % 7
acc = acc + v129 - math.floor(v129 / 2)
local v130 = (acc + 130) * 3 % 7
acc = acc + v130 - math.floor(v130 / 2)
local v131 = (acc + 131) * 3 % 7
acc = acc + v131 - math.floor(v131 / 2)
local v132 = (acc + 132) * 3 % 7
acc = acc + v132 - math.floor(v132 / 2)
local v133 = (acc + 133) * 3 % 7
acc = acc + v133 - math.floor(v133 / 2)
local v134 = (acc + 134) * 3 % 7
acc = acc + v134 - math.floor(v134 / 2)
local v135 = (acc + 135) * 3 % 7
acc = acc + v135 - math.floor(v135 / 2)
local v136 = (acc + 136) * 3 % 7
acc = acc + v136 - math.floor(v136 / 2)
local v137 = (acc + 137) * 3 % 7
acc = acc + v137 - math.floor(v137 / 2)
local v138 = (acc + 138) * 3 % 7
acc = acc + v138 - math.floor(v138 / 2)
local v139 = (acc + 139) * 3 % 7
acc = acc + v139 - math.floor(v139 / 2)
local v140 = (acc + 140) * 3 % 7
acc = acc + v140 - math.floor(v140 / 2)
local v141 = (acc + 141) * 3 % 7
acc = acc + v141 - math.floor(v141 / 2)
local v142 = (acc + 142) * 3 % 7
acc = acc + v142 - math.floor(v142 / 2)
local v143 = (acc + 143) * 3 % 7
acc = acc + v143 - math.floor(v143 / 2)
local v144 = (acc + 144) * 3 % 7
acc = acc + v144 - math.floor(v144 / 2)
local v145 = (acc + 145) * 3 % 7
acc = acc + v145 - math.floor(v145 / 2)
local v146 = (acc + 146) * 3 % 7
acc = acc + v146 - math.floor(v146 / 2)
local v147 = (acc + 147) * 3 % 7
acc = acc + v147 - math.floor(v147 / 2)
local v148 = (acc + 148) * 3 % 7
acc = acc + v148 - math.floor(v148 / 2)
local v149 = (acc + 149) * 3 % 7
acc = acc + v149 - math.floor(v149 / 2)
local v150 = (acc + 150) * 3 % 7
acc = acc + v150 - math.floor(v150 / 2)
local v151 = (acc + 151) * 3 % 7
acc = acc + v151 - math.floor(v151 / 2)
local v152 = (acc + 152) * 3 % 7
acc = acc + v152 - math.floor(v152 / 2)
local v153 = (acc + 153) * 3 % 7
acc = acc + v153 - math.floor(v153 / 2)
local v154 = (acc + 154) * 3 % 7
acc = acc + v154 - math.floor(v154 / 2)
local v155 = (acc + 155) * 3 % 7
acc = acc + v155 - math.floor(v155 / 2)
local v156 = (acc + 156) * 3 % 7
acc = acc + v156 - math.floor(v156 / 2)
local v157 = (acc + 157) * 3 % 7
acc = acc + v157 - math.floor(v157 / 2)
local v158 = (acc + 158) * 3 % 7
acc = acc + v158 - math.floor(v158 / 2)
local v159 = (acc + 159) * 3 % 7
acc = acc + v159 - math.floor(v159 / 2)
end
do
local v160 = (acc + 160) * 3 % 7
acc = acc + v160 - math.floor(v160 / 2)
local v161 = (acc + 161) * 3 % 7
acc = acc + v161 - math.floor(v161 / 2)
local v162 = (acc + 162) * 3 % 7
acc = acc + v162 - math.floor(v162 / 2)
local v163 = (acc + 163) * 3 % 7
acc = acc + v163 - math.floor(v163 / 2)
local v164 = (acc + 164) * 3 % 7
acc = acc + v164 - math.floor(v164 / 2)
local v165 = (acc + 165) * 3 % 7
acc = acc + v165 - math.floor(v165 / 2)
local v166 = (acc + 166) * 3 % 7
acc = acc + v166 - math.floor(v166 / 2)
local v167 = (acc + 167) * 3 % 7
acc = acc + v167 - math.floor(v167 / 2)
local v168 = (acc + 168) * 3 % 7
acc = acc + v168 - math.floor(v168 / 2)
local v169 = (acc + 169) * 3 % 7
acc = acc + v169 - math.floor(v169 / 2)
local v170 = (acc + 170) * 3 % 7
acc = acc + v170 - math.floor(v170 / 2)
local v171 = (acc + 171) * 3 % 7
acc = acc + v171 - math.floor(v171 / 2)
local v172 = (acc + 172) * 3 % 7
acc = acc + v172 - math.floor(v172 / 2)
local v173 = (acc + 173) * 3 % 7
acc = acc + v173 - math.floor(v173 / 2)
local v174 = (acc + 174) * 3 % 7
acc = acc + v174 - math.floor(v174 / 2)
local v175 = (acc + 175) * 3 % 7
acc = acc + v175 - math.floor(v175 / 2)
local v176 = (acc + 176) * 3 % 7
acc = acc + v176 - math.floor(v176 / 2)
local v177 = (acc + 177) * 3 % 7
acc = acc + v177 - math.floor(v177 / 2)
local v178 = (acc + 178) * 3 % 7
acc = acc + v178 - math.floor(v178 / 2)
local v179 = (acc + 179) * 3 % 7
acc = acc + v179 - math.floor(v179 / 2)
local v180 = (acc + 180) * 3 % 7
acc = acc + v180 - math.floor(v180 / 2)
local v181 = (acc + 181) * 3 % 7
acc = acc + v181 - math.floor(v181 / 2)
local v182 = (acc + 182) * 3 % 7
acc = acc + v182 - math.floor(v182 / 2)
local v183 = (acc + 183) * 3 % 7
acc = acc + v183 - math.floor(v183 / 2)
local v184 = (acc + 184) * 3 % 7
acc = acc + v184 - math.floor(v184 / 2)
local v185 = (acc + 185) * 3 % 7
acc = acc + v185 - math.floor(v185 / 2)
local v186 = (acc + 186) * 3 % 7
acc = acc + v186 - math.floor(v186 / 2)
local v187 = (acc + 187) * 3 % 7
acc = acc + v187 - math.floor(v187 / 2)
local v188 = (acc + 188) * 3 % 7
acc = acc + v188 - math.floor(v188 / 2)
local v189 = (acc + 189) * 3 % 7
acc = acc + v189 - math.floor(v189 / 2)
local v190 = (acc + 190) * 3 % 7
acc = acc + v190 - math.floor(v190 / 2)
local v191 = (acc + 191) * 3 % 7
acc = acc + v191 - math.floor(v191 / 2)
local v192 = (acc + 192) * 3 % 7
acc = acc + v192 - math.floor(v192 / 2)
local v193 = (acc + 193) * 3 % 7
acc = acc + v193 - math.floor(v193 / 2)
local v194 = (acc + 194) * 3 % 7
acc = acc + v194 - math.floor(v194 / 2)
local v195 = (acc + 195) * 3 % 7
acc = acc + v195 - math.floor(v195 / 2)
local v196 = (acc + 196) * 3 % 7
acc = acc + v196 - math.floor(v196 / 2)
local v197 = (acc + 197) * 3 % 7
acc = acc + v197 - math.floor(v197 / 2)
local v198 = (acc + 198) * 3 % 7
acc = acc + v198 - math.floor(v198 / 2)
local v199 = (acc + 199) * 3 % 7
acc = acc + v199 - math.floor(v199 / 2)
end
print(acc)
--== R028_deep_inlined_accumulator_needs_registers
-- v13a/b bug (speed_r1 'tables'/'functions' k=160, O2g0/O1g2): 'n += #t' / 'total += f(...)' 160 times was inlined
-- into one 160-deep expression; Luau needs ~1 register per level -> 'Out of registers' (limit 255).
local x = ...
x = x or 1
local n = 0
local t0 = {x, nil, k = x + 0, [5] = 0, x * 2}
t0.z = 0 t0[3] = x n += #t0
local t1 = {x, nil, k = x + 1, [5] = 1, x * 2}
t1.z = 1 t1[3] = x n += #t1
local t2 = {x, nil, k = x + 2, [5] = 2, x * 2}
t2.z = 2 t2[3] = x n += #t2
local t3 = {x, nil, k = x + 3, [5] = 3, x * 2}
t3.z = 3 t3[3] = x n += #t3
local t4 = {x, nil, k = x + 4, [5] = 4, x * 2}
t4.z = 4 t4[3] = x n += #t4
local t5 = {x, nil, k = x + 5, [5] = 5, x * 2}
t5.z = 5 t5[3] = x n += #t5
local t6 = {x, nil, k = x + 6, [5] = 6, x * 2}
t6.z = 6 t6[3] = x n += #t6
local t7 = {x, nil, k = x + 7, [5] = 7, x * 2}
t7.z = 7 t7[3] = x n += #t7
local t8 = {x, nil, k = x + 8, [5] = 8, x * 2}
t8.z = 8 t8[3] = x n += #t8
local t9 = {x, nil, k = x + 9, [5] = 9, x * 2}
t9.z = 9 t9[3] = x n += #t9
local t10 = {x, nil, k = x + 10, [5] = 10, x * 2}
t10.z = 10 t10[3] = x n += #t10
local t11 = {x, nil, k = x + 11, [5] = 11, x * 2}
t11.z = 11 t11[3] = x n += #t11
local t12 = {x, nil, k = x + 12, [5] = 12, x * 2}
t12.z = 12 t12[3] = x n += #t12
local t13 = {x, nil, k = x + 13, [5] = 13, x * 2}
t13.z = 13 t13[3] = x n += #t13
local t14 = {x, nil, k = x + 14, [5] = 14, x * 2}
t14.z = 14 t14[3] = x n += #t14
local t15 = {x, nil, k = x + 15, [5] = 15, x * 2}
t15.z = 15 t15[3] = x n += #t15
local t16 = {x, nil, k = x + 16, [5] = 16, x * 2}
t16.z = 16 t16[3] = x n += #t16
local t17 = {x, nil, k = x + 17, [5] = 17, x * 2}
t17.z = 17 t17[3] = x n += #t17
local t18 = {x, nil, k = x + 18, [5] = 18, x * 2}
t18.z = 18 t18[3] = x n += #t18
local t19 = {x, nil, k = x + 19, [5] = 19, x * 2}
t19.z = 19 t19[3] = x n += #t19
local t20 = {x, nil, k = x + 20, [5] = 20, x * 2}
t20.z = 20 t20[3] = x n += #t20
local t21 = {x, nil, k = x + 21, [5] = 21, x * 2}
t21.z = 21 t21[3] = x n += #t21
local t22 = {x, nil, k = x + 22, [5] = 22, x * 2}
t22.z = 22 t22[3] = x n += #t22
local t23 = {x, nil, k = x + 23, [5] = 23, x * 2}
t23.z = 23 t23[3] = x n += #t23
local t24 = {x, nil, k = x + 24, [5] = 24, x * 2}
t24.z = 24 t24[3] = x n += #t24
local t25 = {x, nil, k = x + 25, [5] = 25, x * 2}
t25.z = 25 t25[3] = x n += #t25
local t26 = {x, nil, k = x + 26, [5] = 26, x * 2}
t26.z = 26 t26[3] = x n += #t26
local t27 = {x, nil, k = x + 27, [5] = 27, x * 2}
t27.z = 27 t27[3] = x n += #t27
local t28 = {x, nil, k = x + 28, [5] = 28, x * 2}
t28.z = 28 t28[3] = x n += #t28
local t29 = {x, nil, k = x + 29, [5] = 29, x * 2}
t29.z = 29 t29[3] = x n += #t29
local t30 = {x, nil, k = x + 30, [5] = 30, x * 2}
t30.z = 30 t30[3] = x n += #t30
local t31 = {x, nil, k = x + 31, [5] = 31, x * 2}
t31.z = 31 t31[3] = x n += #t31
local t32 = {x, nil, k = x + 32, [5] = 32, x * 2}
t32.z = 32 t32[3] = x n += #t32
local t33 = {x, nil, k = x + 33, [5] = 33, x * 2}
t33.z = 33 t33[3] = x n += #t33
local t34 = {x, nil, k = x + 34, [5] = 34, x * 2}
t34.z = 34 t34[3] = x n += #t34
local t35 = {x, nil, k = x + 35, [5] = 35, x * 2}
t35.z = 35 t35[3] = x n += #t35
local t36 = {x, nil, k = x + 36, [5] = 36, x * 2}
t36.z = 36 t36[3] = x n += #t36
local t37 = {x, nil, k = x + 37, [5] = 37, x * 2}
t37.z = 37 t37[3] = x n += #t37
local t38 = {x, nil, k = x + 38, [5] = 38, x * 2}
t38.z = 38 t38[3] = x n += #t38
local t39 = {x, nil, k = x + 39, [5] = 39, x * 2}
t39.z = 39 t39[3] = x n += #t39
local t40 = {x, nil, k = x + 40, [5] = 40, x * 2}
t40.z = 40 t40[3] = x n += #t40
local t41 = {x, nil, k = x + 41, [5] = 41, x * 2}
t41.z = 41 t41[3] = x n += #t41
local t42 = {x, nil, k = x + 42, [5] = 42, x * 2}
t42.z = 42 t42[3] = x n += #t42
local t43 = {x, nil, k = x + 43, [5] = 43, x * 2}
t43.z = 43 t43[3] = x n += #t43
local t44 = {x, nil, k = x + 44, [5] = 44, x * 2}
t44.z = 44 t44[3] = x n += #t44
local t45 = {x, nil, k = x + 45, [5] = 45, x * 2}
t45.z = 45 t45[3] = x n += #t45
local t46 = {x, nil, k = x + 46, [5] = 46, x * 2}
t46.z = 46 t46[3] = x n += #t46
local t47 = {x, nil, k = x + 47, [5] = 47, x * 2}
t47.z = 47 t47[3] = x n += #t47
local t48 = {x, nil, k = x + 48, [5] = 48, x * 2}
t48.z = 48 t48[3] = x n += #t48
local t49 = {x, nil, k = x + 49, [5] = 49, x * 2}
t49.z = 49 t49[3] = x n += #t49
local t50 = {x, nil, k = x + 50, [5] = 50, x * 2}
t50.z = 50 t50[3] = x n += #t50
local t51 = {x, nil, k = x + 51, [5] = 51, x * 2}
t51.z = 51 t51[3] = x n += #t51
local t52 = {x, nil, k = x + 52, [5] = 52, x * 2}
t52.z = 52 t52[3] = x n += #t52
local t53 = {x, nil, k = x + 53, [5] = 53, x * 2}
t53.z = 53 t53[3] = x n += #t53
local t54 = {x, nil, k = x + 54, [5] = 54, x * 2}
t54.z = 54 t54[3] = x n += #t54
local t55 = {x, nil, k = x + 55, [5] = 55, x * 2}
t55.z = 55 t55[3] = x n += #t55
local t56 = {x, nil, k = x + 56, [5] = 56, x * 2}
t56.z = 56 t56[3] = x n += #t56
local t57 = {x, nil, k = x + 57, [5] = 57, x * 2}
t57.z = 57 t57[3] = x n += #t57
local t58 = {x, nil, k = x + 58, [5] = 58, x * 2}
t58.z = 58 t58[3] = x n += #t58
local t59 = {x, nil, k = x + 59, [5] = 59, x * 2}
t59.z = 59 t59[3] = x n += #t59
local t60 = {x, nil, k = x + 60, [5] = 60, x * 2}
t60.z = 60 t60[3] = x n += #t60
local t61 = {x, nil, k = x + 61, [5] = 61, x * 2}
t61.z = 61 t61[3] = x n += #t61
local t62 = {x, nil, k = x + 62, [5] = 62, x * 2}
t62.z = 62 t62[3] = x n += #t62
local t63 = {x, nil, k = x + 63, [5] = 63, x * 2}
t63.z = 63 t63[3] = x n += #t63
local t64 = {x, nil, k = x + 64, [5] = 64, x * 2}
t64.z = 64 t64[3] = x n += #t64
local t65 = {x, nil, k = x + 65, [5] = 65, x * 2}
t65.z = 65 t65[3] = x n += #t65
local t66 = {x, nil, k = x + 66, [5] = 66, x * 2}
t66.z = 66 t66[3] = x n += #t66
local t67 = {x, nil, k = x + 67, [5] = 67, x * 2}
t67.z = 67 t67[3] = x n += #t67
local t68 = {x, nil, k = x + 68, [5] = 68, x * 2}
t68.z = 68 t68[3] = x n += #t68
local t69 = {x, nil, k = x + 69, [5] = 69, x * 2}
t69.z = 69 t69[3] = x n += #t69
local t70 = {x, nil, k = x + 70, [5] = 70, x * 2}
t70.z = 70 t70[3] = x n += #t70
local t71 = {x, nil, k = x + 71, [5] = 71, x * 2}
t71.z = 71 t71[3] = x n += #t71
local t72 = {x, nil, k = x + 72, [5] = 72, x * 2}
t72.z = 72 t72[3] = x n += #t72
local t73 = {x, nil, k = x + 73, [5] = 73, x * 2}
t73.z = 73 t73[3] = x n += #t73
local t74 = {x, nil, k = x + 74, [5] = 74, x * 2}
t74.z = 74 t74[3] = x n += #t74
local t75 = {x, nil, k = x + 75, [5] = 75, x * 2}
t75.z = 75 t75[3] = x n += #t75
local t76 = {x, nil, k = x + 76, [5] = 76, x * 2}
t76.z = 76 t76[3] = x n += #t76
local t77 = {x, nil, k = x + 77, [5] = 77, x * 2}
t77.z = 77 t77[3] = x n += #t77
local t78 = {x, nil, k = x + 78, [5] = 78, x * 2}
t78.z = 78 t78[3] = x n += #t78
local t79 = {x, nil, k = x + 79, [5] = 79, x * 2}
t79.z = 79 t79[3] = x n += #t79
local t80 = {x, nil, k = x + 80, [5] = 80, x * 2}
t80.z = 80 t80[3] = x n += #t80
local t81 = {x, nil, k = x + 81, [5] = 81, x * 2}
t81.z = 81 t81[3] = x n += #t81
local t82 = {x, nil, k = x + 82, [5] = 82, x * 2}
t82.z = 82 t82[3] = x n += #t82
local t83 = {x, nil, k = x + 83, [5] = 83, x * 2}
t83.z = 83 t83[3] = x n += #t83
local t84 = {x, nil, k = x + 84, [5] = 84, x * 2}
t84.z = 84 t84[3] = x n += #t84
local t85 = {x, nil, k = x + 85, [5] = 85, x * 2}
t85.z = 85 t85[3] = x n += #t85
local t86 = {x, nil, k = x + 86, [5] = 86, x * 2}
t86.z = 86 t86[3] = x n += #t86
local t87 = {x, nil, k = x + 87, [5] = 87, x * 2}
t87.z = 87 t87[3] = x n += #t87
local t88 = {x, nil, k = x + 88, [5] = 88, x * 2}
t88.z = 88 t88[3] = x n += #t88
local t89 = {x, nil, k = x + 89, [5] = 89, x * 2}
t89.z = 89 t89[3] = x n += #t89
local t90 = {x, nil, k = x + 90, [5] = 90, x * 2}
t90.z = 90 t90[3] = x n += #t90
local t91 = {x, nil, k = x + 91, [5] = 91, x * 2}
t91.z = 91 t91[3] = x n += #t91
local t92 = {x, nil, k = x + 92, [5] = 92, x * 2}
t92.z = 92 t92[3] = x n += #t92
local t93 = {x, nil, k = x + 93, [5] = 93, x * 2}
t93.z = 93 t93[3] = x n += #t93
local t94 = {x, nil, k = x + 94, [5] = 94, x * 2}
t94.z = 94 t94[3] = x n += #t94
local t95 = {x, nil, k = x + 95, [5] = 95, x * 2}
t95.z = 95 t95[3] = x n += #t95
local t96 = {x, nil, k = x + 96, [5] = 96, x * 2}
t96.z = 96 t96[3] = x n += #t96
local t97 = {x, nil, k = x + 97, [5] = 97, x * 2}
t97.z = 97 t97[3] = x n += #t97
local t98 = {x, nil, k = x + 98, [5] = 98, x * 2}
t98.z = 98 t98[3] = x n += #t98
local t99 = {x, nil, k = x + 99, [5] = 99, x * 2}
t99.z = 99 t99[3] = x n += #t99
local t100 = {x, nil, k = x + 100, [5] = 100, x * 2}
t100.z = 100 t100[3] = x n += #t100
local t101 = {x, nil, k = x + 101, [5] = 101, x * 2}
t101.z = 101 t101[3] = x n += #t101
local t102 = {x, nil, k = x + 102, [5] = 102, x * 2}
t102.z = 102 t102[3] = x n += #t102
local t103 = {x, nil, k = x + 103, [5] = 103, x * 2}
t103.z = 103 t103[3] = x n += #t103
local t104 = {x, nil, k = x + 104, [5] = 104, x * 2}
t104.z = 104 t104[3] = x n += #t104
local t105 = {x, nil, k = x + 105, [5] = 105, x * 2}
t105.z = 105 t105[3] = x n += #t105
local t106 = {x, nil, k = x + 106, [5] = 106, x * 2}
t106.z = 106 t106[3] = x n += #t106
local t107 = {x, nil, k = x + 107, [5] = 107, x * 2}
t107.z = 107 t107[3] = x n += #t107
local t108 = {x, nil, k = x + 108, [5] = 108, x * 2}
t108.z = 108 t108[3] = x n += #t108
local t109 = {x, nil, k = x + 109, [5] = 109, x * 2}
t109.z = 109 t109[3] = x n += #t109
local t110 = {x, nil, k = x + 110, [5] = 110, x * 2}
t110.z = 110 t110[3] = x n += #t110
local t111 = {x, nil, k = x + 111, [5] = 111, x * 2}
t111.z = 111 t111[3] = x n += #t111
local t112 = {x, nil, k = x + 112, [5] = 112, x * 2}
t112.z = 112 t112[3] = x n += #t112
local t113 = {x, nil, k = x + 113, [5] = 113, x * 2}
t113.z = 113 t113[3] = x n += #t113
local t114 = {x, nil, k = x + 114, [5] = 114, x * 2}
t114.z = 114 t114[3] = x n += #t114
local t115 = {x, nil, k = x + 115, [5] = 115, x * 2}
t115.z = 115 t115[3] = x n += #t115
local t116 = {x, nil, k = x + 116, [5] = 116, x * 2}
t116.z = 116 t116[3] = x n += #t116
local t117 = {x, nil, k = x + 117, [5] = 117, x * 2}
t117.z = 117 t117[3] = x n += #t117
local t118 = {x, nil, k = x + 118, [5] = 118, x * 2}
t118.z = 118 t118[3] = x n += #t118
local t119 = {x, nil, k = x + 119, [5] = 119, x * 2}
t119.z = 119 t119[3] = x n += #t119
local t120 = {x, nil, k = x + 120, [5] = 120, x * 2}
t120.z = 120 t120[3] = x n += #t120
local t121 = {x, nil, k = x + 121, [5] = 121, x * 2}
t121.z = 121 t121[3] = x n += #t121
local t122 = {x, nil, k = x + 122, [5] = 122, x * 2}
t122.z = 122 t122[3] = x n += #t122
local t123 = {x, nil, k = x + 123, [5] = 123, x * 2}
t123.z = 123 t123[3] = x n += #t123
local t124 = {x, nil, k = x + 124, [5] = 124, x * 2}
t124.z = 124 t124[3] = x n += #t124
local t125 = {x, nil, k = x + 125, [5] = 125, x * 2}
t125.z = 125 t125[3] = x n += #t125
local t126 = {x, nil, k = x + 126, [5] = 126, x * 2}
t126.z = 126 t126[3] = x n += #t126
local t127 = {x, nil, k = x + 127, [5] = 127, x * 2}
t127.z = 127 t127[3] = x n += #t127
local t128 = {x, nil, k = x + 128, [5] = 128, x * 2}
t128.z = 128 t128[3] = x n += #t128
local t129 = {x, nil, k = x + 129, [5] = 129, x * 2}
t129.z = 129 t129[3] = x n += #t129
local t130 = {x, nil, k = x + 130, [5] = 130, x * 2}
t130.z = 130 t130[3] = x n += #t130
local t131 = {x, nil, k = x + 131, [5] = 131, x * 2}
t131.z = 131 t131[3] = x n += #t131
local t132 = {x, nil, k = x + 132, [5] = 132, x * 2}
t132.z = 132 t132[3] = x n += #t132
local t133 = {x, nil, k = x + 133, [5] = 133, x * 2}
t133.z = 133 t133[3] = x n += #t133
local t134 = {x, nil, k = x + 134, [5] = 134, x * 2}
t134.z = 134 t134[3] = x n += #t134
local t135 = {x, nil, k = x + 135, [5] = 135, x * 2}
t135.z = 135 t135[3] = x n += #t135
local t136 = {x, nil, k = x + 136, [5] = 136, x * 2}
t136.z = 136 t136[3] = x n += #t136
local t137 = {x, nil, k = x + 137, [5] = 137, x * 2}
t137.z = 137 t137[3] = x n += #t137
local t138 = {x, nil, k = x + 138, [5] = 138, x * 2}
t138.z = 138 t138[3] = x n += #t138
local t139 = {x, nil, k = x + 139, [5] = 139, x * 2}
t139.z = 139 t139[3] = x n += #t139
local t140 = {x, nil, k = x + 140, [5] = 140, x * 2}
t140.z = 140 t140[3] = x n += #t140
local t141 = {x, nil, k = x + 141, [5] = 141, x * 2}
t141.z = 141 t141[3] = x n += #t141
local t142 = {x, nil, k = x + 142, [5] = 142, x * 2}
t142.z = 142 t142[3] = x n += #t142
local t143 = {x, nil, k = x + 143, [5] = 143, x * 2}
t143.z = 143 t143[3] = x n += #t143
local t144 = {x, nil, k = x + 144, [5] = 144, x * 2}
t144.z = 144 t144[3] = x n += #t144
local t145 = {x, nil, k = x + 145, [5] = 145, x * 2}
t145.z = 145 t145[3] = x n += #t145
local t146 = {x, nil, k = x + 146, [5] = 146, x * 2}
t146.z = 146 t146[3] = x n += #t146
local t147 = {x, nil, k = x + 147, [5] = 147, x * 2}
t147.z = 147 t147[3] = x n += #t147
local t148 = {x, nil, k = x + 148, [5] = 148, x * 2}
t148.z = 148 t148[3] = x n += #t148
local t149 = {x, nil, k = x + 149, [5] = 149, x * 2}
t149.z = 149 t149[3] = x n += #t149
local t150 = {x, nil, k = x + 150, [5] = 150, x * 2}
t150.z = 150 t150[3] = x n += #t150
local t151 = {x, nil, k = x + 151, [5] = 151, x * 2}
t151.z = 151 t151[3] = x n += #t151
local t152 = {x, nil, k = x + 152, [5] = 152, x * 2}
t152.z = 152 t152[3] = x n += #t152
local t153 = {x, nil, k = x + 153, [5] = 153, x * 2}
t153.z = 153 t153[3] = x n += #t153
local t154 = {x, nil, k = x + 154, [5] = 154, x * 2}
t154.z = 154 t154[3] = x n += #t154
local t155 = {x, nil, k = x + 155, [5] = 155, x * 2}
t155.z = 155 t155[3] = x n += #t155
local t156 = {x, nil, k = x + 156, [5] = 156, x * 2}
t156.z = 156 t156[3] = x n += #t156
local t157 = {x, nil, k = x + 157, [5] = 157, x * 2}
t157.z = 157 t157[3] = x n += #t157
local t158 = {x, nil, k = x + 158, [5] = 158, x * 2}
t158.z = 158 t158[3] = x n += #t158
local t159 = {x, nil, k = x + 159, [5] = 159, x * 2}
t159.z = 159 t159[3] = x n += #t159
print(n)
--== R029_deep_call_accumulator
-- companion of R028 with function calls (speed_r1 'functions' k=160, O1g2)
local function f0(a, b) return a + b + 0 end
local function f1(a, b) return a + b + 1 end
local function f2(a, b) return a + b + 2 end
local function f3(a, b) return a + b + 0 end
local function f4(a, b) return a + b + 1 end
local function f5(a, b) return a + b + 2 end
local function f6(a, b) return a + b + 0 end
local function f7(a, b) return a + b + 1 end
local function f8(a, b) return a + b + 2 end
local function f9(a, b) return a + b + 0 end
local function f10(a, b) return a + b + 1 end
local function f11(a, b) return a + b + 2 end
local function f12(a, b) return a + b + 0 end
local function f13(a, b) return a + b + 1 end
local function f14(a, b) return a + b + 2 end
local function f15(a, b) return a + b + 0 end
local function f16(a, b) return a + b + 1 end
local function f17(a, b) return a + b + 2 end
local function f18(a, b) return a + b + 0 end
local function f19(a, b) return a + b + 1 end
local function f20(a, b) return a + b + 2 end
local function f21(a, b) return a + b + 0 end
local function f22(a, b) return a + b + 1 end
local function f23(a, b) return a + b + 2 end
local function f24(a, b) return a + b + 0 end
local function f25(a, b) return a + b + 1 end
local function f26(a, b) return a + b + 2 end
local function f27(a, b) return a + b + 0 end
local function f28(a, b) return a + b + 1 end
local function f29(a, b) return a + b + 2 end
local function f30(a, b) return a + b + 0 end
local function f31(a, b) return a + b + 1 end
local function f32(a, b) return a + b + 2 end
local function f33(a, b) return a + b + 0 end
local function f34(a, b) return a + b + 1 end
local function f35(a, b) return a + b + 2 end
local function f36(a, b) return a + b + 0 end
local function f37(a, b) return a + b + 1 end
local function f38(a, b) return a + b + 2 end
local function f39(a, b) return a + b + 0 end
local function f40(a, b) return a + b + 1 end
local function f41(a, b) return a + b + 2 end
local function f42(a, b) return a + b + 0 end
local function f43(a, b) return a + b + 1 end
local function f44(a, b) return a + b + 2 end
local function f45(a, b) return a + b + 0 end
local function f46(a, b) return a + b + 1 end
local function f47(a, b) return a + b + 2 end
local function f48(a, b) return a + b + 0 end
local function f49(a, b) return a + b + 1 end
local function f50(a, b) return a + b + 2 end
local function f51(a, b) return a + b + 0 end
local function f52(a, b) return a + b + 1 end
local function f53(a, b) return a + b + 2 end
local function f54(a, b) return a + b + 0 end
local function f55(a, b) return a + b + 1 end
local function f56(a, b) return a + b + 2 end
local function f57(a, b) return a + b + 0 end
local function f58(a, b) return a + b + 1 end
local function f59(a, b) return a + b + 2 end
local function f60(a, b) return a + b + 0 end
local function f61(a, b) return a + b + 1 end
local function f62(a, b) return a + b + 2 end
local function f63(a, b) return a + b + 0 end
local function f64(a, b) return a + b + 1 end
local function f65(a, b) return a + b + 2 end
local function f66(a, b) return a + b + 0 end
local function f67(a, b) return a + b + 1 end
local function f68(a, b) return a + b + 2 end
local function f69(a, b) return a + b + 0 end
local function f70(a, b) return a + b + 1 end
local function f71(a, b) return a + b + 2 end
local function f72(a, b) return a + b + 0 end
local function f73(a, b) return a + b + 1 end
local function f74(a, b) return a + b + 2 end
local function f75(a, b) return a + b + 0 end
local function f76(a, b) return a + b + 1 end
local function f77(a, b) return a + b + 2 end
local function f78(a, b) return a + b + 0 end
local function f79(a, b) return a + b + 1 end
local function f80(a, b) return a + b + 2 end
local function f81(a, b) return a + b + 0 end
local function f82(a, b) return a + b + 1 end
local function f83(a, b) return a + b + 2 end
local function f84(a, b) return a + b + 0 end
local function f85(a, b) return a + b + 1 end
local function f86(a, b) return a + b + 2 end
local function f87(a, b) return a + b + 0 end
local function f88(a, b) return a + b + 1 end
local function f89(a, b) return a + b + 2 end
local function f90(a, b) return a + b + 0 end
local function f91(a, b) return a + b + 1 end
local function f92(a, b) return a + b + 2 end
local function f93(a, b) return a + b + 0 end
local function f94(a, b) return a + b + 1 end
local function f95(a, b) return a + b + 2 end
local function f96(a, b) return a + b + 0 end
local function f97(a, b) return a + b + 1 end
local function f98(a, b) return a + b + 2 end
local function f99(a, b) return a + b + 0 end
local function f100(a, b) return a + b + 1 end
local function f101(a, b) return a + b + 2 end
local function f102(a, b) return a + b + 0 end
local function f103(a, b) return a + b + 1 end
local function f104(a, b) return a + b + 2 end
local function f105(a, b) return a + b + 0 end
local function f106(a, b) return a + b + 1 end
local function f107(a, b) return a + b + 2 end
local function f108(a, b) return a + b + 0 end
local function f109(a, b) return a + b + 1 end
local function f110(a, b) return a + b + 2 end
local function f111(a, b) return a + b + 0 end
local function f112(a, b) return a + b + 1 end
local function f113(a, b) return a + b + 2 end
local function f114(a, b) return a + b + 0 end
local function f115(a, b) return a + b + 1 end
local function f116(a, b) return a + b + 2 end
local function f117(a, b) return a + b + 0 end
local function f118(a, b) return a + b + 1 end
local function f119(a, b) return a + b + 2 end
local function f120(a, b) return a + b + 0 end
local function f121(a, b) return a + b + 1 end
local function f122(a, b) return a + b + 2 end
local function f123(a, b) return a + b + 0 end
local function f124(a, b) return a + b + 1 end
local function f125(a, b) return a + b + 2 end
local function f126(a, b) return a + b + 0 end
local function f127(a, b) return a + b + 1 end
local function f128(a, b) return a + b + 2 end
local function f129(a, b) return a + b + 0 end
local function f130(a, b) return a + b + 1 end
local function f131(a, b) return a + b + 2 end
local function f132(a, b) return a + b + 0 end
local function f133(a, b) return a + b + 1 end
local function f134(a, b) return a + b + 2 end
local function f135(a, b) return a + b + 0 end
local function f136(a, b) return a + b + 1 end
local function f137(a, b) return a + b + 2 end
local function f138(a, b) return a + b + 0 end
local function f139(a, b) return a + b + 1 end
local function f140(a, b) return a + b + 2 end
local function f141(a, b) return a + b + 0 end
local function f142(a, b) return a + b + 1 end
local function f143(a, b) return a + b + 2 end
local function f144(a, b) return a + b + 0 end
local function f145(a, b) return a + b + 1 end
local function f146(a, b) return a + b + 2 end
local function f147(a, b) return a + b + 0 end
local function f148(a, b) return a + b + 1 end
local function f149(a, b) return a + b + 2 end
local function f150(a, b) return a + b + 0 end
local function f151(a, b) return a + b + 1 end
local function f152(a, b) return a + b + 2 end
local function f153(a, b) return a + b + 0 end
local function f154(a, b) return a + b + 1 end
local function f155(a, b) return a + b + 2 end
local function f156(a, b) return a + b + 0 end
local function f157(a, b) return a + b + 1 end
local function f158(a, b) return a + b + 2 end
local function f159(a, b) return a + b + 0 end
local total = 0
total += f0(0, 2)
total += f1(1, 2)
total += f2(2, 2)
total += f3(3, 2)
total += f4(4, 2)
total += f5(0, 2)
total += f6(1, 2)
total += f7(2, 2)
total += f8(3, 2)
total += f9(4, 2)
total += f10(0, 2)
total += f11(1, 2)
total += f12(2, 2)
total += f13(3, 2)
total += f14(4, 2)
total += f15(0, 2)
total += f16(1, 2)
total += f17(2, 2)
total += f18(3, 2)
total += f19(4, 2)
total += f20(0, 2)
total += f21(1, 2)
total += f22(2, 2)
total += f23(3, 2)
total += f24(4, 2)
total += f25(0, 2)
total += f26(1, 2)
total += f27(2, 2)
total += f28(3, 2)
total += f29(4, 2)
total += f30(0, 2)
total += f31(1, 2)
total += f32(2, 2)
total += f33(3, 2)
total += f34(4, 2)
total += f35(0, 2)
total += f36(1, 2)
total += f37(2, 2)
total += f38(3, 2)
total += f39(4, 2)
total += f40(0, 2)
total += f41(1, 2)
total += f42(2, 2)
total += f43(3, 2)
total += f44(4, 2)
total += f45(0, 2)
total += f46(1, 2)
total += f47(2, 2)
total += f48(3, 2)
total += f49(4, 2)
total += f50(0, 2)
total += f51(1, 2)
total += f52(2, 2)
total += f53(3, 2)
total += f54(4, 2)
total += f55(0, 2)
total += f56(1, 2)
total += f57(2, 2)
total += f58(3, 2)
total += f59(4, 2)
total += f60(0, 2)
total += f61(1, 2)
total += f62(2, 2)
total += f63(3, 2)
total += f64(4, 2)
total += f65(0, 2)
total += f66(1, 2)
total += f67(2, 2)
total += f68(3, 2)
total += f69(4, 2)
total += f70(0, 2)
total += f71(1, 2)
total += f72(2, 2)
total += f73(3, 2)
total += f74(4, 2)
total += f75(0, 2)
total += f76(1, 2)
total += f77(2, 2)
total += f78(3, 2)
total += f79(4, 2)
total += f80(0, 2)
total += f81(1, 2)
total += f82(2, 2)
total += f83(3, 2)
total += f84(4, 2)
total += f85(0, 2)
total += f86(1, 2)
total += f87(2, 2)
total += f88(3, 2)
total += f89(4, 2)
total += f90(0, 2)
total += f91(1, 2)
total += f92(2, 2)
total += f93(3, 2)
total += f94(4, 2)
total += f95(0, 2)
total += f96(1, 2)
total += f97(2, 2)
total += f98(3, 2)
total += f99(4, 2)
total += f100(0, 2)
total += f101(1, 2)
total += f102(2, 2)
total += f103(3, 2)
total += f104(4, 2)
total += f105(0, 2)
total += f106(1, 2)
total += f107(2, 2)
total += f108(3, 2)
total += f109(4, 2)
total += f110(0, 2)
total += f111(1, 2)
total += f112(2, 2)
total += f113(3, 2)
total += f114(4, 2)
total += f115(0, 2)
total += f116(1, 2)
total += f117(2, 2)
total += f118(3, 2)
total += f119(4, 2)
total += f120(0, 2)
total += f121(1, 2)
total += f122(2, 2)
total += f123(3, 2)
total += f124(4, 2)
total += f125(0, 2)
total += f126(1, 2)
total += f127(2, 2)
total += f128(3, 2)
total += f129(4, 2)
total += f130(0, 2)
total += f131(1, 2)
total += f132(2, 2)
total += f133(3, 2)
total += f134(4, 2)
total += f135(0, 2)
total += f136(1, 2)
total += f137(2, 2)
total += f138(3, 2)
total += f139(4, 2)
total += f140(0, 2)
total += f141(1, 2)
total += f142(2, 2)
total += f143(3, 2)
total += f144(4, 2)
total += f145(0, 2)
total += f146(1, 2)
total += f147(2, 2)
total += f148(3, 2)
total += f149(4, 2)
total += f150(0, 2)
total += f151(1, 2)
total += f152(2, 2)
total += f153(3, 2)
total += f154(4, 2)
total += f155(0, 2)
total += f156(1, 2)
total += f157(2, 2)
total += f158(3, 2)
total += f159(4, 2)
print(total)
--== R030_inlined_function_with_loop_returns_break_tails
-- v13d readability bug (Roblox result.txt, 94% of the file became a state machine): an inlined local function
-- containing a loop with several returns. The loop exits jump PAST the loop's natural exit (dead code or a
-- straight-line 'tail' block reached only from inside the loop) -> 'unexpected jump' -> dispatch fallback.
-- Behaviour was always correct; this test also checks the output is structured (see artifacts_r1.py).
local function find(x, stop)
	while true do
		if x.box then return x end
		if x == stop then return nil end
		x = x.parent
	end
end
local root = {}
local a = {parent = root, box = 1}
local b = {parent = a}
local c = {parent = root}
for _, n in {b, c, a} do
	local r = find(n, root)
	print(r and r.box, r == a)
end
--== R031_break_through_bare_jump_after_loop
-- v13e state-machine fallback (fuzz seed 10, O0): a break inside a for-loop in an if-branch lands on the bare
-- jump that skips the empty else; the condition chain followed that jump -> 'conditional jump'.
local g = 0
repeat
	g += 1
	local u = g * 3
	if g == 2 then
		for i = 2, 4, 2 do
			if u % 2 == 0 then
				break
			end
		end
	else
	end
until g >= 4 or u > 12
print(g)
--== R032_nested_if_with_empty_inner_then
-- v13e state-machine fallback (fuzz seed 22, O1): if A then if B then if C then end else X end end -- the
-- chain merged A,B,C; the else-code lies before the fall-through's jump target. Side effects logged.
local log = {}
local function h(x) log[#log + 1] = "h" .. x return x end
local function run(v)
	if v < 5 then
		if (v <= h(v)) == (v % 2 == 0) then
			if not ((v * 1) < h(v + 1)) or 2 == 1 then
			end
		else
			log[#log + 1] = "else" .. v
		end
	end
	log[#log + 1] = "|"
end
for v = 0, 6 do run(v) end
print(table.concat(log, " "))
--== R033_repeat_body_jumps_into_until_condition
-- v13e state-machine fallback (fuzz seed 54): the then-part of the body's last if was taken as the start of
-- the until-condition although the other branch jumps past it into the condition.
local log = {}
local function t(n, v) log[#log + 1] = n return v end
local function run(lim, w)
	local g = 0
	repeat
		g += 1
		local u = g * 3
		if not (lim >= u) or t("w", w) == 3 then
			local x = if t("x", w) < u then lim else -1
			log[#log + 1] = x
			if lim ~= w then
				t("y", 0)
			end
		end
	until g >= 3 or u > 8
	return g
end
print(run(4, 3), run(10, 1), run(2, 3), table.concat(log, " "))
--== R034_repeat_continue_captured_until_var_declared_first
-- v14d state-machine fallback (fuzz seed 144): repeat body with continue, the until-variable is captured by a
-- closure but declared BEFORE the continue -- legal Luau; the guard was too strict.
local F = {}
local function h1(a)
end
local function m3(a, ...)
end
local v4 = if not (4 ~= (select('#', m3(3)))) or 1 == 3 then 4 else 0
local g65 = 0
repeat
	g65 += 1
	local u66 = g65 * 3
	F[#F + 1] = function() return u66 end
	if h1(u66) == v4 then
		v4 = if (1 ~= u66) and (v4 > 2) then (v4 % 3) else -3
	end
until g65 >= 1 or u66 > 10
local r = {} for i = 1, #F do r[i] = F[i]() end print(table.concat(r, ","), v4)
--== R035_loop_variable_names_like_source
-- v14e readability: for _, v in ipairs(t) came out as `for v, v2`, a key-only pairs loop named its key `v`,
-- and an unused value became `v2`. v15: `_` for unused, k/i for keys, trailing unused variables dropped.
local t = {10, 20, x = 1}
local r = {}
for k, v in pairs(t) do r[#r + 1] = tostring(k) end
for i, v in ipairs(t) do r[#r + 1] = i .. "=" .. v end
for k, v in next, t do r[#r + 1] = "n" .. tostring(k) end
for k, v in t do r[#r + 1] = "g" .. tostring(k) end
for k in pairs(t) do r[#r + 1] = "k" .. tostring(k) end
for _, v in ipairs({5, 6}) do r[#r + 1] = v end
local f, s, c = pairs(t)
for k, v in f, s, c do r[#r + 1] = "fsc" end
table.sort(r)
print(table.concat(r, " "))
--== R036_nested_if_last_in_branch_skip_jumps_past_region
-- v15a state-machine fallback (fuzz seed 22, O1/O2): innermost if of a branch; its skip-exit jumps to where the
-- enclosing branch's end leads, i.e. past the region -> 'conditional jump'. Side effects logged.
local log = {}
local function h(x) log[#log + 1] = "h" .. x return x end
local function run(v)
	local w = nil
	if v < 5 then
		if (v <= h(v)) == (v % 2 == 0) then
			if not ((v * 1) < h(v + 1)) or 2 == 1 then
				w = v
			end
		else
			log[#log + 1] = "else" .. v
		end
	end
	log[#log + 1] = tostring(w) .. "|"
	return (h(2) >= v and (0 > 0)) and h(3) or (v - 2)
end
local r = {}
for v = 0, 6 do r[#r + 1] = run(v) end
print(table.concat(log, " "), table.concat(r, ","))
--== R037_inlined_function_dead_return_path_in_then_branch
-- v15a state-machine fallback (fuzz seed 71, O2): the then-branch ends in an inlined function whose implicit
-- 'return nil' path is dead code ending in the if/else boundary jump; the early-return jump crossed that dead code.
local F = {}
local function h2(a)
	if a > 2 then return a - 1 end
end
v19 = v19 or 0
v176, v29, v192, v193 = ...
v176 = v176 or 10 v29 = v29 or 1 v192 = v192 or 2
if (v19 < 9) == (1 % 2 == 0) then
	if v176 > 9 then
		if v29 < v192 then
			local v203 = h2(5)
		else
			v4 = #{k1 = 9, nil, v193}
		end
	end
end
for i = 1, #F do
end
print(v19, v4, #F)
--== R038_close_after_closure_creation_keeps_order_in_dispatch
-- v15a CORRECTNESS bug in the state-machine fallback (fuzz_r2 seed 19, O2): a closure created before a
-- CLOSEUPVALS was still pending when the close was emitted; the dispatch rebox ran first, so the iterator
-- shared its counter with the for-loop variable. Fixed: the close counts as a write of by-ref captured regs.
local function RANGE(n) local i = 0 return function() i += 1 if i <= n then return i, i * i end end end
local function main(a0)
	local out = {}
	for x = 0, 1, 0.5 do
		for ia, ib in RANGE(3) do
			a0, ia = ia, a0 + 1
			out[#out + 1] = a0 .. ":" .. ia
		end
	end
	return a0, table.concat(out, " ")
end
print(main(3))
--== R039_loop_var_only_written_keeps_its_name
-- v15a-c readability regression (Roblox result.txt): a value variable the body only assigns to was treated as
-- unused -> 'for _ in pairs(t) do _ = nil end'. Source: 'for _, v in pairs(t) do v = nil end'.
local t = {1, 2, 3}
local n = 0
for _, v in pairs(t) do
	v = nil
	n += 1
end
for k, v in ipairs(t) do
	k = k * 2
	n += 1
end
print(n, #t)
--== R040_loop_counter_web_split_must_not_break_loop
-- v16 (unreleased) bug found by fuzz_r2 seeds 4/24: splitting a register into separate locals per 'web' broke a
-- repeat loop whose counter is rewritten by a swap (webs interleave around the loop) -> infinite loop.
local function main(a0)
	local w = 0
	local log = {}
	repeat
		w += 1
		local u = w * 2
		a0, w = w, a0 + 1
		log[#log + 1] = a0 .. ":" .. w
	until u >= 4 or #log > 5
	return table.concat(log, " ")
end
print(main(3), main(-2))
--== R041_deinline_local_helpers
-- v16 de-inlining: O2-inlined calls to local functions come back as calls (value, statement, or-chain, loop
-- helper with several returns); a statement call followed by an argument copy must not swallow the copy.
local LOG = {}
local function T(x) LOG[#LOG + 1] = tostring(x) return x end
local function h(a) if a > 1 then return a - 1 end return a * 2 + 3 end
local function find(x, stop)
	while true do
		if x.box then return x end
		if x == stop then return nil end
		x = x.parent
	end
end
local v, w = ...
local r1 = h(v)
local r2 = T(w) or h(v + 1)
T(v)
local r3 = find(v, w)
print(r1, r2, r3)
--== R042_global_and_field_function_definitions
-- v16: 'function G()' / 'function M.f()' / 'function M:m()' instead of a local + assignment or constructor field
local M = {}
local helper = 5
function GlobalF(a) return a + helper end
function M.field(a) return a * 2 end
function M:method(a) return a - 1 end
local function localF(a) return GlobalF(a) end
print(GlobalF(1), M.field(2), M:method(3), localF(4))
--== R043_multiple_assignment_rebuilt
-- v16: 'a, b = b, a + 1' / rotations compile to temporaries; rebuilt as one multiple assignment. Also guards the
-- v16 web-splitting bug (stale web after 'a = a or 1' split loop-carried variables).
local a, b, c = ...
a = a or 1
b = b or 2
c = c or 3
local log = {}
for i = 1, 3 do
	a, b = b, a + 1
	a, b, c = c, a, b
	log[#log + 1] = a .. "," .. b .. "," .. c
end
local t = {1, 2}
t[1], t[2] = t[2], t[1]
print(table.concat(log, " "), t[1], t[2])
--== R044_empty_if_keeps_plain_condition
-- v16: 'if v then end' printed as 'if not v or true then end'; empty if bodies only need the condition's effects.
local t = ...
local n = 0
for _, v in pairs(t or {}) do
	if v then
	end
	n += 1
end
local a = ...
if a then end
print(n)

local log = {}
local mt = setmetatable({}, {__eq = function() log[#log+1]='eq' return true end})
if mt == setmetatable({}, getmetatable(mt)) then end
if not (mt ~= mt) then end
print(table.concat(log, ','))
--== R045_web_split_local_must_enclose_later_reads
-- v16 bug (fuzz_r1 seeds 5102/5233): a register whose earlier value is dead (separate 'web') was given a new local
-- at its next write even when that write sits in a nested block (repeat body, if branch) and the value is read
-- after the block: 'repeat local v6 = v3 until ...' then 'add(v2)' read the stale outer variable. A new local may
-- only start in the scope that declared the old variable.
local log = {}
local function T(x) log[#log + 1] = tostring(x) return x end
local function m(a, ...) return T(a) end
local c, d = ...
local x, y = m(1)
y = y or 0
local n = 0
repeat
	n += 1
	local u = n * 3
	x = y + u
until n >= 2 or u > 9
local z = m(2)
if T(c) then
	z = T("a")
else
	z = T("b")
end
local k = 0
local w = m(3)
while true do
	k += 1
	w = k >= 2 and T(k) or nil
	if w then
		break
	end
end
local q = m(4)
repeat
	if d then
		q = T(n)
	else
		q = T(-n)
	end
until true
local p = m(5)
do
	local t = T(6)
	p = t * 2
end
print(x, z, w, q, p, table.concat(log, ","))
--== R046_multiple_assignment_not_joined_across_observing_calls
-- v16 bug (fuzz_r3a seed 3, also seen by fuzz_r3b): `local old = b; b = f(); a = old` was rebuilt as
-- `a, b = b, f()`. Luau compiles a multiple assignment by storing each local target as soon as its value is
-- computed (only syntactic reads of a target force a temporary), so f() ran after `a` was stored: a closure that
-- reads or writes the captured `a` saw/overwrote the wrong value. Statements whose values can run code must not be
-- joined when a target is captured by reference.
local log = {}
local a, b, c = 1, 2, 3
local function observe()
	log[#log + 1] = a .. "," .. b .. "," .. c
	return 9
end
local function write()
	a += 10
	return 7
end
local old = b
b = 7
c = observe()
a = old
log[#log + 1] = a .. "," .. b .. "," .. c
local old2 = b
b = write()
a = old2
log[#log + 1] = a .. "," .. b
-- metamethods run code too
local mt = setmetatable({}, {__add = function(x, y) log[#log + 1] = "add:" .. a return 5 end})
local old3 = b
b = mt + 1
a = old3
log[#log + 1] = a .. "," .. b
-- inert values may still be joined (no code runs between the stores)
local x, y = ...
x = x or 1
y = y or 2
local tmp = y
y = x
x = tmp
print(table.concat(log, " "), x, y, (function() return a end)())
--== R047_FB001_effectful_or_large_then_f2seed123
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- v16g fallback reduced from fuzz_r2 seed 123: an O2-inlined T(false) cannot join the condition-only chain.
-- The shared then-body exceeds the 24-instruction duplication limit. Exercise both exits and side-effect order.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a0)
	if not (a0 <= 1) or T(false) then
		local s = string.format("%d-%s", math.floor(a0), tostring(a0 > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif a0 == 0 then
		log("zero")
	else
		log("other")
	end
	log("after", a0)
end
main(3) main(-2) main(0) main(1)
print(table.concat(LOG, "\n"))
--== R048_FB002_effectful_elseif_chain_f2seed5
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- v16g fallback reduced from fuzz_r2 seed 5: side effects in two elseif conditions, with a large shared body.
-- The false path must reach the next elseif, while the taken path must skip it.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a0)
	if (a0 >= a0) == (a0 % 2 == 0) then
		log("even")
	elseif not (a0 <= 0) or T(false) then
		local s = string.format("%d-%s", math.floor(a0), tostring(a0 > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif not (a0 == a0) or T(false) then
		log("last")
	else
		log("else")
	end
	log("after", a0)
end
main(2) main(3) main(-1) main(-2)
print(table.concat(LOG, "\n"))
--== R049_FB003_effectful_condition_in_for_f2seed19
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- v16g fallback reduced from fuzz_r2 seed 19: the same short-circuit prelude in a numeric for-loop.
-- Each iteration must reset its condition; closures in the shared body retain fresh body and loop locals.
local LOG, saved = {}, {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main()
	for i = 0, 1, 0.5 do
		if (1 < -1) and T(i) ~= nil then
			log("first")
		elseif not (0.5 > i) or T(false) then
			local w = i + 1
			local s = string.format("%g-%s", w, tostring(i > 0))
			log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
			saved[#saved + 1] = function(d) w += d return w, i end
		else
			local a = {1, 2, nil, 4}
			log("else", #a, a[4])
		end
	end
end
main() main()
for _, f in saved do log(f(2)) log(f(-1)) end
print(table.concat(LOG, "\n"))
--== R050_FB004_dynamic_truthiness_and_lazy_helper
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- Companion to FB001: the effectful helper returns true, false, nil, a number or a string.
-- Store only the truth value; do not evaluate the helper on the first operand's short-circuit path.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a, b)
	if a or T(b) then
		local s = string.format("%d-%s", 7, tostring(b ~= nil))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif T(nil) then
		log("unreachable")
	else
		log("else")
	end
	log("after")
end
main(false, false) main(false, true) main(true, false)
main(nil, 0) main(nil, nil) main(false, "yes")
print(table.concat(LOG, "\n"))
--== R051_FB005_effectful_and_large_else_metamethod_order
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- The dual of FB001: an and-tail used to duplicate the enclosing else-body (40-instruction limit).
-- Comparisons, tostring and addition have observable metamethods, on both taken and skipped paths.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local MT = {
	__le = function(a, b) log("le", a.n, b.n) return a.n <= b.n end,
	__add = function(a, b) log("add", a.n, b.n) return a.n + b.n end,
	__tostring = function(a) log("tostring", a.n) return "obj:" .. a.n end,
}
local function V(n) return setmetatable({n = n}, MT) end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a, b, value)
	if a <= b and T(value) then
		log("then", a + b)
	else
		local s = string.format("%d-%s", a.n, tostring(b.n > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
		local t = string.format("%d:%g", b.n, a.n / 2)
		log(t:lower(), t:sub(1, 1), t:rep(2, ":"), a + b)
	end
	log("after", a.n, b.n)
end
main(V(1), V(2), false) main(V(3), V(2), true)
main(V(1), V(2), V(7)) main(V(1), V(2), nil)
print(table.concat(LOG, "\n"))
--== R052_FB006_shared_body_multret_holes_and_captures
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- The large body contains a multret constructor, sparse-table updates and closures closed at branch exit.
-- Staging the predicate must not change constructor allocation, return arity or the lifetime of captured locals.
local LOG, saved = {}, {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function multi(x) log("multi", x) return x, nil, x + 1 end
local function main(x)
	if x >= 1 or T(false) then
		local t = {nil, [5] = x, k = x, multi(x)}
		t[7] = x + 2
		log(#t, t[2], t[4], t[5], t[7])
		local value = x * 3
		saved[#saved + 1] = function(d) value += d return value, #t, t[4] end
		local s = string.format("%d-%s", x, tostring(x > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
		log(select("#", multi(x)), multi(x))
	elseif x == 0 then
		log("zero")
	else
		log("negative")
	end
	log("after", x)
end
main(0) main(1) main(2) main(-1)
for _, f in saved do log(f(1)) log(f(2)) end
print(table.concat(LOG, "\n"))
--== R053_FB007_effectful_or_skips_enclosing_else
-- v16i fallback regression (state machine must not be used in normal mode; fixed by condition temporaries)

-- The remaining fuzz_r2 222/226 shape: the short-circuit tail jumps past the current then-region to its
-- known continuation. The region's follows context must survive staging; the sibling else must not run.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a, b)
	if a == 1 then
		if b > 0 or T(false) then
			log("inner", a, b)
		end
	else
		local s = string.format("%d-%s", a, tostring(b > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
		local t = string.format("%d:%g", b, a / 2)
		log(t:lower(), t:sub(1, 1), t:rep(2, ":"))
	end
	for i = 1, math.abs(b) + 1 do log("after", a, b, i) end
end
main(1, 2) main(1, -2) main(0, 2) main(1, 0) main(2, -1)
print(table.concat(LOG, "\n"))
--== R054a_tail_guard_runs_for_stay_compilable
-- v16h bug (found by review): tail guards `if i == 2 then continue end` nested every remaining statement, 200
-- levels deep with one captured local each -> output exceeded Luau's 200-local limit (v16g printed continue).
-- v16i: nesting capped (MAX_TAIL_GUARDS) and runs of guards in for/while bodies flattened to guard clauses.
local F = {}
for i = 1, 2 do
do local x = i + 0; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 1; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 2; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 3; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 4; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 5; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 6; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 7; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 8; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 9; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 10; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 11; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 12; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 13; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 14; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 15; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 16; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 17; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 18; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 19; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 20; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 21; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 22; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 23; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 24; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 25; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 26; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 27; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 28; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 29; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 30; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 31; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 32; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 33; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 34; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 35; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 36; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 37; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 38; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 39; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 40; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 41; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 42; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 43; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 44; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 45; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 46; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 47; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 48; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 49; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 50; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 51; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 52; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 53; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 54; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 55; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 56; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 57; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 58; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 59; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 60; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 61; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 62; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 63; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 64; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 65; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 66; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 67; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 68; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 69; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 70; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 71; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 72; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 73; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 74; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 75; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 76; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 77; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 78; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 79; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 80; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 81; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 82; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 83; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 84; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 85; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 86; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 87; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 88; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 89; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 90; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 91; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 92; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 93; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 94; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 95; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 96; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 97; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 98; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 99; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 100; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 101; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 102; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 103; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 104; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 105; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 106; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 107; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 108; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 109; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 110; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 111; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 112; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 113; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 114; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 115; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 116; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 117; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 118; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 119; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 120; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 121; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 122; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 123; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 124; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 125; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 126; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 127; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 128; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 129; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 130; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 131; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 132; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 133; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 134; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 135; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 136; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 137; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 138; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 139; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 140; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 141; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 142; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 143; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 144; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 145; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 146; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 147; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 148; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 149; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 150; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 151; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 152; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 153; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 154; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 155; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 156; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 157; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 158; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 159; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 160; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 161; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 162; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 163; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 164; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 165; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 166; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 167; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 168; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 169; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 170; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 171; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 172; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 173; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 174; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 175; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 176; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 177; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 178; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 179; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 180; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 181; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 182; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 183; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 184; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 185; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 186; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 187; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 188; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 189; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 190; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 191; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 192; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 193; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 194; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 195; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 196; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 197; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 198; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 199; F[#F+1] = function() return x end; if i == 2 then continue end end
end
print(#F, F[1](), F[#F]())
--== R054b_tail_guard_runs_while_stay_compilable
-- pre-existing (v16g and earlier): a while body's jumps to its latch were printed as nested ifs without limit;
-- 200 levels with captured locals exceeded the 200-local limit (1000 levels exceed Luau's nesting limit, see
-- stress_r1.py guards_plain_*). v16i: same cap / flattening as for loops.
local F = {}
local i = 0
while i < 2 do
i += 1
do local x = i + 0; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 1; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 2; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 3; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 4; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 5; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 6; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 7; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 8; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 9; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 10; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 11; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 12; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 13; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 14; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 15; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 16; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 17; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 18; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 19; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 20; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 21; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 22; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 23; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 24; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 25; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 26; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 27; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 28; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 29; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 30; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 31; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 32; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 33; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 34; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 35; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 36; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 37; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 38; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 39; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 40; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 41; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 42; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 43; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 44; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 45; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 46; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 47; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 48; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 49; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 50; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 51; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 52; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 53; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 54; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 55; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 56; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 57; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 58; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 59; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 60; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 61; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 62; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 63; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 64; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 65; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 66; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 67; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 68; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 69; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 70; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 71; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 72; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 73; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 74; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 75; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 76; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 77; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 78; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 79; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 80; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 81; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 82; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 83; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 84; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 85; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 86; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 87; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 88; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 89; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 90; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 91; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 92; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 93; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 94; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 95; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 96; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 97; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 98; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 99; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 100; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 101; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 102; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 103; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 104; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 105; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 106; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 107; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 108; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 109; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 110; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 111; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 112; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 113; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 114; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 115; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 116; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 117; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 118; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 119; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 120; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 121; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 122; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 123; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 124; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 125; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 126; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 127; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 128; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 129; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 130; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 131; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 132; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 133; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 134; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 135; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 136; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 137; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 138; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 139; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 140; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 141; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 142; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 143; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 144; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 145; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 146; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 147; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 148; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 149; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 150; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 151; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 152; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 153; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 154; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 155; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 156; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 157; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 158; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 159; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 160; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 161; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 162; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 163; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 164; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 165; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 166; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 167; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 168; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 169; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 170; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 171; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 172; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 173; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 174; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 175; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 176; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 177; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 178; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 179; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 180; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 181; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 182; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 183; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 184; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 185; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 186; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 187; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 188; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 189; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 190; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 191; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 192; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 193; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 194; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 195; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 196; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 197; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 198; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 199; F[#F+1] = function() return x end; if i == 2 then continue end end
end
print(#F, F[1](), F[#F]())
--== R054c_tail_guard_runs_repeat_stay_compilable
-- v16h bug: same as R054a in a repeat body (repeat bodies are not flattened; the nesting cap keeps it valid).
local F = {}
local i = 0
repeat
i += 1
do local x = i + 0; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 1; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 2; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 3; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 4; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 5; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 6; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 7; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 8; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 9; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 10; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 11; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 12; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 13; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 14; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 15; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 16; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 17; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 18; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 19; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 20; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 21; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 22; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 23; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 24; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 25; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 26; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 27; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 28; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 29; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 30; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 31; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 32; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 33; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 34; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 35; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 36; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 37; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 38; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 39; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 40; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 41; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 42; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 43; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 44; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 45; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 46; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 47; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 48; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 49; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 50; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 51; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 52; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 53; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 54; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 55; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 56; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 57; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 58; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 59; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 60; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 61; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 62; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 63; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 64; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 65; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 66; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 67; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 68; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 69; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 70; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 71; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 72; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 73; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 74; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 75; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 76; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 77; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 78; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 79; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 80; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 81; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 82; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 83; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 84; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 85; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 86; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 87; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 88; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 89; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 90; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 91; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 92; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 93; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 94; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 95; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 96; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 97; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 98; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 99; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 100; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 101; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 102; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 103; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 104; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 105; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 106; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 107; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 108; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 109; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 110; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 111; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 112; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 113; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 114; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 115; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 116; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 117; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 118; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 119; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 120; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 121; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 122; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 123; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 124; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 125; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 126; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 127; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 128; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 129; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 130; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 131; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 132; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 133; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 134; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 135; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 136; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 137; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 138; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 139; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 140; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 141; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 142; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 143; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 144; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 145; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 146; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 147; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 148; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 149; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 150; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 151; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 152; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 153; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 154; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 155; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 156; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 157; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 158; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 159; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 160; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 161; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 162; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 163; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 164; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 165; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 166; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 167; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 168; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 169; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 170; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 171; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 172; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 173; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 174; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 175; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 176; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 177; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 178; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 179; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 180; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 181; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 182; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 183; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 184; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 185; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 186; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 187; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 188; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 189; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 190; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 191; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 192; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 193; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 194; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 195; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 196; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 197; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 198; F[#F+1] = function() return x end; if i == 2 then continue end end
do local x = i + 199; F[#F+1] = function() return x end; if i == 2 then continue end end
until i >= 2
print(#F, F[1](), F[#F]())
--== R055_scope_wrapping_counts_enclosing_locals
-- pre-existing bug (v15d..v16h, -g2): do-block locals at two nesting levels (110 + 110) were printed without
-- do-blocks because each scope alone stayed below the wrapping threshold; together 222 active locals.
-- v16i: Printer:block counts locals of enclosing scopes when deciding to wrap.
local acc, c = 0, ...
c = c or 1
do local a0 = acc + 0; acc = acc + a0 % 5 end
do local a1 = acc + 1; acc = acc + a1 % 5 end
do local a2 = acc + 2; acc = acc + a2 % 5 end
do local a3 = acc + 3; acc = acc + a3 % 5 end
do local a4 = acc + 4; acc = acc + a4 % 5 end
do local a5 = acc + 5; acc = acc + a5 % 5 end
do local a6 = acc + 6; acc = acc + a6 % 5 end
do local a7 = acc + 7; acc = acc + a7 % 5 end
do local a8 = acc + 8; acc = acc + a8 % 5 end
do local a9 = acc + 9; acc = acc + a9 % 5 end
do local a10 = acc + 10; acc = acc + a10 % 5 end
do local a11 = acc + 11; acc = acc + a11 % 5 end
do local a12 = acc + 12; acc = acc + a12 % 5 end
do local a13 = acc + 13; acc = acc + a13 % 5 end
do local a14 = acc + 14; acc = acc + a14 % 5 end
do local a15 = acc + 15; acc = acc + a15 % 5 end
do local a16 = acc + 16; acc = acc + a16 % 5 end
do local a17 = acc + 17; acc = acc + a17 % 5 end
do local a18 = acc + 18; acc = acc + a18 % 5 end
do local a19 = acc + 19; acc = acc + a19 % 5 end
do local a20 = acc + 20; acc = acc + a20 % 5 end
do local a21 = acc + 21; acc = acc + a21 % 5 end
do local a22 = acc + 22; acc = acc + a22 % 5 end
do local a23 = acc + 23; acc = acc + a23 % 5 end
do local a24 = acc + 24; acc = acc + a24 % 5 end
do local a25 = acc + 25; acc = acc + a25 % 5 end
do local a26 = acc + 26; acc = acc + a26 % 5 end
do local a27 = acc + 27; acc = acc + a27 % 5 end
do local a28 = acc + 28; acc = acc + a28 % 5 end
do local a29 = acc + 29; acc = acc + a29 % 5 end
do local a30 = acc + 30; acc = acc + a30 % 5 end
do local a31 = acc + 31; acc = acc + a31 % 5 end
do local a32 = acc + 32; acc = acc + a32 % 5 end
do local a33 = acc + 33; acc = acc + a33 % 5 end
do local a34 = acc + 34; acc = acc + a34 % 5 end
do local a35 = acc + 35; acc = acc + a35 % 5 end
do local a36 = acc + 36; acc = acc + a36 % 5 end
do local a37 = acc + 37; acc = acc + a37 % 5 end
do local a38 = acc + 38; acc = acc + a38 % 5 end
do local a39 = acc + 39; acc = acc + a39 % 5 end
do local a40 = acc + 40; acc = acc + a40 % 5 end
do local a41 = acc + 41; acc = acc + a41 % 5 end
do local a42 = acc + 42; acc = acc + a42 % 5 end
do local a43 = acc + 43; acc = acc + a43 % 5 end
do local a44 = acc + 44; acc = acc + a44 % 5 end
do local a45 = acc + 45; acc = acc + a45 % 5 end
do local a46 = acc + 46; acc = acc + a46 % 5 end
do local a47 = acc + 47; acc = acc + a47 % 5 end
do local a48 = acc + 48; acc = acc + a48 % 5 end
do local a49 = acc + 49; acc = acc + a49 % 5 end
do local a50 = acc + 50; acc = acc + a50 % 5 end
do local a51 = acc + 51; acc = acc + a51 % 5 end
do local a52 = acc + 52; acc = acc + a52 % 5 end
do local a53 = acc + 53; acc = acc + a53 % 5 end
do local a54 = acc + 54; acc = acc + a54 % 5 end
do local a55 = acc + 55; acc = acc + a55 % 5 end
do local a56 = acc + 56; acc = acc + a56 % 5 end
do local a57 = acc + 57; acc = acc + a57 % 5 end
do local a58 = acc + 58; acc = acc + a58 % 5 end
do local a59 = acc + 59; acc = acc + a59 % 5 end
do local a60 = acc + 60; acc = acc + a60 % 5 end
do local a61 = acc + 61; acc = acc + a61 % 5 end
do local a62 = acc + 62; acc = acc + a62 % 5 end
do local a63 = acc + 63; acc = acc + a63 % 5 end
do local a64 = acc + 64; acc = acc + a64 % 5 end
do local a65 = acc + 65; acc = acc + a65 % 5 end
do local a66 = acc + 66; acc = acc + a66 % 5 end
do local a67 = acc + 67; acc = acc + a67 % 5 end
do local a68 = acc + 68; acc = acc + a68 % 5 end
do local a69 = acc + 69; acc = acc + a69 % 5 end
do local a70 = acc + 70; acc = acc + a70 % 5 end
do local a71 = acc + 71; acc = acc + a71 % 5 end
do local a72 = acc + 72; acc = acc + a72 % 5 end
do local a73 = acc + 73; acc = acc + a73 % 5 end
do local a74 = acc + 74; acc = acc + a74 % 5 end
do local a75 = acc + 75; acc = acc + a75 % 5 end
do local a76 = acc + 76; acc = acc + a76 % 5 end
do local a77 = acc + 77; acc = acc + a77 % 5 end
do local a78 = acc + 78; acc = acc + a78 % 5 end
do local a79 = acc + 79; acc = acc + a79 % 5 end
do local a80 = acc + 80; acc = acc + a80 % 5 end
do local a81 = acc + 81; acc = acc + a81 % 5 end
do local a82 = acc + 82; acc = acc + a82 % 5 end
do local a83 = acc + 83; acc = acc + a83 % 5 end
do local a84 = acc + 84; acc = acc + a84 % 5 end
do local a85 = acc + 85; acc = acc + a85 % 5 end
do local a86 = acc + 86; acc = acc + a86 % 5 end
do local a87 = acc + 87; acc = acc + a87 % 5 end
do local a88 = acc + 88; acc = acc + a88 % 5 end
do local a89 = acc + 89; acc = acc + a89 % 5 end
do local a90 = acc + 90; acc = acc + a90 % 5 end
do local a91 = acc + 91; acc = acc + a91 % 5 end
do local a92 = acc + 92; acc = acc + a92 % 5 end
do local a93 = acc + 93; acc = acc + a93 % 5 end
do local a94 = acc + 94; acc = acc + a94 % 5 end
do local a95 = acc + 95; acc = acc + a95 % 5 end
do local a96 = acc + 96; acc = acc + a96 % 5 end
do local a97 = acc + 97; acc = acc + a97 % 5 end
do local a98 = acc + 98; acc = acc + a98 % 5 end
do local a99 = acc + 99; acc = acc + a99 % 5 end
do local a100 = acc + 100; acc = acc + a100 % 5 end
do local a101 = acc + 101; acc = acc + a101 % 5 end
do local a102 = acc + 102; acc = acc + a102 % 5 end
do local a103 = acc + 103; acc = acc + a103 % 5 end
do local a104 = acc + 104; acc = acc + a104 % 5 end
do local a105 = acc + 105; acc = acc + a105 % 5 end
do local a106 = acc + 106; acc = acc + a106 % 5 end
do local a107 = acc + 107; acc = acc + a107 % 5 end
do local a108 = acc + 108; acc = acc + a108 % 5 end
do local a109 = acc + 109; acc = acc + a109 % 5 end
if c > 0 then
do local b0 = acc + 0; acc = acc + b0 % 3 end
do local b1 = acc + 1; acc = acc + b1 % 3 end
do local b2 = acc + 2; acc = acc + b2 % 3 end
do local b3 = acc + 3; acc = acc + b3 % 3 end
do local b4 = acc + 4; acc = acc + b4 % 3 end
do local b5 = acc + 5; acc = acc + b5 % 3 end
do local b6 = acc + 6; acc = acc + b6 % 3 end
do local b7 = acc + 7; acc = acc + b7 % 3 end
do local b8 = acc + 8; acc = acc + b8 % 3 end
do local b9 = acc + 9; acc = acc + b9 % 3 end
do local b10 = acc + 10; acc = acc + b10 % 3 end
do local b11 = acc + 11; acc = acc + b11 % 3 end
do local b12 = acc + 12; acc = acc + b12 % 3 end
do local b13 = acc + 13; acc = acc + b13 % 3 end
do local b14 = acc + 14; acc = acc + b14 % 3 end
do local b15 = acc + 15; acc = acc + b15 % 3 end
do local b16 = acc + 16; acc = acc + b16 % 3 end
do local b17 = acc + 17; acc = acc + b17 % 3 end
do local b18 = acc + 18; acc = acc + b18 % 3 end
do local b19 = acc + 19; acc = acc + b19 % 3 end
do local b20 = acc + 20; acc = acc + b20 % 3 end
do local b21 = acc + 21; acc = acc + b21 % 3 end
do local b22 = acc + 22; acc = acc + b22 % 3 end
do local b23 = acc + 23; acc = acc + b23 % 3 end
do local b24 = acc + 24; acc = acc + b24 % 3 end
do local b25 = acc + 25; acc = acc + b25 % 3 end
do local b26 = acc + 26; acc = acc + b26 % 3 end
do local b27 = acc + 27; acc = acc + b27 % 3 end
do local b28 = acc + 28; acc = acc + b28 % 3 end
do local b29 = acc + 29; acc = acc + b29 % 3 end
do local b30 = acc + 30; acc = acc + b30 % 3 end
do local b31 = acc + 31; acc = acc + b31 % 3 end
do local b32 = acc + 32; acc = acc + b32 % 3 end
do local b33 = acc + 33; acc = acc + b33 % 3 end
do local b34 = acc + 34; acc = acc + b34 % 3 end
do local b35 = acc + 35; acc = acc + b35 % 3 end
do local b36 = acc + 36; acc = acc + b36 % 3 end
do local b37 = acc + 37; acc = acc + b37 % 3 end
do local b38 = acc + 38; acc = acc + b38 % 3 end
do local b39 = acc + 39; acc = acc + b39 % 3 end
do local b40 = acc + 40; acc = acc + b40 % 3 end
do local b41 = acc + 41; acc = acc + b41 % 3 end
do local b42 = acc + 42; acc = acc + b42 % 3 end
do local b43 = acc + 43; acc = acc + b43 % 3 end
do local b44 = acc + 44; acc = acc + b44 % 3 end
do local b45 = acc + 45; acc = acc + b45 % 3 end
do local b46 = acc + 46; acc = acc + b46 % 3 end
do local b47 = acc + 47; acc = acc + b47 % 3 end
do local b48 = acc + 48; acc = acc + b48 % 3 end
do local b49 = acc + 49; acc = acc + b49 % 3 end
do local b50 = acc + 50; acc = acc + b50 % 3 end
do local b51 = acc + 51; acc = acc + b51 % 3 end
do local b52 = acc + 52; acc = acc + b52 % 3 end
do local b53 = acc + 53; acc = acc + b53 % 3 end
do local b54 = acc + 54; acc = acc + b54 % 3 end
do local b55 = acc + 55; acc = acc + b55 % 3 end
do local b56 = acc + 56; acc = acc + b56 % 3 end
do local b57 = acc + 57; acc = acc + b57 % 3 end
do local b58 = acc + 58; acc = acc + b58 % 3 end
do local b59 = acc + 59; acc = acc + b59 % 3 end
do local b60 = acc + 60; acc = acc + b60 % 3 end
do local b61 = acc + 61; acc = acc + b61 % 3 end
do local b62 = acc + 62; acc = acc + b62 % 3 end
do local b63 = acc + 63; acc = acc + b63 % 3 end
do local b64 = acc + 64; acc = acc + b64 % 3 end
do local b65 = acc + 65; acc = acc + b65 % 3 end
do local b66 = acc + 66; acc = acc + b66 % 3 end
do local b67 = acc + 67; acc = acc + b67 % 3 end
do local b68 = acc + 68; acc = acc + b68 % 3 end
do local b69 = acc + 69; acc = acc + b69 % 3 end
do local b70 = acc + 70; acc = acc + b70 % 3 end
do local b71 = acc + 71; acc = acc + b71 % 3 end
do local b72 = acc + 72; acc = acc + b72 % 3 end
do local b73 = acc + 73; acc = acc + b73 % 3 end
do local b74 = acc + 74; acc = acc + b74 % 3 end
do local b75 = acc + 75; acc = acc + b75 % 3 end
do local b76 = acc + 76; acc = acc + b76 % 3 end
do local b77 = acc + 77; acc = acc + b77 % 3 end
do local b78 = acc + 78; acc = acc + b78 % 3 end
do local b79 = acc + 79; acc = acc + b79 % 3 end
do local b80 = acc + 80; acc = acc + b80 % 3 end
do local b81 = acc + 81; acc = acc + b81 % 3 end
do local b82 = acc + 82; acc = acc + b82 % 3 end
do local b83 = acc + 83; acc = acc + b83 % 3 end
do local b84 = acc + 84; acc = acc + b84 % 3 end
do local b85 = acc + 85; acc = acc + b85 % 3 end
do local b86 = acc + 86; acc = acc + b86 % 3 end
do local b87 = acc + 87; acc = acc + b87 % 3 end
do local b88 = acc + 88; acc = acc + b88 % 3 end
do local b89 = acc + 89; acc = acc + b89 % 3 end
do local b90 = acc + 90; acc = acc + b90 % 3 end
do local b91 = acc + 91; acc = acc + b91 % 3 end
do local b92 = acc + 92; acc = acc + b92 % 3 end
do local b93 = acc + 93; acc = acc + b93 % 3 end
do local b94 = acc + 94; acc = acc + b94 % 3 end
do local b95 = acc + 95; acc = acc + b95 % 3 end
do local b96 = acc + 96; acc = acc + b96 % 3 end
do local b97 = acc + 97; acc = acc + b97 % 3 end
do local b98 = acc + 98; acc = acc + b98 % 3 end
do local b99 = acc + 99; acc = acc + b99 % 3 end
do local b100 = acc + 100; acc = acc + b100 % 3 end
do local b101 = acc + 101; acc = acc + b101 % 3 end
do local b102 = acc + 102; acc = acc + b102 % 3 end
do local b103 = acc + 103; acc = acc + b103 % 3 end
do local b104 = acc + 104; acc = acc + b104 % 3 end
do local b105 = acc + 105; acc = acc + b105 % 3 end
do local b106 = acc + 106; acc = acc + b106 % 3 end
do local b107 = acc + 107; acc = acc + b107 % 3 end
do local b108 = acc + 108; acc = acc + b108 % 3 end
do local b109 = acc + 109; acc = acc + b109 % 3 end
end
print(acc)
--== R054d_guard_nesting_budget_across_nested_loops
-- (also pre-existing, all builds: in forced/state-machine mode the flat `elseif __pc ==` chain over ~1700 blocks
-- exceeded the parser's recursion limit; v16i dispatches functions with more than 200 blocks in two levels)
-- v16i review: two tail guards per loop stay below the per-loop cap, but the cap restarted in every nested
-- loop: 340 nested while loops became ~1000 nested blocks (Luau's nesting limit). v16i: guards only nest
-- while the structure is less than MAX_GUARD_DEPTH deep (else-branches do not add depth).
local n=0
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
while n<1 do
print(n); if n==2 then continue end
print(n); if n==3 then continue end
n+=1
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
print(n)
--== R056_closures_in_value_regions_are_captures
-- found by review of v16i (W02/J03 also fail in v15d..v16h): a closure created inside an and/or or if-expression
-- value is collapsed with its region, and its CAPTURE instructions were then invisible: a local captured by
-- reference only there was treated as an ordinary temporary (folded past calls, joined into multiple
-- assignments, split into a new local). v16i: value regions report their captures (capRefs / capVals).
local log = {}
do -- a: J08_join_hidden_ref_capture_in_loop
	local flag = ...
	local a, b = tonumber("1"), tonumber("2")
	local h = if flag then nil else function() a = a + 100 end
	local function g()
		h()
		return 7
	end
	for i = 1, 2 do
		local old = b
		b = g()
		a = old
		print(a, b)
	end
	print(a, b)
end
do -- b: J09_join_hidden_ref_capture_in_loop_andor
	local flag = ...
	local a, b = tonumber("1"), tonumber("2")
	local h = (not flag) and function() a = a + 100 end or nil
	local function g()
		h()
		return 7
	end
	for i = 1, 2 do
		local old = b
		b = g()
		a = old
		print(a, b)
	end
	print(a, b)
end
do -- c: W02_inline_read_across_call_hidden_capture
	local flag = ...
	local a = tonumber("1")
	local h = if flag then nil else function() a = a + 100 end
	for i = 1, 2 do
		local x = a
		h()
		print(x, a)
	end
end
do -- d: W01_web_split_hidden_ref_capture
	local flag = ...
	local a = tonumber("1")
	local h = if flag then nil else function() a = a + 100 end
	print(a)
	a = tonumber("5")
	h()
	print(a)
end
do -- e: J03_observer_hidden_in_value_region
	local flag = ...
	local a, b = 1, 2
	local seen = {}
	local h = if flag then nil else function() seen[#seen + 1] = a end
	local old = b
	b = (function() h() return 7 end)()
	a = old
	print(a, b, seen[1])
end
--== R057_evaluation_order_of_code_running_operations
-- found by review of v16i (all but X01 also fail in v15d): arithmetic, comparisons, concatenation, #, unary
-- minus, field and global reads can run metamethods or raise errors, so a value computing them may not move
-- past calls or other such values; a store to a local captured by reference may not move ahead of pending code.
-- Each part runs in its own pcall so an error in one does not hide the others (location stripped).
local function run(tag, f, ...)
	local ok, e = pcall(f, ...)
	print(tag, ok, (string.gsub(tostring(e), "^[^\n]-:%d+: ", "")))
end
run("X01", function(...)
	local a, b = tonumber("1"), tonumber("2")
	local seen = {}
	local function h() seen[#seen + 1] = a end
	local function f() h() return 7 end
	local old = b
	b = f()
	a = old
	print(a, b, seen[1])
end, ...)
run("X03", function(...)
	local a = tonumber("1")
	local seen = {}
	local mt = setmetatable({}, {__add = function() seen[#seen + 1] = a return 5 end})
	local b = mt + 1
	a = 9
	print(a, b, seen[1])
end, ...)
run("O1", function(...)
	local a = ...
	local x = a + 1
	print("hi")
	print(x)
end, ...)
run("O5", function(...)
	local mt = {__len = function() return G or 0 end}
	local o = setmetatable({}, mt)
	G = 1
	local n = #o
	G = 2
	print(n)
end, ...)
run("Q2", function(...)
	local log = {}
	local mt = {__add = function(p, q) log[#log + 1] = p.n return p.n end}
	local a, b = setmetatable({n = "a"}, mt), setmetatable({n = "b"}, mt)
	local x = a + 1
	local y = b + 1
	print(y, x, table.concat(log, ","))
end, ...)
run("Q3", function(...)
	local log = {}
	local mt = {__index = function(t, k) log[#log + 1] = k return 1 end, __add = function(p, q) log[#log + 1] = "add" return 2 end}
	local t = setmetatable({}, mt)
	local x = t + 1
	local y = t.k
	print(y, x, table.concat(log, ","))
end, ...)
run("Q4", function(...)
	local log = {}
	local mt = {__index = function(t, k) log[#log + 1] = k return k end}
	local t = setmetatable({}, mt)
	local x = t.a
	local y = t.b
	local function f(p, q) return p .. q end
	print(f(y, x), table.concat(log, ","))
end, ...)
--== R057b_global_and_import_reads_through_dynamic_environment
-- v16i: with getfenv/setfenv in the chunk, even imported globals are looked up through the environment's
-- __index at run time; their order relative to other effects is observable.
local log = {}
local env0 = getfenv(1)
setfenv(1, setmetatable({}, {__index = function(_, k) log[#log + 1] = "g:" .. k return env0[k] end}))
local t = setmetatable({}, {__index = function(_, k) log[#log + 1] = "f:" .. k return 1 end})
local x = t.a
local y = tostring(x)
print(y, table.concat(log, ","))
--== R058_condition_temporaries_one_per_function
-- v16i review: each staged effectful elseif condition declared a new local; a 230-branch ladder followed by
-- more code exceeded the 200-local limit at O2 (v16h printed a correct state machine). v16i: one temporary.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ',', 1, a.n)
end
local function T(x) LOG[#LOG + 1] = 'T:' .. tostring(x) return x end
local function main(x, y)
	if not (x <= 1) or T(false) then
		local s = string.format('%d-%s', math.floor(x), tostring(x > 2))
		log(s:upper(), #s, s:sub(1, 2) .. '|' .. s:rep(2, ','), s < 'm')
	elseif x == 0 then
		log('zero')
	else
		log('other')
	end
	if x == 0 and T(y) then
		log('b0')
	elseif x == 1 and T(y) then
		log('b1')
	elseif x == 2 and T(y) then
		log('b2')
	elseif x == 3 and T(y) then
		log('b3')
	elseif x == 4 and T(y) then
		log('b4')
	elseif x == 5 and T(y) then
		log('b5')
	elseif x == 6 and T(y) then
		log('b6')
	elseif x == 7 and T(y) then
		log('b7')
	elseif x == 8 and T(y) then
		log('b8')
	elseif x == 9 and T(y) then
		log('b9')
	elseif x == 10 and T(y) then
		log('b10')
	elseif x == 11 and T(y) then
		log('b11')
	elseif x == 12 and T(y) then
		log('b12')
	elseif x == 13 and T(y) then
		log('b13')
	elseif x == 14 and T(y) then
		log('b14')
	elseif x == 15 and T(y) then
		log('b15')
	elseif x == 16 and T(y) then
		log('b16')
	elseif x == 17 and T(y) then
		log('b17')
	elseif x == 18 and T(y) then
		log('b18')
	elseif x == 19 and T(y) then
		log('b19')
	elseif x == 20 and T(y) then
		log('b20')
	elseif x == 21 and T(y) then
		log('b21')
	elseif x == 22 and T(y) then
		log('b22')
	elseif x == 23 and T(y) then
		log('b23')
	elseif x == 24 and T(y) then
		log('b24')
	elseif x == 25 and T(y) then
		log('b25')
	elseif x == 26 and T(y) then
		log('b26')
	elseif x == 27 and T(y) then
		log('b27')
	elseif x == 28 and T(y) then
		log('b28')
	elseif x == 29 and T(y) then
		log('b29')
	elseif x == 30 and T(y) then
		log('b30')
	elseif x == 31 and T(y) then
		log('b31')
	elseif x == 32 and T(y) then
		log('b32')
	elseif x == 33 and T(y) then
		log('b33')
	elseif x == 34 and T(y) then
		log('b34')
	elseif x == 35 and T(y) then
		log('b35')
	elseif x == 36 and T(y) then
		log('b36')
	elseif x == 37 and T(y) then
		log('b37')
	elseif x == 38 and T(y) then
		log('b38')
	elseif x == 39 and T(y) then
		log('b39')
	elseif x == 40 and T(y) then
		log('b40')
	elseif x == 41 and T(y) then
		log('b41')
	elseif x == 42 and T(y) then
		log('b42')
	elseif x == 43 and T(y) then
		log('b43')
	elseif x == 44 and T(y) then
		log('b44')
	elseif x == 45 and T(y) then
		log('b45')
	elseif x == 46 and T(y) then
		log('b46')
	elseif x == 47 and T(y) then
		log('b47')
	elseif x == 48 and T(y) then
		log('b48')
	elseif x == 49 and T(y) then
		log('b49')
	elseif x == 50 and T(y) then
		log('b50')
	elseif x == 51 and T(y) then
		log('b51')
	elseif x == 52 and T(y) then
		log('b52')
	elseif x == 53 and T(y) then
		log('b53')
	elseif x == 54 and T(y) then
		log('b54')
	elseif x == 55 and T(y) then
		log('b55')
	elseif x == 56 and T(y) then
		log('b56')
	elseif x == 57 and T(y) then
		log('b57')
	elseif x == 58 and T(y) then
		log('b58')
	elseif x == 59 and T(y) then
		log('b59')
	elseif x == 60 and T(y) then
		log('b60')
	elseif x == 61 and T(y) then
		log('b61')
	elseif x == 62 and T(y) then
		log('b62')
	elseif x == 63 and T(y) then
		log('b63')
	elseif x == 64 and T(y) then
		log('b64')
	elseif x == 65 and T(y) then
		log('b65')
	elseif x == 66 and T(y) then
		log('b66')
	elseif x == 67 and T(y) then
		log('b67')
	elseif x == 68 and T(y) then
		log('b68')
	elseif x == 69 and T(y) then
		log('b69')
	elseif x == 70 and T(y) then
		log('b70')
	elseif x == 71 and T(y) then
		log('b71')
	elseif x == 72 and T(y) then
		log('b72')
	elseif x == 73 and T(y) then
		log('b73')
	elseif x == 74 and T(y) then
		log('b74')
	elseif x == 75 and T(y) then
		log('b75')
	elseif x == 76 and T(y) then
		log('b76')
	elseif x == 77 and T(y) then
		log('b77')
	elseif x == 78 and T(y) then
		log('b78')
	elseif x == 79 and T(y) then
		log('b79')
	elseif x == 80 and T(y) then
		log('b80')
	elseif x == 81 and T(y) then
		log('b81')
	elseif x == 82 and T(y) then
		log('b82')
	elseif x == 83 and T(y) then
		log('b83')
	elseif x == 84 and T(y) then
		log('b84')
	elseif x == 85 and T(y) then
		log('b85')
	elseif x == 86 and T(y) then
		log('b86')
	elseif x == 87 and T(y) then
		log('b87')
	elseif x == 88 and T(y) then
		log('b88')
	elseif x == 89 and T(y) then
		log('b89')
	elseif x == 90 and T(y) then
		log('b90')
	elseif x == 91 and T(y) then
		log('b91')
	elseif x == 92 and T(y) then
		log('b92')
	elseif x == 93 and T(y) then
		log('b93')
	elseif x == 94 and T(y) then
		log('b94')
	elseif x == 95 and T(y) then
		log('b95')
	elseif x == 96 and T(y) then
		log('b96')
	elseif x == 97 and T(y) then
		log('b97')
	elseif x == 98 and T(y) then
		log('b98')
	elseif x == 99 and T(y) then
		log('b99')
	elseif x == 100 and T(y) then
		log('b100')
	elseif x == 101 and T(y) then
		log('b101')
	elseif x == 102 and T(y) then
		log('b102')
	elseif x == 103 and T(y) then
		log('b103')
	elseif x == 104 and T(y) then
		log('b104')
	elseif x == 105 and T(y) then
		log('b105')
	elseif x == 106 and T(y) then
		log('b106')
	elseif x == 107 and T(y) then
		log('b107')
	elseif x == 108 and T(y) then
		log('b108')
	elseif x == 109 and T(y) then
		log('b109')
	elseif x == 110 and T(y) then
		log('b110')
	elseif x == 111 and T(y) then
		log('b111')
	elseif x == 112 and T(y) then
		log('b112')
	elseif x == 113 and T(y) then
		log('b113')
	elseif x == 114 and T(y) then
		log('b114')
	elseif x == 115 and T(y) then
		log('b115')
	elseif x == 116 and T(y) then
		log('b116')
	elseif x == 117 and T(y) then
		log('b117')
	elseif x == 118 and T(y) then
		log('b118')
	elseif x == 119 and T(y) then
		log('b119')
	elseif x == 120 and T(y) then
		log('b120')
	elseif x == 121 and T(y) then
		log('b121')
	elseif x == 122 and T(y) then
		log('b122')
	elseif x == 123 and T(y) then
		log('b123')
	elseif x == 124 and T(y) then
		log('b124')
	elseif x == 125 and T(y) then
		log('b125')
	elseif x == 126 and T(y) then
		log('b126')
	elseif x == 127 and T(y) then
		log('b127')
	elseif x == 128 and T(y) then
		log('b128')
	elseif x == 129 and T(y) then
		log('b129')
	elseif x == 130 and T(y) then
		log('b130')
	elseif x == 131 and T(y) then
		log('b131')
	elseif x == 132 and T(y) then
		log('b132')
	elseif x == 133 and T(y) then
		log('b133')
	elseif x == 134 and T(y) then
		log('b134')
	elseif x == 135 and T(y) then
		log('b135')
	elseif x == 136 and T(y) then
		log('b136')
	elseif x == 137 and T(y) then
		log('b137')
	elseif x == 138 and T(y) then
		log('b138')
	elseif x == 139 and T(y) then
		log('b139')
	elseif x == 140 and T(y) then
		log('b140')
	elseif x == 141 and T(y) then
		log('b141')
	elseif x == 142 and T(y) then
		log('b142')
	elseif x == 143 and T(y) then
		log('b143')
	elseif x == 144 and T(y) then
		log('b144')
	elseif x == 145 and T(y) then
		log('b145')
	elseif x == 146 and T(y) then
		log('b146')
	elseif x == 147 and T(y) then
		log('b147')
	elseif x == 148 and T(y) then
		log('b148')
	elseif x == 149 and T(y) then
		log('b149')
	elseif x == 150 and T(y) then
		log('b150')
	elseif x == 151 and T(y) then
		log('b151')
	elseif x == 152 and T(y) then
		log('b152')
	elseif x == 153 and T(y) then
		log('b153')
	elseif x == 154 and T(y) then
		log('b154')
	elseif x == 155 and T(y) then
		log('b155')
	elseif x == 156 and T(y) then
		log('b156')
	elseif x == 157 and T(y) then
		log('b157')
	elseif x == 158 and T(y) then
		log('b158')
	elseif x == 159 and T(y) then
		log('b159')
	elseif x == 160 and T(y) then
		log('b160')
	elseif x == 161 and T(y) then
		log('b161')
	elseif x == 162 and T(y) then
		log('b162')
	elseif x == 163 and T(y) then
		log('b163')
	elseif x == 164 and T(y) then
		log('b164')
	elseif x == 165 and T(y) then
		log('b165')
	elseif x == 166 and T(y) then
		log('b166')
	elseif x == 167 and T(y) then
		log('b167')
	elseif x == 168 and T(y) then
		log('b168')
	elseif x == 169 and T(y) then
		log('b169')
	elseif x == 170 and T(y) then
		log('b170')
	elseif x == 171 and T(y) then
		log('b171')
	elseif x == 172 and T(y) then
		log('b172')
	elseif x == 173 and T(y) then
		log('b173')
	elseif x == 174 and T(y) then
		log('b174')
	elseif x == 175 and T(y) then
		log('b175')
	elseif x == 176 and T(y) then
		log('b176')
	elseif x == 177 and T(y) then
		log('b177')
	elseif x == 178 and T(y) then
		log('b178')
	elseif x == 179 and T(y) then
		log('b179')
	elseif x == 180 and T(y) then
		log('b180')
	elseif x == 181 and T(y) then
		log('b181')
	elseif x == 182 and T(y) then
		log('b182')
	elseif x == 183 and T(y) then
		log('b183')
	elseif x == 184 and T(y) then
		log('b184')
	elseif x == 185 and T(y) then
		log('b185')
	elseif x == 186 and T(y) then
		log('b186')
	elseif x == 187 and T(y) then
		log('b187')
	elseif x == 188 and T(y) then
		log('b188')
	elseif x == 189 and T(y) then
		log('b189')
	elseif x == 190 and T(y) then
		log('b190')
	elseif x == 191 and T(y) then
		log('b191')
	elseif x == 192 and T(y) then
		log('b192')
	elseif x == 193 and T(y) then
		log('b193')
	elseif x == 194 and T(y) then
		log('b194')
	elseif x == 195 and T(y) then
		log('b195')
	elseif x == 196 and T(y) then
		log('b196')
	elseif x == 197 and T(y) then
		log('b197')
	elseif x == 198 and T(y) then
		log('b198')
	elseif x == 199 and T(y) then
		log('b199')
	elseif x == 200 and T(y) then
		log('b200')
	elseif x == 201 and T(y) then
		log('b201')
	elseif x == 202 and T(y) then
		log('b202')
	elseif x == 203 and T(y) then
		log('b203')
	elseif x == 204 and T(y) then
		log('b204')
	elseif x == 205 and T(y) then
		log('b205')
	elseif x == 206 and T(y) then
		log('b206')
	elseif x == 207 and T(y) then
		log('b207')
	elseif x == 208 and T(y) then
		log('b208')
	elseif x == 209 and T(y) then
		log('b209')
	elseif x == 210 and T(y) then
		log('b210')
	elseif x == 211 and T(y) then
		log('b211')
	elseif x == 212 and T(y) then
		log('b212')
	elseif x == 213 and T(y) then
		log('b213')
	elseif x == 214 and T(y) then
		log('b214')
	elseif x == 215 and T(y) then
		log('b215')
	elseif x == 216 and T(y) then
		log('b216')
	elseif x == 217 and T(y) then
		log('b217')
	elseif x == 218 and T(y) then
		log('b218')
	elseif x == 219 and T(y) then
		log('b219')
	elseif x == 220 and T(y) then
		log('b220')
	elseif x == 221 and T(y) then
		log('b221')
	elseif x == 222 and T(y) then
		log('b222')
	elseif x == 223 and T(y) then
		log('b223')
	elseif x == 224 and T(y) then
		log('b224')
	elseif x == 225 and T(y) then
		log('b225')
	elseif x == 226 and T(y) then
		log('b226')
	elseif x == 227 and T(y) then
		log('b227')
	elseif x == 228 and T(y) then
		log('b228')
	elseif x == 229 and T(y) then
		log('b229')
	else
		log('none')
	end
	log('after', x)
end
for x = -1, 230 do main(x, x % 3 == 0) end
print(#LOG, LOG[1], LOG[#LOG])
--== R059_strict_order_lifting_when_ordering_does_not_converge
-- v16i: with R057 many more values are ordered; writing out one late value per attempt (64 attempts) did not
-- converge for these large blocks (decompile error). v16i: a final strict-order lift. Also checks scope
-- wrapping with 180 outer locals + dependency groups of 25 inside an if (review of an adaptive-limit variant).
local acc,c=0,...
c=c or 1
do local a0=acc+0; acc=(acc+a0)%10007 end
do local a1=acc+1; acc=(acc+a1)%10007 end
do local a2=acc+2; acc=(acc+a2)%10007 end
do local a3=acc+3; acc=(acc+a3)%10007 end
do local a4=acc+4; acc=(acc+a4)%10007 end
do local a5=acc+5; acc=(acc+a5)%10007 end
do local a6=acc+6; acc=(acc+a6)%10007 end
do local a7=acc+7; acc=(acc+a7)%10007 end
do local a8=acc+8; acc=(acc+a8)%10007 end
do local a9=acc+9; acc=(acc+a9)%10007 end
do local a10=acc+10; acc=(acc+a10)%10007 end
do local a11=acc+11; acc=(acc+a11)%10007 end
do local a12=acc+12; acc=(acc+a12)%10007 end
do local a13=acc+13; acc=(acc+a13)%10007 end
do local a14=acc+14; acc=(acc+a14)%10007 end
do local a15=acc+15; acc=(acc+a15)%10007 end
do local a16=acc+16; acc=(acc+a16)%10007 end
do local a17=acc+17; acc=(acc+a17)%10007 end
do local a18=acc+18; acc=(acc+a18)%10007 end
do local a19=acc+19; acc=(acc+a19)%10007 end
do local a20=acc+20; acc=(acc+a20)%10007 end
do local a21=acc+21; acc=(acc+a21)%10007 end
do local a22=acc+22; acc=(acc+a22)%10007 end
do local a23=acc+23; acc=(acc+a23)%10007 end
do local a24=acc+24; acc=(acc+a24)%10007 end
do local a25=acc+25; acc=(acc+a25)%10007 end
do local a26=acc+26; acc=(acc+a26)%10007 end
do local a27=acc+27; acc=(acc+a27)%10007 end
do local a28=acc+28; acc=(acc+a28)%10007 end
do local a29=acc+29; acc=(acc+a29)%10007 end
do local a30=acc+30; acc=(acc+a30)%10007 end
do local a31=acc+31; acc=(acc+a31)%10007 end
do local a32=acc+32; acc=(acc+a32)%10007 end
do local a33=acc+33; acc=(acc+a33)%10007 end
do local a34=acc+34; acc=(acc+a34)%10007 end
do local a35=acc+35; acc=(acc+a35)%10007 end
do local a36=acc+36; acc=(acc+a36)%10007 end
do local a37=acc+37; acc=(acc+a37)%10007 end
do local a38=acc+38; acc=(acc+a38)%10007 end
do local a39=acc+39; acc=(acc+a39)%10007 end
do local a40=acc+40; acc=(acc+a40)%10007 end
do local a41=acc+41; acc=(acc+a41)%10007 end
do local a42=acc+42; acc=(acc+a42)%10007 end
do local a43=acc+43; acc=(acc+a43)%10007 end
do local a44=acc+44; acc=(acc+a44)%10007 end
do local a45=acc+45; acc=(acc+a45)%10007 end
do local a46=acc+46; acc=(acc+a46)%10007 end
do local a47=acc+47; acc=(acc+a47)%10007 end
do local a48=acc+48; acc=(acc+a48)%10007 end
do local a49=acc+49; acc=(acc+a49)%10007 end
do local a50=acc+50; acc=(acc+a50)%10007 end
do local a51=acc+51; acc=(acc+a51)%10007 end
do local a52=acc+52; acc=(acc+a52)%10007 end
do local a53=acc+53; acc=(acc+a53)%10007 end
do local a54=acc+54; acc=(acc+a54)%10007 end
do local a55=acc+55; acc=(acc+a55)%10007 end
do local a56=acc+56; acc=(acc+a56)%10007 end
do local a57=acc+57; acc=(acc+a57)%10007 end
do local a58=acc+58; acc=(acc+a58)%10007 end
do local a59=acc+59; acc=(acc+a59)%10007 end
do local a60=acc+60; acc=(acc+a60)%10007 end
do local a61=acc+61; acc=(acc+a61)%10007 end
do local a62=acc+62; acc=(acc+a62)%10007 end
do local a63=acc+63; acc=(acc+a63)%10007 end
do local a64=acc+64; acc=(acc+a64)%10007 end
do local a65=acc+65; acc=(acc+a65)%10007 end
do local a66=acc+66; acc=(acc+a66)%10007 end
do local a67=acc+67; acc=(acc+a67)%10007 end
do local a68=acc+68; acc=(acc+a68)%10007 end
do local a69=acc+69; acc=(acc+a69)%10007 end
do local a70=acc+70; acc=(acc+a70)%10007 end
do local a71=acc+71; acc=(acc+a71)%10007 end
do local a72=acc+72; acc=(acc+a72)%10007 end
do local a73=acc+73; acc=(acc+a73)%10007 end
do local a74=acc+74; acc=(acc+a74)%10007 end
do local a75=acc+75; acc=(acc+a75)%10007 end
do local a76=acc+76; acc=(acc+a76)%10007 end
do local a77=acc+77; acc=(acc+a77)%10007 end
do local a78=acc+78; acc=(acc+a78)%10007 end
do local a79=acc+79; acc=(acc+a79)%10007 end
do local a80=acc+80; acc=(acc+a80)%10007 end
do local a81=acc+81; acc=(acc+a81)%10007 end
do local a82=acc+82; acc=(acc+a82)%10007 end
do local a83=acc+83; acc=(acc+a83)%10007 end
do local a84=acc+84; acc=(acc+a84)%10007 end
do local a85=acc+85; acc=(acc+a85)%10007 end
do local a86=acc+86; acc=(acc+a86)%10007 end
do local a87=acc+87; acc=(acc+a87)%10007 end
do local a88=acc+88; acc=(acc+a88)%10007 end
do local a89=acc+89; acc=(acc+a89)%10007 end
do local a90=acc+90; acc=(acc+a90)%10007 end
do local a91=acc+91; acc=(acc+a91)%10007 end
do local a92=acc+92; acc=(acc+a92)%10007 end
do local a93=acc+93; acc=(acc+a93)%10007 end
do local a94=acc+94; acc=(acc+a94)%10007 end
do local a95=acc+95; acc=(acc+a95)%10007 end
do local a96=acc+96; acc=(acc+a96)%10007 end
do local a97=acc+97; acc=(acc+a97)%10007 end
do local a98=acc+98; acc=(acc+a98)%10007 end
do local a99=acc+99; acc=(acc+a99)%10007 end
do local a100=acc+100; acc=(acc+a100)%10007 end
do local a101=acc+101; acc=(acc+a101)%10007 end
do local a102=acc+102; acc=(acc+a102)%10007 end
do local a103=acc+103; acc=(acc+a103)%10007 end
do local a104=acc+104; acc=(acc+a104)%10007 end
do local a105=acc+105; acc=(acc+a105)%10007 end
do local a106=acc+106; acc=(acc+a106)%10007 end
do local a107=acc+107; acc=(acc+a107)%10007 end
do local a108=acc+108; acc=(acc+a108)%10007 end
do local a109=acc+109; acc=(acc+a109)%10007 end
do local a110=acc+110; acc=(acc+a110)%10007 end
do local a111=acc+111; acc=(acc+a111)%10007 end
do local a112=acc+112; acc=(acc+a112)%10007 end
do local a113=acc+113; acc=(acc+a113)%10007 end
do local a114=acc+114; acc=(acc+a114)%10007 end
do local a115=acc+115; acc=(acc+a115)%10007 end
do local a116=acc+116; acc=(acc+a116)%10007 end
do local a117=acc+117; acc=(acc+a117)%10007 end
do local a118=acc+118; acc=(acc+a118)%10007 end
do local a119=acc+119; acc=(acc+a119)%10007 end
do local a120=acc+120; acc=(acc+a120)%10007 end
do local a121=acc+121; acc=(acc+a121)%10007 end
do local a122=acc+122; acc=(acc+a122)%10007 end
do local a123=acc+123; acc=(acc+a123)%10007 end
do local a124=acc+124; acc=(acc+a124)%10007 end
do local a125=acc+125; acc=(acc+a125)%10007 end
do local a126=acc+126; acc=(acc+a126)%10007 end
do local a127=acc+127; acc=(acc+a127)%10007 end
do local a128=acc+128; acc=(acc+a128)%10007 end
do local a129=acc+129; acc=(acc+a129)%10007 end
do local a130=acc+130; acc=(acc+a130)%10007 end
do local a131=acc+131; acc=(acc+a131)%10007 end
do local a132=acc+132; acc=(acc+a132)%10007 end
do local a133=acc+133; acc=(acc+a133)%10007 end
do local a134=acc+134; acc=(acc+a134)%10007 end
do local a135=acc+135; acc=(acc+a135)%10007 end
do local a136=acc+136; acc=(acc+a136)%10007 end
do local a137=acc+137; acc=(acc+a137)%10007 end
do local a138=acc+138; acc=(acc+a138)%10007 end
do local a139=acc+139; acc=(acc+a139)%10007 end
do local a140=acc+140; acc=(acc+a140)%10007 end
do local a141=acc+141; acc=(acc+a141)%10007 end
do local a142=acc+142; acc=(acc+a142)%10007 end
do local a143=acc+143; acc=(acc+a143)%10007 end
do local a144=acc+144; acc=(acc+a144)%10007 end
do local a145=acc+145; acc=(acc+a145)%10007 end
do local a146=acc+146; acc=(acc+a146)%10007 end
do local a147=acc+147; acc=(acc+a147)%10007 end
do local a148=acc+148; acc=(acc+a148)%10007 end
do local a149=acc+149; acc=(acc+a149)%10007 end
do local a150=acc+150; acc=(acc+a150)%10007 end
do local a151=acc+151; acc=(acc+a151)%10007 end
do local a152=acc+152; acc=(acc+a152)%10007 end
do local a153=acc+153; acc=(acc+a153)%10007 end
do local a154=acc+154; acc=(acc+a154)%10007 end
do local a155=acc+155; acc=(acc+a155)%10007 end
do local a156=acc+156; acc=(acc+a156)%10007 end
do local a157=acc+157; acc=(acc+a157)%10007 end
do local a158=acc+158; acc=(acc+a158)%10007 end
do local a159=acc+159; acc=(acc+a159)%10007 end
do local a160=acc+160; acc=(acc+a160)%10007 end
do local a161=acc+161; acc=(acc+a161)%10007 end
do local a162=acc+162; acc=(acc+a162)%10007 end
do local a163=acc+163; acc=(acc+a163)%10007 end
do local a164=acc+164; acc=(acc+a164)%10007 end
do local a165=acc+165; acc=(acc+a165)%10007 end
do local a166=acc+166; acc=(acc+a166)%10007 end
do local a167=acc+167; acc=(acc+a167)%10007 end
do local a168=acc+168; acc=(acc+a168)%10007 end
do local a169=acc+169; acc=(acc+a169)%10007 end
do local a170=acc+170; acc=(acc+a170)%10007 end
do local a171=acc+171; acc=(acc+a171)%10007 end
do local a172=acc+172; acc=(acc+a172)%10007 end
do local a173=acc+173; acc=(acc+a173)%10007 end
do local a174=acc+174; acc=(acc+a174)%10007 end
do local a175=acc+175; acc=(acc+a175)%10007 end
do local a176=acc+176; acc=(acc+a176)%10007 end
do local a177=acc+177; acc=(acc+a177)%10007 end
do local a178=acc+178; acc=(acc+a178)%10007 end
do local a179=acc+179; acc=(acc+a179)%10007 end
if c>0 then
do
local b0_0=acc+1
local b0_1=acc+2
local b0_2=acc+3
local b0_3=acc+4
local b0_4=acc+5
local b0_5=acc+6
local b0_6=acc+7
local b0_7=acc+8
local b0_8=acc+9
local b0_9=acc+10
local b0_10=acc+11
local b0_11=acc+12
local b0_12=acc+13
local b0_13=acc+14
local b0_14=acc+15
local b0_15=acc+16
local b0_16=acc+17
local b0_17=acc+18
local b0_18=acc+19
local b0_19=acc+20
local b0_20=acc+21
local b0_21=acc+22
local b0_22=acc+23
local b0_23=acc+24
local b0_24=acc+25
acc=(acc+b0_0+b0_1+b0_2+b0_3+b0_4+b0_5+b0_6+b0_7+b0_8+b0_9+b0_10+b0_11+b0_12+b0_13+b0_14+b0_15+b0_16+b0_17+b0_18+b0_19+b0_20+b0_21+b0_22+b0_23+b0_24)%10007
end
do
local b1_0=acc+1
local b1_1=acc+2
local b1_2=acc+3
local b1_3=acc+4
local b1_4=acc+5
local b1_5=acc+6
local b1_6=acc+7
local b1_7=acc+8
local b1_8=acc+9
local b1_9=acc+10
local b1_10=acc+11
local b1_11=acc+12
local b1_12=acc+13
local b1_13=acc+14
local b1_14=acc+15
local b1_15=acc+16
local b1_16=acc+17
local b1_17=acc+18
local b1_18=acc+19
local b1_19=acc+20
local b1_20=acc+21
local b1_21=acc+22
local b1_22=acc+23
local b1_23=acc+24
local b1_24=acc+25
acc=(acc+b1_0+b1_1+b1_2+b1_3+b1_4+b1_5+b1_6+b1_7+b1_8+b1_9+b1_10+b1_11+b1_12+b1_13+b1_14+b1_15+b1_16+b1_17+b1_18+b1_19+b1_20+b1_21+b1_22+b1_23+b1_24)%10007
end
do
local b2_0=acc+1
local b2_1=acc+2
local b2_2=acc+3
local b2_3=acc+4
local b2_4=acc+5
local b2_5=acc+6
local b2_6=acc+7
local b2_7=acc+8
local b2_8=acc+9
local b2_9=acc+10
local b2_10=acc+11
local b2_11=acc+12
local b2_12=acc+13
local b2_13=acc+14
local b2_14=acc+15
local b2_15=acc+16
local b2_16=acc+17
local b2_17=acc+18
local b2_18=acc+19
local b2_19=acc+20
local b2_20=acc+21
local b2_21=acc+22
local b2_22=acc+23
local b2_23=acc+24
local b2_24=acc+25
acc=(acc+b2_0+b2_1+b2_2+b2_3+b2_4+b2_5+b2_6+b2_7+b2_8+b2_9+b2_10+b2_11+b2_12+b2_13+b2_14+b2_15+b2_16+b2_17+b2_18+b2_19+b2_20+b2_21+b2_22+b2_23+b2_24)%10007
end
do
local b3_0=acc+1
local b3_1=acc+2
local b3_2=acc+3
local b3_3=acc+4
local b3_4=acc+5
local b3_5=acc+6
local b3_6=acc+7
local b3_7=acc+8
local b3_8=acc+9
local b3_9=acc+10
local b3_10=acc+11
local b3_11=acc+12
local b3_12=acc+13
local b3_13=acc+14
local b3_14=acc+15
local b3_15=acc+16
local b3_16=acc+17
local b3_17=acc+18
local b3_18=acc+19
local b3_19=acc+20
local b3_20=acc+21
local b3_21=acc+22
local b3_22=acc+23
local b3_23=acc+24
local b3_24=acc+25
acc=(acc+b3_0+b3_1+b3_2+b3_3+b3_4+b3_5+b3_6+b3_7+b3_8+b3_9+b3_10+b3_11+b3_12+b3_13+b3_14+b3_15+b3_16+b3_17+b3_18+b3_19+b3_20+b3_21+b3_22+b3_23+b3_24)%10007
end
do
local b4_0=acc+1
local b4_1=acc+2
local b4_2=acc+3
local b4_3=acc+4
local b4_4=acc+5
local b4_5=acc+6
local b4_6=acc+7
local b4_7=acc+8
local b4_8=acc+9
local b4_9=acc+10
local b4_10=acc+11
local b4_11=acc+12
local b4_12=acc+13
local b4_13=acc+14
local b4_14=acc+15
local b4_15=acc+16
local b4_16=acc+17
local b4_17=acc+18
local b4_18=acc+19
local b4_19=acc+20
local b4_20=acc+21
local b4_21=acc+22
local b4_22=acc+23
local b4_23=acc+24
local b4_24=acc+25
acc=(acc+b4_0+b4_1+b4_2+b4_3+b4_4+b4_5+b4_6+b4_7+b4_8+b4_9+b4_10+b4_11+b4_12+b4_13+b4_14+b4_15+b4_16+b4_17+b4_18+b4_19+b4_20+b4_21+b4_22+b4_23+b4_24)%10007
end
do
local b5_0=acc+1
local b5_1=acc+2
local b5_2=acc+3
local b5_3=acc+4
local b5_4=acc+5
local b5_5=acc+6
local b5_6=acc+7
local b5_7=acc+8
local b5_8=acc+9
local b5_9=acc+10
local b5_10=acc+11
local b5_11=acc+12
local b5_12=acc+13
local b5_13=acc+14
local b5_14=acc+15
local b5_15=acc+16
local b5_16=acc+17
local b5_17=acc+18
local b5_18=acc+19
local b5_19=acc+20
local b5_20=acc+21
local b5_21=acc+22
local b5_22=acc+23
local b5_23=acc+24
local b5_24=acc+25
acc=(acc+b5_0+b5_1+b5_2+b5_3+b5_4+b5_5+b5_6+b5_7+b5_8+b5_9+b5_10+b5_11+b5_12+b5_13+b5_14+b5_15+b5_16+b5_17+b5_18+b5_19+b5_20+b5_21+b5_22+b5_23+b5_24)%10007
end
do
local b6_0=acc+1
local b6_1=acc+2
local b6_2=acc+3
local b6_3=acc+4
local b6_4=acc+5
local b6_5=acc+6
local b6_6=acc+7
local b6_7=acc+8
local b6_8=acc+9
local b6_9=acc+10
local b6_10=acc+11
local b6_11=acc+12
local b6_12=acc+13
local b6_13=acc+14
local b6_14=acc+15
local b6_15=acc+16
local b6_16=acc+17
local b6_17=acc+18
local b6_18=acc+19
local b6_19=acc+20
local b6_20=acc+21
local b6_21=acc+22
local b6_22=acc+23
local b6_23=acc+24
local b6_24=acc+25
acc=(acc+b6_0+b6_1+b6_2+b6_3+b6_4+b6_5+b6_6+b6_7+b6_8+b6_9+b6_10+b6_11+b6_12+b6_13+b6_14+b6_15+b6_16+b6_17+b6_18+b6_19+b6_20+b6_21+b6_22+b6_23+b6_24)%10007
end
do
local b7_0=acc+1
local b7_1=acc+2
local b7_2=acc+3
local b7_3=acc+4
local b7_4=acc+5
local b7_5=acc+6
local b7_6=acc+7
local b7_7=acc+8
local b7_8=acc+9
local b7_9=acc+10
local b7_10=acc+11
local b7_11=acc+12
local b7_12=acc+13
local b7_13=acc+14
local b7_14=acc+15
local b7_15=acc+16
local b7_16=acc+17
local b7_17=acc+18
local b7_18=acc+19
local b7_19=acc+20
local b7_20=acc+21
local b7_21=acc+22
local b7_22=acc+23
local b7_23=acc+24
local b7_24=acc+25
acc=(acc+b7_0+b7_1+b7_2+b7_3+b7_4+b7_5+b7_6+b7_7+b7_8+b7_9+b7_10+b7_11+b7_12+b7_13+b7_14+b7_15+b7_16+b7_17+b7_18+b7_19+b7_20+b7_21+b7_22+b7_23+b7_24)%10007
end
do
local b8_0=acc+1
local b8_1=acc+2
local b8_2=acc+3
local b8_3=acc+4
local b8_4=acc+5
local b8_5=acc+6
local b8_6=acc+7
local b8_7=acc+8
local b8_8=acc+9
local b8_9=acc+10
local b8_10=acc+11
local b8_11=acc+12
local b8_12=acc+13
local b8_13=acc+14
local b8_14=acc+15
local b8_15=acc+16
local b8_16=acc+17
local b8_17=acc+18
local b8_18=acc+19
local b8_19=acc+20
local b8_20=acc+21
local b8_21=acc+22
local b8_22=acc+23
local b8_23=acc+24
local b8_24=acc+25
acc=(acc+b8_0+b8_1+b8_2+b8_3+b8_4+b8_5+b8_6+b8_7+b8_8+b8_9+b8_10+b8_11+b8_12+b8_13+b8_14+b8_15+b8_16+b8_17+b8_18+b8_19+b8_20+b8_21+b8_22+b8_23+b8_24)%10007
end
do
local b9_0=acc+1
local b9_1=acc+2
local b9_2=acc+3
local b9_3=acc+4
local b9_4=acc+5
local b9_5=acc+6
local b9_6=acc+7
local b9_7=acc+8
local b9_8=acc+9
local b9_9=acc+10
local b9_10=acc+11
local b9_11=acc+12
local b9_12=acc+13
local b9_13=acc+14
local b9_14=acc+15
local b9_15=acc+16
local b9_16=acc+17
local b9_17=acc+18
local b9_18=acc+19
local b9_19=acc+20
local b9_20=acc+21
local b9_21=acc+22
local b9_22=acc+23
local b9_23=acc+24
local b9_24=acc+25
acc=(acc+b9_0+b9_1+b9_2+b9_3+b9_4+b9_5+b9_6+b9_7+b9_8+b9_9+b9_10+b9_11+b9_12+b9_13+b9_14+b9_15+b9_16+b9_17+b9_18+b9_19+b9_20+b9_21+b9_22+b9_23+b9_24)%10007
end
do
local b10_0=acc+1
local b10_1=acc+2
local b10_2=acc+3
local b10_3=acc+4
local b10_4=acc+5
local b10_5=acc+6
local b10_6=acc+7
local b10_7=acc+8
local b10_8=acc+9
local b10_9=acc+10
local b10_10=acc+11
local b10_11=acc+12
local b10_12=acc+13
local b10_13=acc+14
local b10_14=acc+15
local b10_15=acc+16
local b10_16=acc+17
local b10_17=acc+18
local b10_18=acc+19
local b10_19=acc+20
local b10_20=acc+21
local b10_21=acc+22
local b10_22=acc+23
local b10_23=acc+24
local b10_24=acc+25
acc=(acc+b10_0+b10_1+b10_2+b10_3+b10_4+b10_5+b10_6+b10_7+b10_8+b10_9+b10_10+b10_11+b10_12+b10_13+b10_14+b10_15+b10_16+b10_17+b10_18+b10_19+b10_20+b10_21+b10_22+b10_23+b10_24)%10007
end
do
local b11_0=acc+1
local b11_1=acc+2
local b11_2=acc+3
local b11_3=acc+4
local b11_4=acc+5
local b11_5=acc+6
local b11_6=acc+7
local b11_7=acc+8
local b11_8=acc+9
local b11_9=acc+10
local b11_10=acc+11
local b11_11=acc+12
local b11_12=acc+13
local b11_13=acc+14
local b11_14=acc+15
local b11_15=acc+16
local b11_16=acc+17
local b11_17=acc+18
local b11_18=acc+19
local b11_19=acc+20
local b11_20=acc+21
local b11_21=acc+22
local b11_22=acc+23
local b11_23=acc+24
local b11_24=acc+25
acc=(acc+b11_0+b11_1+b11_2+b11_3+b11_4+b11_5+b11_6+b11_7+b11_8+b11_9+b11_10+b11_11+b11_12+b11_13+b11_14+b11_15+b11_16+b11_17+b11_18+b11_19+b11_20+b11_21+b11_22+b11_23+b11_24)%10007
end
end
print(acc)
--== R060_string_escapes_ascii_control_classes
-- found by fuzz_r3b (all builds): fmtString escaped '%c' bytes, which are locale dependent (this VM: 0-31, 127-159,
-- 173), so a valid UTF-8 constant like "\u{20AC}" (E2 82 AC) was printed with its 0x82 byte escaped: the
-- output was not valid UTF-8. v16j: explicit ASCII control classes.
local s = "\u{20AC}"
print(#s, s == "\226\130\172", string.byte(s, 1, -1))
local t = {"\u{80}\u{9F}\u{AD}", "a\0b\127c", "\xC3\xA9t\xC3\xA9", "\xFF\xFE"}
for _, s in t do print(#s, string.byte(s, 1, -1)) end
--== R061_identifiers_are_ascii_only
-- found by fuzz_r3b (all builds): isIdent / sanitize used %a / %w (locale dependent), so table keys "\xff" and
-- "\xe9" were printed as identifiers (`{\xff = 1}`, `tbl.\xe9`): recompile error. v16j: ASCII classes.
local t = {["\xff"] = 1}
t["\xe9"] = 2
print(t["\xff"], t["\xe9"])
local u = {["caf\xc3\xa9"] = 3, ["na\xefve"] = 4}
print(u["caf\xc3\xa9"], u["na\xefve"])
--== R062a_padding_preserves_underscore
-- v16j: hash padding never overwrites constructor keys (fuzz_r3b B3; all builds) (orig. CTOR_H01_padding_preserves_underscore)

-- v16j: a split constructor's trailing `_ = nil` padding erased its real `_` field (R3B_B3).
local D = {1, 2, 3}
local g1, g3 = D[1], D[3]
local function h10(a, b)
	local t = {a, b, a + b}
	return #t + t[2]
end
local function h15(a)
	return a % 2 == 1
end
local t = {a = 1, _ = g1, {h15(g1) and g3 or h10(g3, 5)}, f = "a"}
print(t._, t.f, #t)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R062b_padding_avoids_other_constant_keys
-- v16j: hash padding never overwrites constructor keys (fuzz_r3b B3; all builds) (orig. CTOR_H02_padding_avoids_other_constant_keys)

-- v16j: padding must also avoid `_1`, `_2`, and a named padding-like key, not just `_`.
local D = {1, 2, 3}
local g1, g3 = D[1], D[3]
local function h10(a, b)
	local t = {a, b, a + b}
	return #t + t[2]
end
local function h15(a)
	return a % 2 == 1
end
local t = {_ = g1, _1 = g3, _2 = g1, __pad = g3, {h15(g1) and g3 or h10(g3, 5)}, f = "a"}
print(t._, t._1, t._2, t.__pad, t.f, #t)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R062c_padding_dynamic_key
-- v16j: hash padding never overwrites constructor keys (fuzz_r3b B3; all builds) (orig. CTOR_H03_padding_dynamic_key)

-- v16j: no statically chosen string can be assumed disjoint from a computed constructor key.
local D = {1, 2, 3}
local g1, g3 = D[1], D[3]
local k = string.char(95)
local function h10(a, b)
	local t = {a, b, a + b}
	return #t + t[2]
end
local function h15(a)
	return a % 2 == 1
end
local t = {a = 1, [k] = g1, {h15(g1) and g3 or h10(g3, 5)}, f = "a"}
print(t[k], t.f, #t)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R062d_padding_later_store_and_nil
-- v16j: hash padding never overwrites constructor keys (fuzz_r3b B3; all builds) (orig. CTOR_H04_padding_later_store_and_nil)

-- v16j: padding must neither erase an existing field nor become a visible key; split stores still win.
local D = {1, 2, 3}
local g1, g3 = D[1], D[3]
local function h10(a, b)
	local t = {a, b, a + b}
	return #t + t[2]
end
local function h15(a)
	return a % 2 == 1
end
local t = {_ = g1, dead = nil, {h15(g1) and g3 or h10(g3, 5)}, _1 = g3, f = "a"}
t._ = nil
t._2 = 9
print(t._, t._1, t._2, t.dead, t.f, #t)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R062e_padding_dynamic_table_key
-- v16j: hash padding never overwrites constructor keys (fuzz_r3b B3; all builds) (orig. CTOR_H05_padding_dynamic_table_key)

-- v16j: identity-valued padding is not a visible key and cannot alias a real table-valued key.
local D = {1, 2, 3}
local g1, g3 = D[1], D[3]
local k = {}
local function h10(a, b)
	local t = {a, b, a + b}
	return #t + t[2]
end
local function h15(a)
	return a % 2 == 1
end
local t = {a = 1, [k] = g1, {h15(g1) and g3 or h10(g3, 5)}, f = "a"}
print(t[k], t.f, #t)
local n, tables = 0, 0
for key in next, t do
	n += 1
	if type(key) == "table" then tables += 1 end
end
print(n, tables)
--== R062f_padding_multiple_hash_slots
-- v16j: hash padding never overwrites constructor keys (fuzz_r3b B3; all builds) (orig. CTOR_H06_padding_multiple_hash_slots)

-- v16j: several fresh nil-valued padding keys must preserve allocation through subsequent split stores.
local D = {1, 2, 3}
local g1, g3 = D[1], D[3]
local k = string.char(95)
local function h10(a, b)
	local t = {a, b, a + b}
	return #t + t[2]
end
local function h15(a)
	return a % 2 == 1
end
local t = {[k] = g1, nil, nil, h15(g1) and g3 or h10(g3, 5), a = 1, b = 2, c = 3, d = 4, e = 5, f = 6}
print(t[k], #t)
t[5] = 5
print(#t, t[1], t[2], t[3], t[5], t.a, t.f)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R063a_unrolled_holes
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A01_unrolled_holes)

-- v16j: O2 predicts an array of four slots, even though the unrolled loop only writes 1 and 3 (R3B_B4).
local t = {}
for i = 1, 4 do
	if i % 2 ~= 0 then t[i] = i end
end
print(#t, t[1], t[2], t[3], t[4])
local n, sum = 0, 0
for k, v in next, t do n += 1 sum += k + v end
print(n, sum)
--== R063b_unrolled_stride_two
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A02_unrolled_stride_two)

-- v16j: a non-unit unrolled loop still predicts capacity from its bound, not its number of stores.
local t = {}
for i = 1, 6, 2 do t[i] = i end
print(#t, t[1], t[3], t[5], t[6])
local n, sum = 0, 0
for k, v in next, t do n += 1 sum += k + v end
print(n, sum)
--== R063c_unrolled_stride_three
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A03_unrolled_stride_three)

-- v16j: preserve predicted capacity with a different bound/stride and a missing final slot.
local t = {}
for i = 1, 8, 3 do t[i] = i end
print(#t, t[1], t[4], t[7], t[8])
local n, sum = 0, 0
for k, v in next, t do n += 1 sum += k + v end
print(n, sum)
--== R063d_unrolled_nil_stores
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A04_unrolled_nil_stores)

-- v16j: nil stores belong to the allocation history too; positional nil padding cannot follow folded [1].
local t = {}
for i = 1, 6 do
	if i % 2 == 0 then t[i] = nil else t[i] = i end
end
print(#t, t[1], t[2], t[3], t[5], t[6])
local n, sum = 0, 0
for k, v in next, t do n += 1 sum += k + v end
print(n, sum)
--== R063e_unrolled_descending
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A05_unrolled_descending)

-- v16j: out-of-order stores are not the leading [1], [2], ... sequence predicted for a keyed constructor.
local t = {}
for i = 6, 1, -2 do t[i] = i end
print(#t, t[1], t[2], t[4], t[6])
local n, sum = 0, 0
for k, v in next, t do n += 1 sum += k + v end
print(n, sum)
--== R063f_unrolled_prefix_then_gap
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A06_unrolled_prefix_then_gap)

-- v16j: even a valid leading prefix cannot be folded when the final constructor would underallocate.
local t = {}
for i = 1, 6 do
	if i < 3 or i == 5 then t[i] = i end
end
print(#t, t[1], t[2], t[3], t[5], t[6])
local n, sum = 0, 0
for k, v in next, t do n += 1 sum += k + v end
print(n, sum)
--== R063g_unrolled_even_then_growth
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A07_unrolled_even_then_growth)

-- v16j: later hash stores and numeric growth expose allocation differences after the unrolled loop.
local t = {}
for i = 1, 4 do
	if i % 2 == 0 then t[i] = i end
end
print(#t)
t.a = 1
t.b = 2
t[7] = 7
print(#t, t[2], t[4], t[7], t.a, t.b)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R063h_keyed_prefix_control
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A08_keyed_prefix_control)

-- v16j: ordinary consecutive keyed constructors and nil-valued prefix entries retain their allocation.
local x = ...
local t = {[1] = 7, [2] = nil, [3] = 3, k = x}
print(#t, t[1], t[2], t[3], t.k)
t[5] = 5
print(#t)
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R063i_unrolled_three_slots
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A09_unrolled_three_slots)

-- v16j: three unrolled iterations, with a middle hole and no final padding slot.
local t = {}
for i = 1, 3 do
	if i ~= 2 then t[i] = i end
end
print(#t, t[1], t[2], t[3])
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R063j_unrolled_four_nil_writes
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A10_unrolled_four_nil_writes)

-- v16j: all four stores can fold only as a complete consecutive keyed sequence, including nil writes.
local t = {}
for i = 1, 4 do
	if i % 2 == 0 then t[i] = nil else t[i] = i end
end
print(#t, t[1], t[2], t[3], t[4])
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R063k_unrolled_short_prefix
-- v16j: keyed stores folded into a constructor only if Luau predicts the same allocation (fuzz_r3b B4; all builds) (orig. CTOR_A11_unrolled_short_prefix)

-- v16j: a consecutive but incomplete prefix still needs the original four-slot allocation.
local t = {}
for i = 1, 4 do
	if i <= 2 then t[i] = i end
end
t[4] = 4
print(#t, t[1], t[2], t[3], t[4])
local n = 0
for _ in next, t do n += 1 end
print(n)
--== R064a_dead_call_else
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V01_dead_call_else)

-- v16j: CALL's one result is overwritten by the inlined callee; it must not vanish with the region (R3B_B7).
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, print("extra"))
print(v)
--== R064b_dead_call_then
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V02_dead_call_then)

-- v16j: the same dead-result call must be retained in the taken branch, without making it eager.
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if not c then h(2, g or 1, print("then")) else 1
print(v)
--== R064c_dead_calls_both_branches
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V03_dead_calls_both_branches)

-- v16j: exercise both arms of the same region and preserve each arm's ordered extra arguments.
local function h(a, b)
	return a * 3 + b
end
local function f(c, g)
	return if c then h(2, g or 1, print("then-1"), print("then-2")) else h(3, g or 2, print("else-1"), print("else-2"))
end
print(f(true, nil))
print(f(false, nil))
--== R064d_dead_calls_nested
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V04_dead_calls_nested)

-- v16j: inner region collapse must not hide a discarded call from an enclosing region.
local function h(a, b)
	return a * 3 + b
end
local function f(c, d, g)
	return if c then (if d then h(2, g or 1, print("inner-then")) else h(3, g or 2, print("inner-else"))) else h(4, g or 3, print("outer-else"))
end
print(f(true, true, nil))
print(f(true, false, nil))
print(f(false, true, nil))
--== R064e_dead_metamethod_arithmetic
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V05_dead_metamethod_arithmetic)

-- v16j: dead arithmetic results may run metamethods; rejecting only dead CALL instructions is insufficient.
local o = setmetatable({}, {__add = function() print("add") return 10 end})
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, o + 1)
print(v)
--== R064f_dead_calls_each_arm_in_loop
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V10_dead_calls_each_arm_in_loop)

-- v16j: both arms execute in the defining prototype, where the helper cannot be recovered as an outer call.
local g = ...
local function h(a, b)
	return a * 3 + b
end
for i = 1, 2 do
	local v = if i == 1 then h(2, g or 1, print("then")) else h(3, g or 2, print("else"))
	print(v)
end
--== R064g_nested_dead_calls_in_loop
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V11_nested_dead_calls_in_loop)

-- v16j: execute all three nested arms without relying on child-prototype de-inlining.
local g = ...
local function h(a, b)
	return a * 3 + b
end
for i = 1, 3 do
	local v = if i < 3 then (if i == 1 then h(2, g or 1, print("a")) else h(3, g or 2, print("b"))) else h(4, g or 3, print("c"))
	print(v)
end
--== R064h_dead_comparison_metamethod
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V12_dead_comparison_metamethod)

-- v16j: a comparison first collapses to a pseudo value, then its dead result must block an outer collapse.
local mt = {__lt = function() print("lt") return true end}
local a, b = setmetatable({}, mt), setmetatable({}, mt)
local c, g = ...
local function h(x, y)
	return x * 3 + y
end
local v = if c then 1 else h(2, g or 1, a < b)
print(v)
--== R064i_live_effects_keep_order
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V13_live_effects_keep_order)

-- v16j: retaining all effects is insufficient if an inlined helper consumes its arguments in reverse order.
local o = setmetatable({}, {__index = function(_, k) print(k) return if k == "a" then 1 else 2 end})
local c, g = ...
local function h(a, b)
	return b - a
end
local v = if c then 1 else h(o.a, o.b) + (g or 0)
print(v)
--== R064j_dead_metamethod_index
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V06_dead_metamethod_index)

-- v16j: indexing a missing field still calls __index when the result is overwritten.
local o = setmetatable({}, {__index = function(_, k) print("index", k) return 10 end})
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, o.missing)
print(v)
--== R064k_dead_metamethod_length_unary
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V07_dead_metamethod_length_unary)

-- v16j: both unary operations are effects and must retain their original evaluation order.
local o = setmetatable({}, {
	__len = function() print("len") return 10 end,
	__unm = function() print("unm") return 20 end,
})
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, #o, -o)
print(v)
--== R064l_dead_metamethod_concat
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V08_dead_metamethod_concat)

-- v16j: concatenation can call __concat even when its value is dead.
local o = setmetatable({}, {__concat = function() print("concat") return "x" end})
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, o .. "!")
print(v)
--== R064m_dead_effect_error
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V09_dead_effect_error)

-- v16j: a discarded extra argument may throw; the inlined result must not bypass that error.
local o = setmetatable({}, {__add = function() print("before-error") error("dead-effect", 0) end})
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, o + 1)
print(v)
--== R064n_dead_first_argument
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V14_dead_first_argument)

-- v16j: the ignored argument of a constant-return helper may reuse the region's target register.
local c = ...
local function h(a)
	return 7
end
local v = if c then 1 else h(print("ignored"))
print(v)
--== R064o_live_calls_keep_order
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V15_live_calls_keep_order)

-- v16j: two live calls must stay in argument order even when the inlined return uses them in reverse.
function ctor_effect(k)
	print(k)
	return if k == "a" then 1 else 2
end
local c, g = ...
local function h(a, b)
	return b - a
end
local v = if c then 1 else h(ctor_effect("a"), ctor_effect("b")) + (g or 0)
print(v)
--== R064p_dead_invalid_constructor_key
-- v16j: value regions never drop or reorder effects (fuzz_r3b B7; all builds) (orig. CTOR_V16_dead_invalid_constructor_key)

-- v16j: a discarded table value can still throw for an invalid key, even when its entries are otherwise pure.
local c, g = ...
local function h(a, b)
	return a * 3 + b
end
local v = if c then 1 else h(2, g or 1, {[g] = 1})
print(v)
--== R065a_B1a_deinlined_outer_local_function_not_declared
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. R3B_B1a_deinlined_outer_local_function_not_declared)

-- O2g0: h's sole local use is inside an and-region; retain its declaration for main's de-inlined call.
local x, y = ...
local function h(a, b)
	return a * 2 + b
end
local v = x and h(x, y)
local function main(a, b)
	return h(a, b) + 1
end
print(v, pcall(main, 1, 2))
--== R065b_B1b_deinlined_outer_local_function_stale_register_binding
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. R3B_B1b_deinlined_outer_local_function_stale_register_binding)

-- O2g0: h reuses the register of V's inlined argument; the nested call must not bind to that old number.
local D = {5, 6}
local ID = 0
local function V(n)
	ID += 1
	return {n = n}
end
local o = V(D[2])
local function h(a, b)
	return a * 2 + b
end
local v = D[1] and h(D[1], D[2])
local function main(a, b)
	return h(a, b) + 1
end
print(v, o.n, pcall(main, 1, 2))
--== R065c_only_nested_uses
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI03_only_nested_uses)

-- All original calls of h disappear under O2 inlining; its restored nested calls still need one local function.
local function h(a, b)
	return a * 3 + b
end
local function main(a, b)
	return h(a, b) + h(b, a)
end
print(pcall(main, 2, 5))
--== R065d_register_reused_after_escape
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI04_register_reused_after_escape)

-- A later web reuses h's register after the nested closure escapes. Keep the inline body, including in dispatch.
local F = {}
do
	local function h(a, b)
		return a * 7 + b
	end
	F[1] = function(a, b)
		return h(a, b) + 1
	end
end
do
	local n = 99
	print(n, n + 1)
end
print(F[1](2, 3), F[1](4, 5))
--== R065e_shadowed_outer_name
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI05_shadowed_outer_name)

-- A nearer parameter named h must not shadow the restored reference to the enclosing h's exact definition.
local x, y = ...
local function h(a, b)
	return a * 2 + b
end
local v = x and h(x, y)
local function middle(h)
	local function child(a, b)
		return a * 2 + b + 1
	end
	return child, h
end
local ok, f, shadow = pcall(middle, 99)
print(v, ok, shadow, f(3, 4))
--== R065f_three_enclosing_levels
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI06_three_enclosing_levels)

-- The leaf has no bytecode capture of h; resolve its synthetic reference through three distinct creators.
local x, y = ...
local function h(a, b)
	return a * 5 + b
end
local v = x and h(x, y)
local function level1()
	local function level2()
		return function(a, b)
			return h(a, b) + 1
		end
	end
	return level2
end
local ok1, f = pcall(level1)
local ok2, g = pcall(f)
print(v, ok1, ok2, g(2, 3))
--== R065g_several_nested_users
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI07_several_nested_users)

-- Multiple nested functions must share the same retained closure, not independently infer a register name.
local x, y = ...
local function h(a, b)
	return a * 2 + b
end
local v = x and h(x, y)
local function first(a, b)
	return h(a, b) + 1
end
local function second(a, b)
	return h(b, a) + 2
end
local function third(a, b)
	local function inner(c, d)
		return h(c, d) + 3
	end
	return pcall(inner, a, b)
end
print(v, pcall(first, 1, 2))
print(pcall(second, 1, 2))
print(pcall(third, 1, 2))
--== R065h_definition_after_captured_old_web
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI08_definition_after_captured_old_web)

-- A by-value captured number occupied the closure register earlier; retaining h must preserve both bindings.
local data = {7, 9}
local old
do
	local number = data[1]
	old = function()
		return number
	end
end
local function h(a, b)
	return a * 2 + b
end
local v = data[1] and h(data[1], data[2])
local function main(a, b)
	return h(a, b) + 1
end
print(old(), v, pcall(main, 1, 2))
--== R065i_definition_inside_branch
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI09_definition_inside_branch)

-- A retained closure and its nested user share a conditional scope; false paths must not execute either.
local function outer(flag, x, y)
	if flag then
		local function h(a, b)
			return a * 2 + b
		end
		local v = x and h(x, y)
		print(v)
		return function(a, b)
			return h(a, b) + 1
		end
	end
end
local _, f = pcall(outer, true, 2, 3)
print(f(4, 5), pcall(outer, false, 2, 3))
--== R065j_non_dominating_definition
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI10_non_dominating_definition)

-- A coincidentally matching helper in a bypassed branch is not available at the returned closure's creation.
local function outer(flag, ...)
	if flag then
		local a, b, c, d = ...
		local function h(x, y)
			return x * 2 + y
		end
		print(a, b, c, d, type(h))
	end
	return function(a, b)
		return a * 2 + b + 1
	end
end
local f = outer(false, 1, 2, 3, 4)
local g = outer(true, 5, 6, 7, 8)
print(f(2, 3), g(4, 5))
--== R065k_definition_outside_printed_scope
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI11_definition_outside_printed_scope)

-- Dominance alone is not lexical scope: structured printing must refuse an unbound match, never emit __outer.
-- The dispatch printer may safely retain it because its register local outlives the defining block.
local function outer(flag, ...)
	if flag then
		local a, b, c, d = ...
		local function h(x, y)
			return x * 2 + y
		end
		print(a, b, c, d, type(h))
	else
		return
	end
	return function(a, b)
		return a * 2 + b + 1
	end
end
local f = outer(true, 1, 2, 3, 4)
print(f(2, 3), outer(false))
--== R065l_ref_capture_can_replace_function
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI12_ref_capture_can_replace_function)

-- A register written once can still be changed through an upvalue. Do not call that mutable candidate.
local function h(a, b)
	return a * 2 + b
end
local function reset()
	h = 99
end
local function main(a, b)
	return a * 2 + b + 1
end
print(pcall(reset))
print(pcall(main, 1, 2))
--== R065m_recreated_closure_in_loop
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI13_recreated_closure_in_loop)

-- A closure definition covered by a back-edge has no single stable enclosing binding; retain the inline body.
local F = {}
for i = 1, 4 do
	local function h(a, b)
		return a * 2 + b
	end
	F[i] = function(a, b)
		return h(a, b) + i
	end
end
print(F[1](2, 3), F[2](2, 3), F[3](2, 3), F[4](2, 3))
--== R065n_two_same_register_definitions
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI14_two_same_register_definitions)

-- Two disjoint scopes define different h functions; escaping nested users must retain their own meanings.
local F = {}
do
	local function h(a, b)
		return a * 2 + b
	end
	F[1] = function(a, b)
		return h(a, b) + 1
	end
end
do
	local function h(a, b)
		return a * 5 + b
	end
	F[2] = function(a, b)
		return h(a, b) + 2
	end
end
print(F[1](2, 3), F[2](2, 3))
--== R065o_function_defined_after_creator
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI15_function_defined_after_creator)

-- Matching code in an earlier-created function cannot refer to a helper that does not exist at its creation.
local function before(a, b)
	return a * 2 + b + 1
end
local function h(a, b)
	return a * 2 + b
end
local x, y = ...
local v = x and h(x, y)
print(v, pcall(before, 2, 3))
--== R065p_multiple_creator_sites
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI16_multiple_creator_sites)

-- Repeated runtime creations at the same bytecode site must all refer to the same retained enclosing function.
local F = {}
local x, y = ...
local function h(a, b)
	return a * 2 + b
end
local v = x and h(x, y)
for i = 1, 3 do
	F[i] = function(a, b)
		return h(a, b) + 1
	end
end
print(v, F[1](1, 2), F[2](2, 3), F[3](3, 4))
--== R065q_separate_instances_of_enclosing_function
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI17_separate_instances_of_enclosing_function)

-- Each invocation of the same outer proto must give its returned nested closure the right lexical binding.
local F = {}
for i = 1, 3 do
	F[i] = function(x, y)
		local function h(a, b)
			return a * 2 + b
		end
		local v = x and h(x, y)
		return v, function(a, b)
			return h(a, b) + 1
		end
	end
end
for i = 1, 3 do
	local ok, v, f = pcall(F[i], i, i + 1)
	print(ok, v, f(i + 2, i + 3))
end
--== R065r_mutable_candidate_also_captured
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI18_mutable_candidate_also_captured)

-- The same unsafe helper may be discovered through a real upvalue rather than outerlocal; reject both routes.
local function h(a, b)
	return a * 2 + b
end
local function reset()
	h = 99
end
local function main(flag, a, b)
	if flag then
		return h(a, b)
	end
	return a * 2 + b + 1
end
print(pcall(reset))
print(pcall(main, false, 1, 2))
--== R065s_mutable_candidate_in_defining_function
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI19_mutable_candidate_in_defining_function)

-- The immutable-binding rule also applies to a local match: SETUPVAL can replace h without a register write.
local function h(a, b)
	return a * 2 + b
end
local function reset()
	h = 99
end
local a, b = ...
a, b = a or 1, b or 2
print(pcall(reset))
print(a * 2 + b + 1)
--== R065t_multiple_bytecode_creators
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI20_multiple_bytecode_creators)

-- O2 duplicates the leaf proto into two inlined factory calls, in addition to the factory's own creation site.
-- There is no unique creator chain: conservatively leave the leaf body inlined.
local function h(a, b)
	return a * 2 + b
end
local function factory()
	return function(a, b)
		return h(a, b) + 1
	end
end
local f, g = factory(), factory()
print(f(2, 3), g(4, 5))
--== R065u_separate_printing_contexts
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI21_separate_printing_contexts)

-- Inlining factory prints the same outer proto twice. Its definition map must be local to each printing context.
local function factory()
	return function(x, y)
		local function h(a, b)
			return a * 2 + b
		end
		local v = x and h(x, y)
		print(v)
		return function(a, b)
			return h(a, b) + 1
		end
	end
end
local f, g = factory(), factory()
local ok1, child1 = pcall(f, 2, 3)
local ok2, child2 = pcall(g, 4, 5)
print(ok1, ok2, child1(6, 7), child2(8, 9))
--== R065v_closure_definition_in_constructor_value_region
-- v16j: de-inlined calls to enclosing local functions (fuzz_r3b B1a/B1b; v16 only) (orig. RDI22_closure_definition_in_constructor_value_region)

-- At g0 the leaf's matching arithmetic is reified as an outerlocal call. The whole if-branch is otherwise a
-- value region that consumes h into a constructor IIFE; retain its declaration and its restored nested call.
--@ configs: O2g0
--@ present: return fn2(
--@ absent: (function(
--@ absent: __outer
local function choose(flag, x, y)
	local result
	if flag then
		local function h(a, b)
			return a * 2 + b
		end
		result = {h(x, y), function(a, b)
			return a * 2 + b + 1
		end}
	end
	return result
end
local ok, result = pcall(choose, true, 2, 3)
print(ok, result[1], result[2](4, 5), pcall(choose, false, 2, 3))
--== R066_RD001_protected_iter
-- R3A2_001 (fuzz_r3a2 family protected-iterator, e.g. seed 12; forced mode, every build): generalized iteration
-- uses the object's ACTUAL metatable. The state machine used getmetatable(), which returns the __metatable field
-- (false here): it then traversed the empty table with next and returned nothing instead of 1.
for key in setmetatable({}, {
	__iter = function() return next, {1} end,
	__metatable = false,
}) do
	return key
end

--== R066_RD001_protected_iter_spoof
-- R3A2_001 variant: a table-valued __metatable is a decoy; the state machine called the decoy's __iter (2).
local meta = {
	__iter = function() return next, {1} end,
	__metatable = {__iter = function() return next, {2} end},
}
for _, value in setmetatable({}, meta) do
	return value
end

--== R066_RD001_protected_iter_string_lock
-- Protected metatable (__metatable = "locked") with a stateful generator: the state machine runs the real loop
-- in a coroutine, so the generator, its state and control values are exactly the VM's.
local log = {}
local function step(state, key)
	table.insert(log, tostring(state) .. ":" .. tostring(key))
	key = (key or 0) + 1
	if key <= 3 then
		return key, key * 10, key * 100
	end
end
local obj = setmetatable({}, {
	__iter = function(self)
		table.insert(log, "iter")
		return step, "S"
	end,
	__metatable = "locked",
})
local total = 0
for k, v, w in obj, "ignored", "ignored too" do
	total += k + v + w
	if k == 2 then
		table.insert(log, "body2")
	end
end
print(total, table.concat(log, " "))

--== R066_RD002_inherited_iter_lookup
-- R3A2_002 (family inherited-metatable-lookup, e.g. seed 13): the VM looks __iter up RAWLY in the metatable; the
-- metatable's own __index must not run. The state machine read mt.__iter and printed "lookup".
local meta = setmetatable({}, {__index = function() print("lookup") end})
for _ in setmetatable({}, meta) do end
local n = 0
for k, v in setmetatable({4, 5}, setmetatable({}, {__index = function(_, key)
	print("index", key)
	return function() return next, {9} end
end})) do
	n += k * v
end
print(n)

--== R066_RD003_callable_iterator
-- R3A2_003 (family callable-iterator, e.g. seed 14): a table whose metatable has __call (and no __iter) is called
-- every step like a function; the state machine traversed the empty table instead.
for key in setmetatable({}, {__call = function() return 1 end}) do
	return key
end

--== R066_RD003_callable_iterator_state
-- __call receives the object, then the loop's state and control values (2nd and 3rd value of the list).
local log = {}
local n = 0
local obj = setmetatable({}, {__call = function(self, s, c)
	n += 1
	table.insert(log, tostring(s) .. ":" .. tostring(c))
	if n < 3 then
		return n, n * 10
	end
end})
for k, v in obj, "S", "C" do
	table.insert(log, k .. "," .. v)
end
print(table.concat(log, " "))

--== R066_RD004_iter_results
-- __iter is called once with the object; its three results replace the whole expression list (the 2nd and 3rd
-- values written in the loop are discarded); a generator that ignores them sees __iter's state/control.
local log = {}
local obj = setmetatable({}, {__iter = function(o)
	table.insert(log, "iter")
	return function(s, c)
		table.insert(log, tostring(s) .. ":" .. tostring(c))
		if not c then
			return 1, 2
		end
	end
end})
for k, v in obj, "S", "C" do
	table.insert(log, k .. "," .. v)
end
print(table.concat(log, " "))

--== R066_RD004_iter_returns_nil
-- __iter returning no generator is the VM's "attempt to call a nil value" (raised before the first step).
local hits = 0
local ok, err = pcall(function()
	for k in setmetatable({}, {__iter = function() hits += 1 end}) do
		hits += 100
	end
end)
print(ok, (string.gsub(tostring(err), "^[^\n]-:%d+: ", "")), hits)

--== R066_RD004_iterate_over_errors
-- Values that are neither functions nor iterable tables raise "attempt to iterate over a <type> value".
local function try(x)
	local ok, err = pcall(function()
		for k in x do
			return k
		end
	end)
	return ok, (string.gsub(tostring(err), "^[^\n]-:%d+: ", ""))
end
print(try(5))
print(try(nil))
print(try("abc"))
print(try(true))
print(try(newproxy(false)))

--== R066_RD004_userdata_iter
-- userdata iterate through their metatable's __iter (a plain Luau program cannot read it reliably).
local u = newproxy(true)
getmetatable(u).__iter = function(o)
	return next, {11, 12}
end
local s = 0
for k, v in u do
	s += k * v
end
local p = newproxy(true)
getmetatable(p).__call = function(self, st, c)
	c = (c or 0) + 1
	if c <= 2 then
		return c
	end
end
for k in p do
	s += k
end
print(s)

--== R066_RD004_pairs_nonfunction
-- `for .. in pairs(x)` compiles to FORGPREP_NEXT, which (outside a sandbox's safe environment) only accepts a
-- function: a replaced `pairs` that returns the table itself is an error even with __iter.
_G.pairs = function(t)
	return t
end
local ok, err = pcall(function()
	for k, v in pairs(setmetatable({}, {__iter = function() return next, {7} end})) do
		print(k, v)
	end
end)
print(ok, (string.gsub(tostring(err), "^[^\n]-:%d+: ", "")))

--== R066_RD004_many_variables
-- Generic for with more variables than the generator returns: the rest are nil (builtin traversal too).
for a, b, c, d in setmetatable({}, {__iter = function()
	local i = 0
	return function()
		i += 1
		if i < 3 then
			return i, i + 1, i + 2, i + 3
		end
	end
end}) do
	print(a, b, c, d)
end
for a, b, c in {5, 6} do
	print(a, b, c)
end
for a, b, c in setmetatable({7, 8}, {}) do
	print(a, b, c)
end

--== R066_RD004_builtin_traversal_rehash
-- Builtin traversal of a table (no __iter / __call) is not `next`: inserting keys during the loop rehashes the
-- table; the VM continues by position, while next(t, k) for a key that was removed fails. The state machine
-- iterated with next.
local t = {a = 1, b = 2, c = 3}
local out = {}
local ok = pcall(function()
	for k, v in t do
		table.insert(out, k)
		t[k] = nil
		t[k .. "x"] = v
		if #out > 20 then
			break
		end
	end
end)
print(table.concat(out, ","), ok)

--== R066_RD004_iter_global_next_replaced
-- The state machine must not depend on the global `next` (the program may replace it).
next = 5
local s = 0
for k, v in {10, 20} do
	s += k * v
end
print(s)

--== R066_RD005_numeric_string_start
-- R3A2_004 (family numeric-for-coercion, e.g. seed 15): FORNPREP converts numeric strings (initial value, limit,
-- step) before the first comparison. The state machine compared the string: "attempt to compare string <= number".
for i = "1", 1 do print(i) end

--== R066_RD005_numeric_string_limit
-- R3A2_004 variant: limit.
for i = 1, "1" do print(i) end

--== R066_RD005_numeric_string_step
-- R3A2_004 variant: step.
for i = 1, 1, "1" do print(i) end

--== R066_RD005_numeric_coercion_values
-- The loop variable is the converted number; hex / exponent / spaces are converted like tonumber.
local log = {}
for i = " 0x2 ", "1e1", "4" do
	table.insert(log, type(i) .. i)
end
local a, b, c = "3", "1", "-1"
for i = a, b, c do
	table.insert(log, i * 2)
end
print(table.concat(log, " "))

--== R066_RD005_numeric_for_errors
-- Non-numeric values raise "invalid 'for' <initial value|limit|step> (number expected, got <type>)", checked in
-- that order (the initial value is checked first even though the limit is stored first).
local function try(a, b, c)
	local ok, err = pcall(function()
		for i = a, b, c do
		end
	end)
	return (string.gsub(tostring(err), "^[^\n]-:%d+: ", ""))
end
print(try("x", {}, 1))
print(try(1, {}, "y"))
print(try(1, 2, "y"))
print(try(1, 2, nil))
print(try(nil, nil, nil))

--== R066_RD006_numeric_for_evaluation_order
-- The state machine printed `limit, step, start = <limit>, <step>, <start>`: the limit's call ran before the
-- start's (f 3, f 1, f 1 instead of f 1, f 3, f 1).
local function f(x)
	print("f", x)
	return x
end
for i = f(1), f(3), f(1) do
	print(i)
end

--== R066_RD006_numeric_for_nan_and_zero_step
-- NaN bounds/steps end the loop at once; a zero step repeats while limit <= index (bounded by a break here).
local n = 0
for i = 1, 0 / 0 do
	n += 1
end
for i = 0 / 0, 1 do
	n += 10
end
for i = 1, 2, 0 / 0 do
	n += 100
end
for i = 0, 1, 0 do
	n += 1000
end
local z = 0
for i = 2, 1, 0 do
	z += 1
	if z == 5 then
		break
	end
end
print(n, z)

--== R066_RD007_boxed_local_read_too_early
-- R3B_B2 (fuzz_r3b seeds 3, 48, 59, 64, ...; forced mode O0/O1; all builds): ACC is captured by reference, so the
-- state machine keeps it in a box. The bytecode `ADD r, ACC, call` reads ACC's register AFTER BUMP(2) ran
-- (4 2 0); `box0.v + r1(2)` read it before (2 2 0).
local ACC = 0
local function BUMP(d)
	ACC += d
	return ACC
end
print(ACC + BUMP(2), ACC, BUMP(1) - ACC)

--== R066_RD007_boxed_compound_assignment
-- `ACC += f()` reads ACC when the ADD runs (after the call); a printed `box.v += f()` reads it first.
local ACC = 1
local function MUL(d)
	ACC *= d
	return d
end
ACC += MUL(5)
print(ACC)
local S = "a"
local function APP()
	S ..= "b"
	return "c"
end
S ..= APP()
print(S)

--== R066_RD007_boxed_index_object
-- GETTABLE / SETTABLE read the table register when they run: after the key / value were computed.
local T = {10, 20}
local function SWAP()
	T = {30, 40}
	return 1
end
print(T[SWAP()])
local U = {}
local OLD = U
local function SWAPU()
	U = {}
	return "v"
end
U.x = SWAPU()
print(OLD.x, U.x)
local K = "a"
local t = {}
local function CHANGE()
	K = "b"
	return 1
end
t[K] = CHANGE()
print(t.a, t.b)

--== R066_RD007_boxed_compare_and_concat
-- Comparisons read both registers at the jump; a concatenation copies its operands first (that read is early).
local N = 0
local function INC()
	N += 1
	return 1
end
if N < INC() then
	print("lt")
else
	print("ge")
end
print(N == INC(), N)
local S = "a"
local function APP()
	S ..= "b"
	return "c"
end
print(S .. APP(), S)

--== R066_RD007_boxed_read_in_value_region
-- Inside an and/or value: `c and ACC + BUMP(3)` reads ACC after the call.
local ACC = 0
local function BUMP(d)
	ACC += d
	return ACC
end
local c = select("#", ...) == 0
local x = c and ACC + BUMP(3) or 0
print(x, ACC)

--== R066_RD004_iter_cannot_yield
-- FORGPREP calls __iter like a metamethod: a yield inside it is "attempt to yield across metamethod/C-call
-- boundary" (in every Luau version). A plain call from the state machine would yield.
local co = coroutine.wrap(function()
	for k, v in setmetatable({}, {__iter = function(o)
		local x = coroutine.yield("in-iter")
		return next, {x}
	end}) do
		print("body", k, v)
	end
	return "done"
end)
local ok, err = pcall(co)
print(ok, (string.gsub(tostring(err), "^[^\n]-:%d+: ", "")))

--== R066_RD007_boxed_index_compound_store
-- `T.x += f()` reads T for the GETTABLEKS before f() and again for the SETTABLEKS after it: the new value is
-- stored into the table f() put into T ("1 6"); `box.v.x += f()` evaluates box.v once (into the old table).
local T = {x = 1}
local OLD = T
local function SW()
	T = {x = 100}
	return 5
end
T.x += SW()
print(OLD.x, T.x)

--== R066_RD007_boxed_method_object
-- `O:m(f())` with a local O: the compiler emits NAMECALL after the arguments, reading O's register then, so the
-- method and self come from the table f() stored ("NEWnew!"); `box.v:m(f())` read O first ("old!").
local O = {tag = "old"}
function O.m(self, v)
	return self.tag .. v
end
local function SW()
	O = {tag = "new", m = function(self, v)
		return "NEW" .. self.tag .. v
	end}
	return "!"
end
print(O:m(SW()))
local P = {tag = "p"}
function P.multi(self, ...)
	return self.tag, select("#", ...), ...
end
local function SWP()
	P = {tag = "q", multi = P.multi}
	return 1, 2
end
print(P:multi(SWP()))
print((P:multi(SWP())))

--== R066_RD007_boxed_fastcall_and_nesting
-- Builtin calls (FASTCALL) read local arguments late too; nested operators each read at their own instruction.
local ACC = 1
local function BUMP(d)
	ACC += d
	return ACC
end
print(math.max(ACC, BUMP(5)), ACC)
print(math.min(BUMP(1), ACC), ACC)
print(bit32.bor(ACC, BUMP(1), 0), ACC)
print(math.abs(ACC) + BUMP(1), ACC)
local function ADD(d)
	ACC += d
	return d
end
print(ACC + (ACC * ADD(2)), ACC)
print((ACC - ADD(1)) .. ACC)
local t = {[1] = "a", [4] = "d", [5] = "e"}
local K = 1
local function NK()
	K = 4
	return 1
end
print(t[K + NK()], K)

--== R066_RD007_boxed_compare_in_loop_conditions
-- Late reads in while / repeat conditions.
local N = 0
local function INC()
	N += 1
	return N
end
local hits = 0
while N < INC() * 2 and hits < 5 do
	hits += 1
end
print(hits, N)
repeat
	hits += 1
until N <= INC() - 1 or hits > 20
print(hits, N)

--== R066_RD007_boxed_constructor_key
-- `{[K] = f()}`: the SETTABLE reads K after f() ran (key "b"); `{[box.v] = f()}` evaluated the key first.
local K = "a"
local function f()
	K = "b"
	return 1
end
local t = {[K] = f()}
print(t.a, t.b)
local function g(v)
	K = K .. v
	return v
end
local u = {g("x"), [K] = g("y"), z = g("z"), g("w")}
print(u[1], u[2], u.b, u.bx, u.bxy, u.z, K)

--== R066_RD008_copy_read_late_add
-- (normal mode, O1/O2 g0/g1; all builds) `local a = ACC` is a MOVE (ACC is captured by reference and written, so
-- the register is not shared); without debug names the copy is a temporary and was inlined: `ACC + B.set(5)`.
-- Luau reads the local ACC when the ADD runs, after B.set changed it (6 5 instead of 1 5): a copy used as such
-- an operand is ordered at the instruction (evalOrder isCopyLeaf) and becomes a statement.
local ACC = 0
local B = {}
function B.set(d)
	ACC = d
	return 1
end
local a = ACC
print(a + B.set(5), ACC)

--== R066_RD008_copy_read_late_index_and_method
-- Same for an index object and the object of a method call (NAMECALL comes after the arguments).
local T = {10, 20}
local function SW()
	T = {30, 40}
	return 1
end
local a = T
print(a[SW()])
local O = {tag = "old"}
function O.m(self, v)
	return self.tag .. v
end
local function SWO()
	O = {tag = "new", m = O.m}
	return "!"
end
local b = O
print(b:m(SWO()))

--== R066_RD008_copy_read_late_stores
-- Same for the object and key of a store and for a constructor key.
local T = {}
local OLD = T
local function SW()
	T = {}
	return "v"
end
local a = T
a.x = SW()
print(OLD.x, T.x)
local K = "a"
local function CK()
	K = "b"
	return 1
end
local t = {}
local k = K
t[k] = CK()
local k2 = K
local u = {[k2] = CK()}
print(t.a, t.b, u.a, u.b, K)

--== R066_RD008_copy_read_late_compare
-- Same for a comparison (jump) operand.
local N = 0
local function INC()
	N += 1
	return 1
end
local n = N
if n < INC() then
	print("lt", N)
else
	print("ge", N)
end
local m = N
print(m == INC(), N)

--== R066_RD008_copy_in_value_region
-- At -O2 h is inlined (its constant argument is folded, so it is not de-inlined); its parameter `a` is a MOVE of
-- ACC made before B.bump runs (1 1). The and/or value region printed `c and ACC + B.bump(1)`, which reads ACC
-- after the call (2 1); such regions now stay statements (lateCopyHazard). In the state machine a copy inside a
-- region is marked (Reg.copied) so it is not treated as a direct read either.
local ACC = 0
local B = {}
function B.bump(d)
	ACC += d
	return ACC
end
local function h(a, k)
	return a + B.bump(k)
end
local c = select("#", ...) == 0
local x = c and h(ACC, 1) or 0
print(x, ACC)

--== R066_RD008_copy_in_value_region_set
-- Same with a callee that replaces ACC: 0 + 1 (copy) and not 5 + 1.
local ACC = 0
local B = {}
function B.set(d)
	ACC = d
	return 1
end
local function h(a, k)
	return a + B.set(k)
end
local c = select("#", ...) == 0
local x = c and h(ACC, 5) or 0
print(x, ACC)
--== R067_RN001_move_keeps_pending_value_reading_target
-- v16j guard (nm1, Lifter:clobber keep): `x = x or 1` / `x = f(x)` at -O0 compute into a temporary that reads x and
-- MOVE it into x; the moved value stays pending (it is evaluated before x changes). Closures capture x by reference
-- and observe every assignment; metamethods log the evaluation order.
local log = {}
local mt = {}
mt.__concat = function(a, b)
	log[#log + 1] = "cat"
	return "C"
end
mt.__add = function(a, b)
	log[#log + 1] = "add"
	return 7
end
local function obs(tag, v)
	log[#log + 1] = tag .. "=" .. tostring(v)
	return v
end
local x, y = ...
local get = function() return x end
x = x or 1
obs("a", get())
x = obs("b", x) or 2
y = y or setmetatable({}, mt)
x = y .. tostring(x)
obs("c", get())
x = y + x
obs("d", x)
local s = select("#", ...)
s = tostring(s)
s = string.rep(s, 2)
print(table.concat(log, " "), x, s, get())
--== R067_RN002_assignments_to_live_locals_keep_order
-- v16j guard (nm2, assignsLocal / RMW): assignments that were folded into their single read are statements now; the
-- statement order must still match the bytecode (calls and field reads between them)
local log = {}
local t = setmetatable({}, {__index = function(_, k)
	log[#log + 1] = "get " .. k
	return #log
end})
local function f(v)
	log[#log + 1] = "f" .. tostring(v)
	return v
end
local a, b = ...
a = a or t.first
b = f(a)
a = t.second + a
b = b or t.third
local c = a
a = b
b = c
print(table.concat(log, ","), a, b)
--== R067_RN003_region_refused_for_live_local_effects
-- v16j guard (nm2, tryValueRegion liveTarget): `if c then x = g() else x = h() end` stays an if statement; the calls
-- in the condition and the branches keep their order, inside loops and with a captured variable
local log = {}
local function T(v)
	log[#log + 1] = tostring(v)
	return v
end
local fs = {}
local x = 0
for i = 1, 4 do
	if T(i % 2 == 0) then
		x = T(i * 10)
	elseif T(i > 2) then
		x = T(-i)
	else
		x = T("odd" .. i)
	end
	fs[#fs + 1] = function() return x end
	if i == 3 then
		x = if T(x) then x else 0
	end
end
local y
if T(#fs > 3) and T(x ~= 0) then
	y = T("big")
else
	y = T("small")
end
print(table.concat(log, ","), x, y, fs[1](), fs[4]())
--== R067_RN004_elseif_with_hoisted_assigned_local
-- v16j guard (nm2, Printer elseif with hoists): a nested if in the else branch that assigns already-declared locals
-- prints as elseif; locals first assigned inside the branches are still declared before the if
local function classify(n, m)
	local kind
	local extra
	if n > 0 then
		kind = "pos"
		extra = n
	elseif n < 0 then
		kind = "neg"
	elseif m then
		kind = "zero-m"
		extra = m
	else
		kind = "zero"
	end
	return kind .. "/" .. tostring(extra)
end
local r = {}
for _, v in ipairs({1, -2, 0}) do
	r[#r + 1] = classify(v, v == 0 and "m" or nil)
	r[#r + 1] = classify(v)
end
print(table.concat(r, " "))
--== R067_RN005_named_temporary_register_reuse
-- v16j guard (nm3, initDebugName): temporaries that must be written out (read twice) live in registers of locals
-- declared later; the printed names differ but every value stays right
local store = {n = 1, list = {}}
local function get()
	return store
end
get().n += 5
local later = store.n
get().list[#get().list + 1] = later
local after = #store.list
do
	local inner = get()
	inner.n *= 2
end
local last = store.n
print(later, after, last, store.list[1])
--== R067_RN006_event_callback_names
-- v16j guard (nm4, callback parameter names): hinted names must not capture or shadow outer variables of the same
-- name (here inferred from FindFirstChild("child") / ("input") without debug info)
local finder = {FindFirstChild = function(self, n) return "outer-" .. n end}
local child = finder:FindFirstChild("child")
local input = finder:FindFirstChild("input")
local log = {}
local function signal(...)
	local args = {...}
	return {Connect = function(self, f) f(table.unpack(args)) return "c" end}
end
local folder = {ChildAdded = signal({Name = "kid"}), InputBegan = signal({KeyCode = 5}, true)}
folder.ChildAdded:Connect(function(c)
	log[#log + 1] = c.Name .. ":" .. child
end)
folder.InputBegan:Connect(function(i, gp)
	log[#log + 1] = tostring(i.KeyCode) .. ":" .. input .. ":" .. tostring(gp)
end)
local ok, res = pcall(function() return child .. input end)
local success = "s"
local ok2, res2 = pcall(error, "e", 0)
print(table.concat(log, " "), ok, res, ok2, res2, success)
--== R067_RN007_B5_g2_inlined_param_debug_local_declared_inside_branch
-- fuzz_r3b known bug B5 (seeds 52, 111, 114, 117, ...; O2g2 normal + roblox; all builds incl. v15d). The argument of
-- the outer h(...) is computed in both branches of the and/or (h(y) is inlined, so the and/or stays control flow);
-- its -g2 debug local `ha` (inlined parameter) starts at the merge, right after the else-branch write.
-- Printer:assign -> FuncCtx:freshDebugLocal saw "a different debug local starts after this write" and declared
-- `local ha = x + tonumber(y)` INSIDE the else branch, although the read after the merge (`ACC += ha`) also sees
-- the then-branch definition and printed the other path's variable (`ACC += fa`, still nil): "attempt to perform
-- arithmetic (add) on number and nil". v16j: no fresh local when a read of the value also sees a definition that
-- comes earlier in the code (another path into the merge).
local D = {2, -7}
local ACC = 0
local x, y = D[1], D[2]
local function h(ha)
	ACC += ha
end
local function f(fa) end
f(f(x))
h(f(x) and h(y) or (x + tonumber(y)))
print(ACC)
--== R067_RN008_B5_local_reusing_dead_register_initialized_by_and_or
-- variant of B5 with an ordinary local (O2g2 failed on BASE_v16j0 / nm4): `tmp` (do-block local, still printed as
-- the register's variable) is followed by `local v = x and g(y) or (x + 1)`; g is inlined (a statement), so the
-- and/or is control flow and v's debug local starts at the merge. The else-branch write declared `local v` inside
-- the branch and `print(v, ACC)` printed `tmp` (nil).
local ACC = 0
local D = {2, 5}
local x, y = D[1], D[2]
local function g(n)
	ACC += n
end
do
	local tmp = ACC + 1
	print(tmp)
end
local v = x and g(y) or (x + 1)
print(v, ACC)
--== R067_RN009_B5_guard_merge_values_in_loops_and_arguments
-- guards for the B5 fix (passed before): if-expression / or arguments of inlined calls, and a loop local
-- initialized by an and/or with an inlined call and captured per iteration (must stay a fresh local per iteration)
local LOG = {}
local D = {3, 4}
local x, y = D[1], D[2]
local function g(n)
	LOG[#LOG + 1] = "g" .. n
	if n > 4 then
		return nil
	end
	return n
end
local function h(v)
	LOG[#LOG + 1] = "h" .. tostring(v)
	return v
end
local r = h(g(x) or (y * 2))
for _, cc in ipairs({true, false}) do
	local r2 = h(if cc then g(5) else (y or 7) + 1)
	LOG[#LOG + 1] = tostring(r2)
end
local F = {}
local ACC = 0
local function k(n)
	ACC += n
end
for i = 1, 3 do
	local v = (i % 2 == 0) and k(i) or (i * 10)
	F[#F + 1] = function()
		return v
	end
end
print(r, table.concat(LOG, ","), F[1](), F[2](), F[3](), ACC)
--== R067_RN010_B8_local_update_moved_past_later_call
-- fuzz_r3b known bug B8 (seed 241; O0 and O1, g0-g2, all modes; all builds incl. v15d). `c *= f(1)` leaves the
-- MUL value pending (one read, `c + a`); f(2) is pending too; `c + a` (created after f(2), but containing the
-- older `c * f(1)`) is then written out because the MOVE into c clobbers a register it reads, and
-- Lifter:materialize -> materializeOlder first writes out every OLDER pending value, judged by the pending
-- value's own seq -- f(2) -- so `local v1 = fn1(2)` came before `arg1 = arg2 * fn1(1) + arg1` (log "2,1").
-- findOrderViolation only checked the order inside each statement. v16j: written-out values keep their seq and
-- the order is also checked across the statements of a block (a violation writes the late value out at its
-- definition: `c *= f(1)`).
local LOG = {}
local function f(x)
	LOG[#LOG + 1] = x
	return x
end
local function main(a, c)
	c *= f(1)
	c, a = f(2), c + a
	return a, c
end
print(main(1, 2))
print(table.concat(LOG, ","))
--== R067_RN011_B8_rotation_with_calls_field_reads_metamethods_upvalues
-- B8 variants that still failed after the naming steps (O0/O1 g0-g1: `local d` is a temporary there; the update
-- forms of RN010 are statements since nm2): d = c - <effect> is consumed into `d + a`, created after the pending
-- f(2); `c = f(3) .. b` clobbers c and writes `d + a` out after f(2). The early effect is a call, a field read
-- through __index, a __sub metamethod, or a read of an upvalue that f changes.
local LOG = {}
local function f(x)
	LOG[#LOG + 1] = x
	return x
end
local t = setmetatable({}, {__index = function(_, k)
	LOG[#LOG + 1] = "get " .. k
	return 5
end})
local mt = {__sub = function(p, q)
	LOG[#LOG + 1] = "sub"
	return 40
end}
local N = 5
local function g(x)
	N += 100
	return x
end
local function m1(a, b, c)
	local d = c - f(1)
	a, b, c = f(2), d + a, f(3) .. b
	return a, b, c
end
local function m2(a, b, c)
	local d = c - t.x
	a, b, c = f(2), d + a, f(3) .. b
	return a, b, c
end
local function m3(a, b, c)
	local d = c - 1
	a, b, c = f(2), d + a, f(3) .. b
	return a, b, c
end
local function m4(a, b, c)
	local d = c - N
	a, b, c = g(2), d + a, g(3) .. b
	return a, b, c, N
end
print(m1(1, 2, 3))
print(m2(1, 2, 3))
print(m3(1, 2, setmetatable({}, mt)))
print(m4(1, 2, 3))
print(table.concat(LOG, ","))
--== R067_RN012_B8_rotation_in_loop_and_condition
-- B8 variants: the late-written value inside a loop body with a break condition, and consumed by an if condition
local LOG = {}
local function f(x)
	LOG[#LOG + 1] = x
	return x
end
local function m1(a, b, c)
	for i = 1, 2 do
		local d = c - f(i)
		a, b, c = f(-i), d + a, f(10 * i) .. b
		if b > 100 then
			break
		end
	end
	return a, b, c
end
local function m2(a, b, c)
	local d = c - f(1)
	a, b, c = f(2), d + a, f(3) .. b
	if b + f(4) > 0 then
		return a, b, c
	end
	return c
end
print(m1(1, 2, 3))
print(m2(1, 2, 3))
print(table.concat(LOG, ","))
--== R067_RN013_B8_two_calls_then_arithmetic_on_both
-- same root cause as B8, found by the v16j whole-block order check on all.luau (R057 part Q2 printed
-- `setmetatable({n = "b"})` before `setmetatable({n = "a"})`; unobservable there). `local a, b = f(1), f(2)` then
-- `a + 1`: at -O0 (g0/g1) `a + 1` consumes the pending f(1) after f(2) is pending; the MOVE into a's register
-- writes `a + 1` out, and materializeOlder puts the younger-but-pending f(2) first: `local v1 = f(2)` /
-- `local v2 = f(1) + 1` (log "f2,f1", also forced mode). Plain calls and calls that build metatables.
local log = {}
local mt = {__add = function(p, q)
	log[#log + 1] = "add " .. p.n
	return p.n
end}
local function mk(n)
	log[#log + 1] = "mk " .. n
	return setmetatable({n = n}, mt)
end
local function f(n)
	log[#log + 1] = "f" .. n
	return n
end
local function m1()
	local a, b = mk("a"), mk("b")
	local x = a + 1
	local y = b + 1
	print(y, x, table.concat(log, ","))
end
local function m2()
	local a, b = f(1), f(2)
	local x = a + 1
	local y = b + 1
	print(y, x, table.concat(log, ","))
end
m1()
m2()
--== R068_RF01_f1seed77_numeric_break_trampoline
-- Original fallback: the optimized constant and-tail falls into JUMP loop-exit; the taken edge is the
-- rest of the for-body. Resolving that bare jump made ft > region-end, which conditional() did not handle.
local LOG, saved = {}, {}
local function h(a) return a * 2 + 1 end
local function run(stop)
	local n = h(1)
	for i = -1, 3 do
		LOG[#LOG + 1] = "test:" .. i
		if (i == stop) and (5 > 1) then
			break
		end
		n += i
		local captured = n
		saved[#saved + 1] = function(d) captured += d return captured end
		LOG[#LOG + 1] = "body:" .. n
	end
	LOG[#LOG + 1] = "end:" .. n
end
run(-1) run(1) run(9)
for _, f in saved do print(f(1), f(2)) end
print(table.concat(LOG, ","))
--== R068_RF02_f1seed154_generic_break_trampoline
-- Original fallback: the generic for-body ends at FORGLOOP, but the fall-through's JUMP targets the
-- instruction after FORGLOOP's AUX word. It must become break, not skip the opposite body edge.
local LOG = {}
local function run(stop)
	local sum = 0
	for k, v in {3, 4, 5} do
		LOG[#LOG + 1] = "test:" .. k
		if (stop == k) and (3 > 2) then
			break
		end
		sum += v
		LOG[#LOG + 1] = "sum:" .. sum
	end
	LOG[#LOG + 1] = "end:" .. sum
end
run(1) run(2) run(9)
print(table.concat(LOG, ","))
--== R068_RF03_f1seed80_repeat_break_skips_until
-- Original fallback: a resolved break falls past the repeat body's until-chain. Breaking must bypass
-- both the rest of the body and the effectful until-condition; a false guard must execute both.
local LOG = {}
local function done(n, limit) LOG[#LOG + 1] = "until:" .. n return n >= limit end
local function values(n) LOG[#LOG + 1] = "values:" .. n return n, nil, n + 1 end
local function run(stop, limit)
	local n = 0
	repeat
		n += 1
		if (n == stop) and (4 > 3) then
			break
		end
		local a = {values(n)}
		LOG[#LOG + 1] = "body:" .. tostring(a[1]) .. ":" .. tostring(a[2]) .. ":" .. tostring(a[3])
	until done(n, limit) or n > limit + 1
	LOG[#LOG + 1] = "end:" .. n
end
run(1, 4) run(3, 4) run(9, 4)
print(table.concat(LOG, ","))
-- Keep the original minimized instruction shape as well as the active branch/condition-order checks.
local Lg = {}
local function h1(a)
	if a > 3 then return a - 1 end
	return a * 2 + 3
end
local function m3(a, ...)
end
local v4 = 5
v4 = if (v4 > v4) == (0 % 2 == 0) then 4 else v4
local g40 = 0
repeat
	g40 += 1
	local u41 = g40 * 3
	if (v4 > v4) and (4 > 3) then
		break
	end
	local v42, v43 = m3(h1(5))
until g40 >= 4 or u41 > 13
print(table.concat(Lg, "\n"), g40)
--== R068_RF04_f1seed343_generic_break_side_effects
-- Original fallback: a ~= comparison plus constant and-tail creates the same inverted exit edge.
-- The iterator and comparison have side effects, and no body/next-iteration effect may occur after break.
local LOG = {}
local MT = {__eq = function(a, b) LOG[#LOG + 1] = "eq:" .. a.n .. ":" .. b.n return a.n == b.n end}
local function V(n) return setmetatable({n = n}, MT) end
local function run(stop)
	local function iter(_, k)
		k += 1
		LOG[#LOG + 1] = "iter:" .. k
		if k <= 3 then return k, V(k) end
	end
	for k, v in iter, nil, 0 do
		if (stop ~= v) and (4 > 0) then
			break
		end
		LOG[#LOG + 1] = "body:" .. k
	end
	LOG[#LOG + 1] = "end"
end
run(V(1)) run(V(2))
print(table.concat(LOG, ","))
--== R068_RF05_f1seed344_while_break_ordered_comparison
-- Original fallback: constant folding erases the repeat-until exit and leaves a while-true loop with a
-- break trampoline. Negation must not reverse ordered metamethod operands or change NaN truthiness.
local LOG = {}
local MT = {__le = function(a, b) LOG[#LOG + 1] = "le:" .. a.n .. ":" .. b.n return a.n <= b.n end}
local function V(n) return setmetatable({n = n}, MT) end
local function run(stop)
	local n = 0
	repeat
		n += 1
		LOG[#LOG + 1] = "test:" .. n
		if (stop >= V(n)) and (3 > 0) then
			break
		end
		LOG[#LOG + 1] = "body:" .. n
	until n >= 3 or n + 1 > 5
	LOG[#LOG + 1] = "end:" .. n
end
run(V(0)) run(V(2)) run(V(0/0))
print(table.concat(LOG, ","))
-- The seed's constant until-condition is removed by O1/O2; retain that separate while-true shape.
local function h2(a)
	return a * 2 + 2
end
local v4 = 2
local function f5(p6)
	return p6
end
local v7 = f5(v4)
local g19 = 0
repeat
	local u20 = g19 * 3
	if (v7 >= h2(u20)) and (3 > 0) then
		break
	end
	print("unreachable", v4)
until g19 >= 2 or u20 > 7
local t40 = {-1, 7, nil, nil}
print(g19, v7, #t40)
--== R068_RF06_f1seed341_nested_continue_closes_captures
-- Original fallback: the CLOSEUPVALS + JUMP-to-FORGLOOP tail was mistaken for an else boundary.
-- The nested condition then needed to duplicate the large remainder (>40 instructions) and gave up.
-- Exercise both paths with closures that really are captured before continue, and shared after it.
local LOG, saved = {}, {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
for k in {1, 2, 3, 4} do
	local a, b = k, k + 10
	a = a + 0
	saved[#saved + 1] = function(d) a += d return a, b end
	if k >= 2 then
		b = a
		if b % 2 == 0 then
			continue
		end
	end
	local s = string.format("%d-%s", a, tostring(b > 2))
	log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	local t = string.format("%d:%g", b, a / 2)
	log(t:lower(), t:sub(1, 1), t:rep(2, ":"), a + b)
	saved[#saved + 1] = function(d) a += d return a, b end
end
for _, f in saved do log(f(1)) log(f(2)) end
print(table.concat(LOG, "\n"))
--== R068_RF07_f1seed382_closed_break_skips_sibling_else
-- Original fallback: the loop's normal exit is CLOSEUPVALS + JUMP past an enclosing elseif.
-- A break closes the same register then jumps directly there, which the old breakSeq did not recognize.
local LOG, saved = {}, {}
local function run(enabled, mode, stop)
	if enabled then
		if mode ~= 0 then
			local n = 0
			repeat
				n += 1
				local u = n * 3
				saved[#saved + 1] = function(d) u += d return u end
				LOG[#LOG + 1] = "test:" .. n
				if n < stop then
					break
				end
				u += n
				LOG[#LOG + 1] = "body:" .. u
			until n >= 3 or u > 10
		elseif mode == 0 then
			LOG[#LOG + 1] = "else"
		end
		LOG[#LOG + 1] = "after"
	end
end
run(true, 1, 5) run(true, 1, 0) run(true, 0, 0) run(false, 1, 5)
for _, f in saved do print(f(1), f(2)) end
print(table.concat(LOG, ","))
--== R068_RF08_f1seed549_closed_break_short_circuit
-- Original fallback: the same paired close/jump exits, with a short-circuit break guard, an outer
-- register reassigned in the loop, and a captured local read by until. Keep all scope lifetimes distinct.
local LOG, saved = {}, {}
local function run(v, stop)
	if v <= 5 then
		local n = 0
		repeat
			n += 1
			local u = n * 3
			saved[#saved + 1] = function(d) u += d return u end
			u += n
			if (v < v + 3) and n == stop then
				break
			end
			v = if not (v > n) or n == 1 then n % 3 else v + 1
			LOG[#LOG + 1] = "body:" .. v
		until n >= 4 or u > 9
	elseif not (v >= v) or 5 == 0 then
		LOG[#LOG + 1] = "nan"
	end
	LOG[#LOG + 1] = "after:" .. tostring(v)
end
run(2, 1) run(2, 3) run(2, 99) run(0/0, 1)
for _, f in saved do print(f(1), f(2)) end
print(table.concat(LOG, ","))
-- Retain the minimized seed's separate constant-folding shape (the guarded loop is unreachable).
local F = {}
local function h1(a)
	return a * 2 + 1
end
local function m2(a, ...)
end
local v3 = #{2, [6] = -2, m2(1)}
if v3 <= h1(2) then
	local g28 = 0
	repeat
		local u29 = g28 * 3
		F[#F + 1] = function() return u29 end
		u29 += g28
		if (v3 < (v3 + 3)) and (v3 > 3) then
			break
		end
		v3 = if not (v3 > g28) or g28 == 1 then (g28 % 3) else h1(4)
	until g28 >= 4 or u29 > 9
elseif not (v3 >= v3) or 5 == 0 then
end
for i = 1, #F do
end
print(v3, #F)
--== R068_RF09_f1seed103_converging_false_value_arm
-- Original fallback: both edges of `v4 >= 7 and false` resolve to the false-value arm, past a dead
-- then-arm. Restoring the unresolved edges invented an else boundary and an unexpected forward jump.
local LOG = {}
local function log(...) LOG[#LOG + 1] = tostring(select("#", ...)) .. ":" .. tostring((...)) end
local function h2(a)
	return a * 2 + 0
end
local function m3(a, ...)
end
local v4 = h2(5)
local function f43(p44)
	return p44
end
local v45 = f43(4)
local g49 = 0
repeat
	g49 += 1
	local g51 = 0
	repeat
		g51 += 1
		local u52 = g51 * 3
		if not ((u52 % 2) ~= g51) or v45 == 0 then
			local v55 = (select("#", m3(v45)))
			u52 = if (v4 >= 7) and (1 > 2) then v48 else (g51 * 5)
		elseif (u52 == g49) == (v45 % 2 == 0) then
		end
		log(select("#", m3((select("#", m3(5))))), m3(v45))
		log(g49, g51, u52)
	until g51 >= 3 or u52 > 10
until g49 >= 1 or u50 > 10
print(table.concat(LOG, ","), g49)
--== R068_RF10_f1seed329_converging_unused_value_arm
-- Original fallback: an unused if-expression with a constant-false and-tail keeps a dead then-arm
-- and two raw edges to the same false arm. This variant makes the formerly unreachable branch execute.
local LOG = {}
local function log(...) LOG[#LOG + 1] = tostring((...)) end
local function h1(a, ...)
	return select("#", ...)
end
local function m3(a, ...)
end
local v4, v28, v35, v27 = ...
v4, v28, v35, v27 = v4 or 3, v28 or 1, v35 or 5, v27 or 9
if (select("#", m3(2))) == h1(1) then
	if not (v4 == v28) or v28 == 0 then
		if v35 > 3 then
			log(v4)
			local v38 = if (v4 ~= (v4 % 2)) and (1 > 1) then v4 else v27
		elseif v28 ~= v35 then
		end
	end
	local function f64(p65)
	end
	log("after")
end
print(table.concat(LOG, ","))
--== R068_RF11_converging_predicate_metamethod_order
-- Companion to RF10: resolving a constant-false condition must still evaluate __mod and __eq once,
-- left to right, on both truth outcomes. The unused value arm must not erase those observable effects.
local LOG = {}
local MT = {}
local function V(n) return setmetatable({n = n}, MT) end
MT.__eq = function(a, b)
	LOG[#LOG + 1] = "eq:" .. a.n .. ":" .. b.n
	return a.n == b.n
end
MT.__mod = function(a, b)
	LOG[#LOG + 1] = "mod:" .. a.n .. ":" .. b
	return V(a.n % b)
end
local function h1(a, ...) return select("#", ...) end
local function m3(a, ...) end
local function run(v4, v28, v35, v27)
	if select("#", m3(2)) == h1(1) then
		if not (v4 == v28) or v28 == 0 then
			if v35 > 3 then
				LOG[#LOG + 1] = "enter"
				local v38 = if (v4 ~= v4 % 2) and (1 > 1) then v4 else v27
			elseif v28 ~= v35 then
			end
		end
		local function unused(a) end
		LOG[#LOG + 1] = "after"
	end
end
run(V(3), V(1), 5, V(9))
run(V(0), V(1), 5, V(9))
run(V(1), V(1), 5, V(9))
print(table.concat(LOG, ","))
--== R068_RF12_staging_preserves_unrelated_condition_regions
-- A large shared then/else body needs a staged predicate, but neighboring small condition regions do not.
-- Recovery must keep their evaluation order and short-circuit effects without staging the whole function.
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(label, x) LOG[#LOG + 1] = label .. ":" .. tostring(x) return x end
local function main(a0, small)
	if a0 == 1 or T("before", small) then
		log("small-before", a0)
	end
	if not (a0 <= 1) or T("large", false) then
		local s = string.format("%d-%s", math.floor(a0), tostring(a0 > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif a0 == 0 then
		log("zero")
	else
		log("other")
	end
	if a0 == 0 or T("after", small) then
		log("small-after", a0)
	end
	log("after", a0)
end
main(3, false) main(-2, true) main(0, 0) main(1, nil)
print(table.concat(LOG, "\n"))
