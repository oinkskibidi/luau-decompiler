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
--== R069_R4A_A1_rejoin_setlist_values_hoisted_before_inline_keyed_item
-- gen_r4a (fuzz_r4a seeds 3 and 33 of 0-39 at O0/O1 resp. O2; reduced by hand). Fails on BASE_v16j3 and
-- BASE_v16j1: normal, forced and roblox mode, O0g0-O1g2 (O2 passes).
-- expected: 5	6	10	1	1 idx a 0 10 5 6     (F(5) runs after the [3] item's condition and value)
-- actual:   5	6	10	1	1 idx a 5 0 10 6     decompiled (O1g1):
--             local v2 = F(1)  local a = v1.a  local v3 = F(5)
--             local tbl3 = {y = v2, [3] = if F(0) < a then F(10) else F(20), v3, F(6)}
-- Root cause: rejoinCtors, multi-value SETLIST branch (`for vn, v in vs do if vn < #vs then v = temp(v, x.pc)`):
-- the positional values of a SETLIST that comes AFTER the last intermediate statement (lastPlain) are still turned
-- into temporaries, and those temporaries are emitted before the rebuilt constructor, i.e. before the keyed items
-- that precede the SETLIST and are kept inline (`[3] = if ...`). Single stores use `k < lastPlain` instead.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local o = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "idx " .. k
	return 1
end})
local t = {y = F(1), [3] = if o.a > F(0) then F(10) else F(20), F(5), F(6)}
print(t[1], t[2], t[3], t.y, table.concat(L, " "))

--== R069_R4A_A2_rejoin_last_setlist_value_left_inline_after_later_statements
-- gen_r4a (fuzz_r4a seed 34 of 0-39 at O2; reduced by hand). Fails on BASE_v16j3 and BASE_v16j1: normal and roblox
-- mode, O2g0-O2g2 (forced passes).
-- expected: 1	1	6	g	1	1 idx a k 2 6     (o.a is read right after the first item)
-- actual:   1	1	6	g	1	1 k 2 6 idx a     decompiled (O2g1):
--             ... local v6 = str  local v7 = v5  tbl[#tbl + 1] = tostring(6)
--             local tbl3 = {v4, v1.a, [v6] = v7, 6}
-- Root cause: same branch of rejoinCtors as R4A_A1, other direction: Luau flushes the first two positional items
-- (SETLIST, emulated as table.move({v6, v4.a}, 1, 2, 1, t)) before the keyed item; intermediate statements (the
-- inlined F / setG bodies, the key) follow it, so the store is before lastPlain, but only values vn < #vs become
-- temporaries: the LAST value `v4.a` stays inline in the rebuilt constructor and its __index runs after all the
-- later statements.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local o = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "idx " .. k
	return 1
end})
local G = 1
local function setG(d)
	G = d
	return d
end
local t = {F(1) or setG(3), o.a, [F("k")] = if F(2) >= G then "g" else F("xy"), F(6)}
print(t[1], t[2], t[3], t.k, G, table.concat(L, " "))

--== R069_R4A_A3_rejoin_setlist_after_statements_with_multret_tail
-- fix-r4a variant of R4A_A1: the SETLIST after the last intermediate statement ends with a multret call; all
-- its values must stay inline after the [3] item (base: F(5), F(6) hoisted before the [3] item; O0/O1 fail).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function M()
	L[#L + 1] = "M"
	return 7, 8
end
local o = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "idx " .. k
	return 1
end})
local G = 1
local function setG(d)
	G = d
	return d
end
local t = {y = F(1), [3] = if o.a > F(0) then F(10) else F(20), F(5), F(6), M()}
print(t[1], t[2], t[3], t[4], t.y, #t, table.concat(L, " "))

--== R069_R4A_A4_rejoin_two_setlist_batches_around_keyed_item
-- fix-r4a variant of R4A_A1: 17 list items = two SETLIST batches (16 + 2) with a keyed item whose value needs
-- statements in between; the values of the second batch run after the keyed item (base: O0/O1 fail).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function M()
	L[#L + 1] = "M"
	return 7, 8
end
local o = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "idx " .. k
	return 1
end})
local G = 1
local function setG(d)
	G = d
	return d
end
local t = {F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11), F(12), F(13), F(14), F(15), o.a,
	[F("k")] = if o.b > F(0) then F("x") else F("y"), F(17), F(18)}
print(#t, t[16], t[17], t[18], t.k, table.concat(L, " "))

--== R069_R4A_A5_rejoin_nested_constructor
-- fix-r4a variant of R4A_A1: the same shape inside an inner constructor, and a keyed item with statements
-- before the outer constructor's last list item (base: O0/O1 fail).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function M()
	L[#L + 1] = "M"
	return 7, 8
end
local o = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "idx " .. k
	return 1
end})
local G = 1
local function setG(d)
	G = d
	return d
end
local t = {F(1), {F(2), [3] = if o.a > F(0) then F(10) else F(20), F(4), F(5)}, F(6), [F("z")] = if o.q > F(9) then 1 else 2, o.r}
print(t[1], t[2][1], t[2][2], t[2][3], t[3], t[4], t.z, table.concat(L, " "))

--== R069_R4A_A6_rejoin_last_setlist_value_before_later_statements
-- fix-r4a variant of R4A_A2 (O2: F / setG inlined, the list items before the keyed item are flushed by a
-- SETLIST whose last value o.b must be read before the statements of the keyed item; base: O2 normal/roblox fail).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function M()
	L[#L + 1] = "M"
	return 7, 8
end
local o = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "idx " .. k
	return 1
end})
local G = 1
local function setG(d)
	G = d
	return d
end
local t = {F(1) or setG(3), o.a, o.b, k = if F(2) >= G then "g" else F("xy"), F(6)}
print(t[1], t[2], t[3], t[4], t.k, G, table.concat(L, " "))

--== R069_R4A_B1_infinity_constant_printed_as_math_huge
-- gen_r4a (fuzz_r4a seed 39 of 0-39, O1/O2: a folded `5 // 0` printed as math.huge read the global `math` through a
-- tracing environment). Fails on BASE_v16j3 and BASE_v16j1: normal, forced, roblox; O1g0-O2g2 (O0 passes: no folding).
-- expected: inf	-inf	true
-- actual:   5	-5	true          decompiled (O1g1): math = {huge = 5}  print(math.huge, -math.huge, true)
-- Root cause: fmtNumber prints the constants +-inf as `math.huge` / `-math.huge`, a run-time global lookup when the
-- compiler cannot fold it (O0, the script assigns the global `math`, or it uses getfenv/setfenv). The original read
-- no global. `1/0` / `-1/0` (parenthesized like `0/0` in Printer:expr) would be exact.
math = {huge = 5}
local a = 1 / 0
local b = -1 // 0
print(a, b, 0 / 0 ~= 0 / 0)

--== R069_R4A_B2_infinity_constant_in_environment_without_math
-- fix-r4a variant of R4A_B1: the function runs in an environment without `math` (setfenv); folded 1/0 and -1/0
-- constants must not read it (base: math.huge -> error 'attempt to index nil'; O1/O2 fail).
local function f(x)
	return x < 1 / 0, x > -1 / 0, 1 / 0, -1 / 0
end
setfenv(f, {})
print(pcall(f, 3))

--== R069_R4A_B3_infinity_and_nan_operator_contexts
-- fix-r4a variant of R4A_B1: +-inf and NaN constants as operands of every precedence, ^, unary #, concatenation,
-- index / method targets, table keys, numeric-for bounds: 1/0, -1/0, 0/0 parenthesized exactly where `a / b` is
-- (base: math.huge reads the reassigned global; O1/O2 fail).
math = {huge = 2}
local function t(x, y, s, z)
	print(x / (1 / 0), x // (1 / 0), x % (-1 / 0), x * (1 / 0), x - -1 / 0, x + 1 / 0, x - 1 / 0)
	print(x ^ (1 / 0), (1 / 0) ^ x, x ^ (-1 / 0), (-1 / 0) ^ x, (0 / 0) ^ z, z ^ (0 / 0), x / (0 / 0), -1 / 0 / x)
	print(y or 1 / 0, x and -1 / 0, x < 1 / 0, -1 / 0 < x, x == 1 / 0, x ~= -1 / 0, x <= 0 / 0, y or 0 / 0)
	print(s .. 1 / 0, (1 / 0) .. s, s .. -1 / 0 .. s, (0 / 0) .. s, s .. 0 / 0)
end
t(tonumber("0.5"), nil, tostring("s"), tonumber("0"))
local function u(x)
	local c = 0
	for i = 1, 1 / 0 do
		if i > 3 then
			break
		end
		c = i
	end
	local d = 0
	for i = x, -1 / 0, -1 do
		if i < x - 2 then
			break
		end
		d += 1
	end
	return c, d
end
print(u(5))
local tk = {[1 / 0] = "p", [-1 / 0] = "n", [2] = 1}
print(tk[1 / 0], tk[-1 / 0], tk[2], tk[-2])
local function strip(ok, m)
	return ok, (string.gsub(tostring(m), "^.-:%d+: ", ""))
end
print(strip(pcall(function() return (1 / 0).x end)))
print(strip(pcall(function() return (-1 / 0):m() end)))
print(strip(pcall(function() return #(1 / 0) end)))

--== R069_R4A_B4_infinity_constant_read_through_traced_environment
-- fix-r4a variant of R4A_B1 (fuzz_r4a seed 39 shape): every global read of g goes through a logging environment;
-- folded infinities (incl. 2 ^ 1024) must not add `get math` (base: O1/O2 fail).
local L = {}
local env = setmetatable({}, {__index = function(t, k)
	L[#L + 1] = "get " .. tostring(k)
	return getfenv(0)[k]
end})
local function g(a, b)
	local r = {a < 1 / 0, a // 0, -a // 0, b > -1 / 0, a * 2 ^ 1024}
	return r[1], r[2], r[3], r[4], r[5]
end
setfenv(g, env)
print(g(1, 2))
print(table.concat(L, " "))
--== R070_R57698_R0_reduced_fuzz_r1_seed57698
-- fix-57698 (v16 regression; fuzz_r1 seed 57698 reduced with reduce_r3 at O0g0 normal on base v16j3; v15d passes).
-- joinMultiAssign (the v16 multiple-assignment rebuild) took the loop variable x7 for a compiler temporary: x7 is
-- captured by reference by the closure created earlier in the iteration (upvalue still open), but its only REGISTER
-- read is the MOVE `v3 = x7`, so `x7 = v8; local v9 = 6; v3 = x7` was rebuilt as `local v2; v1, v2 = k, 6` and the
-- store to the captured x7 was lost (the closures returned 1, 1 instead of 2, 4). Fails at O0g0-2, O1g2, O2g2 (at
-- O1/O2 without -g2 the constant local v9 is folded away, leaving no second target). Fixed: a write while a
-- by-reference capture of its register is open is never a temporary (captureOpenAt, as for inlining).
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local F = {}
local O = {v = 0}
function O:add(x) self.v += x return self end
local function h1(a)
end
local function m2(a, ...)
end
local v3 = #{}
for k6, x7 in {v3, h1(v3), (select('#', m2(0)))} do
	local v8 = k6
	F[#F + 1] = function() x7 += 1 return x7 end
	x7 = v8
	local v9 = 6
	v3 = x7
end
for i = 1, #F do
	log('G', i, F[i]())
end
print(table.concat(Lg, '\n'))
--== R070_R57698_V1_numeric_for_local_captured_then_reassigned
-- fix-57698 variant: a local of a numeric-for body, captured by a closure, then reassigned and copied to an outer
-- local; the second target is computed, so every config used to fail (`last, other = i + 100, i * 2`, x's store lost)
local F = {}
local last, other = 0, 0
for i = 1, 3 do
	local x = i * 10
	F[#F + 1] = function() x += 1 return x end
	x = i + 100
	other = i * 2
	last = x
end
for k = 1, #F do print(k, F[k]()) end
print(last, other)
--== R070_R57698_V2_two_captured_locals_in_while
-- fix-57698 variant: two captured locals reassigned and copied out (two "temporaries" in one window): the rebuild
-- printed `p, q = n * 3, n * 5` and lost both stores
local F = {}
local p, q = 0, 0
local n = 0
while n < 2 do
	n += 1
	local x, y = n, -n
	F[#F + 1] = function() return x * 100 + y end
	x = n * 3
	y = n * 5
	p = x
	q = y
end
for k = 1, #F do print(k, F[k]()) end
print(p, q)
--== R070_R57698_V3_closure_in_and_or_value
-- fix-57698 variant: the capturing closure is created inside an and/or value (a collapsed value region: the capture
-- is the region's capRefs, not a CAPTURE instruction)
local F = {}
local last, other = 0, 0
for i = 1, 2 do
	local x = i
	F[#F + 1] = i > 0 and function() x += 1 return x end or nil
	x = i * 7
	other = -i
	last = x
end
for k = 1, #F do print(k, F[k]()) end
print(last, other)
--== R070_R57698_V4_outer_local_captured_before_loop
-- fix-57698 variant: x is captured before the loop and never closed, so its capture is open at the write in every
-- iteration (found by the capture-range dataflow, not by a CAPTURE in the same block); fails at O0/O1 (at O2 the
-- call of `get` is inlined and reads the register)
local last, other = 0, 0
local x = 0
local get = function() return x end
for i = 1, 2 do
	x = i * 4
	other = i
	last = x
	print(get())
end
print(last, other)
--== R071_S22_R0_reduced_fuzz_r4b_seed22
-- fix_s22: fuzz_r4b seed 22 (gen_r4b/s22.luau) reduced with reduce_r3 (O2g2 normal, base v16j3). -O2 inlines
-- deepGet three times; its `return nil` inside the for-in loop jumps out of the loop PAST the inlined trailing code.
-- The structurer could not express that jump (unexpected jump) and this main chunk is too large for the
-- state-machine fallback, so the jump was dropped: the decompiled program kept indexing the path and raised
-- "attempt to index nil with 'deep'" (expected: normal return). Fixed: last structuring recovery
-- `exited = true; break` + `if not exited then <tail> end` (Structurer:skippedTail / flagExit).
local LOG = {}
local function fmt(v: any): string
end
local function log(...)
end
local function E(e: any): string
end
local function R(ok: boolean, ...): ...any
	return ok, E((...))
end
local function sortedKeys(t: {[any]: any}): {any}
	local keys = {}
	table.sort(keys, function(a, b)
	end)
	return keys
end
local SEED = 12345
local STATS = {bumps = 0, total = 0}
local idCounter = 0
local TALLY = {}
local function countAbove(list, threshold)
end
local round = function(x)
	return -math.floor(-x + 0.5)
end
local function startsWith(s, prefix)
	return s:find(prefix, 1, true) == 1
end
local function bumpLog(tag, n)
end
local function keyOf(a, b)
end
local function applyOnce(fn, x)
end
local getOr = function(map, key, default)
end
local function pick(cond: boolean, a: number, b: number): number
	return b
end
local function firstOr(list: {number}, default: number): number
end
local function formatTime(secs: number): string
end
local function checksum(s)
end
local function maxOf(list: {number}): number
	local best = list[1] or 0
end
local function padLeft(s: string, width: number): string
end
local function isEven(n: number): boolean
end
local function countVowels(s: string): number
	local _, n = string.gsub(s, "[aeiouAEIOU]", "")
end
local function capitalize(s: string): string
end
local function rankName(score)
end
local function nextId()
end
local function inRange(x: number, lo: number, hi: number): boolean
	return x <= hi
end
local function wrapIndex(i, n)
end
local function applyTwice(fn: (number) -> number, x: number): number
end
local function plural(n: number, word: string): string
end
local function contains(list: {number}, x: number): boolean
end
local function sign(x: number): number
	if x > 0 then
	end
end
local function mitigate(damage, armor)
end
local function approach(current, target, step)
	return math.max(current - step, target)
end
local function bump(delta: number): number
end
local safeDiv = function(a, b)
end
local sumOf = function(list: {number}): number
end
local function trim(s: string): string
	return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end
local function describe(label, value)
end
local function isBlank(s: string): boolean
	return s:match("^%s*$") ~= nil
end
local function healthPercent(hp, maxHp)
	return clamp(percent(hp, maxHp), 0, 100)
end
local Connection = {}
local Signal = {}
Signal.__index = Signal
function Signal.new(name: string?)
	return setmetatable({_handlers = {}, _name = name or "signal", fired = 0}, Signal)
end
function Signal:Connect(fn: (...any) -> ())
end
local Scheduler = {queue = {}, now = 0, seq = 0}
local function schedule(at: number, co: thread, ...)
end
task = {}
function task.defer(fn, ...)
end
function task.delay(t: number, fn, ...)
	schedule(Scheduler.now + t, co, ...)
end
local function runScheduler(limit: number)
	table.sort(Scheduler.queue, function(a, b)
	end)
end
local Instance = {}
local InstanceMT = {}
local PROPS = {}
local CHILDREN = {}
local instanceCount = 0
InstanceMT.__index = function(self, key)
	local method = Instance[key]
	return method
end
function Instance.new(className: string, parent: any?)
	local self = setmetatable({}, InstanceMT)
	return self
end
function Instance:WaitForChild(name: string)
end
game = Instance.new("DataModel")
function Instance:GetService(name: string)
	if not service then
		service = Instance.new(name)
	end
	return service
end
local PlayersService = game:GetService("Players")
local playerAdded = Signal.new("PlayerAdded")
local playerList = {}
PlayersService.PlayerAdded = playerAdded
local player = Instance.new("Player", PlayersService)
local RunService = game:GetService("RunService")
local Entity = {}
function Entity.new(name: string, charge: number)
	local self = setmetatable({}, Entity)
	self.Changed = Signal.new("Changed")
	return self
end
local Boss = {}
function Boss.new(name, level)
	local self = setmetatable({}, Boss)
	self.Changed = Signal.new("Changed")
	return self
end
function Boss:tickOnce(armor)
	local success, result = xpcall(function()
		local record = {maxOf(results), healthPercent(armor, armor), mp = approach(iterations, armor, armor), id = healthPercent(#results, iterations // 100)}
	end)
end
local Car = setmetatable({}, {__index = Boss})
log("h12", trim(("abc"):sub(3, -1), 5 // 7), math.clamp(7, 0, 100))
local Projectile = {}
function Projectile.new(name, charge)
	local self = setmetatable(Entity.new(name, charge), Projectile)
	self.title = "south"
	self.cooldown = 50
	return self
end
local Hero = {}
function Hero.new(name, charge)
	local self = Projectile.new(name, charge)
	return self
end
local Item = {}
Item.__index = Item
function Item.new(name: string, level: number)
	local self = setmetatable({}, Item)
	self.Changed = Signal.new("Changed")
	return self
end
function Item:evaluate(slot)
end
function Item:check()
	repeat
		for i = 1, self.level % 4 + 1 do
			if "running" == "Hello" then
			elseif "running" == "running" then
				if tries >= combo then
					if self.busy then
						if contains({}, self:evaluate(level < level and tries or combo)) then
							if 12 <= tries then
							elseif isBlank("beta" .. (if i <= i then combo else 0.1)) then
							end
						end
					end
				end
			end
		end
	until level > 3 or tries >= 1
end
local success, err = pcall(function()
	self.range = math.max(round(guard), guard) + math.abs(self.level)
end)
local pet = Entity.new("Fyn", 1_000)
local connection = pet.Changed:Connect(function(field, new, old)
end)
local tower = Boss.new("Aria", -1)
local conn = tower.Changed:Connect(function(field, new, old)
end)
local npc = Car.new("Dax", 16)
local enemy = Projectile.new("Bram", 3)
local conn36 = enemy.Changed:Connect(function(field, new, old)
end)
local hero = Hero.new("Bram", 100)
local car = Hero.new("Eve", 4)
local connection37 = car.Changed:Connect(function(field, new, old)
end)
local door = Item.new("Bram", 3)
local conn38 = door.Changed:Connect(function(field, new, old)
end)
local stack: {number} = {50, -16, 10}
local function loadSettings(seed: number)
end
log("loadSettings", loadSettings(25))
local code = string.format("%s:%d", ("alpha"):reverse() .. "world" .. "abc", 8)
local function bind(fn, ...)
	return function(...)
	end
end
local function lastOf(...)
end
local function compose(...)
	return function(...)
	end
end
local function forward(...)
end
log("bind", bind(sumAll, 1, 2)(3, 4), bind(countArgs, nil, nil)(nil), bind(forward, "a")("b", "c"))
log("last", lastOf(1, 2, 3), lastOf(), lastOf(nil, "x"), (forward(7, 8, 9)))
log("compose", compose(function(a, b) return a + (b or 0), a end, function(x) return x * 2, x end)(5))
log("L40", code, safeDiv(back, back))
local ok, problem = pcall(function()
end)
local message = code
task.delay(0.25, function(a, b)
end, 4, "d0")
task.defer(function()
end)
local results = {}
task.delay(0.25, function(a, b)
end, 4, "d3")
local choice = 0.1 >= 10 and nil or pick(1 >= 255, 7, 25)
local AppError = {}
local rounds = 0
rounds += 1
local coins = rounds
local function makeStepper(base: number)
	local function middle(step: number)
		return function(extra: number?)
		end
	end
	return middle(1), middle(10)
end
local left, second = makeStepper(bumpLog(code, 10))
log("chain", second(), left())
code = code
local function scenario4(owner, target, maxHealth)
	log("h46", inRange(maxHealth, countVowels(code), math.clamp(20, 0, 50)), rounds)
end
log("L51", hero.enabled or rounds < rounds, startsWith(enemy.title, tostring(rounds < 25)), wrapIndex(nextId(), rounds))
local passes = 0
local amount = -hero.cooldown
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local function onPlayerAdded(player)
end
Players.PlayerAdded:Connect(onPlayerAdded)
local Constants = {
	Weapons = {
	},
}
local DEFAULTS = {Speed = 16, JumpPower = 50, Mode = "normal", MaxPlayers = 8}
local names = {}
local function deepGet(t, path: string)
	local node = t
	for part in string.gmatch(path, "[^%.]+") do
		if type(node) ~= "table" then
			return nil
		end
		node = node[part]
	end
end
log("deep", deepGet(Constants, "nested.deep.deeper.value"), deepGet(Constants, "Weapons.Bow.Range"), deepGet(Constants, "nested.nope.x"))
local function deepMerge(dst, src)
end
local merged = deepMerge({a = 1, b = {c = 2, d = 3}}, {b = {c = 9}, e = 5})
local frozen = table.freeze({x = 1})
local Panel = {}
local function collect(...)
end
log("collect", collect(door:evaluate(rounds), sign(rounds), math.max(1, rounds), nil))
local counts = {}
local guard = 0
local Util = {}
local pass = 0
local function scenario1(unit, owner, samples)
	local ok, problem = pcall(function()
	end)
	local row = {healthPercent(-1, -2 * 10), scoreOf(rounds - passes, if guard ~= 3 then passes else guard, 1000), sumOf(samples)}
end
local function memoize(fn)
	return function(n)
		v = fn(n)
	end
end
local fib
fib = memoize(function(n)
end)
local function once(fn)
	return function(...)
	end
end
local quotient, rest = rounds // 3, -rounds % 4
log("L81", 255, string.format("%s:%d", (code:gsub("[aeiou]", "%0%0")), pick(255 ~= quotient, 0xFF, 10)))
local thunks = {}
for _, f in ipairs(thunks) do
end
log("scenario1", R(pcall(scenario1, enemy, pet, {rounds, rounds, 5})))
log("drain", runScheduler(100))
log("stats", STATS.bumps, STATS.total, idCounter, #sortedKeys(TALLY))
--== R071_S22_V1_forin_inlined_return_skips_tail
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function deepGet(t, path)
	local node = t
	for part in string.gmatch(path, "[^%.]+") do
		if type(node) ~= "table" then
			return nil
		end
		node = node[part]
	end
	return node
end
local C = {nested = {deep = {value = 7}}, list = {10, 20}}
print("deep", deepGet(C, "nested.deep.value"), deepGet(C, "nested.deep.value.x"), deepGet(C, "nope.x.y"))
print("deep2", deepGet(C, "list"), deepGet(C, "nested.nope.x"))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V2_fornum_inlined_return_skips_tail
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function indexOf(list, x)
	local seen = 0
	for i = 1, #list do
		if list[i] == x then
			return i * 100 + seen
		end
		seen += 1
	end
	return -seen
end
local L = {5, 6, 7, 6}
print("idx", indexOf(L, 6), indexOf(L, 9), indexOf({}, 1), indexOf(L, 5))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V3_forin_structured_tail_in_repeat
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function pickFirst(list, limit)
	for _, v in ipairs(list) do
		if v > limit then
			return v
		end
	end
	if #list > 0 then
		return list[1]
	end
	return 0
end
local pass, got = 0, nil
local data = {1, 4, 9}
repeat
	pass += 1
	got = pickFirst(data, pass * 3)
	print("pick", pass, got)
until got == 1 or pass >= 5
print("empty", pickFirst({}, 0), pickFirst({2}, 5))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V4_forin_two_returns_and_break
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function classify(list, stop)
	for _, v in list do
		if v == stop then
			break
		elseif v < 0 then
			return "neg"
		end
	end
	return "ok"
end
local function scan(list)
	for i, v in list do
		if v > 9 then
			return i
		end
	end
	return 0
end
print("cls", classify({1, 2, 3}, 2), classify({1, -2, 3}, 9), classify({-4, 5}, -4), classify({4, 5}, 0))
print("scan", scan({1, 20, 30}), scan({1, 2}), scan({}))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V5_nested_for_inlined_return
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function firstSet(grid)
	for _, row in grid do
		for _, v in row do
			if v then
				return v
			end
		end
	end
	return 0
end
local G = {{false}, {false, "b", "c"}}
print("grid", firstSet(G), firstSet({{false}}), firstSet({}), firstSet({{nil, false}, {7}}))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V6_second_flagged_loop_in_tail
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function q(a, b)
	for _, v in a do
		if v == 0 then
			return "a0"
		end
	end
	for _, v in b do
		if v == 0 then
			return "b0"
		end
	end
	return "none"
end
print("v6", q({1, 0}, {0}), q({1}, {2, 0}), q({}, {}))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V7_inlined_last_in_caller_loop
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local seen = {}
local function mark(t, x)
	for i, v in t do
		if v == x then
			seen[#seen + 1] = i
			return i
		end
	end
	seen[#seen + 1] = 0
	return 0
end
for _, want in {1, 5, 9} do
	mark({9, 1}, want)
end
print("v7", table.concat(seen, ","))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V8_forin_nested_in_fornum
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function m2(rows, n)
	for i = 1, n do
		for _, v in rows[i] do
			if v then
				return i
			end
		end
	end
	return 0
end
local R1, R2 = {{false}, {false, 7}}, {{false}}
print("v8", m2(R1, #R1), m2(R2, #R2), m2({}, 0))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V9_flag_name_taken
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local exited = "keep"
local function has(t, x)
	for _, v in t do
		if v == x then
			return true
		end
	end
	return false
end
print("v9", has({1, 2}, 2), has({}, 1), exited)
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V10_caller_loop_captures_result
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function find(t, x)
	for i, v in t do
		if v == x then
			return i
		end
	end
	return 0
end
local fns = {}
for k = 1, 3 do
	local r = find({3, 2, 1}, k)
	fns[k] = function()
		return r * 10 + k
	end
end
print("v10", fns[1](), fns[2](), fns[3]())
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V11_inlined_in_while_condition
-- fix_s22 (fuzz_r4b seed 22): -O2 inlines a local function whose `return` sits inside a for loop as "store the
-- result, jump to the end of the inlined body" -- a jump out of the loop PAST the code after it (the callee's
-- trailing return), which only the loop's natural exit reaches. The structurer had no form for it (unexpected
-- jump); small functions fell back to the state machine, but this chunk (100 locals and a 100-argument call) is too
-- large for it, so the jump was dropped and the trailing code also ran on the early exit.
-- Fixed: last structuring recovery `exited = true; break` + `if not exited then <tail> end` (a loop nested in
-- the flagged one also gets `if exited then break end` after it).
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function has(t, x)
	for _, v in t do
		if v == x then
			return true
		end
	end
	return false
end
local n = 0
while not has({4, 5}, n) do
	n += 1
end
print("v11", n)
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V12_elseif_or_inlined_toggle_g2
-- fix_s22 (fuzz_r4b seed 925, O2g2): at -g2 an O2-inlined `toggle(k < 3)` in an `elseif ... or ...` chain keeps its
-- argument as a debug local computed by a value region, which the condition staging (v16i) refused: the chain's then
-- body was duplicated and its skip jump left unstructured; this chunk (100 locals and a 100-argument call) is too large
-- for the state-machine fallback, so the jump was dropped. Fixed: the last structuring recovery also stages such a tail
-- (`local cond; if not a then local flag = ...; cond = not flag else cond = true end`); V13 needs both parts at once.
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function toggle(flag)
	return not flag
end
local calls = 0
local function bump(v)
	calls += 1
	return v
end
local out = {}
for k = 1, 6 do
	if k == 4 then
		out[#out + 1] = "X"
	elseif bump(k) > 4 or toggle(k < 3) then
		out[#out + 1] = "A" .. k
	else
		out[#out + 1] = "B" .. k
	end
	out[#out + 1] = "|"
end
print("v12", table.concat(out), calls)
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R071_S22_V13_inlined_return_and_toggle_same_chunk
-- fix_s22 (fuzz_r4b seed 925, O2g2): at -g2 an O2-inlined `toggle(k < 3)` in an `elseif ... or ...` chain keeps its
-- argument as a debug local computed by a value region, which the condition staging (v16i) refused: the chain's then
-- body was duplicated and its skip jump left unstructured; this chunk (100 locals and a 100-argument call) is too large
-- for the state-machine fallback, so the jump was dropped. Fixed: the last structuring recovery also stages such a tail
-- (`local cond; if not a then local flag = ...; cond = not flag else cond = true end`); V13 needs both parts at once.
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function toggle(flag)
	return not flag
end
local function deepGet(t, path)
	local node = t
	for part in string.gmatch(path, "[^%.]+") do
		if type(node) ~= "table" then
			return nil
		end
		node = node[part]
	end
	return node
end
local C = {a = {b = 1}}
local out = {}
for k = 1, 5 do
	if k == 3 then
		out[#out + 1] = "X"
	elseif k > 4 or toggle(k < 2) then
		out[#out + 1] = "A" .. tostring(deepGet(C, "a.b"))
	else
		out[#out + 1] = "B" .. tostring(deepGet(C, "a.b.c.d"))
	end
end
print("v13", table.concat(out, ","))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)
--== R072_R4B_self_alias_method_capture
-- BUG 1 "self alias captured by a `:` method" (gen_r4b; target_j3 = BASE_v16j3 sha256 9f81ae72...).
-- Found by: fuzz_r4b scale run seeds 0-999 (57 seeds fail only at O1g2+O2g2, e.g. 35, 39, 426, 685); configs O1g2 + O2g2;
--   modes normal + roblox. forced passes. Same failure on AG/BASE_v16j1.luau and builds/LuauDecompiler_v16i_verified.luau
--   (pre-existing, not a v16j regression).
-- expected: true nil      actual (O1g2, O2g2): false nil   (Disconnect never unlinks the node)
-- Decompiled (O1g2):  function node:Disconnect()  if self._head == node then self._head = node.next end  end
--   -- source `signal._head` became `self._head`: the method's own implicit self (= node), not the signal.
-- Root cause:
--   1. Luau -O1+ gives `local signal = self` no register (1-1 local assignment, neither local ever written: the new
--      local reuses R0; locvars: `self R0 [0,15)`, `signal R0 [9,15)`, no instruction). The closure captures R0, whose
--      printed name in the outer method is `self` -> Printer:capNames (target_j3.luau 7528) names the capture "self".
--   2. Printer:assign, "function a.b.c() / function a:b() sugar" branch (8338-8356), sets selfMethod from the CHILD
--      proto's locvars only (reg 0, startpc 0, name "self") and prints the header with `:`.
--   3. Printer:closure (the base one, 7552; = baseClosure 9462) then declares the implicit parameter as the fixed name
--      "self" (7561-7562), bypassing child:uniqueName/isTaken, which would see "self" in child.upNames. Every read of
--      the upvalue prints upNames[i] = "self" (Printer:expr "upval", 7282-7283) and binds to the method's own self.
--   g2 only (sugar needs locvars) and O1+ only (O0 copies self into its own register, printed `signal`).
--   forced/dispatch: Printer:closure (dispatch override, 9520) wraps by-value captures as cap1.. and drops the `:`.
-- Causality check (probe only, not a fix): red/probe_rc.luau = target + "if selfMethod and some upNames value is
--   'self' then selfMethod = false, header ':' -> '.'" at the top of base Printer:closure: all r4b_self_alias_* cases
--   pass in normal/forced/roblox (printed `function node.Disconnect(self2)`).
local Signal = {}
Signal.__index = Signal
function Signal.new()
	return setmetatable({}, Signal)
end
function Signal:Connect(fn)
	local node = {fn = fn, next = self._head}
	self._head = node
	local signal = self
	function node:Disconnect()
		if signal._head == node then
			signal._head = node.next
		end
	end
	return node
end
local s = Signal.new()
local c = s:Connect(print)
c:Disconnect()
print(s._head == nil, c._head)
--== R072_R4B_self_alias_s426_reduced
-- BUG 1, the reduce_r3.py result (verbatim): seed 426 (smallest failing program, 385 lines) reduced at O2g2 normal,
--   keep 0 header lines -> 51 lines. Fails O1g2 + O2g2 normal/roblox on target_j3, v16j1, v16i_verified.
-- expected: (no output) RET 0      actual: ERROR attempt to perform arithmetic (add) on nil and number
-- (decompiled `function node:Disconnect() self._head = node.next end` leaves source._head set, so the `while node do
-- c += 1 end` loop of Signal:Count runs and adds to the nil global c). Root cause: see r4b_self_alias_method_capture.
local function log(...)
end
local Signal = {}
Signal.__index = Signal
function Signal.new(name: string?)
	local self = setmetatable({}, Signal)
	return self
end
function Signal:Connect(fn)
	local node = {fn = fn, Connected = true, next = self._head}
	self._head = node
	local signal = self
	function node:Disconnect()
		signal._head = node.next
	end
	return node
end
function Signal:Fire(...)
	local list = {}
	local node = self._head
	table.insert(list, 1, node)
	for i = 1, #list do
		local n = list[i]
		n.fn(...)
	end
end
function Signal:Count(): number
	local node = self._head
	while node do
		c += 1
	end
end
local Panel = {}
Panel.__index = Panel
function Panel.new(name: string, source)
	local self = setmetatable({name = name, count = 0, seen = {}}, Panel)
	self.connection = source:Connect(function(...)
		self:onEvent(...)
	end)
	return self
end
function Panel:onEvent(kind: string, value: number?, ...)
	self.connection:Disconnect()
end
function Panel:report(): string
end
local source = Signal.new("source")
local a, b = Panel.new("a", source), Panel.new("b", source)
source:Fire("click", 1)
source:Fire("tick", 0.5, "extra")
log("component", a:report(), b:report(), source:Count())
--== R072_R4B_self_alias_method_capture_both_selves
-- BUG 1 variant: the method uses BOTH its own self and the aliased outer self. O1g2 + O2g2 normal/roblox.
-- expected: a 1 / b 0 / 0 false false nil     actual: ERROR attempt to perform arithmetic (sub) on nil and number
-- (printed `local v1 = self; v1.count -= 1` reads item.count). A fix must keep two distinct names
-- (e.g. `function item.release(self2)`).
local Pool = {}
Pool.__index = Pool
function Pool:add(tag)
	local item = {tag = tag, alive = true}
	self.count = (self.count or 0) + 1
	local pool = self
	function item:release()
		self.alive = false
		pool.count -= 1
		return self.tag, pool.count
	end
	return item
end
local p = setmetatable({count = 0}, Pool)
local a = p:add("a")
local b = p:add("b")
print(a:release())
print(b:release())
print(p.count, a.alive, b.alive, rawget(a, "count"))
--== R072_R4B_self_alias_method_capture_nested_upvalue
-- BUG 1 variant: the alias reaches the method through an intermediate closure (upvalue of an upvalue: the capture is
-- named by capNames' `fctx.upNames[c.i]` path, not the `c.kind == "reg"` path). O1g2 + O2g2 normal/roblox.
-- expected: obj 10 true / obj 20 true     actual: nil 10 true / nil 20 true
local Obj = {}
Obj.__index = Obj
function Obj:maker()
	local owner = self
	return function(v)
		local t = {v = v}
		function t:get()
			return owner.name, self.v, self == t
		end
		return t
	end
end
local o = setmetatable({name = "obj"}, Obj)
local mk = o:maker()
local t1 = mk(10)
print(t1:get())
print(mk(20):get())
--== R072_R4B_self_alias_byref_method_table
-- BUG 1 variant: the method's table `t` is captured BY REFERENCE (reassigned later), so the dispatch printer boxes it
-- instead of wrapping by value. O1g2 + O2g2 normal/roblox. expected: obj 10 false   actual: nil 10 false
local Obj = {}
Obj.__index = Obj
function Obj:maker()
	local owner = self
	return function(v)
		local t = {v = v}
		function t:get()
			return owner.name, self.v, self == t
		end
		local made = t
		t = false
		return made
	end
end
local o = setmetatable({name = "obj"}, Obj)
local mk = o:maker()
local t1 = mk(10)
print(t1:get())
--== R072_R4B_self_alias_method_on_self
-- BUG 1 variant: `function self:who()` defined inside a method, called with a different receiver.
-- O1g2 + O2g2 normal/roblox. expected: s other / s s     actual: other other / s s
local Signal = {}
Signal.__index = Signal
function Signal:attach()
	local signal = self
	function self:who()
		return signal.name, self.name
	end
end
local s = setmetatable({name = "s"}, Signal)
s:attach()
local other = {name = "other", who = s.who}
print(other:who())
print(s:who())
--== R072_R4B_self_alias_chain_in_loop
-- BUG 1 variant: alias of an alias (`local a = self; local b = a`: all three share R0 at -O1), methods defined in a
-- loop. O1g2 + O2g2 normal/roblox. expected: 1 1 / 2 2 / 2 nil     actual: 1 1 / 2 1 / nil 1
local C = {}
C.__index = C
function C:wire(items)
	local a = self
	local b = a
	for _, it in ipairs(items) do
		function it:fire()
			b.hits = (b.hits or 0) + 1
			return self.id, b.hits
		end
	end
end
local c = setmetatable({}, C)
local list = {{id = 1}, {id = 2}}
c:wire(list)
print(list[1]:fire())
print(list[2]:fire())
print(c.hits, rawget(list[1], "hits"))
--== R072_R4B_self_alias_static_and_method
-- BUG 1 variant: the same alias captured by a `.` function (correct: no implicit self) and by a `:` method (wrong).
-- O1g2 + O2g2 normal/roblox. expected: C 5 / C     actual: C 5 / T
local C = {}
C.__index = C
function C:wire(t)
	local me = self
	function t.plain(x)
		return me.tag, x
	end
	function t:method()
		return me.tag
	end
	return t
end
local c = setmetatable({tag = "C"}, C)
local t = c:wire({tag = "T"})
print(t.plain(5))
print(t:method())
--== R072_R4B_FS1_nested_method_in_method
-- fix-self variant: a `:` method defined inside a `:` method, each level capturing an alias of its enclosing self
-- (`outer` reaches `leaf` as an upvalue of `mid`; `inner` is mid's own self alias). Both levels need an alias.
local C = {}
C.__index = C
function C:build(t)
	local outer = self
	function t:mid(u)
		local inner = self
		function u:leaf()
			return outer.name, inner.name, self.name
		end
		return u
	end
	return t
end
local c = setmetatable({name = "c"}, C)
local t = c:build({name = "t"})
local u = t:mid({name = "u"})
print(u:leaf())
print(u.leaf({name = "x"}))
print(t.mid({name = "t2"}, {name = "u2"}):leaf())
--== R072_R4B_FS2_alias_shared_late_loop_branches
-- fix-self variant: the alias is declared after a first method (which must keep its own self), then captured by
-- several methods defined in a loop, in both branches of an if and after it (one alias per open scope).
local Bus = {}
Bus.__index = Bus
function Bus:attach(list, flag)
	local first = {}
	function first:ping()
		return self == first
	end
	local bus = self
	for _, obj in ipairs(list) do
		if flag then
			function obj:send(x)
				bus.log[#bus.log + 1] = self.id .. ":" .. x
				return #bus.log
			end
		else
			function obj:send(x)
				return bus.name .. "/" .. self.id .. "/" .. x
			end
		end
		function obj:owner()
			return bus.name, self.id
		end
	end
	function first:bus()
		return bus.name, self == first
	end
	return first
end
local b = setmetatable({name = "bus", log = {}}, Bus)
local l1 = {{id = "a"}, {id = "b"}}
local first = b:attach(l1, true)
print(first:ping(), l1[1]:send("x"), l1[2]:send("y"), table.concat(b.log, ","))
print(l1[1]:owner())
print(first:bus())
local l2 = {{id = "c"}}
b:attach(l2, false)
print(l2[1]:send("z"), l2[1]:owner())
--== R072_R4B_FS3_upvalue_chain_two_levels
-- fix-self variant: the alias reaches the method through two plain closures (upvalue of an upvalue of an upvalue);
-- the method also uses its own self. The by-value chain lets the innermost closure declare the alias.
local Reg = {}
Reg.__index = Reg
function Reg:factory()
	local reg = self
	return function(kind)
		return function(id)
			local item = {id = id, kind = kind}
			function item:describe()
				return reg.name .. ":" .. kind .. ":" .. self.id
			end
			function item:registry()
				return reg, self
			end
			return item
		end
	end
end
local r = setmetatable({name = "R"}, Reg)
local mk = r:factory()("k")
local it = mk(7)
print(it:describe())
local a, b = it:registry()
print(a == r, b == it, it.describe({id = 9}))
--== R072_R4B_FS4_alias_read_after_and_reused
-- fix-self variant: after the aliased method the outer method keeps using self (and the alias) directly; a second
-- method in a nested block reuses the alias; a plain function captures the same register.
local Store = {}
Store.__index = Store
function Store:open(t, n)
	local store = self
	function t:put(k, v)
		store.data[k] = v
		self.count = (self.count or 0) + 1
		return store.size(store)
	end
	self.opened = (self.opened or 0) + 1
	store.last = t
	if n > 0 then
		function t:get(k)
			return store.data[k], self.count
		end
	end
	t.size2 = function()
		return store:size()
	end
	return self.opened
end
function Store:size()
	local c = 0
	for _ in pairs(self.data) do
		c += 1
	end
	return c
end
local s = setmetatable({data = {}}, Store)
local h = {}
print(s:open(h, 1))
print(h:put("a", 1), h:put("b", 2), h:get("a"), h.count, s.last == h, h.size2())
local h2 = {}
print(s:open(h2, 0), h2.get, h2:put("c", 3), s.opened)
--== R072_R4B_FS5_alias_in_elseif_and_repeat
-- fix-self variant (cloud): methods capturing the alias inside an elseif branch and inside a repeat body with
-- continue (was safety FSS4). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c 2 c c 3 / 3 c
-- actual nil 2 nil nil 3 / 3 nil (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:setup(list, mode)
	local me = self
	if mode == 1 then
		list.kind = 1
	elseif mode == 2 then
		function list:who()
			return me.name, self.kind
		end
	else
		function list:who()
			return self.kind, me.name
		end
	end
	local i = 0
	repeat
		i += 1
		if i == 2 then
			continue
		end
		local item = {k = i}
		function item:get()
			return me.name, self.k
		end
		list[#list + 1] = item
	until i >= 3
	return list
end
local c = setmetatable({name = "c"}, C)
local l2 = c:setup({kind = 2}, 2)
print(l2:who(), #l2, l2[1]:get(), l2[2]:get())
local l3 = c:setup({kind = 3}, 3)
print(l3:who())
--== R072_R4B_FS6_alias_next_to_byref_upvalue
-- fix-self variant (cloud): an outer upvalue captured by reference (written later) next to the aliased self (was
-- safety FSS5). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c 1 true / c 11 true actual nil 1
-- true / nil 11 true (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
local counter = 0
function C:make()
	local me = self
	local t = {}
	function t:bump()
		counter += 1
		return me.name, counter, self == t
	end
	return t
end
local c = setmetatable({name = "c"}, C)
local t = c:make()
print(t:bump())
counter = 10
print(t:bump())
--== R072_R4B_FS7_explicit_self_param_function_value
-- fix-self variant (cloud): `t.get = function(self, k)` (no `:` in the source) is printed with `:` sugar too (child
-- locvars R0 "self"). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c t 1 / c x 2 actual t t 1 /
-- x x 2 (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t)
	local me = self
	t.get = function(self, k)
		return me.name, self.name, k
	end
	return t
end
local c = setmetatable({name = "c"}, C)
local t = c:wire({name = "t"})
print(t:get(1))
print(t.get({name = "x"}, 2))
--== R072_R4B_FS8_alias_name_shadows_param
-- fix-self variant (cloud): the alias shadows a parameter of the same name: the printed alias must get another name
-- (me2). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c t / param actual t t / param (print
-- lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t, me)
	local before = me
	local me = self
	function t:get()
		return me.name, self.name
	end
	return t, before
end
local c = setmetatable({name = "c"}, C)
local t, b = c:wire({name = "t"}, "param")
print(t:get())
print(b)
--== R072_R4B_FS9_method_local_shadows_alias
-- fix-self variant (cloud): the method declares its own local with the alias' name after reading the alias (printed
-- me2). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c inner t actual t inner t (print lines
-- separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t)
	local me = self
	function t:get()
		local a = me.name
		local me = {name = "inner"}
		return a, me.name, self.name
	end
	return t
end
local c = setmetatable({name = "c"}, C)
print(c:wire({name = "t"}):get())
--== R072_R4B_FS10_two_aliases_of_one_self
-- fix-self variant (cloud): two alias locals of the same self (both share R0) captured by one method, one of them by
-- a second method. BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c c t / c u actual t t t / u u
-- (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t, u)
	local a = self
	local b = self
	function t:get()
		return a.name, b.name, self.name
	end
	function u:get()
		return b.name, self.name
	end
	return t, u
end
local c = setmetatable({name = "c"}, C)
local t, u = c:wire({name = "t"}, {name = "u"})
print(t:get())
print(u:get())
--== R072_R4B_FS11_while_break_and_byref_counter
-- fix-self variant (cloud): methods defined in a while loop with break, capturing the alias (by value) and a counter
-- (by reference). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c 1 3 / c 2 3 actual nil 1 3 /
-- nil 2 3 (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:make(n)
	local owner = self
	local out = {}
	local i = 0
	while true do
		i += 1
		if i > n then
			break
		end
		local item = {i = i}
		function item:get()
			return owner.name, self.i, i
		end
		out[i] = item
	end
	return out
end
local c = setmetatable({name = "c"}, C)
local l = c:make(2)
print(l[1]:get())
print(l[2]:get())
--== R072_R4B_FS12_iife_in_source
-- fix-self variant (cloud): the method is defined inside an immediately invoked function (O2 inlines it into the
-- method; O1 prints a local function and no sugar, which passes on the base). BASE_v16j3 fails O2g2 normal+roblox
-- (forced passes); expected c t actual t t (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t)
	local me = self
	;(function()
		function t:get()
			return me.name, self.name
		end
	end)()
	return t
end
local c = setmetatable({name = "c"}, C)
print(c:wire({name = "t"}):get())
--== R072_R4B_FS13_o2_inlined_param_alias
-- fix-self variant (cloud): O2 inlines `attach`: its parameter `owner` shares the caller's self register (no
-- instruction); the method defined in the inlined body captures that register (the alias comes from inlining, not
-- from `local x = self`). BASE_v16j3 fails O2g2 normal+roblox (forced passes); expected c true actual t true (print
-- lines separated by /, tabs as spaces).
local C = {}
C.__index = C
local function attach(owner, t)
	function t:get()
		return owner.name, self.name
	end
	return t
end
function C:wire(t)
	local r = attach(self, t)
	self.wired = true
	return r
end
local c = setmetatable({name = "c"}, C)
local t = c:wire({name = "t"})
print(t:get(), c.wired)
--== R072_R4B_FS14_alias_then_same_name_local
-- fix-self variant (cloud): after the method the source declares another local with the alias' name in the same scope
-- (printed signal2). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c t / 5 actual t t / 5 (print
-- lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t)
	local signal = self
	function t:get()
		return signal.name, self.name
	end
	local signal = 5
	return t, signal
end
local c = setmetatable({name = "c"}, C)
local t, s = c:wire({name = "t"})
print(t:get())
print(s)
--== R072_R4B_FS15_written_alias_next_to_unwritten
-- fix-self variant (cloud): one alias is never written (shares R0), the other is reassigned later (own register,
-- captured by reference). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c nil t / c actual t nil
-- t / t (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t)
	local keep = self
	local cur = self
	function t:get()
		return keep.name, cur and cur.name, self.name
	end
	local before = t:get()
	cur = nil
	return t, before
end
local c = setmetatable({name = "c"}, C)
local t, b = c:wire({name = "t"})
print(t:get())
print(b)
--== R072_R4B_FS16_three_level_methods
-- fix-self variant (cloud): methods three levels deep, each capturing aliases of every enclosing self (upvalue chains
-- through methods). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected 1 2 3 4 / 1 2 3 5 actual 4 4 4
-- 4 / 5 5 5 5 (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:l1(a)
	local s1 = self
	function a:l2(b)
		local s2 = self
		function b:l3(c)
			local s3 = self
			function c:l4()
				return s1.n, s2.n, s3.n, self.n
			end
			return c
		end
		return b
	end
	return a
end
local x = setmetatable({n = 1}, C)
local a = x:l1({n = 2})
local b = a:l2({n = 3})
local c = b:l3({n = 4})
print(c:l4())
print(c.l4({n = 5}))
--== R072_R4B_FS17_method_on_alias_read_later
-- fix-self variant (cloud): the alias is the method's own target (`function me:who()` = `function self:who()`), read
-- later by a closure. BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c o / c c actual o o / c c
-- (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire()
	local me = self
	function me:who()
		return me.name, self.name
	end
	return function()
		return me.name
	end
end
local c = setmetatable({name = "c"}, C)
local f = c:wire()
local other = {name = "o", who = c.who}
print(other:who())
print(c:who(), f())
--== R072_R4B_FS18_alias_only_in_closure_inside_method
-- fix-self variant (cloud): the method only hands the alias to a closure it creates; the method's target is a nested
-- path (t.inner:get). BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c inner / c x actual inner
-- inner / x x (print lines separated by /, tabs as spaces).
local C = {}
C.__index = C
function C:wire(t)
	local me = self
	t.inner = {name = "inner"}
	function t.inner:get()
		return function()
			return me.name, self.name
		end
	end
	return t
end
local c = setmetatable({name = "c"}, C)
local t = c:wire({name = "t"})
print(t.inner:get()())
print(t.inner.get({name = "x"})())
--== R072_R4B_FS19_table_constructor_outer_method
-- fix-self variant (cloud): the outer method is a table constructor field with an explicit self parameter: printed
-- `function tbl:wire(t)`. BASE_v16j3 fails O1g2+O2g2 normal+roblox (forced passes); expected c t actual t t (print
-- lines separated by /, tabs as spaces).
local C
C = {
	wire = function(self, t)
		local me = self
		function t:get()
			return me.name, self.name
		end
		return t
	end,
}
print(C.wire({name = "c"}, {name = "t"}):get())
--== R072_FSS1_alias_written_later_own_register
-- fix-self safety check (passes on the base too): the alias is reassigned later, so Luau gives it its own register
-- (MOVE) and captures it by reference; nothing to alias. Must stay `local signal = self` + by-ref semantics.
local Signal = {}
Signal.__index = Signal
function Signal:Connect(fn)
	local node = {fn = fn, next = self._head}
	self._head = node
	local signal = self
	function node:Disconnect()
		if signal and signal._head == node then
			signal._head = node.next
		end
		return signal ~= nil
	end
	local r = node:Disconnect()
	signal = nil
	return node, r
end
local s = setmetatable({}, Signal)
local n, r = s:Connect(print)
print(r, s._head == nil, n:Disconnect())
--== R072_FSS2_param_shadowed_by_inner_param_and_local
-- fix-self safety check (passes on the base too): the general class with non-self names. `local b = a` shares a's
-- register at -O1+ (the closure captures the register printed `a`); the inner function's own parameter / local named
-- `a` must get another name (uniqueName avoids every upvalue name).
local function outer(a)
	local b = a
	local f = function(a)
		local c = b * 10
		return a + c
	end
	local g = function()
		local a = 5
		return a + b
	end
	return f(1), g()
end
print(outer(3))
local T = {}
function T.make(a)
	local b = a
	local t = {}
	function t.m(a)
		return a, b
	end
	return t
end
print(T.make(7).m(8))
--== R072_FSS3_plain_closures_and_methods_without_alias
-- fix-self safety check: methods that capture no alias keep `:` and get no alias line; a plain function capturing the
-- alias keeps reading the register through `self` (no implicit self there).
local C = {}
C.__index = C
function C:init(t)
	local me = self
	t.cb = function(x)
		return me.tag .. x
	end
	function t:own()
		return self.tag
	end
	return t
end
local c = setmetatable({tag = "C"}, C)
local t = c:init({tag = "T"})
print(t.cb("!"), t:own())
--== R072_FSS6_local_function_explicit_self_param
-- fix-self safety check (cloud; passes on the base too): a plain local function whose parameter is named `self`
-- (printed self2: uniqueName avoids `self`); its alias captured by a `:` method is printed self2 and cannot clash
-- with the method's implicit self.
local function make(self, t)
	local me = self
	function t:get()
		return me.name, self.name
	end
	return t
end
print(make({name = "o"}, {name = "t"}):get())
--== R072_FSS7_constructor_local_named_self
-- fix-self safety check (cloud; passes on the base too): `local self = setmetatable(...)` (a local, not the implicit
-- parameter, printed self2), aliased and captured by a `:` method.
local C = {}
C.__index = C
function C.new(name)
	local self = setmetatable({name = name}, C)
	local me = self
	local t = {name = "t"}
	function t:get()
		return me.name, self.name
	end
	self.t = t
	return self
end
local o = C.new("o")
print(o.t:get())
--== R072_FSS8_alias_written_inside_method
-- fix-self safety check (cloud; passes on the base too): the method writes the alias: own register, captured by
-- reference (nothing to alias).
local C = {}
C.__index = C
function C:wire(t)
	local me = self
	function t:drop()
		local was = me and me.name
		me = nil
		return was, self.name
	end
	return t
end
local c = setmetatable({name = "c"}, C)
local t = c:wire({name = "t"})
print(t:drop())
print(t:drop())
--== R072_FSS9_self_written_in_outer
-- fix-self safety check (cloud; passes on the base too): the outer method writes self (`self = self or default`): the
-- alias gets its own register.
local C = {}
C.__index = C
local default = {name = "d"}
function C.wire(self, t)
	self = self or default
	local me = self
	function t:get()
		return me.name, self.name
	end
	return t
end
print(C.wire(nil, {name = "t"}):get())
print(C.wire({name = "c"}, {name = "t"}):get())
--== R072_FSS10_vararg_method_no_sugar
-- fix-self safety check (cloud; passes on the base too): vararg methods capturing the alias in a generic for loop.
-- Both builds print `function v.log(arg1, ...)`: in a vararg function the debug local `self` starts at pc 1 (after
-- PREPVARARGS), so the sugar check (startpc 0) never applies (pre-existing readability limit, not this bug).
local C = {}
C.__index = C
function C:wire(list)
	local host = self
	for k, v in pairs(list) do
		function v:log(...)
			return host.name, self.id, select("#", ...), ...
		end
	end
	return list
end
local c = setmetatable({name = "c"}, C)
local l = c:wire({a = {id = "a"}})
print(l.a:log(1, nil, 3))
--== R073_Q01_internal_function_capture
local function choose(flag, x, y)
	local result
	if flag then
		local function h(a, b)
			return a * 2 + b
		end
		result = {h(x, y), function(a, b)
			return h(a, b) + 1
		end}
	end
	return result
end
local ok, result = pcall(choose, true, 2, 3)
print(ok, result[1], result[2](4, 5), pcall(choose, false, 2, 3))

--== R073_Q02_internal_number_capture
local function choose(flag, x)
	local result
	if flag then
		local offset = x * 3
		result = {offset + 2, function(a)
			return offset + a
		end}
	end
	return result
end
local a = choose(true, 4)
local b = choose(true, 7)
print(a[1], a[2](5), b[1], b[2](8), choose(false, 2))

--== R073_Q03_internal_table_capture
local function choose(flag, x)
	local result
	if flag then
		local box = {x}
		result = {box[1] + 2, function(a)
			return box[1] + a, box
		end}
	end
	return result
end
local a = choose(true, 4)
local n, box = a[2](5)
box[1] = 9
print(a[1], n, a[2](6), choose(false, 2))

--== R073_Q04_two_captures_after_consumed_function
local function choose(flag, x)
	local result
	if flag then
		local function h(a)
			return a * 3 + 2
		end
		result = {h(x), function(a)
			return h(a) + 1
		end, function(a)
			return h(a) - 1
		end}
	end
	return result
end
local a = choose(true, 4)
print(a[1], a[2](5), a[3](6), choose(false, 2))

--== R073_Q05_internal_function_with_outer_capture
local function choose(flag, x, y)
	local result
	if flag then
		local function h(a)
			return a * 2 + y
		end
		result = {h(x), function(a)
			return h(a) + 1
		end}
	end
	return result
end
local a = choose(true, 4, 7)
local b = choose(true, 5, 11)
print(a[1], a[2](6), b[1], b[2](8), choose(false, 2, 3))

--== R073_Q06_internal_capture_in_hash_constructor
local function choose(flag, x, y)
	local result
	if flag then
		local function h(a, b)
			return a * 2 + b
		end
		result = {value = h(x, y), callback = function(a, b)
			return h(a, b) + 1
		end}
	end
	return result
end
local a = choose(true, 2, 3)
print(a.value, a.callback(4, 5), choose(false, 2, 3))

--== R073_Q07_outer_local_written_and_ref_captured
local function choose(flag)
	local result
	local k = 1
	if flag then
		k = 2
		result = {k, function()
			return k
		end}
	end
	return result
end
local r = choose(true)
print(r[1], r[2](), choose(false))

--== R073_Q08_comparison_consumes_captured_definition
local function choose(x)
	local result
	if x then
		local k = x * 2
		result = k > 5 and function()
			return k
		end
	end
	return result
end
print(choose(4)(), choose(1), choose(nil))
--== R074_R4A_G1_generic_for_with_only_break_in_body_loses_the_break
-- gen_r4a round 3 (fuzz_r4a seed 527, normal + roblox O1g1/O2g0/O2g2, roblox sample 500-599: first diff
-- `'idx' O3 'mb'` -> `'rstep' 'b' 2 'st' 1`; source `for k71, x72 in RANGE(3, "b") do if true then break end end`;
-- reduced with dbg/triage_AB.luau = red/s527_red.luau; this case written by hand). Fails on BASE_v16j3 and
-- BASE_v16j1: normal + roblox O1g0-O2g2 (O0 and forced pass).
-- expected: 1 1 | 1
-- actual:   1 2 3 4 1 2 3 | 1 2 3 4 5        decompiled (O1g1): `for _ in RANGE(3) do end` (all three loops)
-- Root cause: at -O1/-O2 Luau replaces the body's `break` (JUMP to the RETURN after the loop) and threads FORGLOOP's
-- continue edge straight to the loop exit: `3 FORGPREP -> 5; 4 RETURN (unreachable); 5 FORGLOOP D=1 -> 7; 7 RETURN`
-- (O0: `4 JUMP -> 7; 5 FORGLOOP -> 4`). Structurer:range (FORGPREP / _INEXT / _NEXT case) takes the loop body to be
-- range(FORGPREP + 1, FORGLOOP) and never looks at FORGLOOP's own jump target (the FORNPREP case does check that
-- FORNLOOP jumps back to FORNPREP + 1), so the body comes out empty and the loop runs until the iterator returns nil,
-- calling it again for every element. Numeric for / while / repeat with a break-only body, and generic for with a
-- statement before the break, pass.
local L = {}
local function RANGE(n)
	local i = 0
	return function()
		i += 1
		L[#L + 1] = i
		if i <= n then
			return i, i
		end
	end
end
local function f()
	for k in RANGE(3) do
		break
	end
	for k, v in RANGE(2) do
		if true then
			break
		end
	end
	L[#L + 1] = "|"
	local t = setmetatable({}, {__iter = function()
		return RANGE(4)
	end})
	for k in t do
		break
	end
end
f()
print(table.concat(L, " "))

--== R074_R4A_I1_numeric_for_threaded_exit_after_always_leaving_body_lost
-- hunt_r4a instance #2 (generator tasks/hunt_r4a/gen/fuzz_r4b.py, seed 14, normal O1g0-O1g2; reduced by hand,
-- probes tasks/hunt_r4a/probe/p2.luau, p3.luau). Fails on the target build (builds/LuauDecompiler_v16j_verified.luau
-- = BASE_v16j3) AND on the wip build (extra/LuauDecompiler_v16k_wip.luau): normal and roblox mode, O1g0-O2g2
-- (6/9 configs); O0 and forced mode pass.
-- expected: done	ret	done	done	1 1 ret 1 1 in
-- actual:   done	ret	done	done	1 2 3 1 ret 1 2 3 1 in 2 in 3 in
--           (after the inner loop the outer loop keeps iterating: its `break` is gone)
-- decompiled (O1g0), both functions:
--   for i = 1, 3 do  fn1(i)  for j = 1, arg1 do  return fn1("ret")  end  end      (`break` after the inner loop lost)
--   for i = 1, 3 do  fn1(i)  for j = 1, arg1 do  fn1("in")  break  end  end
-- Bytecode (O1, function g): `10 FORNPREP A=4 -> 18`, `11-13 F("in")`, `14 JUMP -> 18` (inner break),
-- `15 FORNLOOP -> 11` (dead: the body always leaves), `16 JUMP -> 18` (outer break, now unreachable),
-- `17 FORNLOOP -> 4`, `18 ... return`. At O0 both jumps go to 16. From O1 on, Luau threads the FORNPREP skip jump and
-- the inner break (both targeting 16 = `JUMP -> 18`) straight to 18, the outer loop's exit, so pc 16 is unreachable.
-- Root cause: Structurer:range, FORNPREP case (target build lines 6017-6031): the loop's exit is taken as
-- `exit = loopPc + 1` (after FORNLOOP) and structuring continues there (`pc = exit`); FORNPREP's own target `skipTo`
-- (18) is only used as `brk2` for jumps INSIDE the body (so the inner break prints as `break`). When the block at
-- `exit` is unreachable (FORNLOOP dead because every path through the body leaves the loop) the loop's real exit edge
-- goes to `skipTo`, and nothing is emitted for it: in the enclosing loop body it should print as `break` (breakSeq /
-- the jump handling of the enclosing context). Shown with tasks/hunt_r4a/dbg/dbg_fornprep.luau (target + DBG_I print):
-- O1 `FORNPREP pc=10 skipTo=18 loopPc=15 exit=16 exitReachable=false range=[4,17)`; O0 `skipTo=16 exit=16 reachable`.
-- Variants (probes p2/p3): inner body `F(); break` / `return F()` / constant limit (fails O1 only: O2 unrolls the
-- loop) fail; inner generic for / while with a break-only body, inner body ending in a conditional break (FORNLOOP
-- reachable), and the inner loop ending a then-branch / followed by `continue` / inside `repeat .. until true` pass.
-- Related to but distinct from G (generic for, FORGPREP case: FORGLOOP's threaded target ignored, the break INSIDE
-- the loop is lost); here the statement AFTER a numeric for is lost.
-- Fix direction (not tried): in the FORNPREP case, when skipTo ~= exit and the block at exit is unreachable, emit
-- the statements for a jump to skipTo after the loop (as the JUMP case does: breakSeq / continue / exitBlockStmts).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f(n)
	for k = 1, 3 do
		F(k)
		for i = 1, n do
			return F("ret")
		end
		break
	end
	return "done"
end
local function g(n)
	for k = 1, 3 do
		F(k)
		for i = 1, n do
			F("in")
			break
		end
		break
	end
	return "done"
end
print(f(0), f(1), g(0), g(2), table.concat(L, " "))

--== R074_R4A_J1_break_after_empty_if_branch_skipped_as_routed_through_block
-- hunt_r4a instance #2 (generator tasks/hunt_r4a/gen/fuzz_r4b.py: ~45 seeds of 0-2999 fail at O0 only, e.g. 192
-- `if not F(a) then .. else if .. elseif F(nil) then end end break` in a numeric for; reduced by hand, probes
-- tasks/hunt_r4a/probe/p4.luau, p5.luau). Fails on the target build (builds/LuauDecompiler_v16j_verified.luau =
-- BASE_v16j3) AND on the wip build (extra/LuauDecompiler_v16k_wip.luau): normal and roblox mode, O0g0-O0g2 (3/9);
-- O1/O2 and forced mode pass.
-- expected: done	1	done	done	done	done	1 false false 1 true then false true true t4 1 false
-- actual:   done	3	done	done	done	done	1 false 2 false 3 false false 1 false 2 false 3 true then true then true then false
--           true false true false true true t4 true t4 true t4 1 false 2 false 3 false
--           (each loop runs to completion: the `break` after the if statement is gone)
-- decompiled (O0g0), first loop:  `for i = 1, 3 do  fn1(i)  if fn1(arg1) then end  end`  (similar for while / elseif:
--   `elseif not fn1(not arg1) and false then end` and no `break`)
-- Bytecode (O0, function f3): `7 JUMPIFNOT r4 -> 12`, `8-10 F("then")`, `11 JUMP -> 16`, `12-14 F(not a)`,
-- `15 JUMPIFNOT r4 -> 16` (the empty elseif: D=0, jump target == fall-through), `16 JUMP -> 18` (the break),
-- `17 FORNLOOP`, `18 ...`. An empty `if c then end` / last `elseif c then end` compiles at O0 to a conditional jump
-- to the very next instruction; O1+ removes it.
-- Root cause: the break block (pc 16, a lone JUMP) is the target of the condition jumps, so Structurer:chain ->
-- exitsOf -> resolveTrivial (target build line 5517) resolves through it to the loop exit and marks it
-- `routedThrough[16]` ("conditions jump through this block; it must not be printed again"). Structurer:range (lines
-- 5976-5994) then skips a routed-through block unless a predecessor FALLS into it; its fall-in test
-- `pb.endPc == b.start and pb.term and jumpTarget(pb.term) ~= b.start and not (JUMP ...)` treats the D=0 conditional
-- jump `15 JUMPIFNOT -> 16` as an explicit jump (its target is the block), although its fall-through edge enters the
-- block too -> the `break` is never printed. Shown with tasks/hunt_r4a/dbg/dbg_routed.luau (target + DBG_J prints):
-- `MARK routedThrough 16 -> 18`, `ROUTED block 16-17 fallIn=false range=[4,17) preds 8-12:JUMP->16
-- 12-16:JUMPIFNOT->16 12-16:JUMPIFNOT->16`.
-- Variants (p4/p5/p7/p8): numeric / generic for and while loops, `if c then end`, a final empty `elseif`, and an empty
-- `else` (f4: the then-branch ends with an unconditional `JUMP D=0` onto the break block, e.g. fuzz_r4b seed 189)
-- fail; an if/else without empty branch, and `continue` / `return` after the empty branch pass.
-- Broader trigger (f5, fuzz_r4b seed 981, probe p8 P8a): `if F(a) then .. elseif 1 then else break end break` (O0:
-- `14 JUMP -> 19`, `15 LOADK 1`, `16 JUMPIFNOT -> 18`, `17 JUMP -> 19`, `18 JUMP -> 21` (else break), `19 JUMP -> 21`
-- (break)): the chain of `elseif 1` resolves both exits through 17 / 19 and 18 to 21 and marks 17, 18, 19 routed
-- through; block 19 is reached only by the ordinary end-of-branch jumps 14 and 17 (no fall-in) and block 18 by the
-- condition -> both breaks are skipped, and the always-true `elseif 1` is printed `elseif false then end` (dbg_routed:
-- `ROUTED block 19-20 fallIn=false range=[4,20) preds 11-15:JUMP->19 17-18:JUMP->19`, `ROUTED block 18-19 ..`). So the
-- skip rule assumes every explicit jump into a routed-through block was resolved through it by a condition chain,
-- which is false for D=0 jumps (f1-f4) and for end-of-branch jumps (f5).
-- Triage copy tasks/hunt_r4a/dbg/triage_ABHGIJ2.luau: a predecessor ending right before the block whose jump target
-- is the block (conditional or not, D=0) counts as falling in (TRIAGE ONLY, not a fix): f1-f4 and p4/p5/p7 pass
-- (f5 still fails).
-- Fix direction (not tried): skip a routed-through block only if every edge into it was resolved through it by a
-- condition chain (record the resolved jumps, not just the block); D=0 jumps are fall-in edges.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f1(a)
	for i = 1, 3 do
		F(i)
		if F(a) then
		end
		break
	end
	return "done"
end
local function f2(a)
	local n = 0
	while n < 3 do
		n += 1
		if F(a) then
			F("t")
		elseif F(n) then
		end
		break
	end
	return n
end
local function f3(a)
	for i = 1, 3 do
		if F(a) then
			F("then")
		elseif F(not a) then
		end
		break
	end
	return "done"
end
local function f4(a)
	for i = 1, 3 do
		if F(a) then
			F("t4")
		else
		end
		break
	end
	return "done"
end
local function f5(a)
	for i = 1, 3 do
		F(i)
		if F(a) then
			F("t5")
		elseif 1 then
		else
			break
		end
		break
	end
	return "done"
end
print(f1(false), f2(false), f3(true), f3(false), f4(true), f5(false), table.concat(L, " "))

--== R074_R4A_L1_while_loop_exits_past_dead_return_copy_lose_enclosing_break
-- hunt_r4a instance #2 (generator tasks/hunt_r4a/gen/fuzz_r4b.py: ~24 seeds of 0-2999 fail at O1+O2, e.g. 938 f7
-- `while true do w += 1 if w > 1 then break end local w2 = 0 while w2 < 1 and not C(2) do .. end break end`;
-- reduced by hand, probe tasks/hunt_r4a/probe/p6.luau P6d). Fails on the target build
-- (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3) AND on the wip build (extra/LuauDecompiler_v16k_wip.luau):
-- normal and roblox mode, O1g0-O2g2 (6/9); O0 and forced mode pass.
-- expected: 1	1 true
-- actual:   4	1 true 2 true 3 true        (the outer loop runs again: its final `break` is gone)
-- decompiled (O1g0): `while true do  v1 += 1  if v1 > 3 then break end  fn1(v1)  local v2 = 0
--                     while true do  if not (v2 < 1) or not fn1(true) then break end  v2 += 1  end  end  return v1`
-- Bytecode (O1): `1 ADDK` (outer header) .. `3 JUMPIFLT 3 < n -> 20`, `9-15` inner while header with exits
-- `10 JUMPIFNOTLT -> 20`, `15 JUMPIFNOT -> 20`, `17 JUMPBACK -> 9`, `18 RETURN r0` (the outer `break`: Luau replaced
-- its JUMP-to-RETURN by a copy of the RETURN; dead), `19 JUMPBACK -> 1` (outer back edge; dead), `20 RETURN r0`.
-- The inner loop's exits, which targeted the outer break (18), were threaded to 20.
-- Root cause: Structurer:loop (target build line 6460), while form, v13e continuation scan (lines ~6524-6569): the
-- natural exit 18 is not a jump-only block (so resolveTrivial / brk2 do not apply); the scan skips the unreachable
-- blocks 18 and 19 and takes x = 20 (`jumped`), structures the inner loop with `brk = 20` and returns 20 as the
-- continuation. 20 lies beyond the enclosing range (the outer body ends at 19) and is the ENCLOSING loop's exit
-- (ctx.brk = 20), i.e. the inner loop's exits leave both loops; nothing is emitted for that (no enclosing `break`
-- after the inner loop), so the printed outer loop iterates again. (The outer `while true` loop itself is only built
-- from the dead back edge at 19: Structurer.new collects backSrc from all non-dead instructions, reachable or not.)
-- Shown with tasks/hunt_r4a/dbg/dbg_loopl.luau (target + DBG_K print): `LOOP h=9 L=17 exit=18 exitR=18 x=20
-- jumped=true tails=0 enclosing e=19 ctx.brk=20`.
-- Same family as I (numeric for: FORNPREP case) but a different function and trigger (here the statement after the
-- inner loop is a `break` whose JUMP-to-RETURN became a RETURN copy). Variants (p6): an outer numeric for, an inner
-- repeat-until, or `return` after the inner loop pass; seed 938's shape (outer guarded `while true`) fails.
-- Fix direction (not tried): when the continuation x returned by a loop lies outside the enclosing range, emit the
-- enclosing context's exit statements for x after the loop (breakSeq(x, ctx) / continue / exitBlockStmts), as the
-- JUMP case of Structurer:range does for an explicit jump.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f()
	local n = 0
	while true do
		n += 1
		if n > 3 then
			break
		end
		F(n)
		local w = 0
		while w < 1 and F(true) do
			w += 1
		end
		break
	end
	return n
end
print(f(), table.concat(L, " "))

--== R074_R4A_G2_generic_for_break_only_body_threaded_to_enclosing_loop_exit
-- hunt_r4a instance #2: VARIANT OF G (extra/gen_r4a/found_r4a.luau R4A_G1) for the G/I/J/L fixer. From
-- tasks/hunt_r4a/gen/fuzz_r4b.py seed 477 (f15: `for k18, x19 in F(IT)(2) do break end break` inside a guarded
-- `while true`), reduced by hand (probe tasks/hunt_r4a/probe/p9.luau). Fails on the target build AND the wip build:
-- normal and roblox mode, O1g0-O2g2 (6/9); O0 and forced pass.
-- expected: 1	done	h	c	1 it1 1 it1 true it1 1 it1 2 it1
-- actual:   1	done	h	c	1 it1 it2 it3 it4 1 it1 it2 it3 it4 true it1 it2 it3 it4 1 it1 it2 it3 2 it1 it2 it3
--           (decompiled: `for _ in fn2(3) do end  break` etc.: every loop iterates until the iterator returns nil)
-- Bytecode (O1, function g): `10 FORGPREP -> 12`, `11 JUMP -> 16` (inner break), `12 FORGLOOP -> 16` (continue edge),
-- `14 JUMP -> 16` (outer break), `15 FORNLOOP`, `16 ...`: the body's break jumps to the outer break, so Luau threads
-- it, and FORGLOOP's continue edge (whose target, the body start, is that JUMP) to 16 = the ENCLOSING loop's exit,
-- not to the generic for's own exit (14) as in R4A_G1. Root cause as G: Structurer:range FORGPREP case (target
-- line ~6034) structures the body from term.pc + 1 and never looks at FORGLOOP's jump target. A fix that only
-- recognizes `FORGLOOP target == own exit` (as the triage one-liner in tasks/hunt_r4a/dbg/triage_ABHG.luau) misses
-- this: the target must be compared with where the loop's own exit leads (14 -> 16) / handled as a jump.
-- More threaded targets seen in fuzz_r4b 0-2999 (all G family): the end of a then-branch (h; seed 2201: the break
-- jumps over the else-branch), the enclosing loop's continue (c; seed 1492: `for .. do break end continue`), a
-- following do-block / statement (seeds 1841 `for k, x in CALLO do break end local v8 = b`, 2609), and a constant
-- `if true then break end` body (seed 1689).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function IT(n)
	local i = 0
	return function()
		i += 1
		L[#L + 1] = "it" .. i
		if i <= n then
			return i
		end
		return nil
	end
end
local function f()
	local w = 0
	while true do
		w += 1
		if w > 2 then
			break
		end
		F(w)
		for k in IT(3) do
			break
		end
		break
	end
	return w
end
local function g()
	for j = 1, 2 do
		F(j)
		for k in IT(3) do
			break
		end
		break
	end
	return "done"
end
local function h(a)
	if F(a) then
		for k in IT(3) do
			break
		end
	else
		F("else")
	end
	return "h"
end
local function c()
	for j = 1, 2 do
		F(j)
		for k in IT(2) do
			break
		end
		continue
	end
	return "c"
end
print(f(), g(), h(true), c(), table.concat(L, " "))

--== R074_R4A_O1_numeric_for_with_threaded_FORNLOOP_swallows_following_code
-- hunt_r4a instance #2 (bug O; reported as NEW1; loop-exit family). From tasks/hunt_r4a/gen/fuzz_r4b.py
-- seed 2236 (f1: `if F(0) then b -= .. for i4 = 3, 1, 1 do if 1 then break end end elseif .. elseif C(5) then
-- else end return a, b`), reduced by hand (probe tasks/hunt_r4a/probe/p10.luau P10a). Fails on the target build
-- (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3) AND on the wip build (extra/LuauDecompiler_v16k_wip.luau):
-- normal and roblox mode, O1g0-O2g2 (f fails at O1, g at O2: 6/9); O0 and forced mode pass.
-- expected: true	false	3	true 1 false 7 elseif 0 0 0
-- actual:   O1: true	false	3	true 1 4 elseif false 7 elseif 0 0 0  (after f's then-branch the elseif runs)
--           O2: true	false	0	true 1 false 7 elseif 0 0 0           (g's dead else `a -= 1` runs every time)
-- decompiled (O1g0):
--   if fn1(arg1) then  arg2 -= fn1(1)
--       for i = 3, 1 do  do return arg1, arg2 end  if not fn1(arg2) then break end  fn1("elseif")  end
--   end
--   if fn1(arg2) then fn1("elseif") end  return arg1, arg2
-- Bytecode (O1): `11 FORNPREP A=2 -> 22`, `12 RETURN` (the body's break: JUMP -> JUMP -> RETURN, replaced by a RETURN
-- copy), `13 FORNLOOP A=2 -> 22` (!), `14 RETURN` (end of the then-branch), `15-21` elseif F(b) then F("elseif"),
-- `22 RETURN`. The loop body starts with a jump (the break), so Luau threads FORNLOOP's back jump (target = body start)
-- through it to 22, exactly like FORGLOOP in bug G.
-- Root cause: Structurer:range, FORNPREP case (target lines 6017-6031): the loop end is found by searching
-- [term.pc + 1, skipTo) for a FORNLOOP with `jumpTarget(li) == term.pc + 1`; the threaded FORNLOOP at 13 does not
-- match, so loopPc falls back to `skipTo - 1` (21) and the loop body is structured as range(12, 21): it swallows the
-- RETURN copies and the whole following elseif branch (15-21), which is then printed inside the (zero-trip) loop and,
-- because the then-branch no longer ends with its RETURN, the elseif is re-evaluated after the then-branch.
-- Related to G (FORGPREP case ignores FORGLOOP's threaded target) and I (same FORNPREP case, exit edge), but a
-- different defect: wrong loop extent. Variant `for i = 1, n do break end F("after")` passes (probe p10 P10b).
-- Seed 695 (O1, `repeat .. repeat .. for i11 = 3, 1 do break end until true break until ..`): the zero-trip loop
-- swallows the following `until true` / `break`, the outer repeat is printed as `while true do .. end` without break
-- -> the decompiled program never terminates (harness TIMEOUT); passes with the O triage one-liner below.
-- Variant g (fuzz_r4b seed 2218, probe p11 P11a; fails O2g0-O2g2): a `continue`-only body: `32 JUMP -> 33`,
-- `33 FORNLOOP A=4 -> 33` (threaded to ITSELF), `34 JUMP -> 36` (end of then-branch), `35 SUBK a -= 1` (else);
-- loopPc falls back to skipTo - 1 = 35 and the dead-at-run-time else statement `a -= 1` is printed after the if, i.e.
-- executed on every iteration (expected g(3) = 3, actual 0). A triage one-liner accepting any FORNLOOP with
-- li.a == term.a (tasks/hunt_r4a/dbg/triage_ABHGIJ2LO_noskip.luau, TRIAGE ONLY) fixes g / seed 2218 but not f.
-- Fix direction (not tried): accept a FORNLOOP with A == term.a whose target was threaded (any FORNLOOP of the same
-- register right before the loop exit), and treat its threaded target like G's FORGLOOP target.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f(a, b)
	if F(a) then
		b -= F(1)
		for i = 3, 1, 1 do
			break
		end
	elseif F(b) then
		F("elseif")
	end
	return a, b
end
local function g(a)
	for k = 1, 3 do
		if F(0) or F(false) then
			for i = 1, 2.5 do
				continue
			end
		else
			a -= 1
		end
	end
	return a
end
print(f(true, 5), f(false, 7), g(3), table.concat(L, " "))

--== R074_R4A_U1_if_chain_with_returning_then_and_break_fallthrough_loses_break
-- hunt_r4a instance #2 (bug U; reported as NEW2; loop-exit family). From tasks/hunt_r4a/gen/fuzz_r4b3.py
-- seed 992 (normal O0g0-O1g2: `for i3 = 0, 1, 0.5 do .. if K0() then elseif .. then if .. then else return .. end
-- else end break end`; first visible diff: a logged comparison reads the loop variable of an iteration that should not
-- run), reduced by hand (probe tasks/hunt_r4a/probe/p16.luau P16c). Fails on the target build
-- (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3) AND on the wip build (extra/LuauDecompiler_v16k_wip.luau):
-- normal and roblox mode, ALL 9 configs O0g0-O2g2; forced mode passes. Not fixed by any G/I/J/L/O triage copy.
-- expected: done	done	0 true true false false false false
-- actual:   done	done	0 true true 0.5 true true 1 true true false false after false false after
--           (f: the loop runs on, the `break` is gone; g: the `continue` is gone, `F("after")` runs)
-- decompiled (O0g0):  for i = 0, 1, 0.5 do  fn1(i)  if fn1(arg1) and not fn1(arg2) then return "r" end  end
-- Bytecode (O0): `10 JUMPIFNOT F(a) -> 18`, `14 JUMPIFNOT F(b) -> 16`, `15 JUMP -> 18` (end of the empty inner
-- then-branch), `16-17 return "r"`, `18 JUMP -> 20` (the break), `19 FORNLOOP`, `20 return "done"`.
-- Root cause: Structurer:conditionalBody (target build line 6170). The chain {F(a), F(b)} has the exits 16 and 20
-- (18 and the fall-through jump block 15 are resolved through by resolveTrivial). ft = 15 is not an exit, so
-- `rf = resolveTrivial(ft)` = 20 makes ft = 20 (line ~6213); other = 16. ft is the loop's break target (kind(ft) ==
-- "break"), but `other` (16, the then-region `return "r"`) is neither the region end e (19) nor a loop exit, so the
-- special case `if kf and (other == e or ko)` (line ~6240) does not apply, and the generic if-path prints
-- `if chainCond(ch, 16) then <16..> end` with ft = 20 as its join and returns 20 -- beyond e, so Structurer:range stops
-- and nothing is emitted for the edge to 20 (= `break`). Block 18 is marked routedThrough and never visited
-- (dbg_routed shows `MARK routedThrough 15 -> 18`, `MARK routedThrough 18 -> 20` and no `ROUTED block 18`).
-- Variant P16a (p16): `if K0() then elseif F(a) then if F(b) then else return "r" end else end break` fails O0/O1.
-- Also seen: fuzz_r4b3 seed 192 (O1g0-O1g2, f8): a repeat body ending `.. elseif (C(3) or N(b + 2)) then else return b
-- end break` -> decompiled `if not fn3(3) and not fn4(arg2 + 2) then return arg2 end` without the break.
-- Continue variant g (fuzz_r4b2 seed 1940, O0, f32: `else if not C(5) then continue else return F(..) end end`;
-- probe p18 P18a; fails normal + roblox at all 9 configs on target and wip): the same shape with the loop's CONTINUE
-- as the resolved fall-through -> decompiled `if fn3(5) then return .. end` and no `continue`. (The U triage one-liner
-- in tasks/hunt_r4a/dbg/triage_ABHGIJ2LOU_noskip.luau only appends break sequences: f passes with it, g does not.)
-- Fix direction (not tried): when the resolved fall-through/join of a conditional is a loop exit beyond the region
-- (breakSeq(ft, ctx) ~= nil and ft > e), emit the break sequence after the if (or print `if not cond then break end`).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f(a, b)
	for i = 0, 1, 0.5 do
		F(i)
		if F(a) then
			if F(b) then
			else
				return "r"
			end
		end
		break
	end
	return "done"
end
local function g(a)
	local n = 0
	while true do
		n += 1
		if n > 2 then
			break
		end
		if F(a) then
			F("t")
		else
			if not F(false) then
				continue
			else
				return "r"
			end
		end
		F("after")
	end
	return "done"
end
print(f(true, true), g(false), table.concat(L, " "))

--== R074_R4A_NEW3_repeat_until_condition_split_at_jump_block_evaluated_twice
-- hunt_r4a instance #2 (NEW3, letter to be assigned by the lead). From tasks/hunt_r4a/gen/fuzz_r4b3.py seed 1455 (normal
-- O1g0-O1g2), reduced with tests/reduce_r3.py (probe/s1455_red2.luau) and by hand (ablation: the empty if, the
-- `not KT() and ..` operand and a non-return statement after the loop are all required; probes p19-p22). Fails on
-- the target build (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3) AND on the wip build
-- (extra/LuauDecompiler_v16k_wip.luau): normal and roblox mode, O1g0-O1g2 (3/9); O0, O2 and forced mode pass.
-- expected: 5 false 5 false 5 after
-- actual:   5 false false 5 false false 5 after        (F(b) of the until-condition runs twice per iteration)
-- decompiled (O1g0): repeat v1 += 1
--                      if if arg1 < fn1(5) then v1 >= 3 or not fn2() or fn1(arg2) else v1 >= 3 or not fn2() or fn1(arg2)
--                      then break end
--                    until fn1(arg2)
-- Bytecode (O1, f): `1 ADDK w += 1` (loop head), `4 CALL F(5)`, `5 JUMPIFLT a < r -> 7` (the EMPTY if: target == its
-- own fall-through, a 2-word instruction), `8 JUMPIFLE 3 <= w -> 19` (until operand 1 -> exit), `11 CALL KT()`,
-- `12 JUMPIF -> 14`, `13 JUMP -> 19` (exit edge of `not KT() and true`), `16 CALL F(b)`, `17 JUMPIF -> 19`,
-- `18 JUMPBACK -> 1` (unconditional back jump), `19 F("after")`.
-- Root cause (instrumented with tasks/hunt_r4a/dbg/dbg_loopn3.luau = target + DBG_K prints in Structurer:loop, on this
-- program at O1g0: `ENTER loop h=1 L=18 exit=19 op=24(JUMPBACK)`, v13e `jumped=false`, `REPEAT-FWD cs=14 hasExit=true
-- bypass=false`): Structurer:loop (target line 6460) takes the path "repeat-until whose condition exits forward and
-- falls into the back jump" (~6590-6640) with cs = the block of F(b) (pc 14). Its backward walk from the condition block before the back jump requires each predecessor to be a
-- condition block (`pp.cond`) and stops at the jump-only block `13 JUMP -> 19`, so only `F(b)` becomes the
-- until-condition; the earlier until operands (8, 11-13) stay in the body range(h.start, cs.start), where
-- Structurer:chain, started at the empty if's condition (5), runs through 8, 12, 13 AND the until block 16-17 (it does
-- not stop at the until start cs) and prints the whole chain as `if .. then break end`; the until then prints F(b)
-- again. Without the empty if / with a plain `or` chain / with a return after the loop the walk or the chain differ
-- and the output is correct.
-- Fix direction (not tried): let the backward until-walk step over jump-only blocks that only jump to the loop exit
-- (as resolveTrivial does), or stop body chains at the until start.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function KT()
	return true
end
local function f(a, b)
	local w = 0
	repeat
		w += 1
		if not (a < F(5)) then
		end
	until w >= 3 or ((not KT() and true) or F(b))
	F("after")
end
f(1, false)
print(table.concat(L, " "))

--== R074_R4A_NEW5_if_else_every_arm_lone_break_loses_break
-- hunt_r4a instance #3 (NEW5 = ledger bug AE, assigned by the lead 2026-11-03 04:01, owner fix_gij). From the new
-- generator tasks/hunt_r4a/gen/fuzz_r4c.py (path-scheduled skeletons) seed 14, function f24 (normal O0g0-O0g2 on the
-- target AND the wip build): `for k28, e29 in ipairs(LIST) do do if <D-chain> then break else break end continue end
-- return k28, x end`; reduced by hand (probes tasks/hunt_r4a/probe3/q1.luau, q2.luau). Trigger: at O0, an if/else
-- (or if/elseif/else, or an and-chain condition) inside a loop whose EVERY arm is a lone `break` -- for, generic for,
-- while, repeat (f1-f5 below; also `while true`, probe q2 Q2i). The `continue` analogues pass (q2 Q2a/Q2j), O1/O2 pass
-- (jump threading removes the jump-only arm blocks), forced mode passes.
-- Fails on the target build (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3), the wip build
-- (extra/LuauDecompiler_v16k_wip.luau = k5), fix_gij's candidate f4c8c074 (tasks/fix_gij/resume/out/fix.luau, fixes
-- J f1-f4) AND fix_gij's J-f5 experiments tasks/fix_gij/resume/work/exp_f5.luau / exp_f5b.luau: normal and roblox mode
-- O0g0-O0g2 (6/9 pass); forced 9/9 (tasks/hunt_r4a/logs/new5_verify.txt).
-- expected: f1	f1	1	1	f3	f3	1	1	f5	f5
--           false true false true false true true false true false true 1
-- actual:   f1	f1	3	3	f3	f3	3	3	f5	f5
--           false false false true true true false false false true true true ... (every loop runs to completion)
-- decompiled (O0g0), f1:  for _ in ipairs({4, 5, 6}) do  if not fn1(arg1) and false then break end  end
--   (f2 / f4 the same; f3: `if fn1(arg1) then break end  if not fn1(not arg1) and false then break end`;
--    f5: `if not fn1(arg1) then break end  if not fn1(i) and false then break end`)
-- Bytecode (O0, f1): `10 FORGPREP -> 17`, `11-13 F(a)`, `14 JUMPIFNOT r6 -> 16`, `15 JUMP -> 19` (then: break),
-- `16 JUMP -> 19` (else: break), `17 FORGLOOP -> 11`, `19 LOADK "f1"`, `20 RETURN`.
-- Root cause (instrumented: tasks/hunt_r4a/dbg/dbg_q1.luau = target + DBG_Q prints; on f1 at O0g0:
-- `mark routedThrough 15 -> 19`, `mark routedThrough 16 -> 19`, `condBody b=11 e=17 exits=19 ft=15`,
-- `reverted chain to raw edges 15 16`, `generic-if s=14 ft=15 other=16 thenEnd=16 merge=16 e=17 brk=19`,
-- `routed block 15-16 fallIn=true range=[15,16)`, `routed block 16-17 fallIn=false range=[11,17)`; f2-f5 identical):
--  1. Structurer:chain (target 5652) resolves both exits of the condition through the jump-only arm blocks with
--     resolveTrivial (5517), which marks 15 and 16 `routedThrough` (5529); both resolve to the loop exit 19, so the
--     chain has ONE exit.
--  2. Structurer:conditionalBody (6170; singleExitRecovery is off on the first pass) replaces such a chain by the raw
--     edges (6194: exits {15, 16}, ft = 15) but the routedThrough marks of step 1 stay. breakSeq(15) / breakSeq(16) are
--     nil (they are not ctx.brk = 19, and 19 is not a bare jump), so the both-exits-leave case does not apply and the
--     generic if-path (6301) runs with ft = 15, other = 16 = merge (the then-arm's jump goes to brk, so it is not an
--     if/else boundary).
--  3. chainCond(ch, 15) (6324 -> 5726) resolves BOTH raw targets through resolveTrivial (5735, ch.keepFt is nil) to 19,
--     which is not the target 15 -> both arms are `false` -> the condition prints as `not F(a) and false` (never true):
--     the then-arm `break` (range [15, 16), printed because the condition block falls into 15) is unreachable.
--  4. The generic path returns merge = 16 to the loop-body range [11, 17); Structurer:range (5978-5994) skips block 16
--     because it is routedThrough and its only predecessor reaches it by the condition's explicit jump (fallIn =
--     false) -- but nothing printed routes through it any more (the chain was reverted) -> the else-arm `break` is lost.
-- Same skip device as bug J (routedThrough + fall-in test, target 5978-5994) and the same reverted-chain chainCond
-- symptom as J's f5 (`elseif 1` printed `elseif false`), but the unprotected edge here is the reverted chain's OWN
-- conditional jump into its else-arm; no empty branch and no constant condition are needed, and neither f4c8c074 nor
-- exp_f5/exp_f5b fixes it (with exp_f5's keepFt the condition prints correctly as `if fn1(arg1) then break end`, but
-- block 16 is still skipped).
-- Fix direction (not tried): when conditionalBody reverts a chain to raw edges, the blocks its exit resolution marked
-- routedThrough must be printable again (clear the marks of that chain, or record which edges were resolved through a
-- block and let range skip it only if every incoming edge is such a printed, resolved edge); and chainCond on a
-- reverted chain must not resolve past ft (exp_f5's keepFt).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f1(a)
	for k, e in ipairs({4, 5, 6}) do
		if F(a) then
			break
		else
			break
		end
	end
	return "f1"
end
local function f2(a)
	local n = 0
	while n < 3 do
		n += 1
		if F(a) then
			break
		else
			break
		end
	end
	return n
end
local function f3(a)
	for i = 1, 3 do
		if F(a) then
			break
		elseif F(not a) then
			break
		else
			break
		end
	end
	return "f3"
end
local function f4(a)
	local n = 0
	repeat
		n += 1
		if F(a) then
			break
		else
			break
		end
	until n >= 3
	return n
end
local function f5(a)
	for i = 1, 3 do
		if F(a) and F(i) then
			break
		else
			break
		end
	end
	return "f5"
end
print(f1(false), f1(true), f2(false), f2(true), f3(false), f3(true), f4(false), f4(true), f5(false), f5(true))
print(table.concat(L, " "))

--== R074_R4A_J6_break_after_if_else_marked_routed_through_by_breakSeq_query
-- hunt_r4a instance #3. J FAMILY (routed-through skip of a break block reached only by end-of-branch jumps, like J f5),
-- with a NEW MARKING SOURCE: the marks come from breakSeq's v14 query, not from a condition chain. Covered by
-- fix_gij's UNDELIVERED J-f5 experiments (tasks/fix_gij/resume/work/exp_f5.luau / exp_f5b.luau: force-visit of the
-- if/else merge block) -- NOT by the delivered f4c8c074. Keep it as a regression case for the f5 work (its narrower
-- rule must still cover this). From tasks/hunt_r4a/gen/fuzz_r4c.py seed 1325 f3 (normal O0g0-O0g2 on k5; `while true
-- do T(17) if <D-chain> then for k4 in IT(2) do .. if 1 > 1 then .. continue else continue end end else x = .. if not
-- KT() then break else return .. end continue end break end`), reduced by hand (probes tasks/hunt_r4a/probe3/q3.luau,
-- q5.luau, q6.luau). Trigger (O0): inside a loop, `if c then <for loop whose body contains a continue> else <ends in
-- return> end break`. Needed: an explicit jump to a non-exit target in the inner loop's body (`continue`; a plain
-- body passes, q3 Q3c), the else-branch ending in `return` (else `F()` / `break` pass, q5 Q5c/Q5d), and the `break`
-- right after the if (a statement before it passes, q6 Q6g).
-- Fails on the target build (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3), the wip build
-- (extra/LuauDecompiler_v16k_wip.luau = k5) and fix_gij's f4c8c074 (tasks/fix_gij/resume/out/fix.luau): normal and
-- roblox mode O0g0-O0g2 (6/9 pass); forced 9/9; exp_f5 / exp_f5b pass 9/9 x3 (tasks/hunt_r4a/logs/j2_verify.txt).
-- expected: 1	1	1	r1	r2
--           true 1 2 true 7 8 true false true false false
-- actual:   3	3	3	r1	r2
--           true 1 2 true 1 2 true 1 2 true 7 8 true 7 8 true 7 8 ...   (each loop runs on: the break is gone)
-- decompiled (O0g0), f1:  while v1 < 3 do  v1 += 1  if fn1(arg1) then for i = 1, 2 do fn1(i) end
--                         else return "r1" end  end          (no break)
-- Bytecode (O0, f1): `2 JUMPIFNOTLT n < 3 -> 24`, `9 JUMPIFNOT F(a) -> 20`, `13 FORNPREP -> 19`, `14-16 F(k)`,
-- `17 JUMP -> 18` (the continue: D=0, to FORNLOOP), `18 FORNLOOP -> 14`, `19 JUMP -> 22` (end of the then-branch),
-- `20 LOADK "r1"`, `21 RETURN`, `22 JUMP -> 24` (the break), `23 JUMPBACK -> 1`, `24 RETURN n`.
-- Root cause (instrumented with tasks/hunt_r4a/dbg/dbg_q1.luau = target + DBG_Q prints incl. the caller line of every
-- routedThrough mark: `generic-if s=9 ft=10 other=20 thenEnd=19 merge=22 e=23 brk=24`, then `mark routedThrough 19 ->
-- 22` and `mark routedThrough 22 -> 24`, both from breakSeq line 5874 called by Structurer:range line 6051, then
-- `routed block 22-23 fallIn=false range=[4,23)`):
--  1. structuring the for body, Structurer:range's JUMP case (target 6049-6051) asks `self:breakSeq(18, ctx)` for the
--     continue jump `17 JUMP -> 18`, with ctx.brk = 19 (the for loop's exit = the then-branch's end jump);
--  2. Structurer:breakSeq (5868), v14 check (5874): the loop exit block 19 is a bare jump and x = 18 ~= 19, so it
--     calls `self:resolveTrivial(ctx.brk, nil, true) == x` -- a pure QUERY, but resolveTrivial(pc, keep) (5517) has no
--     third parameter: it walks 19 -> 22 -> 24 and marks 19 AND 22 (the `break` after the if/else) routedThrough (5529);
--     (the other callers passing `true` -- conditionalBody 6419 and 6426 -- have the same latent side effect);
--  3. the generic if/else path (6301-6370) returns merge = 22 to the enclosing range [4, 23); block 22 is
--     routedThrough, its predecessors are 19 (an explicit end-of-branch JUMP) and 20-21 (ends in RETURN, excluded by
--     the fall-in test) -> fallIn = false -> Structurer:range (5978-5994) skips it: the break is lost.
-- Fix direction: make resolveTrivial's marking opt-in (honour the third argument as "query only", or mark only from
-- Structurer:chain's exit resolution), and/or fix_gij's merge-block force-visit (exp_f5b) -- either fixes this case.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f1(a)
	local n = 0
	while n < 3 do
		n += 1
		if F(a) then
			for k = 1, 2 do
				F(k)
				continue
			end
		else
			return "r1"
		end
		break
	end
	return n
end
local function f2(a)
	local n = 0
	repeat
		n += 1
		if F(a) then
			for k, v in ipairs({7, 8}) do
				if F(v) then
					continue
				else
					continue
				end
			end
		else
			return "r2"
		end
		break
	until n >= 3
	return n
end
local function f3(a)
	local n = 0
	while n < 3 do
		n += 1
		if F(a) then
			for k = 1, 2 do
				if F(k > 1) then
					continue
				end
				continue
			end
		else
			if not F(false) then
				break
			else
				return "r3"
			end
		end
		break
	end
	return n
end
print(f1(true), f2(true), f3(true), f1(false), f2(false))
print(table.concat(L, " "))

--== R074_R4A_AA2_repeat_body_continue_then_break_chain_absorbs_until_condition
-- hunt_r4a instance #3. AA FAMILY (= R4A_NEW3's second half: a body condition chain runs into the until-condition, so
-- the until-condition is evaluated twice), but WITHOUT AA's first half: Structurer:loop's until-walk is correct here
-- (cs = the real until start), so a fix of the walk alone does not cover it -- body chains must stop at the until
-- start / region end. From tasks/hunt_r4a/gen/fuzz_r4c.py seed 1464 f21 (normal O0g0-O0g2 on k5: `repeat T(54) ..
-- if not (3 > 3) then continue end break until (not D(51) and (D(52) and D(53)))`), reduced by hand (probes
-- tasks/hunt_r4a/probe3/q7.luau). Trigger (O0): a repeat body ending `if c then continue end break` (Luau compiles
-- the `continue` as a conditional jump straight to the until-condition, the break as a jump-only block right before
-- it); any until-condition (a single call is enough, f1). `if c then continue else break end` and `if c then continue
-- end F()` pass (q7 Q7c/Q7d); O1/O2 and forced mode pass.
-- Fails on the target build (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3), the wip build
-- (extra/LuauDecompiler_v16k_wip.luau = k5), fix_gij's f4c8c074 and my best triage build
-- tasks/hunt_r4a/dbg/triage_f5_ae_u2.luau: normal and roblox mode O0g0-O0g2 (6/9 pass); forced 9/9
-- (tasks/hunt_r4a/logs/aa2_verify.txt).
-- expected: 2	1	2	2
--           1 true false 2 true true 1 false true true true false true true 1 false 2 true
-- actual:   2	1	2	2
--           1 true false false 2 true true 1 false true true true true false true true 1 false false 2 true
--           (each until-condition operand runs twice when the loop repeats)
-- decompiled (O0g0), f1:  repeat v1 += 1  fn1(v1)  if not fn1(arg1) or fn1(v1 > 1) then break end
--                         until fn1(v1 > 1)
--   (f2: `if not fn1(arg1) or not fn1(v1 < 2) and fn1(v1 > 1) and fn1(arg1) then break end until <same chain>`;
--    f3: the constant `not (3 > 3)` disappears: `if fn1(arg1 < v1) then break end until fn1(arg1 < v1)`)
-- Bytecode (O0, f1): `1-5 n += 1; F(n)` (loop head 1), `6-8 F(a)`, `9 JUMPIF -> 11` (the continue: straight to the
-- until-condition), `10 JUMP -> 20` (the break), `11-17 F(n > 1)` (until-condition, cs = 11), `18 JUMPIF -> 20`,
-- `19 JUMPBACK -> 1`, `20 RETURN n`.
-- Root cause (instrumented: tasks/hunt_r4a/dbg/dbg_q1.luau prints Structurer:chain's nodes; dbg/dbg_loopn3.luau with
-- `DBG_K = print`: `ENTER loop h=1 L=19 exit=20`, `REPEAT-FWD cs=11 hasExit=true bypass=false` -> the until-walk is
-- right; then `chain nodes 1-10,11-19 exits 20,19`, `condBody b=1 e=11 exits=20,19 ft=19`):
--  1. Structurer:loop (target 6460), path "repeat-until whose condition exits forward and falls into the back jump"
--     (~6590-6640): cs = 11, body = range(1, 11), until = chainCond of the blocks from 11;
--  2. in the body range [1, 11), Structurer:conditional -> conditionalBody (6170) -> Structurer:chain (5652) at the
--     condition block 1-10: the extension step (5686-5692) steps over the jump-only break block `10 JUMP -> 20` to the
--     cond-only block after it (11-19 = the until-condition) and accepts it, because its only predecessor (the
--     continue jump 9) is in the chain -- chain() has no region bound (e = 11 = cs);
--  3. the chain's exits become {20 (loop exit), 19 (back jump)} -> printed `if not F(a) or F(n > 1) then break end`
--     with ft = 19 past the region end; the until prints `F(n > 1)` again -> it runs twice when the loop repeats.
-- In R4A_NEW3 (AA) the same extension (through `13 JUMP -> 19` into the until block 16-17) follows a too-short cs.
-- Fix direction (not tried): Structurer:chain must not extend past the end of the region being structured (pass e,
-- or stop at the until start cs of the enclosing repeat).
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f1(a)
	local n = 0
	repeat
		n += 1
		F(n)
		if F(a) then
			continue
		end
		break
	until F(n > 1)
	return n
end
local function f2(a)
	local n = 0
	repeat
		n += 1
		if F(a) then
			continue
		end
		break
	until not F(n < 2) and (F(n > 1) and F(a))
	return n
end
local function f3(a)
	local n = 0
	repeat
		n += 1
		F(n)
		if not (3 > 3) then
			continue
		end
		break
	until F(n > a)
	return n
end
print(f1(true), f1(false), f2(true), f3(1))
print(table.concat(L, " "))

--== R074_RG06_constant_elseif_merge_break
-- A consumed if/elseif boundary must not hide a common break behind empty arms.
local function effect(x)
	print("effect", x)
	return x
end
local function visit(x)
	local turns = 0
	while turns < 4 do
		turns += 1
		if effect(x) then
			effect("then")
		elseif 1 then
		else
			break
		end
		break
	end
	return turns
end
print(visit(false), visit(true))

--== R074_RG07_continue_join_with_returning_arm
-- A conditional's resolved continue edge must skip the remaining body, not fall into it.
local function effect(x)
	print("condition", x)
	return x
end
local function visit(x)
	local turns = 0
	while true do
		turns += 1
		if turns > 3 then break end
		if effect(x) then
			print("then", turns)
		else
			if not effect(false) then
				continue
			else
				return "return-arm"
			end
		end
		print("must-skip", turns)
	end
	return turns
end
print("false-result", visit(false))
print("true-result", visit(true))

--== R074_FGIJ_AA_V1_until_operand_jump_block_without_empty_if
-- fix_gij: AA without the empty if: `until w >= 3 or ((not KT() and true) or F(b))` at O1 (k5 normal/roblox O1g0-g2 fail)
local L = {}
local function F(x) L[#L + 1] = tostring(x) return x end
local function KT() return true end
local function f(a, b)
	local w = 0
	repeat
		w += 1
	until w >= 3 or ((not KT() and true) or F(b))
	F("after")
end
f(1, false)
print(table.concat(L, " "))

--== R074_FGIJ_NEW1_F6_merge_entered_by_then_end_jump_marked_by_else_chain
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f6(a, b)
	for i = 1, 3 do
		F(i)
		if F(a) then
			F("x")
		else
			if F(b) then
				F("y")
				return "r"
			end
		end
		break
	end
	return "done"
end
print(f6(true, false), f6(false, false), f6(false, true), table.concat(L, " "))

--== R074_FGIJ_NEW1_F7_while_merge_entered_by_then_end_jump
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local function f7(a, b)
	local n = 0
	while n < 3 do
		n += 1
		if F(a) then
			F("x")
		elseif F(b) then
			return "r"
		end
		break
	end
	return n
end
print(f7(true, false), f7(false, false), f7(false, true), table.concat(L, " "))

--== R074_FGIJ_AE_S14_f24_reduced_fuzz_r4c_seed14
-- reduced body to 13 lines, status=mismatch O0g0 normal
local LOG = {}
local CL = {}
local SCHED, POS, FUEL = "", 0, 0
local ON, OFF = true, false
local LIST = {4, 5, 6}
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f24(a)
	for k28, e29 in ipairs(LIST) do
		do
			if ((not D(54) and 2 <= e29 or D(55)) or (D(56) and D(57))) then
				break
			else
				break
			end
		end
	end
end
RUN("f24", f24, 1)
return #LOG
--== R075_RR1_01_global_underscore_forin_unused_var
-- read1 (v16k read1), found while working on RD10. Base k5 (e4a24fcc) and v16j print an unused for-in variable as
-- `_` when it has no debug name (g0/g1), even when the chunk reads the GLOBAL `_` inside the loop: the read then binds
-- to the loop variable. Expected (every config) `G 10` / `G 20` / `G`; base k5 at O0g0/O0g1/O1g0/O1g1/O2g0/O2g1 normal
-- and roblox prints `1 10` / `2 20` / `a` (forced passes: the dispatch fallback names loop registers rN).
-- Root cause: FuncCtx:uniqueName returned "_" for base "_" without checking printer.globals (FuncCtx:isTaken's other
-- checks never run for "_"). Fix: `_` only when the chunk has no global `_`, else "unused".
_ = "G"
local t = {10, 20}
for k, v in ipairs(t) do
	print(_, v)
end
for k in pairs({a = 1}) do
	print(_)
end
--== R075_RR1_02_global_underscore_nested_loops
-- read1: same root cause as RR1_01, with nested loops, a function and the global `_` changed between reads.
_ = 0
local function sum(list)
	local acc = 0
	for i, row in ipairs(list) do
		for j, x in ipairs(row) do
			acc += x + _
		end
	end
	return acc
end
print(sum({{1, 2}, {3}}))
_ = 10
print(sum({{1}}))
for k, v in pairs({x = 1}) do
	_ = _ + v
end
print(_)
--== R075_RR1_03_emitted_globals_hidden_by_debug_locals
-- bug T (hunt_r4a case R4A_L1, verbatim
-- program). With debug names (g2) a user local named like a global that only the decompiler's OWN code references kept
-- its name and captured that reference: the SETLIST emulation `table.move({...}, 1, select("#", ...), 1, t)` called the
-- user's `table` / `select`, and at O2g2 the folded vector constant printed `vector.create(1, 2, 3)` called the user's
-- `vector`. Expected `vector fake 0 4 5 6 3` / `5,6,3,4,`; base k5 normal+roblox O0g2/O1g2/O2g2: error / wrong values.
-- Root cause: the driver reserved (printer.globals) only globals the bytecode references (collectGlobals). Fix
-- (v16k read1): also reserve table, select, options.vectorCtor's root (when the chunk has a vector constant) and error
-- (when a function failed: its stub calls error).
local function mk()
	return vector.create(1, 2, 3)
end
local vector = {create = function() return "fake" end}
local L = {}
local function F(x)
	L[#L + 1] = x
	return x
end
local select = function(n, ...) return 0 end
local table = {concat = function(t, s)
	local r = ""
	for i = 1, #t do
		r ..= tostring(t[i]) .. s
	end
	return r
end}
local function run(...)
	local t = {q = function() end, y = F(3), F(4), ...}
	return t[1], t[2], t[3], t.y
end
local v = mk()
print(typeof(v), vector.create(), select("#"), run(F(5), F(6)))
print(table.concat(L, ","))
--== R075_RR1_04_local_vector_vs_folded_vector_constant
-- bug T (hunt_r4a probe h6 shape): O2 inlines mk() and folds vector.create(1, 2, 3) into a vector constant, printed with
-- options.vectorCtor right below the user's `local vector`. Expected `vector fake`; base k5 O2g2 normal+roblox: `string fake`.
local function mk()
	return vector.create(1, 2, 3)
end
local vector = {create = function() return "fake" end}
local v = mk()
print(typeof(v), vector.create())
--== R075_RR1_05_local_table_vs_multret_pack
-- bug T (hunt_r4a probe h4): the multret emulation's table.pack / table.unpack with a user local `table`.
local table = {}
local function F(x) return x end
local function run()
	return math.max(F(1), F(2)), tostring(F(3))
end
setfenv(run, setmetatable({}, {__index = _G}))
print(run())
--== R075_RR1_06_self_named_function_deinlined_in_method
-- review R1 (rev_read1 REV27, its case verbatim; guard for read1's own regression): k5 passes; 01badbcf (RD4 lets the
-- local function keep the name `self`) prints `function node:Read(value) return self(value) + self.bias end`: the O2
-- de-inlined call (Printer:expr "outerlocal", by printed name) binds to the receiver -> O2g2 normal + roblox
-- `attempt to call a table value`. Fix (cand_8b4339e3): a closure reached by de-inlined calls is never named `self`
-- (self2, as in k5); a `:` method keeps the sugar only when no code inside can mean another `self`
-- (methodSelfConflict); Printer:expr "outerlocal" checks the name is not declared between reference and owner.
local function self(value)
	local values = {value, value * 2}
	return values[2] + #values
end
print(self(1))
local helper = self
local node = {bias = 7}
function node:Read(value)
	return helper(value) + self.bias
end
print(node:Read(5), helper(8))
--== R075_RR1_07_self_named_function_deinlined_in_vararg_method_descendant
-- review R1 (rev_read1 REV28, verbatim): the restored call sits in a closure nested in a vararg `:` method. k5 passes,
-- 01badbcf fails O2g2 normal + roblox (`attempt to call a table value`).
local function self(value)
	local values = {value, value * 2}
	return values[2] + #values
end
print(self(2))
local helper = self
local node = {bias = 11}
function node:Make(value, ...)
	local count = select("#", ...)
	return function(last)
		return helper(value) + self.bias + last + count
	end
end
print(node:Make(3, nil, true)(4), helper(9))
--== R075_RR1_08_self_named_function_deinlined_from_grandparent
-- review R1 (rev_read1 REV30, verbatim): the restored helper belongs to the grandparent printing context. k5 passes,
-- 01badbcf fails O2g2 normal + roblox.
local function self(value)
	local values = {value, value * 3}
	return values[2] + #values
end
print(self(1))
local helper = self
local function factory(bias)
	local node = {bias = bias}
	function node:Read(value, ...)
		return helper(value) + self.bias, select("#", ...)
	end
	return node
end
local factories = {factory}
local node = factories[1](5)
print(node:Read(4, "tail"))
print(helper(2))
--== R075_RR1_09_self_named_function_deinlined_in_nested_methods
-- review R1 variant (read1 probe R1P04): the de-inlined call is in a `:` method defined inside another `:` method.
-- k5 passes, 01badbcf fails O2g2 normal + roblox.
local function self(v)
	return {v, v + 1}
end
local helper = self
local outer = {k = 3}
function outer:Build(x)
	local inner = {k = 5}
	function inner:Get(y)
		local t = helper(y)
		return t[2] + self.k
	end
	return inner:Get(x) + self.k
end
print(outer:Build(10))
--== R075_RR1_10_inlined_global_self_read_in_method
-- read1 NEW1 (pre-existing in k5 and v16j; found while checking review R1): an O2-inlined body reading the GLOBAL
-- `self` that stays inline inside a `:` method printed `self.a` = the receiver's field. Expected 13; k5 and 01badbcf
-- print 40 at O2g2 in normal, forced and roblox. Fix: no `:` sugar when the printed chunk refers to a global `self`
-- (printer.globals) -- explicit first parameter self2.
self = {a = 1, b = 2}
local function pair()
	return self.a, self.b
end
local node = {a = 10, b = 20}
function node:Get()
	local x, y = pair()
	return x + y + self.a
end
print(node:Get())
--== R075_RR1_11_inlined_global_self_write_in_method
-- read1 NEW1: the inlined body WRITES the global `self`; k5 and 01badbcf print `self = v` inside the method (assigns
-- the receiver) -> O2g2 `attempt to index number with 'v'` in normal, forced and roblox.
self = 1
local function setg(v)
	self = v
end
local node = {v = 0}
function node:Set(v)
	setg(v)
	self.v = v
	return self.v
end
print(node:Set(5), self)
--== R076_WX_W_PROTECTED_THREAD
local owner = coroutine.running()
local object = setmetatable({}, {
	__metatable = false,
	__iter = function(self)
		print("prepare", coroutine.running() == owner, coroutine.isyieldable())
		return function(_, previous)
			print("step", coroutine.running() == owner, coroutine.isyieldable(), previous)
			if previous < 2 then
				return previous + 1, nil, "tail"
			end
		end, self, 0
	end,
})
for key, hole, value in object do
	print("body", coroutine.running() == owner, key, hole, value)
end

--== R076_WX_W_FROZEN_THREAD
local owner = coroutine.running()
local object = table.freeze(setmetatable({}, {
	__iter = function()
		print("prepare", coroutine.running() == owner, coroutine.isyieldable())
		return function(_, previous)
			print("step", coroutine.running() == owner, coroutine.isyieldable())
			if previous < 2 then return previous + 1, false end
		end, nil, 0
	end,
}))
for key, value in object do
	print("body", key, value)
end

--== R076_WX_W_PROTECTED_CALLABLE
local owner = coroutine.running()
local object = setmetatable({}, {
	__metatable = "locked",
	__call = function(_, state, previous)
		print("call", coroutine.running() == owner, coroutine.isyieldable(), state)
		if previous < 2 then return previous + 1, "value", nil, false end
	end,
})
for a, b, c, d in object, "state", 0 do
	print("body", a, b, c, d)
end

--== R076_WX_W_YIELD_RESUME
local thread = coroutine.create(function()
	local owner = coroutine.running()
	local object = setmetatable({}, {
		__metatable = false,
		__iter = function()
			print("prepare", coroutine.running() == owner, coroutine.isyieldable())
			return function(_, previous)
				print("iterator", coroutine.running() == owner, coroutine.isyieldable(), previous)
				if previous < 2 then
					local a, b, c = coroutine.yield("iterator-yield", previous, nil, "tail")
					print("iterator-resume", a, b, c)
					return previous + 1, b
				end
			end, nil, 0
		end,
	})
	for key, value in object do
		print("body", coroutine.running() == owner, key, value)
		local a, b, c = coroutine.yield("body-yield", key)
		print("body-resume", a, b, c)
	end
	return "done", nil, 3
end)
for n = 1, 5 do
	print("resume", coroutine.resume(thread, n, nil, "input"))
end
print("status", coroutine.status(thread))

--== R076_WX_W_NESTED_EXITS
local owner = coroutine.running()
local function make(label)
	return setmetatable({}, {
		__metatable = false,
		__iter = function()
			print("prepare", label, coroutine.running() == owner)
			return function(_, previous)
				print("step", label, previous, coroutine.running() == owner)
				if previous < 3 then return previous + 1 end
			end, nil, 0
		end,
	})
end
local function run(limit)
	local saved = {}
	for outer in make("outer") do
		for inner in make("inner") do
			if inner == 1 then continue end
			local copy = outer * 10 + inner
			saved[#saved + 1] = function() return copy, outer, inner end
			if outer == limit then
				return "early", saved
			end
			break
		end
		if outer == 2 then break end
	end
	return "late", saved
end
for _, limit in {1, 9} do
	local how, saved = run(limit)
	print(how, #saved)
	for _, read in saved do print(read()) end
end

--== R076_WX_W_ERROR_IDENTITY
local owner = coroutine.running()
local token = {}
local object = setmetatable({}, {
	__metatable = {},
	__iter = function()
		print("prepare", coroutine.running() == owner)
		return function(_, previous)
			print("step", coroutine.running() == owner, previous)
			if previous == 1 then error(token, 0) end
			return 1
		end, nil, 0
	end,
})
local ok, err = pcall(function()
	for value in object do print("body", value) end
end)
print(ok, err == token)

--== R076_WX_W_BODY_YIELD_RESUME
local thread = coroutine.create(function()
	local owner = coroutine.running()
	local object = setmetatable({}, {
		__metatable = false,
		__iter = function()
			print("prepare", coroutine.running() == owner, coroutine.isyieldable())
			return function(_, previous)
				print("iterator", coroutine.running() == owner, coroutine.isyieldable())
				if previous < 3 then return previous + 1, nil, "tail" end
			end, nil, 0
		end,
	})
	for key, hole, value in object do
		print("body", coroutine.running() == owner, coroutine.isyieldable(), key, hole, value)
		local a, b, c = coroutine.yield("body-yield", key, nil, "tail")
		print("body-resume", a, b, c)
		if key == 1 then continue end
		break
	end
	return "done", nil, 3
end)
for n = 1, 3 do
	print("resume", coroutine.resume(thread, n, nil, "input"))
end
print("status", coroutine.status(thread))

--== R076_WX_X_ARGUMENT_TONUMBER
getfenv().tonumber = function() return 1, 2 end
print("single", (tonumber("5")))
print("multiple", tonumber("5"))

--== R076_WX_X_RETURN_TAIL
getfenv().tonumber = function(value) return value, nil, "tail" end
local function one(value)
	return "prefix", (tonumber(value))
end
local function many(value)
	return "prefix", tonumber(value)
end
print(one("value"))
print(many("value"))

--== R076_WX_X_CONSTRUCTOR_TAIL
getfenv().tonumber = function() return false, nil, "tail" end
local one = {7, (tonumber("5"))}
local many = {7, tonumber("5")}
print("single", #one, one[1], one[2], one[3], one[4])
print("multiple", #many, many[1], many[2], many[3], many[4])

--== R076_WX_X_MATH_MAX
getfenv().math = table.clone(math)
math.max = function(a, b) return a + b, nil, "tail" end
local a, b = 2, 7
print("single", (math.max(a, b)))
print("multiple", math.max(a, b))

--== R076_WX_X_METHOD_ARGUMENT
getfenv().tonumber = function() return 4, nil, 9 end
local receiver = {}
function receiver:take(...)
	print(self == receiver, select("#", ...), ...)
end
receiver:take((tonumber("5")))
receiver:take(tonumber("5"))

--== R076_WX_X_ZERO_RESULTS
getfenv().tonumber = function() end
print("single", (tonumber("5")))
print("multiple", tonumber("5"))

--== R076_WX_X_NIL_RESULTS
getfenv().tonumber = function() return nil, false, nil, "tail" end
local function observe(...)
	print(select("#", ...), ...)
end
observe((tonumber("5")))
observe(tonumber("5"))

--== R076_WX_W_RV_W1_protected_iter_thread_in_iter_and_each_step
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: __metatable-protected object with __iter; thread identity checked in __iter AND in every call of the returned iterator
local owner = coroutine.running()
local obj = setmetatable({}, {
	__metatable = "locked",
	__iter = function(self)
		print("iter", coroutine.running() == owner)
		local i = 0
		return function()
			i += 1
			print("step", i, coroutine.running() == owner)
			if i <= 2 then
				return i
			end
			return nil
		end
	end,
})
local sum = 0
for v in obj do
	sum += v
end
print("sum", sum)

--== R076_WX_W_RV_W2_protected_call_iterator_object
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: protected metatable with __call and no __iter (the object itself is called every step, FORGLOOP)
local owner = coroutine.running()
local n = 0
local obj = setmetatable({}, {
	__metatable = false,
	__call = function(self, s, c)
		n += 1
		print("call", n, coroutine.running() == owner)
		if n <= 2 then
			return n * 10
		end
		return nil
	end,
})
for v in obj do
	print("v", v)
end

--== R076_WX_W_RV_W3_frozen_table_unprotected_iter
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: table.freeze'd object whose (unprotected) metatable has __iter: setmetatable fails on a frozen table
local owner = coroutine.running()
local obj = table.freeze(setmetatable({}, {
	__iter = function(self)
		print("iter", coroutine.running() == owner)
		return next, {10, 20}
	end,
}))
for k, v in obj do
	print(k, v)
end

--== R076_WX_W_RV_W4_userdata_newproxy_iter
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: userdata (newproxy(true)) with __iter: type(o) ~= "table" sends it to the coroutine path
local owner = coroutine.running()
local u = newproxy(true)
getmetatable(u).__iter = function()
	print("iter", coroutine.running() == owner)
	return ipairs({"a", "b"})
end
for i, v in u do
	print(i, v)
end

--== R076_WX_W_RV_W5_userdata_newproxy_call
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: userdata (newproxy(true)) with __call used as the iterator object
local owner = coroutine.running()
local u = newproxy(true)
local n = 0
getmetatable(u).__call = function(self, s, c)
	n += 1
	print("call", coroutine.running() == owner)
	if n <= 2 then
		return n
	end
	return nil
end
for v in u do
	print("v", v)
end

--== R076_WX_W_RV_W6_status_of_caller_inside_iterator
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: coroutine.status of the looping thread seen from inside the iterator ("running" natively, "normal" when the loop runs in a helper coroutine)
local owner = coroutine.running()
local obj = setmetatable({}, {
	__metatable = false,
	__iter = function()
		local done = false
		return function()
			if done then
				return nil
			end
			done = true
			return coroutine.status(owner)
		end
	end,
})
for s in obj do
	print("status", s)
end

--== R076_WX_W_RV_W7_loop_inside_user_coroutine
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant: the protected iteration runs inside a user coroutine; identity compared with that coroutine
local co = coroutine.create(function()
	local me = coroutine.running()
	local obj = setmetatable({}, {
		__metatable = false,
		__iter = function()
			print("iter same", coroutine.running() == me)
			local k = 0
			return function()
				k += 1
				if k == 1 then
					print("step same", coroutine.running() == me)
					return k
				end
				return nil
			end
		end,
	})
	local got = 0
	for v in obj do
		got += v
	end
	return got
end)
print(coroutine.resume(co))

--== R076_WX_W_RV_W8_normal_mode_fallback_gap_shape
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W in NORMAL mode: an O2-inlined function (generic for with return inside a while) is printed by the normal-mode state-machine fallback (k5 and v16j, O2)
local owner = coroutine.running()
local obj = setmetatable({}, {
	__metatable = false,
	__iter = function()
		print("iter", coroutine.running() == owner)
		local i = 0
		return function()
			i += 1
			if i <= 3 then
				return i, i * 2
			end
			return nil
		end
	end,
})
local function f(t, n)
	while n > 0 do
		n -= 1
		for _, v in t do
			if v == n then
				return v
			end
		end
	end
	return -1
end
print("q1", f(obj, 4), f(obj, 2))

--== R076_WX_W_RV_W9_normal_mode_fallback_rd11_shape
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W in NORMAL mode on v16j (RD11 shape: O2-inlined find with return inside a generic for; k5 structures it, forced still fails)
local owner = coroutine.running()
local function find(t, x)
	for i, v in t do
		if v == x then
			return i
		end
	end
	return nil
end
local function check(list)
	local a = find(list, 3)
	local b = find(list, 9)
	return a, b
end
local obj = setmetatable({}, {
	__metatable = false,
	__iter = function()
		print("iter", coroutine.running() == owner)
		local i = 0
		return function()
			i += 1
			if i <= 3 then
				return i, i
			end
			return nil
		end
	end,
})
print(check(obj))

--== R076_WX_X_RV_X1_call_arg_tail_getfenv_tonumber_variable_arg
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: `print((tonumber(s)))` with tonumber replaced through getfenv() (variable argument, not a constant)
getfenv().tonumber = function(s)
	return 1, 2
end
local s = "5"
print((tonumber(s)))

--== R076_WX_X_RV_X2_return_tail_getfenv_tostring
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: return-list tail `return (tostring(x))` with tostring replaced through getfenv()
getfenv().tostring = function(v)
	return "s", "extra"
end
local function f(x)
	return (tostring(x))
end
print(select("#", f(1)), f(2))

--== R076_WX_X_RV_X3_ctor_tail_library_field_math_max_no_getfenv
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: constructor tail `{(math.max(a, b))}` with math.max replaced by a plain library-field write (no getfenv/setfenv anywhere)
math.max = function(a, b)
	return b, a
end
local p = {1, 2}
local t = {(math.max(p[1], p[2]))}
print(#t, t[1], t[2])

--== R076_WX_X_RV_X4_G_route_no_getfenv
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: `print((tonumber(s)))` with tonumber replaced via _G (the environment falls back to _G; no getfenv/setfenv)
_G.tonumber = function(s)
	return 7, 8
end
local s = "5"
print((tonumber(s)))

--== R076_WX_X_RV_X6_select_count_library_field_string_rep
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: `select("#", (string.rep(s, 2)))` with string.rep replaced by a plain library-field write
string.rep = function(s, n)
	return s, n
end
local s = "ab"
print(select("#", (string.rep(s, 2))))

--== R076_WX_X_RV_X7_setfenv_route
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: tonumber supplied by a new environment installed with setfenv(1, ...)
setfenv(1, setmetatable({
	tonumber = function(s)
		return 3, 4
	end,
}, {__index = getfenv(1)}))
local s = "5"
print((tonumber(s)))

--== R076_WX_W_RV_W11_setfenv0_inside_protected_iterator
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W variant (thread-local state other than coroutine.running): setfenv(0) inside a protected __iter changes the CALLER thread's global table natively, the helper coroutine's in the emulation
local before = getfenv(0)
local marker = setmetatable({marker = true}, {__index = before})
local obj = setmetatable({}, {
	__metatable = false,
	__iter = function()
		setfenv(0, marker)
		return function()
			return nil
		end
	end,
})
for _ in obj do
end
print("thread env changed", getfenv(0) == marker)
setfenv(0, before)

--== R076_WX_AG_RV_N1a_function_iterator_yieldability_in_coroutine
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- N1 (new pattern): the VM calls a generic-for generator through a C boundary (not yieldable: isyieldable false, a yield fails); the state machine's FORGLOOP step is a plain call (yieldable)
local function gen(yieldAt)
	local i = 0
	return function()
		i += 1
		print("step", i, coroutine.isyieldable())
		if i == yieldAt then
			coroutine.yield("from-iterator")
		end
		if i <= 2 then
			return i
		end
		return nil
	end
end
local co = coroutine.create(function()
	local n = 0
	for v in gen(0) do
		n += v
	end
	print("first loop", n)
	for v in gen(1) do
		n += v
	end
	return n
end)
local ok, v = coroutine.resume(co)
print(ok, if ok then v else "error")
print(coroutine.status(co))

--== R076_WX_AG_RV_N1b_unprotected_iter_generator_yieldable
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- N1 variant: the generator returned by an unprotected __iter (helper's same-thread path) is called directly by the emulation
local obj = setmetatable({}, {
	__iter = function()
		local i = 0
		return function()
			i += 1
			print("it", i, coroutine.isyieldable())
			if i <= 2 then
				return i
			end
			return nil
		end
	end,
})
local co = coroutine.create(function()
	for v in obj do
	end
	return "done"
end)
local ok, v = coroutine.resume(co)
print(ok, if ok then v else "error")

--== R076_WX_AG_RV_N1c_call_object_yieldable
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- N1 variant: an unprotected __call object used as the generator (FORGLOOP calls it through luaD_call natively)
local n = 0
local obj = setmetatable({}, {
	__call = function(self, s, c)
		n += 1
		print("call", n, coroutine.isyieldable())
		if n <= 2 then
			return n
		end
		return nil
	end,
})
local co = coroutine.create(function()
	for v in obj do
	end
	return "done"
end)
local ok, v = coroutine.resume(co)
print(ok, if ok then v else "error")

--== R076_WX_AG_RV_N1d_normal_mode_fallback_gap_shape_yieldable
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- N1 in NORMAL mode (O2, normal-mode state-machine fallback of the gap shape); no user coroutine needed: the harness runs each chunk inside a resumed thread
local obj = setmetatable({}, {
	__iter = function()
		local i = 0
		return function()
			i += 1
			print("it", i, coroutine.isyieldable())
			if i <= 3 then
				return i, i * 2
			end
			return nil
		end
	end,
})
local function f(t, n)
	while n > 0 do
		n -= 1
		for _, v in t do
			if v == n then
				return v
			end
		end
	end
	return -1
end
print("q1", f(obj, 4), f(obj, 2))

--== R076_WX_X_RV_X9_method_call_argument_tail
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: method-call argument tail `obj:count((tonumber(s)))` with tonumber replaced through getfenv()
getfenv().tonumber = function(s)
	return 1, 2
end
local s = "5"
local obj = {}
function obj:count(...)
	return select("#", ...)
end
print(obj:count((tonumber(s))))

--== R076_WX_X_RV_X10_generic_for_explist_fails_at_O2
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- X variant: generic-for explist `for v in (rawget(t, k)) do`: Luau never fixes result counts there, so even a fastcall builtin fails at O1 AND O2
getfenv().rawget = function(t, k)
	return function(st, c)
		if c == nil then
			return tostring(st)
		end
		return nil
	end, "state"
end
for v in (rawget({}, 1)) do
	print("v", v)
end

--== R076_WX_W_RV_W12_caller_of_unprotected_iter_debug_info
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W family, call stack: FORGPREP calls __iter from the looping function; the helper calls it from an __index closure, so debug.info(2, "f") inside __iter differs even on the unprotected (same-thread) path
local run
local obj = setmetatable({}, {
	__iter = function()
		print("iter caller is run", debug.info(2, "f") == run)
		local done = false
		return function()
			print("step caller is run", debug.info(2, "f") == run)
			if done then
				return nil
			end
			done = true
			return 1
		end
	end,
})
run = function()
	for v in obj do
	end
	return "ok"
end
print(run())

--== R076_WX_W_RV_W12b_caller_of_protected_iter_and_steps_debug_info
-- Lead-requested rev_find_o regression, source commit ae30026c3fca3e2fd5bd375431b453aed3df6122.

-- W family, call stack on the coroutine path: both __iter's and every step's caller differ
local run
local obj = setmetatable({}, {
	__metatable = false,
	__iter = function()
		print("iter caller is run", debug.info(2, "f") == run)
		local done = false
		return function()
			print("step caller is run", debug.info(2, "f") == run)
			if done then
				return nil
			end
			done = true
			return 1
		end
	end,
})
run = function()
	for v in obj do
	end
	return "ok"
end
print(run())

--== R076_WX_AG_WNX_PAIRS_REPLACED_LUA_ITERATOR_YIELDABLE
-- rev_fix_wx R4: preserve NEXT/INEXT iterator yieldability and caller frame.

-- FORGPREP_NEXT form: a replaced pairs returns a Lua iterator; the VM calls it from FORGLOOP (not yieldable)
local run
getfenv().pairs = function(t)
	return function(s, k)
		print("yieldable", coroutine.isyieldable(), debug.info(2, "f") == run)
		return next(s, k)
	end, t, nil
end
run = function()
	for k, v in pairs({ 5 }) do
		print("body", k, v)
	end
	return "ok"
end
print(coroutine.wrap(run)())

--== R076_WX_AG_WNX_IPAIRS_REPLACED_LUA_ITERATOR_YIELDABLE
-- rev_fix_wx R4: preserve NEXT/INEXT iterator yieldability and caller frame.

-- FORGPREP_INEXT form: a replaced ipairs returns a Lua iterator that yields; the VM refuses the yield
getfenv().ipairs = function(t)
	return function(s, i)
		i += 1
		local ok = pcall(coroutine.yield, "y")
		print("pcall(yield)", ok)
		if s[i] ~= nil then
			return i, s[i]
		end
		return nil
	end, t, 0
end
local co = coroutine.create(function()
	for i, v in ipairs({ "a" }) do
		print("body", i, v)
	end
	return "done"
end)
print(coroutine.resume(co))
print(coroutine.status(co))

--== R076_WX_X_NAME_tostring
-- X: runtime replacement of tostring; keep single-result boundaries and actual multret.
getfenv().tostring = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (tostring(x, x))))
print((tostring(x, x)))
print("many", tostring(x, x))

--== R076_WX_X_NAME_tonumber
-- X: runtime replacement of tonumber; keep single-result boundaries and actual multret.
getfenv().tonumber = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (tonumber(x, x))))
print((tonumber(x, x)))
print("many", tonumber(x, x))

--== R076_WX_X_NAME_type
-- X: runtime replacement of type; keep single-result boundaries and actual multret.
getfenv().type = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (type(x, x))))
print((type(x, x)))
print("many", type(x, x))

--== R076_WX_X_NAME_typeof
-- X: runtime replacement of typeof; keep single-result boundaries and actual multret.
getfenv().typeof = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (typeof(x, x))))
print((typeof(x, x)))
print("many", typeof(x, x))

--== R076_WX_X_NAME_rawget
-- X: runtime replacement of rawget; keep single-result boundaries and actual multret.
getfenv().rawget = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (rawget(x, x))))
print((rawget(x, x)))
print("many", rawget(x, x))

--== R076_WX_X_NAME_rawlen
-- X: runtime replacement of rawlen; keep single-result boundaries and actual multret.
getfenv().rawlen = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (rawlen(x, x))))
print((rawlen(x, x)))
print("many", rawlen(x, x))

--== R076_WX_X_NAME_rawequal
-- X: runtime replacement of rawequal; keep single-result boundaries and actual multret.
getfenv().rawequal = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (rawequal(x, x))))
print((rawequal(x, x)))
print("many", rawequal(x, x))

--== R076_WX_X_NAME_setmetatable
-- X: runtime replacement of setmetatable; keep single-result boundaries and actual multret.
getfenv().setmetatable = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (setmetatable(x, x))))
print((setmetatable(x, x)))
print("many", setmetatable(x, x))

--== R076_WX_X_NAME_getmetatable
-- X: runtime replacement of getmetatable; keep single-result boundaries and actual multret.
getfenv().getmetatable = function(...) return 1, 2 end
local a = {...}
local x = a[1] or 1
print(select("#", (getmetatable(x, x))))
print((getmetatable(x, x)))
print("many", getmetatable(x, x))

--== R076_WX_X_NAME_math_abs
-- X: runtime replacement of math.abs; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({abs = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.abs(x, x))))
print((math.abs(x, x)))
print("many", math.abs(x, x))

--== R076_WX_X_NAME_math_ceil
-- X: runtime replacement of math.ceil; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({ceil = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.ceil(x, x))))
print((math.ceil(x, x)))
print("many", math.ceil(x, x))

--== R076_WX_X_NAME_math_floor
-- X: runtime replacement of math.floor; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({floor = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.floor(x, x))))
print((math.floor(x, x)))
print("many", math.floor(x, x))

--== R076_WX_X_NAME_math_max
-- X: runtime replacement of math.max; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({max = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.max(x, x))))
print((math.max(x, x)))
print("many", math.max(x, x))

--== R076_WX_X_NAME_math_min
-- X: runtime replacement of math.min; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({min = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.min(x, x))))
print((math.min(x, x)))
print("many", math.min(x, x))

--== R076_WX_X_NAME_math_sqrt
-- X: runtime replacement of math.sqrt; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({sqrt = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.sqrt(x, x))))
print((math.sqrt(x, x)))
print("many", math.sqrt(x, x))

--== R076_WX_X_NAME_math_clamp
-- X: runtime replacement of math.clamp; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({clamp = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.clamp(x, x))))
print((math.clamp(x, x)))
print("many", math.clamp(x, x))

--== R076_WX_X_NAME_math_sign
-- X: runtime replacement of math.sign; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({sign = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.sign(x, x))))
print((math.sign(x, x)))
print("many", math.sign(x, x))

--== R076_WX_X_NAME_math_round
-- X: runtime replacement of math.round; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({round = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.round(x, x))))
print((math.round(x, x)))
print("many", math.round(x, x))

--== R076_WX_X_NAME_math_random
-- X: runtime replacement of math.random; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({random = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.random(x, x))))
print((math.random(x, x)))
print("many", math.random(x, x))

--== R076_WX_X_NAME_math_sin
-- X: runtime replacement of math.sin; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({sin = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.sin(x, x))))
print((math.sin(x, x)))
print("many", math.sin(x, x))

--== R076_WX_X_NAME_math_cos
-- X: runtime replacement of math.cos; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({cos = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.cos(x, x))))
print((math.cos(x, x)))
print("many", math.cos(x, x))

--== R076_WX_X_NAME_math_tan
-- X: runtime replacement of math.tan; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({tan = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.tan(x, x))))
print((math.tan(x, x)))
print("many", math.tan(x, x))

--== R076_WX_X_NAME_math_exp
-- X: runtime replacement of math.exp; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({exp = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.exp(x, x))))
print((math.exp(x, x)))
print("many", math.exp(x, x))

--== R076_WX_X_NAME_math_log
-- X: runtime replacement of math.log; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({log = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.log(x, x))))
print((math.log(x, x)))
print("many", math.log(x, x))

--== R076_WX_X_NAME_math_pow
-- X: runtime replacement of math.pow; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({pow = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.pow(x, x))))
print((math.pow(x, x)))
print("many", math.pow(x, x))

--== R076_WX_X_NAME_math_noise
-- X: runtime replacement of math.noise; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({noise = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.noise(x, x))))
print((math.noise(x, x)))
print("many", math.noise(x, x))

--== R076_WX_X_NAME_math_fmod
-- X: runtime replacement of math.fmod; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.math
env.math = setmetatable({fmod = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (math.fmod(x, x))))
print((math.fmod(x, x)))
print("many", math.fmod(x, x))

--== R076_WX_X_NAME_string_format
-- X: runtime replacement of string.format; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({format = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.format(x, x))))
print((string.format(x, x)))
print("many", string.format(x, x))

--== R076_WX_X_NAME_string_len
-- X: runtime replacement of string.len; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({len = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.len(x, x))))
print((string.len(x, x)))
print("many", string.len(x, x))

--== R076_WX_X_NAME_string_lower
-- X: runtime replacement of string.lower; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({lower = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.lower(x, x))))
print((string.lower(x, x)))
print("many", string.lower(x, x))

--== R076_WX_X_NAME_string_upper
-- X: runtime replacement of string.upper; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({upper = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.upper(x, x))))
print((string.upper(x, x)))
print("many", string.upper(x, x))

--== R076_WX_X_NAME_string_rep
-- X: runtime replacement of string.rep; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({rep = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.rep(x, x))))
print((string.rep(x, x)))
print("many", string.rep(x, x))

--== R076_WX_X_NAME_string_reverse
-- X: runtime replacement of string.reverse; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({reverse = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.reverse(x, x))))
print((string.reverse(x, x)))
print("many", string.reverse(x, x))

--== R076_WX_X_NAME_string_sub
-- X: runtime replacement of string.sub; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({sub = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.sub(x, x))))
print((string.sub(x, x)))
print("many", string.sub(x, x))

--== R076_WX_X_NAME_string_char
-- X: runtime replacement of string.char; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.string
env.string = setmetatable({char = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (string.char(x, x))))
print((string.char(x, x)))
print("many", string.char(x, x))

--== R076_WX_X_NAME_table_concat
-- X: runtime replacement of table.concat; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.table
env.table = setmetatable({concat = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (table.concat(x, x))))
print((table.concat(x, x)))
print("many", table.concat(x, x))

--== R076_WX_X_NAME_table_create
-- X: runtime replacement of table.create; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.table
env.table = setmetatable({create = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (table.create(x, x))))
print((table.create(x, x)))
print("many", table.create(x, x))

--== R076_WX_X_NAME_table_clone
-- X: runtime replacement of table.clone; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.table
env.table = setmetatable({clone = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (table.clone(x, x))))
print((table.clone(x, x)))
print("many", table.clone(x, x))

--== R076_WX_X_NAME_table_find
-- X: runtime replacement of table.find; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.table
env.table = setmetatable({find = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (table.find(x, x))))
print((table.find(x, x)))
print("many", table.find(x, x))

--== R076_WX_X_NAME_table_pack
-- X: runtime replacement of table.pack; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.table
env.table = setmetatable({pack = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (table.pack(x, x))))
print((table.pack(x, x)))
print("many", table.pack(x, x))

--== R076_WX_X_NAME_table_freeze
-- X: runtime replacement of table.freeze; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.table
env.table = setmetatable({freeze = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (table.freeze(x, x))))
print((table.freeze(x, x)))
print("many", table.freeze(x, x))

--== R076_WX_X_NAME_Instance_new
-- X: runtime replacement of Instance.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.Instance
env.Instance = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (Instance.new(x, x))))
print((Instance.new(x, x)))
print("many", Instance.new(x, x))

--== R076_WX_X_NAME_Vector3_new
-- X: runtime replacement of Vector3.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.Vector3
env.Vector3 = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (Vector3.new(x, x))))
print((Vector3.new(x, x)))
print("many", Vector3.new(x, x))

--== R076_WX_X_NAME_Vector2_new
-- X: runtime replacement of Vector2.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.Vector2
env.Vector2 = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (Vector2.new(x, x))))
print((Vector2.new(x, x)))
print("many", Vector2.new(x, x))

--== R076_WX_X_NAME_CFrame_new
-- X: runtime replacement of CFrame.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.CFrame
env.CFrame = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (CFrame.new(x, x))))
print((CFrame.new(x, x)))
print("many", CFrame.new(x, x))

--== R076_WX_X_NAME_Color3_new
-- X: runtime replacement of Color3.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.Color3
env.Color3 = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (Color3.new(x, x))))
print((Color3.new(x, x)))
print("many", Color3.new(x, x))

--== R076_WX_X_NAME_Color3_fromRGB
-- X: runtime replacement of Color3.fromRGB; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.Color3
env.Color3 = setmetatable({fromRGB = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (Color3.fromRGB(x, x))))
print((Color3.fromRGB(x, x)))
print("many", Color3.fromRGB(x, x))

--== R076_WX_X_NAME_UDim2_new
-- X: runtime replacement of UDim2.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.UDim2
env.UDim2 = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (UDim2.new(x, x))))
print((UDim2.new(x, x)))
print("many", UDim2.new(x, x))

--== R076_WX_X_NAME_UDim2_fromScale
-- X: runtime replacement of UDim2.fromScale; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.UDim2
env.UDim2 = setmetatable({fromScale = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (UDim2.fromScale(x, x))))
print((UDim2.fromScale(x, x)))
print("many", UDim2.fromScale(x, x))

--== R076_WX_X_NAME_UDim2_fromOffset
-- X: runtime replacement of UDim2.fromOffset; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.UDim2
env.UDim2 = setmetatable({fromOffset = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (UDim2.fromOffset(x, x))))
print((UDim2.fromOffset(x, x)))
print("many", UDim2.fromOffset(x, x))

--== R076_WX_X_NAME_UDim_new
-- X: runtime replacement of UDim.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.UDim
env.UDim = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (UDim.new(x, x))))
print((UDim.new(x, x)))
print("many", UDim.new(x, x))

--== R076_WX_X_NAME_TweenInfo_new
-- X: runtime replacement of TweenInfo.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.TweenInfo
env.TweenInfo = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (TweenInfo.new(x, x))))
print((TweenInfo.new(x, x)))
print("many", TweenInfo.new(x, x))

--== R076_WX_X_NAME_BrickColor_new
-- X: runtime replacement of BrickColor.new; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.BrickColor
env.BrickColor = setmetatable({new = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (BrickColor.new(x, x))))
print((BrickColor.new(x, x)))
print("many", BrickColor.new(x, x))

--== R076_WX_X_NAME_vector_create
-- X: runtime replacement of vector.create; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.vector
env.vector = setmetatable({create = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (vector.create(x, x))))
print((vector.create(x, x)))
print("many", vector.create(x, x))

--== R076_WX_X_NAME_buffer_create
-- X: runtime replacement of buffer.create; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.buffer
env.buffer = setmetatable({create = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (buffer.create(x, x))))
print((buffer.create(x, x)))
print("many", buffer.create(x, x))

--== R076_WX_X_NAME_bit32_band
-- X: runtime replacement of bit32.band; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.bit32
env.bit32 = setmetatable({band = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (bit32.band(x, x))))
print((bit32.band(x, x)))
print("many", bit32.band(x, x))

--== R076_WX_X_NAME_bit32_bor
-- X: runtime replacement of bit32.bor; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.bit32
env.bit32 = setmetatable({bor = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (bit32.bor(x, x))))
print((bit32.bor(x, x)))
print("many", bit32.bor(x, x))

--== R076_WX_X_NAME_bit32_bxor
-- X: runtime replacement of bit32.bxor; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.bit32
env.bit32 = setmetatable({bxor = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (bit32.bxor(x, x))))
print((bit32.bxor(x, x)))
print("many", bit32.bxor(x, x))

--== R076_WX_X_NAME_bit32_lshift
-- X: runtime replacement of bit32.lshift; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.bit32
env.bit32 = setmetatable({lshift = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (bit32.lshift(x, x))))
print((bit32.lshift(x, x)))
print("many", bit32.lshift(x, x))

--== R076_WX_X_NAME_bit32_rshift
-- X: runtime replacement of bit32.rshift; keep single-result boundaries and actual multret.
local env = getfenv()
local old = env.bit32
env.bit32 = setmetatable({rshift = function(...) return 1, 2 end}, {__index = old})
local a = {...}
local x = a[1] or 1
print(select("#", (bit32.rshift(x, x))))
print((bit32.rshift(x, x)))
print("many", bit32.rshift(x, x))
--== R078_RK1a_closure_reassigned_after_capture_by_other_closure
-- fix_k (bug K, found_k.luau R4A_K1 shape 1). f captures c BY REFERENCE (CAPTURE REF R0), then a closure is written
-- into c; main never reads c again, so the write's def-use list is empty and Lifter:lift1 dropped it as "an unused
-- closure" (f() returned "first"). Fixed: the elision is skipped while a by-reference capture of the register is
-- open (captureOpenAt), the same liveness rule the lifter's inlining and joinMultiAssign use.
local c = function() return "first" end
local f = function() return c() end
c = function() return "second" end
print(f())
--== R078_RK1b_self_recursive_closure_repointed
-- fix_k (found_k.luau shape 2): `local h; h = function(n) ... h(n - 1) ... end` captures h by reference itself; the
-- later `h = function() return -1 end` (no direct read of h) was dropped, so h2(3) recursed into the old body (3)
local h
h = function(n) if n > 0 then return h(n - 1) + 1 end return 0 end
local h2 = h
h = function() return -1 end
print(h2(3))
--== R078_RK1c_local_overwritten_by_closure_in_nested_function
-- fix_k (found_k.luau shape 3): inside mk, g captures v by reference, then a closure is written into v right before
-- `return g` (CLOSEUPVALS); the write was dropped, so mk()() returned 1 instead of the function
local function mk()
	local v = 1
	local g = function() return v end
	v = function() return 3 end
	return g
end
print(type(mk()()), mk()()())
--== R078_RK2_hook_declared_nil_then_assigned
-- fix_k variant: the hook pattern -- `local hook` (nil), a local function that calls the hook through its by-reference
-- upvalue, then the hook is assigned a closure; main never reads hook directly
local hook
local function run(x)
	if hook then
		return hook(x)
	end
	return "none"
end
print(run(1))
hook = function(x) return "hooked " .. x end
print(run(2))
--== R078_RK3_local_function_repointed
-- fix_k variant: `local function f` refers to itself (captured by reference because f is reassigned later); g keeps
-- the old body, whose recursive call must reach the new f
local function f(n)
	if n > 0 then
		return f(n - 1)
	end
	return "base"
end
local g = f
f = function() return "redirected" end
print(g(2))
--== R078_RK4_outer_local_captured_before_loop_written_in_loop
-- fix_k variant: the capture is open from before the loop (no CAPTURE in the loop's blocks: found by the capture-range
-- dataflow); every iteration writes a closure into cb and nothing in main reads cb again
local cb = function() return 0 end
local get = function() return cb() end
for i = 1, 3 do
	cb = function() return i * 10 end
end
print(get())
--== R078_RK5_loop_local_captured_then_closure_per_iteration
-- fix_k variant: c is a fresh local every iteration (CLOSEUPVALS at the end of the body); the closure written after
-- the capture is what fs[i] calls
local fs = {}
for i = 1, 3 do
	local c = function() return i end
	fs[i] = function() return c() end
	c = function() return -i end
end
print(fs[1](), fs[2](), fs[3]())
--== R078_RK6_for_in_variable_captured_then_closure
-- fix_k variant: a generic-for variable captured by reference, then a closure written into it
local out = {}
for i, v in ipairs({ 10, 20 }) do
	local g = function() return v end
	v = function() return i end
	out[i] = g
end
print(type(out[1]()), out[1]()(), out[2]()())
--== R078_RK7_nested_three_levels
-- fix_k variant: the by-reference capture is made for m1, whose nested functions read c two levels further down
local function outer()
	local c = function() return 1 end
	local function m1()
		local function m2()
			return function() return c() end
		end
		return m2()
	end
	local g = m1()
	c = function() return 2 end
	return g
end
print(outer()())
--== R078_RK8_capture_inside_and_or_value
-- fix_k variant: the capturing closure is created inside an and/or value (collapsed value region: the capture is the
-- region's capRefs, not a CAPTURE instruction of its own)
local F = {}
local flag = tonumber("1") == 1
local c = function() return "a" end
F[1] = flag and function() return c() end or nil
c = function() return "b" end
print(F[1]())
--== R078_RK9_parameter_captured_then_repointed
-- fix_k variant: a parameter captured by reference, then a closure written into it
local function wrap(cb)
	local g = function() return cb() end
	cb = function() return "new" end
	return g
end
print(wrap(function() return "old" end)())
--== R078_RK10_conditional_closure_write
-- fix_k variant: the write is inside an if (the capture is open on the only path to it)
local cb = function() return "a" end
local get = function() return cb() end
local x = tonumber("1")
if x == 1 then
	cb = function() return "b" end
end
print(get())
--== R078_RK11_setter_inlined_at_O2
-- fix_k variant: at -O2 `setter()` is inlined, so main writes the closure into c's register itself (DUPCLOSURE R0, no
-- SETUPVAL); f captured c by reference before. Fails on the base only at O2 (at O0/O1 the write is setter's SETUPVAL)
local c = function() return "first" end
local f = function() return c() end
local function setter()
	c = function() return "second" end
end
setter()
print(f())
--== R078_RK12_write_ordered_between_calls
-- fix_k variant: the closure write sits between two calls; the dropped write also let the first call move into the
-- print (`print(pcall(...), fn2())`), so the order of the statements around it matters
local c = function() return "a" end
local f = function() return c() end
local ok = pcall(function() error("x") end)
c = function() return "b" end
print(ok, f())
--== R078_RK13_while_loop_closure_write
-- fix_k variant: a while loop writes a closure capturing a per-iteration local into an outer captured local
local cb = function() return 0 end
local get = function() return cb() end
local n = 0
while n < 3 do
	n += 1
	local k = n
	cb = function() return k * 2 end
end
print(get())
--== R078_RK14_value_region_drops_store_to_captured_local
-- fix_k (independent review rev_fix_k, item 2): not only closures. collapseValueRegions/tryValueRegion turned the if/else
-- into `value = if flag then readers[1]() else -1`: its regionSet replaced T's value 7 by the next write, dropping the
-- store `value = 7` that readers[1] (by-reference capture) reads. Fails at O0-O2 g0/g1. Fixed: a path that writes a
-- by-reference-captured T again refuses the region (except right after an and/or test of T, which recompiles to the
-- same stores); an if-expression on a tested captured T is refused too.
local function probe(flag)
	local value = 0
	local readers = { function() return value end }
	if flag then
		value = 7
		value = readers[1]()
	else
		value = -1
	end
	return value
end
print(probe(true), probe(false))
--== R078_RK15_value_region_folds_store_to_captured_local_into_arith
-- fix_k variant of RK14: the second write reads the first (`value = value + readers[1]()`), so the region folded it
-- into `7 + readers[1]()` and the closure read the old value 0 instead of the stored 7
local function probe(flag)
	local value = 0
	local readers = { function() return value end }
	if flag then
		value = 7
		value = value + readers[1]()
	else
		value = -1
	end
	return value
end
print(probe(true), probe(false))

--== R078_RK16_secondary_store_consumed_into_region_target
-- v16k fix_k F5: captured local above the region target, stored and consumed in one branch
local function probe(c)
	local x
	local y = 0
	local fns = { function() return y end }
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK17_secondary_store_both_branches
-- v16k fix_k F5: both branches store the captured local
local function probe(c)
	local x
	local y = 0
	local fns = { function() return y end }
	if c then
		y = 5
		x = y * 2
	else
		y = 7
		x = y - 1
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK18_secondary_call_result_copied
-- v16k fix_k F5: a call result stored into the captured local, then copied to the target
local function probe(c)
	local x
	local y = "init"
	local fns = { function() return y end }
	if c then
		y = tostring(c)
		x = y
	else
		x = "none"
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK19_secondary_store_loop_body_local
-- v16k fix_k F5: per-iteration captured local inside a loop body
local function probe(n)
	local out = {}
	for i = 1, n do
		local x
		local y = 0
		local fns = { function() return y end }
		if i % 2 == 0 then
			y = i
			x = y * 10
		else
			x = -i
		end
		out[#out + 1] = x .. ":" .. fns[1]()
	end
	return table.concat(out, ",")
end
print(probe(4))

--== R078_RK20_secondary_store_nested_capture
-- v16k fix_k F5: captured through a nested function (upvalue chain)
local function probe(c)
	local x
	local y = 0
	local function outer()
		return function()
			return y
		end
	end
	local get = outer()
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	return x, get()
end
print(probe(true))
print(probe(false))

--== R078_RK21_secondary_store_parameter
-- v16k fix_k F5: target and captured local are parameters
local function probe(c, x, y)
	local fns = { function() return y end }
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	return x, fns[1]()
end
print(probe(true, 0, 0))
print(probe(false, 0, 0))

--== R078_RK22_secondary_store_call_argument
-- v16k fix_k F5: the stored value is consumed as a call argument
local function probe(c)
	local x
	local y = 0
	local fns = { function() return y end }
	if c then
		y = 5
		x = math.abs(y)
	else
		x = 0
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK23_secondary_double_store
-- v16k fix_k F5: two stores into the captured local before the read
local function probe(c)
	local x
	local y = 0
	local fns = { function() return y end }
	if c then
		y = 5
		y = y + 1
		x = y
	else
		x = 2
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK24_secondary_store_local_function_reader
-- v16k fix_k F5: reader is a local function (inlined at O2)
local function probe(c)
	local x
	local y = 0
	local function get()
		return y
	end
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	return x, get()
end
print(probe(true))
print(probe(false))

--== R078_RK25_secondary_closure_store
-- v16k fix_k F5: a closure stored into the captured local
local function probe(c)
	local x
	local cb = function() return "old" end
	local fns = { function() return cb() end }
	if c then
		cb = function() return "new" end
		x = cb
	else
		x = 2
	end
	return type(x), fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK26_secondary_store_nested_if
-- v16k fix_k F5: store inside a nested if
local function probe(a, b)
	local x
	local y = 0
	local fns = { function() return y end }
	if a then
		if b then
			y = 3
			x = y + 1
		else
			x = 10
		end
	else
		x = 20
	end
	return x, fns[1]()
end
print(probe(true, true))
print(probe(true, false))
print(probe(false, true))

--== R078_RK27_secondary_table_store
-- v16k fix_k F5: a table stored into the captured local
local function probe(c)
	local x
	local y = { 0 }
	local fns = { function() return #y end }
	if c then
		y = { 1, 2, 3 }
		x = #y
	else
		x = -1
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK28_secondary_closure_store_called
-- v16k fix_k F5: a closure stored and called in the branch
local function probe(c)
	local x
	local cb = function() return "old" end
	local fns = { function() return cb() end }
	if c then
		cb = function() return "new" end
		x = cb()
	else
		x = "none"
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK29_secondary_store_region_in_loop
-- v16k fix_k F5: region inside a loop, locals declared before the loop
local function probe(n)
	local x
	local y = 0
	local get = { function() return y end }
	local out = {}
	for i = 1, n do
		if i % 2 == 0 then
			y = i
			x = y * 10
		else
			x = -i
		end
		out[#out + 1] = x .. ":" .. get[1]()
	end
	return table.concat(out, ",")
end
print(probe(4))

--== R078_RK30_secondary_store_three_levels
-- v16k fix_k F5: reader three function levels deep
local function probe(c)
	local x
	local y = 0
	local function l1()
		local function l2()
			return function()
				return y
			end
		end
		return l2()
	end
	local get = l1()
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	return x, get()
end
print(probe(true))
print(probe(false))

--== R078_RK31_secondary_store_preassigned_target
-- v16k fix_k F5: target assigned before the if (fails at -g2 too)
local function probe(c)
	local x
	local y = 0
	local fns = { function() return y end }
	x = 0
	if c then
		y = 5
		x = y + 1
	end
	return x, fns[1]()
end
print(probe(true))
print(probe(false))

--== R078_RK32_tested_false_store_seen_by_observer
-- v16k fix_k R2: false stored into the captured target, tested, then the observer runs
local function probe(flag)
	local state = "init"
	local peek = { function() return state end }
	if flag then
		state = false
		if not state then
			state = peek[1]()
		end
	else
		state = "other"
	end
	return state
end
print(probe(true), probe(false))

--== R078_RK33_tested_constant_store_seen_by_observer
-- v16k fix_k R2: a truthy constant stored, tested, then the observer runs
local function probe(flag)
	local n = 1
	local peek = { function() return n end }
	if flag then
		n = 40
		if n then
			n = peek[1]() + 2
		end
	else
		n = 0
	end
	return n
end
print(probe(true), probe(false))

--== R078_RK34_elided_initializer_loop_shared_cell
-- v16k fix_k R3: unused initializer closure; the loop shares one cell across iterations (normal/roblox)
local callback = function() return -1 end
local readers = {}
for index = 1, 3 do
	callback = function() return index end
	readers[index] = function() return callback() end
end
print(readers[1](), readers[2](), readers[3]())

--== R078_RK35_elided_initializer_if_block_then_outer_write
-- v16k fix_k R3+K: capture inside an if-block, later store after it (all modes)
local callback = function() return -1 end
local readers = {}
if select(1, true) then
	callback = function() return 1 end
	readers[1] = function() return callback() end
end
callback = function() return 2 end
print(readers[1]())

--== R078_RK36_elided_initializer_while_loop
-- v16k fix_k R3: while loop (normal/roblox)
local function probe()
	local callback = function() return -1 end
	local readers = {}
	local n = 0
	while n < 3 do
		n += 1
		local k = n
		callback = function() return k end
		readers[n] = function() return callback() end
	end
	return readers[1](), readers[2](), readers[3]()
end
print(probe())

--== R078_RK37_elided_initializer_repeat_loop
-- v16k fix_k R3: repeat loop (normal/roblox)
local function probe()
	local callback = function() return -1 end
	local readers = {}
	local n = 0
	repeat
		n += 1
		local k = n * 10
		callback = function() return k end
		readers[n] = function() return callback() end
	until n >= 3
	return readers[1](), readers[2](), readers[3]()
end
print(probe())

--== R078_RK38_elided_initializer_for_in_loop
-- v16k fix_k R3: generic for loop (normal/roblox)
local function probe()
	local callback = function() return "none" end
	local readers = {}
	for _, name in ipairs({ "a", "b", "c" }) do
		callback = function() return name end
		readers[#readers + 1] = function() return callback() end
	end
	return readers[1](), readers[2](), readers[3]()
end
print(probe())

--== R078_RK39_elided_initializer_nested_loops
-- v16k fix_k R3: nested loops (normal/roblox)
local function probe()
	local callback = function() return -1 end
	local readers = {}
	for i = 1, 2 do
		for j = 1, 2 do
			callback = function() return i * 10 + j end
			readers[#readers + 1] = function() return callback() end
		end
	end
	return readers[1](), readers[2](), readers[3](), readers[4]()
end
print(probe())

--== R078_RK40_elided_initializer_endless_loop
-- v16k fix_k R3: loop left by return only (normal/roblox)
local function probe()
	local callback = function() return -1 end
	local readers = {}
	local n = 0
	while true do
		n += 1
		local k = n
		callback = function() return k end
		readers[n] = function() return callback() end
		if n == 3 then
			return readers[1](), readers[2](), readers[3]()
		end
	end
end
print(probe())

--== R078_RK41_elided_initializer_capture_in_nested_function
-- v16k fix_k R3: capture made by a nested function inside the loop (normal/roblox)
local function probe()
	local callback = function() return -1 end
	local readers = {}
	for index = 1, 3 do
		callback = function() return index end
		local function make()
			return function() return callback() end
		end
		readers[index] = make()
	end
	return readers[1](), readers[2](), readers[3]()
end
print(probe())

--== R078_RAD1_temp_local_read_after_next_jump
-- v16k fix_k AD: no capture; the local is read only after the next jump
local function probe(c, d)
	local x
	local y = 0
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	if d then
		return x, y
	end
	return x
end
print(probe(true, true))
print(probe(false, true))
print(probe(true, false))

--== R078_RAD2_temp_local_read_in_next_iteration
-- v16k fix_k AD: read in the next loop iteration
local function probe(n)
	local x
	local y = 0
	local out = {}
	for i = 1, n do
		out[#out + 1] = tostring(y)
		if i % 2 == 1 then
			y = i * 3
			x = y + 1
		else
			x = -1
		end
		out[#out + 1] = tostring(x)
	end
	return table.concat(out, ",")
end
print(probe(4))

--== R078_RAD3_temp_local_read_in_elseif
-- v16k fix_k AD: read in a later elseif
local function probe(c, d, e)
	local x
	local y = "a"
	if c then
		y = "b"
		x = y .. "!"
	else
		x = "?"
	end
	if d then
		x = x .. "d"
	elseif e then
		return x, y
	end
	return x
end
print(probe(true, false, true))
print(probe(false, false, true))
print(probe(true, true, true))

--== R078_RAD4_temp_local_read_preassigned_target
-- v16k fix_k AD: target assigned before the if (fails at -g2 too)
local function probe(c, d)
	local x
	local y = 0
	x = 0
	if c then
		y = 5
		x = y + 1
	end
	if d then
		return x, y
	end
	return x
end
print(probe(true, true))
print(probe(false, true))

--== R078_RAD5_temp_local_read_after_while
-- v16k fix_k AD: read after a while loop
local function probe(n)
	local x
	local y = 1
	local k = 0
	while k < n do
		k += 1
		if k == 2 then
			y = 7
			x = y * 2
		else
			x = 0
		end
		if x > 100 then
			break
		end
	end
	return x, y
end
print(probe(3))

--== R078_RAD6_temp_local_read_after_64_instructions
-- v16k fix_k AD: read more than 64 instructions later
local function probe(c)
	local x
	local y = 0
	if c then
		y = 5
		x = y + 1
	else
		x = 2
	end
	local t = {}
	t[1] = 3
	t[2] = 6
	t[3] = 9
	t[4] = 12
	t[5] = 15
	t[6] = 18
	t[7] = 21
	t[8] = 24
	t[9] = 27
	t[10] = 30
	t[11] = 33
	t[12] = 36
	t[13] = 39
	t[14] = 42
	t[15] = 45
	t[16] = 48
	t[17] = 51
	t[18] = 54
	t[19] = 57
	t[20] = 60
	t[21] = 63
	t[22] = 66
	t[23] = 69
	t[24] = 72
	t[25] = 75
	t[26] = 78
	t[27] = 81
	t[28] = 84
	t[29] = 87
	t[30] = 90
	t[31] = 93
	t[32] = 96
	t[33] = 99
	t[34] = 102
	t[35] = 105
	t[36] = 108
	t[37] = 111
	t[38] = 114
	t[39] = 117
	t[40] = 120
	return x, y, #t
end
print(probe(true))
print(probe(false))

--== R078_RK42_elided_initializer_early_return_close_then_loop
-- v16k fix_k R3: a CLOSEUPVALS on an early-return path must not hide the fall-through loop's shared stores (normal/roblox)
local function make(stop)
	local cb = function() return "unused" end
	if stop then
		cb = function() return 0 end
		local peek = function() return cb() end
		return { peek }
	end
	local readers = {}
	local k = 0
	while k < 3 do
		k += 1
		local v = k * 2
		cb = function() return v end
		readers[k] = function() return cb() end
	end
	return readers
end
local r = make(false)
print(r[1](), r[2](), r[3]())
print(make(true)[1]())

--== R078_RK43_elided_initializer_early_return_close_then_if
-- v16k fix_k R3+K: early-return close, then a capture in an if-block and a later outer store (all modes)
local function make(stop, c)
	local cb = function() return "unused" end
	if stop then
		cb = function() return 0 end
		local peek = function() return cb() end
		return peek
	end
	local peek
	if c then
		cb = function() return 1 end
		peek = function() return cb() end
	else
		peek = function() return -1 end
	end
	cb = function() return 2 end
	return peek
end
print(make(false, true)(), make(false, false)(), make(true, true)())
--== R079_READ2_M_named_closure_260
-- hunt_r4b NEW bug 1 (2026-11-03): rejoinCtors materializes every earlier constructor item as a new local
-- source: fuzz_r4c (tasks/hunt_r4b/work/fuzz_r4c.py) family bigconfig; seeds 5 24 33 35 38 (r4c 0-39) O0g1/O0g2
--   normal+forced+roblox (seed 22: 115 records + many other top-level locals). Hand-made minimal form: 260 records,
--   records 3 and 255 hold a closure whose debug name equals its field (`onUse = function(user) ... end`).
-- expected: compiles; prints `260	a uses 3	b uses 255	260`
-- actual (O0g1, O0g2; normal, forced, roblox): recompile error `Out of local registers when trying to allocate
--   tbl199: exceeded limit 200`; the output declares 246 locals `local tblN = {id = N}` / `local vN = tbl..` and then
--   `local ITEMS = {tbl2, tbl3, v1, ...}` (O0g0/O1/O2 print one inline constructor and pass).
-- root cause (builds/LuauDecompiler_v16j_verified.luau):
--   trigger: markConstructors 972-977 (v16 rule "function t.name() is a definition, not a constructor field") ends
--   a record's constructor at the store of a closure whose debugname == key (g1/g2 only), so record 255 is emitted as
--   statements (closure, record assign) BETWEEN the outer table's SETLIST batches (Lifter: outer `R0 = {16 items}`,
--   14 table.move batch stores, closure, record, last batch).
--   failure: rejoinCtors 8469: lastPlain (8603-8608) = last non-store statement; temp() (8611-8618) gives every
--   pre-folded item (8619-8622) and every store value before lastPlain (8628-8644) a NEW register (nextTemp ->
--   `local tblN`), all live until the rebuilt constructor: no bound against Luau's 200-register limit, although the
--   intermediate statements are inert (closure creation, constructor of constants) and need no temporaries.
-- builds: FAIL target (v16j3), extra/LuauDecompiler_v16k_wip.luau, extra/gen_r4b/target.luau (v16j wip),
--   target + fix_self + fix_scopes + fix_r4a_AB (tasks/hunt_r4b/work/probe_known_ab.luau): O0g1+O0g2 x 3 modes.
--   With 210 records (closures 3 + 205) the A fix keeps it just under 200 (193 temps): same mechanism.
local ITEMS = {
	{id = 1},
	{id = 2},
	{id = 3, onUse = function(user) return user .. " uses 3" end},
	{id = 4},
	{id = 5},
	{id = 6},
	{id = 7},
	{id = 8},
	{id = 9},
	{id = 10},
	{id = 11},
	{id = 12},
	{id = 13},
	{id = 14},
	{id = 15},
	{id = 16},
	{id = 17},
	{id = 18},
	{id = 19},
	{id = 20},
	{id = 21},
	{id = 22},
	{id = 23},
	{id = 24},
	{id = 25},
	{id = 26},
	{id = 27},
	{id = 28},
	{id = 29},
	{id = 30},
	{id = 31},
	{id = 32},
	{id = 33},
	{id = 34},
	{id = 35},
	{id = 36},
	{id = 37},
	{id = 38},
	{id = 39},
	{id = 40},
	{id = 41},
	{id = 42},
	{id = 43},
	{id = 44},
	{id = 45},
	{id = 46},
	{id = 47},
	{id = 48},
	{id = 49},
	{id = 50},
	{id = 51},
	{id = 52},
	{id = 53},
	{id = 54},
	{id = 55},
	{id = 56},
	{id = 57},
	{id = 58},
	{id = 59},
	{id = 60},
	{id = 61},
	{id = 62},
	{id = 63},
	{id = 64},
	{id = 65},
	{id = 66},
	{id = 67},
	{id = 68},
	{id = 69},
	{id = 70},
	{id = 71},
	{id = 72},
	{id = 73},
	{id = 74},
	{id = 75},
	{id = 76},
	{id = 77},
	{id = 78},
	{id = 79},
	{id = 80},
	{id = 81},
	{id = 82},
	{id = 83},
	{id = 84},
	{id = 85},
	{id = 86},
	{id = 87},
	{id = 88},
	{id = 89},
	{id = 90},
	{id = 91},
	{id = 92},
	{id = 93},
	{id = 94},
	{id = 95},
	{id = 96},
	{id = 97},
	{id = 98},
	{id = 99},
	{id = 100},
	{id = 101},
	{id = 102},
	{id = 103},
	{id = 104},
	{id = 105},
	{id = 106},
	{id = 107},
	{id = 108},
	{id = 109},
	{id = 110},
	{id = 111},
	{id = 112},
	{id = 113},
	{id = 114},
	{id = 115},
	{id = 116},
	{id = 117},
	{id = 118},
	{id = 119},
	{id = 120},
	{id = 121},
	{id = 122},
	{id = 123},
	{id = 124},
	{id = 125},
	{id = 126},
	{id = 127},
	{id = 128},
	{id = 129},
	{id = 130},
	{id = 131},
	{id = 132},
	{id = 133},
	{id = 134},
	{id = 135},
	{id = 136},
	{id = 137},
	{id = 138},
	{id = 139},
	{id = 140},
	{id = 141},
	{id = 142},
	{id = 143},
	{id = 144},
	{id = 145},
	{id = 146},
	{id = 147},
	{id = 148},
	{id = 149},
	{id = 150},
	{id = 151},
	{id = 152},
	{id = 153},
	{id = 154},
	{id = 155},
	{id = 156},
	{id = 157},
	{id = 158},
	{id = 159},
	{id = 160},
	{id = 161},
	{id = 162},
	{id = 163},
	{id = 164},
	{id = 165},
	{id = 166},
	{id = 167},
	{id = 168},
	{id = 169},
	{id = 170},
	{id = 171},
	{id = 172},
	{id = 173},
	{id = 174},
	{id = 175},
	{id = 176},
	{id = 177},
	{id = 178},
	{id = 179},
	{id = 180},
	{id = 181},
	{id = 182},
	{id = 183},
	{id = 184},
	{id = 185},
	{id = 186},
	{id = 187},
	{id = 188},
	{id = 189},
	{id = 190},
	{id = 191},
	{id = 192},
	{id = 193},
	{id = 194},
	{id = 195},
	{id = 196},
	{id = 197},
	{id = 198},
	{id = 199},
	{id = 200},
	{id = 201},
	{id = 202},
	{id = 203},
	{id = 204},
	{id = 205},
	{id = 206},
	{id = 207},
	{id = 208},
	{id = 209},
	{id = 210},
	{id = 211},
	{id = 212},
	{id = 213},
	{id = 214},
	{id = 215},
	{id = 216},
	{id = 217},
	{id = 218},
	{id = 219},
	{id = 220},
	{id = 221},
	{id = 222},
	{id = 223},
	{id = 224},
	{id = 225},
	{id = 226},
	{id = 227},
	{id = 228},
	{id = 229},
	{id = 230},
	{id = 231},
	{id = 232},
	{id = 233},
	{id = 234},
	{id = 235},
	{id = 236},
	{id = 237},
	{id = 238},
	{id = 239},
	{id = 240},
	{id = 241},
	{id = 242},
	{id = 243},
	{id = 244},
	{id = 245},
	{id = 246},
	{id = 247},
	{id = 248},
	{id = 249},
	{id = 250},
	{id = 251},
	{id = 252},
	{id = 253},
	{id = 254},
	{id = 255, onUse = function(user) return user .. " uses 255" end},
	{id = 256},
	{id = 257},
	{id = 258},
	{id = 259},
	{id = 260},
}
print(#ITEMS, ITEMS[3].onUse("a"), ITEMS[255].onUse("b"), ITEMS[260].id)

--== R079_READ2_M_s38_reduced
-- hunt_r4b NEW bug 1, realistic form: reduce_r3 of fuzz_r4c seed 38's LEVELS table (226 records, family bigconfig)
-- against probe_known_ab at O0g2 (177 records kept: the failure needs ~200 live temporaries) + an output loop.
-- expected: compiles; prints `177	20	p17 uses 18	p177 uses 213	epic	136`
-- actual O0g1/O0g2 (normal, forced, roblox): `Out of local registers when trying to allocate tbl163/164: exceeded
--   limit 200`. Intermediate statements here: named closures (`onUse = function`) and unfolded `[1] = "slot"` stores of
--   records (Luau sizes `[1]` into the array part, ntAux=1, rejoinCtors counts it as hash -> shape mismatch).
-- root cause: as R4B_ctor_temps_named_closure_260 (rejoinCtors temp(), unbounded). Same builds fail.
local LEVELS = {
	{id = 2, name = "Bat2", ["rarity"] = "epic"},
	{id = 3, name = "Map3", ["rarity"] = "legendary"},
	{id = 4, name = "Key4", stats = {hp = 381, atk = 39, spd = 2}, tags = {"fire"}},
	{id = 5, name = "Gem5", cost = 33 * 10},
	{id = 6, name = "Bow6", cost = 35 * 10},
	{id = 7, name = "Bow7", stats = {hp = 174, atk = 43, spd = 1.25}, tags = {"ice", "boss"}},
	{id = 8, name = "Key8"},
	{id = 9, name = "Orc9", stats = {hp = 54, atk = 78, spd = 2}},
	{id = 10, name = "Sword10"},
	{id = 11, name = "Map11", ["rarity"] = "common"},
	{id = 12, name = "Sword12", stats = {hp = 474, atk = 66, spd = 1}, tags = {"rare"}},
	{id = 13, name = "Orc13", cost = 34 * 100},
	{id = 14, name = "Bat14", stats = {hp = 422, atk = 60, spd = 2}, tags = {"loot", "boss"}},
	{id = 15, name = "Key15", cost = 11 * 1},
	{id = 16, name = "Bat16", ["rarity"] = "legendary"},
	{id = 17, name = "Sword17", stats = {hp = 223, atk = 11, spd = 2}, tags = {"loot", "ice", "boss"}},
	{id = 18, name = "Orc18", stats = {hp = 448, atk = 0, spd = 1.25}, onUse = function(user) return user .. " uses 18" end},
	{id = 19, name = "Map19", stats = {hp = 150, atk = 6, spd = 0.5}, onUse = function(user) return user .. " uses 19" end},
	{id = 55, name = "Key55", stats = {hp = 388, atk = 62, spd = 0.5}, drop = {chance = 0.25, item = "coin", qty = {3, 7}}},
	{id = 56, name = "Key56", stats = {hp = 419, atk = 51, spd = 2}, onUse = function(user) return user .. " uses 56" end},
	{id = 57, name = "Bow57", stats = {hp = 198, atk = 42, spd = 0.5}, onUse = function(user) return user .. " uses 57" end, [3] = "slot57"},
	{id = 58, name = "Orc58", cost = 50 * 10, [2] = "slot58"},
	{id = 59, name = "Orc59", stats = {hp = 216, atk = 38, spd = 2}, onUse = function(user) return user .. " uses 59" end},
	{id = 60, name = "Bat60", cost = 31 * 10},
	{id = 61, name = "Gem61", ["rarity"] = "legendary"},
	{id = 62, name = "Map62", stats = {hp = 359, atk = 4, spd = 2}, onUse = function(user) return user .. " uses 62" end},
	{id = 63, name = "Bat63"},
	{id = 64, name = "Key64", stats = {hp = 22, atk = 80, spd = 1.25}, tags = {"boss", "rare"}, [3] = "slot64"},
	{id = 65, name = "Map65", stats = {hp = 495, atk = 93, spd = 0.5}, tags = {"rare", "quest"}},
	{id = 66, name = "Gem66", stats = {hp = 265, atk = 16, spd = 1}},
	{id = 67, name = "Orc67", stats = {hp = 463, atk = 47, spd = 1.25}, tags = {"ice"}},
	{id = 68, name = "Key68", stats = {hp = 255, atk = 48, spd = 2}, tags = {"boss", "ice"}},
	{id = 69, name = "Bow69", stats = {hp = 87, atk = 31, spd = 0.5}, drop = {chance = 0.5, item = "gem", qty = {1, 6}}},
	{id = 70, name = "Key70", ["rarity"] = "epic"},
	{id = 71, name = "Map71", ["rarity"] = "legendary"},
	{id = 72, name = "Sword72", stats = {hp = 18, atk = 33, spd = 0.5}, tags = {}},
	{id = 73, name = "Map73", stats = {hp = 83, atk = 74, spd = 1}, tags = {"ice", "loot"}},
	{id = 74, name = "Gem74", stats = {hp = 460, atk = 51, spd = 1.25}, tags = {"boss"}},
	{id = 75, name = "Map75", stats = {hp = 440, atk = 46, spd = 1.25}, tags = {"loot"}},
	{id = 76, name = "Orc76", stats = {hp = 401, atk = 62, spd = 0.5}, tags = {}},
	{id = 77, name = "Sword77", stats = {hp = 215, atk = 38, spd = 1.25}, tags = {"rare", "loot"}},
	{id = 78, name = "Key78", ["rarity"] = "legendary"},
	{id = 79, name = "Key79", stats = {hp = 284, atk = 94, spd = 0.5}, tags = {"fire"}},
	{id = 80, name = "Sword80", stats = {hp = 24, atk = 24, spd = 1.25}, tags = {}},
	{id = 81, name = "Bow81", stats = {hp = 204, atk = 91, spd = 1}, tags = {"boss"}},
	{id = 82, name = "Bat82", stats = {hp = 305, atk = 87, spd = 1.25}, onUse = function(user) return user .. " uses 82" end},
	{id = 83, name = "Bat83", stats = {hp = 252, atk = 90, spd = 1.25}, drop = {chance = 1, item = "gem", qty = {3, 8}}},
	{id = 84, name = "Orc84", stats = {hp = 235, atk = 9, spd = 1}},
	{id = 85, name = "Bat85", stats = {hp = 82, atk = 87, spd = 0.5}},
	{id = 86, name = "Gem86", stats = {hp = 191, atk = 28, spd = 2}, tags = {"ice", "rare", "loot"}},
	{id = 87, name = "Gem87", stats = {hp = 483, atk = 16, spd = 1}, drop = {chance = 1, item = "gem", qty = {3, 9}}},
	{id = 88, name = "Key88", stats = {hp = 490, atk = 85, spd = 0.5}, drop = {chance = 1, item = "coin", qty = {3, 3}}},
	{id = 89, name = "Sword89", stats = {hp = 51, atk = 1, spd = 1}, tags = {"rare"}},
	{id = 90, name = "Orc90", stats = {hp = 486, atk = 10, spd = 2}, tags = {"loot", "boss"}},
	{id = 91, name = "Key91"},
	{id = 92, name = "Bat92", stats = {hp = 207, atk = 60, spd = 2}, drop = {chance = 1, item = "gem", qty = {2, 6}}},
	{id = 93, name = "Sword93", stats = {hp = 449, atk = 77, spd = 0.5}, tags = {"fire", "ice"}},
	{id = 94, name = "Bow94", stats = {hp = 329, atk = 78, spd = 1.25}, onUse = function(user) return user .. " uses 94" end},
	{id = 95, name = "Key95", stats = {hp = 470, atk = 92, spd = 0.5}, drop = {chance = 0.25, item = "gem", qty = {1, 9}}},
	{id = 96, name = "Orc96", cost = 42 * 1},
	{id = 97, name = "Orc97", stats = {hp = 306, atk = 54, spd = 1.25}, drop = {chance = 0.1, item = "gem", qty = {3, 6}}},
	{id = 98, name = "Gem98", stats = {hp = 198, atk = 93, spd = 1.25}, tags = {"fire", "loot", "rare"}},
	{id = 99, name = "Orc99", ["rarity"] = "legendary"},
	{id = 100, name = "Key100", stats = {hp = 199, atk = 8, spd = 2}, tags = {"fire"}},
	{id = 101, name = "Orc101", stats = {hp = 163, atk = 73, spd = 1.25}, onUse = function(user) return user .. " uses 101" end},
	{id = 102, name = "Map102"},
	{id = 103, name = "Bow103"},
	{id = 104, name = "Key104", ["rarity"] = "uncommon"},
	{id = 105, name = "Bow105", stats = {hp = 58, atk = 54, spd = 1}, drop = {chance = 0.1, item = "gem", qty = {2, 5}}},
	{id = 106, name = "Map106", stats = {hp = 317, atk = 68, spd = 0.5}, tags = {"rare"}},
	{id = 107, name = "Map107", stats = {hp = 72, atk = 15, spd = 2}, drop = {chance = 0.5, item = "coin", qty = {1, 8}}},
	{id = 108, name = "Key108", stats = {hp = 464, atk = 1, spd = 0.5}, onUse = function(user) return user .. " uses 108" end},
	{id = 109, name = "Map109", stats = {hp = 20, atk = 36, spd = 0.5}},
	{id = 110, name = "Gem110", stats = {hp = 64, atk = 72, spd = 1}, drop = {chance = 0.1, item = "coin", qty = {1, 4}}},
	{id = 111, name = "Bow111", stats = {hp = 9, atk = 1, spd = 2}, tags = {}},
	{id = 112, name = "Bow112", stats = {hp = 405, atk = 48, spd = 1}, tags = {"boss", "loot"}, [2] = "slot112"},
	{id = 113, name = "Bat113", stats = {hp = 442, atk = 0, spd = 2}},
	{id = 114, name = "Bow114", stats = {hp = 113, atk = 34, spd = 2}, tags = {"loot", "quest", "fire"}},
	{id = 115, name = "Orc115", stats = {hp = 145, atk = 50, spd = 1}, drop = {chance = 0.1, item = "gem", qty = {1, 9}}},
	{id = 116, name = "Key116", stats = {hp = 353, atk = 9, spd = 1}, tags = {"rare", "fire", "boss"}},
	{id = 117, name = "Sword117", stats = {hp = 64, atk = 14, spd = 1}, tags = {"loot", "ice"}},
	{id = 118, name = "Gem118", ["rarity"] = "rare"},
	{id = 119, name = "Bow119", stats = {hp = 294, atk = 86, spd = 1}, onUse = function(user) return user .. " uses 119" end},
	{id = 120, name = "Bow120", ["rarity"] = "rare"},
	{id = 121, name = "Orc121", stats = {hp = 325, atk = 56, spd = 1}, onUse = function(user) return user .. " uses 121" end, [1] = "slot121"},
	{id = 122, name = "Bat122"},
	{id = 123, name = "Gem123", ["rarity"] = "common"},
	{id = 124, name = "Key124", stats = {hp = 51, atk = 6, spd = 1}, tags = {"fire", "ice", "rare"}, [3] = "slot124"},
	{id = 125, name = "Key125", stats = {hp = 172, atk = 71, spd = 0.5}, tags = {"loot", "ice"}},
	{id = 126, name = "Bat126", stats = {hp = 4, atk = 82, spd = 2}, tags = {"rare"}},
	{id = 127, name = "Bat127", stats = {hp = 385, atk = 63, spd = 2}, tags = {}},
	{id = 128, name = "Orc128", stats = {hp = 311, atk = 86, spd = 0.5}, tags = {"quest", "ice"}},
	{id = 129, name = "Sword129"},
	{id = 130, name = "Map130", stats = {hp = 199, atk = 54, spd = 0.5}, tags = {"ice", "fire"}},
	{id = 131, name = "Key131"},
	{id = 132, name = "Key132", stats = {hp = 46, atk = 9, spd = 1}, tags = {}},
	{id = 133, name = "Key133", [3] = "slot133"},
	{id = 134, name = "Bow134", stats = {hp = 76, atk = 64, spd = 2}, tags = {"boss", "rare"}},
	{id = 135, name = "Map135", stats = {hp = 43, atk = 15, spd = 0.5}, tags = {"fire", "loot", "quest"}},
	{id = 136, name = "Map136", stats = {hp = 197, atk = 69, spd = 0.5}, drop = {chance = 0.5, item = "coin", qty = {3, 7}}},
	{id = 137, name = "Sword137", cost = 3 * 10, [1] = "slot137"},
	{id = 138, name = "Bow138", stats = {hp = 150, atk = 13, spd = 0.5}, tags = {"quest", "fire"}},
	{id = 139, name = "Bat139", stats = {hp = 480, atk = 16, spd = 1}, drop = {chance = 0.1, item = "gem", qty = {2, 9}}},
	{id = 140, name = "Bow140", stats = {hp = 93, atk = 34, spd = 1.25}},
	{id = 141, name = "Orc141", stats = {hp = 368, atk = 69, spd = 0.5}, drop = {chance = 0.5, item = "coin", qty = {1, 4}}},
	{id = 142, name = "Sword142", stats = {hp = 364, atk = 26, spd = 1.25}, tags = {"boss"}},
	{id = 143, name = "Bat143", stats = {hp = 288, atk = 40, spd = 1.25}, tags = {"rare"}},
	{id = 144, name = "Sword144", stats = {hp = 157, atk = 59, spd = 1.25}, onUse = function(user) return user .. " uses 144" end},
	{id = 145, name = "Orc145", stats = {hp = 61, atk = 29, spd = 1.25}, tags = {"quest"}},
	{id = 146, name = "Key146", ["rarity"] = "epic"},
	{id = 147, name = "Key147", stats = {hp = 363, atk = 81, spd = 1}, tags = {"boss", "fire"}},
	{id = 148, name = "Orc148", stats = {hp = 23, atk = 90, spd = 0.5}, drop = {chance = 1, item = "gem", qty = {3, 5}}},
	{id = 149, name = "Bat149", stats = {hp = 440, atk = 79, spd = 1}, tags = {"fire"}},
	{id = 150, name = "Bow150", ["rarity"] = "common"},
	{id = 151, name = "Orc151", stats = {hp = 234, atk = 51, spd = 1}, tags = {"rare", "quest", "boss"}},
	{id = 152, name = "Sword152", ["rarity"] = "common"},
	{id = 153, name = "Sword153", ["rarity"] = "epic"},
	{id = 154, name = "Map154", ["rarity"] = "rare", [3] = "slot154"},
	{id = 155, name = "Map155", stats = {hp = 169, atk = 93, spd = 1}, tags = {"rare", "quest"}},
	{id = 156, name = "Bat156", cost = 8 * 1},
	{id = 157, name = "Bat157", stats = {hp = 429, atk = 8, spd = 2}, tags = {}},
	{id = 158, name = "Sword158"},
	{id = 159, name = "Orc159", stats = {hp = 335, atk = 29, spd = 1}, tags = {"rare"}},
	{id = 160, name = "Sword160", stats = {hp = 163, atk = 3, spd = 1}, tags = {"ice"}, [2] = "slot160"},
	{id = 161, name = "Bow161"},
	{id = 162, name = "Gem162", stats = {hp = 260, atk = 77, spd = 1}, [3] = "slot162"},
	{id = 163, name = "Bat163", ["rarity"] = "rare"},
	{id = 164, name = "Gem164", stats = {hp = 111, atk = 61, spd = 1}},
	{id = 165, name = "Orc165", stats = {hp = 430, atk = 85, spd = 0.5}, onUse = function(user) return user .. " uses 165" end},
	{id = 166, name = "Map166", stats = {hp = 255, atk = 12, spd = 2}, tags = {"loot", "fire"}},
	{id = 167, name = "Gem167", stats = {hp = 36, atk = 59, spd = 1.25}, tags = {}},
	{id = 168, name = "Bat168", stats = {hp = 456, atk = 29, spd = 0.5}, drop = {chance = 0.1, item = "gem", qty = {2, 4}}},
	{id = 169, name = "Bow169", stats = {hp = 99, atk = 44, spd = 2}},
	{id = 170, name = "Gem170"},
	{id = 171, name = "Orc171", stats = {hp = 365, atk = 63, spd = 1}, tags = {"quest"}},
	{id = 172, name = "Bow172", stats = {hp = 408, atk = 59, spd = 0.5}, tags = {"quest", "ice", "fire"}},
	{id = 173, name = "Bow173", stats = {hp = 435, atk = 36, spd = 2}, tags = {}},
	{id = 174, name = "Bow174", stats = {hp = 118, atk = 21, spd = 2}, tags = {}},
	{id = 175, name = "Bat175", stats = {hp = 241, atk = 47, spd = 2}, onUse = function(user) return user .. " uses 175" end},
	{id = 176, name = "Sword176", stats = {hp = 23, atk = 85, spd = 2}, onUse = function(user) return user .. " uses 176" end},
	{id = 177, name = "Bat177"},
	{id = 178, name = "Orc178"},
	{id = 179, name = "Map179", stats = {hp = 9, atk = 9, spd = 1.25}, tags = {"loot", "ice", "quest"}},
	{id = 180, name = "Map180", stats = {hp = 148, atk = 14, spd = 1.25}, tags = {}},
	{id = 181, name = "Bow181"},
	{id = 182, name = "Gem182", stats = {hp = 126, atk = 66, spd = 0.5}, drop = {chance = 0.1, item = "coin", qty = {2, 5}}},
	{id = 183, name = "Gem183", stats = {hp = 61, atk = 49, spd = 2}, tags = {"rare"}},
	{id = 184, name = "Map184", ["rarity"] = "common"},
	{id = 185, name = "Bow185", stats = {hp = 160, atk = 88, spd = 2}, tags = {}},
	{id = 186, name = "Map186", stats = {hp = 283, atk = 44, spd = 0.5}, tags = {"ice", "boss"}},
	{id = 187, name = "Key187", stats = {hp = 252, atk = 36, spd = 1.25}, drop = {chance = 0.5, item = "coin", qty = {1, 4}}},
	{id = 188, name = "Sword188", [2] = "slot188"},
	{id = 189, name = "Orc189", stats = {hp = 275, atk = 56, spd = 1}, drop = {chance = 0.1, item = "gem", qty = {2, 8}}},
	{id = 190, name = "Gem190"},
	{id = 191, name = "Gem191"},
	{id = 192, name = "Sword192", stats = {hp = 435, atk = 50, spd = 2}, tags = {"ice"}},
	{id = 193, name = "Sword193", cost = 50 * 100},
	{id = 194, name = "Orc194", stats = {hp = 486, atk = 94, spd = 2}},
	{id = 195, name = "Bow195", stats = {hp = 430, atk = 33, spd = 1.25}},
	{id = 196, name = "Bow196", stats = {hp = 178, atk = 85, spd = 0.5}, tags = {"ice", "rare", "boss"}},
	{id = 197, name = "Bat197", stats = {hp = 398, atk = 45, spd = 0.5}, drop = {chance = 0.1, item = "coin", qty = {2, 6}}},
	{id = 198, name = "Bat198", ["rarity"] = "legendary", [3] = "slot198"},
	{id = 199, name = "Orc199", stats = {hp = 98, atk = 30, spd = 2}, drop = {chance = 0.25, item = "gem", qty = {3, 4}}},
	{id = 200, name = "Bat200", stats = {hp = 482, atk = 62, spd = 1}, tags = {"loot", "boss", "ice"}},
	{id = 201, name = "Bow201", cost = 23 * 10},
	{id = 202, name = "Map202", stats = {hp = 338, atk = 38, spd = 1}, tags = {}},
	{id = 203, name = "Bow203", stats = {hp = 419, atk = 38, spd = 1}, onUse = function(user) return user .. " uses 203" end},
	{id = 204, name = "Key204", stats = {hp = 289, atk = 38, spd = 2}, onUse = function(user) return user .. " uses 204" end},
	{id = 205, name = "Bat205", stats = {hp = 315, atk = 97, spd = 2}, drop = {chance = 0.1, item = "coin", qty = {2, 8}}},
	{id = 206, name = "Bat206", cost = 2 * 10},
	{id = 207, name = "Sword207", stats = {hp = 381, atk = 14, spd = 2}, tags = {"rare", "boss"}},
	{id = 208, name = "Map208", stats = {hp = 380, atk = 28, spd = 0.5}, tags = {}, [1] = "slot208"},
	{id = 209, name = "Gem209", stats = {hp = 29, atk = 86, spd = 2}, drop = {chance = 0.1, item = "gem", qty = {1, 7}}},
	{id = 210, name = "Orc210", stats = {hp = 120, atk = 65, spd = 1.25}, onUse = function(user) return user .. " uses 210" end},
	{id = 211, name = "Sword211", ["rarity"] = "epic"},
	{id = 212, name = "Key212", cost = 26 * 1},
	{id = 213, name = "Key213", stats = {hp = 451, atk = 27, spd = 1.25}, onUse = function(user) return user .. " uses 213" end},
}
local uses, n = {}, 0
for i, e in ipairs(LEVELS) do
	if e.onUse then
		n += 1
		table.insert(uses, e.onUse("p" .. i))
	end
end
print(#LEVELS, n, uses[1], uses[n], LEVELS[1].rarity, LEVELS[100].id)

--== R079_READ2_M_effectful_260
local LOG = {}
local function make(i) LOG[#LOG + 1] = i return {id = i} end
local ITEMS = {
	make(1),
	make(2),
	{id = 3, onUse = function(user) return user .. " uses 3" end},
	make(4),
	make(5),
	make(6),
	make(7),
	make(8),
	make(9),
	make(10),
	make(11),
	make(12),
	make(13),
	make(14),
	make(15),
	make(16),
	make(17),
	make(18),
	make(19),
	make(20),
	make(21),
	make(22),
	make(23),
	make(24),
	make(25),
	make(26),
	make(27),
	make(28),
	make(29),
	make(30),
	make(31),
	make(32),
	make(33),
	make(34),
	make(35),
	make(36),
	make(37),
	make(38),
	make(39),
	make(40),
	make(41),
	make(42),
	make(43),
	make(44),
	make(45),
	make(46),
	make(47),
	make(48),
	make(49),
	make(50),
	make(51),
	make(52),
	make(53),
	make(54),
	make(55),
	make(56),
	make(57),
	make(58),
	make(59),
	make(60),
	make(61),
	make(62),
	make(63),
	make(64),
	make(65),
	make(66),
	make(67),
	make(68),
	make(69),
	make(70),
	make(71),
	make(72),
	make(73),
	make(74),
	make(75),
	make(76),
	make(77),
	make(78),
	make(79),
	make(80),
	make(81),
	make(82),
	make(83),
	make(84),
	make(85),
	make(86),
	make(87),
	make(88),
	make(89),
	make(90),
	make(91),
	make(92),
	make(93),
	make(94),
	make(95),
	make(96),
	make(97),
	make(98),
	make(99),
	make(100),
	make(101),
	make(102),
	make(103),
	make(104),
	make(105),
	make(106),
	make(107),
	make(108),
	make(109),
	make(110),
	make(111),
	make(112),
	make(113),
	make(114),
	make(115),
	make(116),
	make(117),
	make(118),
	make(119),
	make(120),
	make(121),
	make(122),
	make(123),
	make(124),
	make(125),
	make(126),
	make(127),
	make(128),
	make(129),
	make(130),
	make(131),
	make(132),
	make(133),
	make(134),
	make(135),
	make(136),
	make(137),
	make(138),
	make(139),
	make(140),
	make(141),
	make(142),
	make(143),
	make(144),
	make(145),
	make(146),
	make(147),
	make(148),
	make(149),
	make(150),
	make(151),
	make(152),
	make(153),
	make(154),
	make(155),
	make(156),
	make(157),
	make(158),
	make(159),
	make(160),
	make(161),
	make(162),
	make(163),
	make(164),
	make(165),
	make(166),
	make(167),
	make(168),
	make(169),
	make(170),
	make(171),
	make(172),
	make(173),
	make(174),
	make(175),
	make(176),
	make(177),
	make(178),
	make(179),
	make(180),
	make(181),
	make(182),
	make(183),
	make(184),
	make(185),
	make(186),
	make(187),
	make(188),
	make(189),
	make(190),
	make(191),
	make(192),
	make(193),
	make(194),
	make(195),
	make(196),
	make(197),
	make(198),
	make(199),
	make(200),
	make(201),
	make(202),
	make(203),
	make(204),
	make(205),
	make(206),
	make(207),
	make(208),
	make(209),
	make(210),
	make(211),
	make(212),
	make(213),
	make(214),
	make(215),
	make(216),
	make(217),
	make(218),
	make(219),
	make(220),
	make(221),
	make(222),
	make(223),
	make(224),
	make(225),
	make(226),
	make(227),
	make(228),
	make(229),
	make(230),
	make(231),
	make(232),
	make(233),
	make(234),
	make(235),
	make(236),
	make(237),
	make(238),
	make(239),
	make(240),
	make(241),
	make(242),
	make(243),
	make(244),
	make(245),
	make(246),
	make(247),
	make(248),
	make(249),
	make(250),
	make(251),
	make(252),
	make(253),
	make(254),
	{id = 255, onUse = function(user) return user .. " uses 255" end},
	make(256),
	make(257),
	make(258),
	make(259),
	make(260),
}
print(#ITEMS, ITEMS[3].onUse("a"), ITEMS[255].onUse("b"), ITEMS[260].id)
print(table.concat(LOG, ","))


--== R079_READ2_M_effectful_enclosing_locals
local LOG = {}
local function make(i) LOG[#LOG + 1] = i return {id = i} end
local a0 = 0
local a1 = 1
local a2 = 2
local a3 = 3
local a4 = 4
local a5 = 5
local a6 = 6
local a7 = 7
local a8 = 8
local a9 = 9
local a10 = 10
local a11 = 11
local a12 = 12
local a13 = 13
local a14 = 14
local a15 = 15
local a16 = 16
local a17 = 17
local a18 = 18
local a19 = 19
local a20 = 20
local a21 = 21
local a22 = 22
local a23 = 23
local a24 = 24
local a25 = 25
local a26 = 26
local a27 = 27
local a28 = 28
local a29 = 29
local a30 = 30
local a31 = 31
local a32 = 32
local a33 = 33
local a34 = 34
local a35 = 35
local a36 = 36
local a37 = 37
local a38 = 38
local a39 = 39
local a40 = 40
local a41 = 41
local a42 = 42
local a43 = 43
local a44 = 44
local a45 = 45
local a46 = 46
local a47 = 47
local a48 = 48
local a49 = 49
local a50 = 50
local a51 = 51
local a52 = 52
local a53 = 53
local a54 = 54
local a55 = 55
local a56 = 56
local a57 = 57
local a58 = 58
local a59 = 59
local a60 = 60
local a61 = 61
local a62 = 62
local a63 = 63
local a64 = 64
local a65 = 65
local a66 = 66
local a67 = 67
local a68 = 68
local a69 = 69
local a70 = 70
local a71 = 71
local a72 = 72
local a73 = 73
local a74 = 74
local a75 = 75
local a76 = 76
local a77 = 77
local a78 = 78
local a79 = 79
local a80 = 80
local a81 = 81
local a82 = 82
local a83 = 83
local a84 = 84
local a85 = 85
local a86 = 86
local a87 = 87
local a88 = 88
local a89 = 89
local a90 = 90
local a91 = 91
local a92 = 92
local a93 = 93
local a94 = 94
local a95 = 95
local a96 = 96
local a97 = 97
local a98 = 98
local a99 = 99
local a100 = 100
local a101 = 101
local a102 = 102
local a103 = 103
local a104 = 104
local a105 = 105
local a106 = 106
local a107 = 107
local a108 = 108
local a109 = 109
local a110 = 110
local a111 = 111
local a112 = 112
local a113 = 113
local a114 = 114
local a115 = 115
local a116 = 116
local a117 = 117
local a118 = 118
local a119 = 119
local a120 = 120
local a121 = 121
local a122 = 122
local a123 = 123
local a124 = 124
local a125 = 125
local a126 = 126
local a127 = 127
local a128 = 128
local a129 = 129
local a130 = 130
local a131 = 131
local a132 = 132
local a133 = 133
local a134 = 134
local a135 = 135
local a136 = 136
local a137 = 137
local a138 = 138
local a139 = 139
local ITEMS = {
	make(1),
	make(2),
	{id = 3, onUse = function(user) return user .. " uses 3" end},
	make(4),
	make(5),
	make(6),
	make(7),
	make(8),
	make(9),
	make(10),
	make(11),
	make(12),
	make(13),
	make(14),
	make(15),
	make(16),
	make(17),
	make(18),
	make(19),
	make(20),
	make(21),
	make(22),
	make(23),
	make(24),
	make(25),
	make(26),
	make(27),
	make(28),
	make(29),
	make(30),
	make(31),
	make(32),
	make(33),
	make(34),
	make(35),
	make(36),
	make(37),
	make(38),
	make(39),
	make(40),
	make(41),
	make(42),
	make(43),
	make(44),
	make(45),
	make(46),
	make(47),
	make(48),
	make(49),
	make(50),
	make(51),
	make(52),
	make(53),
	make(54),
	make(55),
	make(56),
	make(57),
	make(58),
	make(59),
	make(60),
	make(61),
	make(62),
	make(63),
	make(64),
	make(65),
	make(66),
	make(67),
	make(68),
	make(69),
	make(70),
	make(71),
	make(72),
	make(73),
	make(74),
	make(75),
	make(76),
	make(77),
	make(78),
	make(79),
	make(80),
	make(81),
	make(82),
	make(83),
	make(84),
	make(85),
	make(86),
	make(87),
	make(88),
	make(89),
	make(90),
	make(91),
	make(92),
	make(93),
	make(94),
	{id = 95, onUse = function(user) return user .. " uses 95" end},
	make(96),
	make(97),
	make(98),
	make(99),
	make(100),
}
local sum = 0
sum += a0
sum += a1
sum += a2
sum += a3
sum += a4
sum += a5
sum += a6
sum += a7
sum += a8
sum += a9
sum += a10
sum += a11
sum += a12
sum += a13
sum += a14
sum += a15
sum += a16
sum += a17
sum += a18
sum += a19
sum += a20
sum += a21
sum += a22
sum += a23
sum += a24
sum += a25
sum += a26
sum += a27
sum += a28
sum += a29
sum += a30
sum += a31
sum += a32
sum += a33
sum += a34
sum += a35
sum += a36
sum += a37
sum += a38
sum += a39
sum += a40
sum += a41
sum += a42
sum += a43
sum += a44
sum += a45
sum += a46
sum += a47
sum += a48
sum += a49
sum += a50
sum += a51
sum += a52
sum += a53
sum += a54
sum += a55
sum += a56
sum += a57
sum += a58
sum += a59
sum += a60
sum += a61
sum += a62
sum += a63
sum += a64
sum += a65
sum += a66
sum += a67
sum += a68
sum += a69
sum += a70
sum += a71
sum += a72
sum += a73
sum += a74
sum += a75
sum += a76
sum += a77
sum += a78
sum += a79
sum += a80
sum += a81
sum += a82
sum += a83
sum += a84
sum += a85
sum += a86
sum += a87
sum += a88
sum += a89
sum += a90
sum += a91
sum += a92
sum += a93
sum += a94
sum += a95
sum += a96
sum += a97
sum += a98
sum += a99
sum += a100
sum += a101
sum += a102
sum += a103
sum += a104
sum += a105
sum += a106
sum += a107
sum += a108
sum += a109
sum += a110
sum += a111
sum += a112
sum += a113
sum += a114
sum += a115
sum += a116
sum += a117
sum += a118
sum += a119
sum += a120
sum += a121
sum += a122
sum += a123
sum += a124
sum += a125
sum += a126
sum += a127
sum += a128
sum += a129
sum += a130
sum += a131
sum += a132
sum += a133
sum += a134
sum += a135
sum += a136
sum += a137
sum += a138
sum += a139
print(sum)
print(#ITEMS, ITEMS[3].onUse("a"), ITEMS[95].onUse("b"), ITEMS[100].id)
print(table.concat(LOG, ","))


--== R079_READ2_N_partial_template
local function F(x)
	return x
end
local t = {a = 0, b = 1, c = F(nil), d = 2, e = 0}
local r = {}
for k, v in pairs(t) do
	r[#r + 1] = k .. "=" .. tostring(v)
end
print(table.concat(r, ","))


--== R079_READ2_N_replaced_iterator
local basePairs = pairs
pairs = function(t)
	print("iterator-before")
	return basePairs(t)
end
local function F(x)
	pairs = function(t)
		print("iterator-after")
		return basePairs(t)
	end
	return x
end
local t = {a = 0, b = 1, c = F(nil), d = 2, e = 0}
local r = {}
for k, v in pairs(t) do
	r[#r + 1] = k .. "=" .. tostring(v)
end
pairs = basePairs
print(table.concat(r, ","))


--== R079_READ2_RD5_saved_local_template
local function F(x)
	return x
end
local saved = F(nil)
local t = {a = 0, b = 1, c = saved, d = 2, e = 0}
local r = {}
for k, v in pairs(t) do
	r[#r + 1] = k .. "=" .. tostring(v)
end
print(table.concat(r, ","))


--== R079_READ2_N_two_calls
local LOG = {}
local function F(x)
	LOG[#LOG + 1] = tostring(x)
	return x
end
local t = {a = 0, b = F(nil), c = 1, d = F(2), e = 0, f = 3, g = 4, h = 5, i = 6}
local r = {}
for k, v in pairs(t) do
	r[#r + 1] = k .. "=" .. tostring(v)
end
print(table.concat(LOG, ","), table.concat(r, ","))


--== R079_READ2_N_volatile_values
local x, LOG = 7, {}
local function F()
	x = 9
	LOG[#LOG + 1] = "call"
	return nil
end
local t = {a = x, b = 1, c = F(), d = x, e = 0}
local r = {}
for k, v in pairs(t) do
	r[#r + 1] = k .. "=" .. tostring(v)
end
print(x, table.concat(LOG, ","), table.concat(r, ","))


--== R079_READ2_N_nil_slots_and_updates
local function F(x)
	return x, 99
end
local t = {a = F(0), b = nil, c = F(nil), d = 2, e = 0}
t.b = 1
local r = {}
for k, v in pairs(t) do
	r[#r + 1] = k .. "=" .. tostring(v)
end
print(table.concat(r, ","))

--== R079_READ2_ctor_local_read_before_call
local x = 7
local function change()
	x = 9
	return 11
end
local function make()
	return {a = x, b = change(), c = x}
end
local ok, t = pcall(make)
print(ok, t.a, t.b, t.c, x)

--== R079_READ2_ctor_duplicate_template_key
local function make(a, b)
	local t = {x = a, x = b, y = 3}
	t.x = a + b
	return t
end
local ok, t = pcall(make, 2, 5)
print(ok, t.x, t.y)

--== R079_READ2_ctor_template_later_update
local function make(a, b)
	local t = {x = a, y = b}
	t.x = b
	t.z = a
	return t
end
local ok, t = pcall(make, 2, 5)
print(ok, t.x, t.y, t.z)

--== R079_READ2_ctor_self_reference
local function make(x)
	local t = {x = x}
	t.self = t
	return t
end
local ok, t = pcall(make, 4)
print(ok, t.x, t.self == t)

--== R079_READ2_compound_rhs_replaces_upvalue
local STATS = {n = 3}
local old = STATS
local function change()
	STATS = {n = 20}
	return 2
end
local function bump()
	STATS.n += change()
end
print(pcall(bump))
print(old.n, STATS.n, old == STATS)

--== R079_READ2_compound_index_replaces_upvalue
local STATS
local old = setmetatable({}, {__index = function()
	STATS = {n = 30}
	return 3
end})
STATS = old
local function bump()
	STATS.n += 2
end
print(pcall(bump))
print(old.n, STATS.n, old == STATS)

--== R079_READ2_compound_named_alias
local STATS = {n = 1}
local function bump(delta)
	local target = STATS
	target.n += delta
	return target.n
end
print(pcall(bump, 2))
print(STATS.n)

--== R079_READ2_compound_register_key
local STATS = {n = 1}
local function bump(key, delta)
	STATS[key] += delta
	return STATS[key]
end
print(pcall(bump, "n", 2))
print(STATS.n)

--== R079_READ2_shadowed_setmetatable
local function setmetatable(t, _)
	return {original = t}
end
local function make(a, b)
	local t = setmetatable({}, {})
	t.a = a
	t.b = b
	return t
end
local ok, t = pcall(make, 3, 4)
print(ok, t.a, t.b, next(t.original) == nil)

--== R079_READ2_R1_duplicate_template_growth
local t = {a = 1, a = 2, e = 3}
t.b = 4
local result = {}
for k, v in pairs(t) do
	result[#result + 1] = k .. "=" .. v
end
print(table.concat(result, ","))

--== R079_READ2_R1_duplicate_template_calls
local function F(x)
	return x
end
local t = {a = F(1), a = F(2), e = F(3)}
t.b = 4
local result = {}
for k, v in pairs(t) do
	result[#result + 1] = k .. "=" .. v
end
print(table.concat(result, ","))

--== R079_READ2_R1_duplicate_template_locals
local p, q = 1, 2
local t = {a = p, a = q, e = p}
t.b = 4
local result = {}
for k, v in pairs(t) do
	result[#result + 1] = k .. "=" .. v
end
print(table.concat(result, ","))
--== R079_DK1_dup_template_key_then_growth
local t = {a = 1, a = 2, e = 3}
t.b = 4
local r = {}
for k, v in pairs(t) do r[#r + 1] = k .. "=" .. v end
print(table.concat(r, ","))
--== R079_DK2_dup_template_key_calls
local function F(x) return x end
local t = {a = F(1), a = F(2), e = F(3)}
t.b = 4
local r = {}
for k, v in pairs(t) do r[#r + 1] = k .. "=" .. v end
print(table.concat(r, ","))
--== R079_DK3_dup_template_key_locals
local p, q = 1, 2
local t = {a = p, a = q, e = p}
t.b = 4
local r = {}
for k, v in pairs(t) do r[#r + 1] = k .. "=" .. v end
print(table.concat(r, ","))
--== R079_MB2_budget_fallback_reads_globals
-- R2 x bug E: 20 records (19 effectful, last literal), 160 dead assignments in closed do-blocks, run() under a tracing
-- environment: base rejoins the ctor (no global reads), candidate's budget falls back to table.move (reads table, select)
local LOG = {}
local function make(i) LOG[#LOG + 1] = i return {id = i} end
local function run(flag)
	do
		local d0_0 = flag + 0
		local d0_1 = flag + 1
		local d0_2 = flag + 2
		local d0_3 = flag + 3
		LOG[#LOG + 1] = d0_0 + d0_1 + d0_2 + d0_3
	end
	do
		local d1_0 = flag + 4
		local d1_1 = flag + 5
		local d1_2 = flag + 6
		local d1_3 = flag + 7
		LOG[#LOG + 1] = d1_0 + d1_1 + d1_2 + d1_3
	end
	do
		local d2_0 = flag + 8
		local d2_1 = flag + 9
		local d2_2 = flag + 10
		local d2_3 = flag + 11
		LOG[#LOG + 1] = d2_0 + d2_1 + d2_2 + d2_3
	end
	do
		local d3_0 = flag + 12
		local d3_1 = flag + 13
		local d3_2 = flag + 14
		local d3_3 = flag + 15
		LOG[#LOG + 1] = d3_0 + d3_1 + d3_2 + d3_3
	end
	do
		local d4_0 = flag + 16
		local d4_1 = flag + 17
		local d4_2 = flag + 18
		local d4_3 = flag + 19
		LOG[#LOG + 1] = d4_0 + d4_1 + d4_2 + d4_3
	end
	do
		local d5_0 = flag + 20
		local d5_1 = flag + 21
		local d5_2 = flag + 22
		local d5_3 = flag + 23
		LOG[#LOG + 1] = d5_0 + d5_1 + d5_2 + d5_3
	end
	do
		local d6_0 = flag + 24
		local d6_1 = flag + 25
		local d6_2 = flag + 26
		local d6_3 = flag + 27
		LOG[#LOG + 1] = d6_0 + d6_1 + d6_2 + d6_3
	end
	do
		local d7_0 = flag + 28
		local d7_1 = flag + 29
		local d7_2 = flag + 30
		local d7_3 = flag + 31
		LOG[#LOG + 1] = d7_0 + d7_1 + d7_2 + d7_3
	end
	do
		local d8_0 = flag + 32
		local d8_1 = flag + 33
		local d8_2 = flag + 34
		local d8_3 = flag + 35
		LOG[#LOG + 1] = d8_0 + d8_1 + d8_2 + d8_3
	end
	do
		local d9_0 = flag + 36
		local d9_1 = flag + 37
		local d9_2 = flag + 38
		local d9_3 = flag + 39
		LOG[#LOG + 1] = d9_0 + d9_1 + d9_2 + d9_3
	end
	do
		local d10_0 = flag + 40
		local d10_1 = flag + 41
		local d10_2 = flag + 42
		local d10_3 = flag + 43
		LOG[#LOG + 1] = d10_0 + d10_1 + d10_2 + d10_3
	end
	do
		local d11_0 = flag + 44
		local d11_1 = flag + 45
		local d11_2 = flag + 46
		local d11_3 = flag + 47
		LOG[#LOG + 1] = d11_0 + d11_1 + d11_2 + d11_3
	end
	do
		local d12_0 = flag + 48
		local d12_1 = flag + 49
		local d12_2 = flag + 50
		local d12_3 = flag + 51
		LOG[#LOG + 1] = d12_0 + d12_1 + d12_2 + d12_3
	end
	do
		local d13_0 = flag + 52
		local d13_1 = flag + 53
		local d13_2 = flag + 54
		local d13_3 = flag + 55
		LOG[#LOG + 1] = d13_0 + d13_1 + d13_2 + d13_3
	end
	do
		local d14_0 = flag + 56
		local d14_1 = flag + 57
		local d14_2 = flag + 58
		local d14_3 = flag + 59
		LOG[#LOG + 1] = d14_0 + d14_1 + d14_2 + d14_3
	end
	do
		local d15_0 = flag + 60
		local d15_1 = flag + 61
		local d15_2 = flag + 62
		local d15_3 = flag + 63
		LOG[#LOG + 1] = d15_0 + d15_1 + d15_2 + d15_3
	end
	do
		local d16_0 = flag + 64
		local d16_1 = flag + 65
		local d16_2 = flag + 66
		local d16_3 = flag + 67
		LOG[#LOG + 1] = d16_0 + d16_1 + d16_2 + d16_3
	end
	do
		local d17_0 = flag + 68
		local d17_1 = flag + 69
		local d17_2 = flag + 70
		local d17_3 = flag + 71
		LOG[#LOG + 1] = d17_0 + d17_1 + d17_2 + d17_3
	end
	do
		local d18_0 = flag + 72
		local d18_1 = flag + 73
		local d18_2 = flag + 74
		local d18_3 = flag + 75
		LOG[#LOG + 1] = d18_0 + d18_1 + d18_2 + d18_3
	end
	do
		local d19_0 = flag + 76
		local d19_1 = flag + 77
		local d19_2 = flag + 78
		local d19_3 = flag + 79
		LOG[#LOG + 1] = d19_0 + d19_1 + d19_2 + d19_3
	end
	do
		local d20_0 = flag + 80
		local d20_1 = flag + 81
		local d20_2 = flag + 82
		local d20_3 = flag + 83
		LOG[#LOG + 1] = d20_0 + d20_1 + d20_2 + d20_3
	end
	do
		local d21_0 = flag + 84
		local d21_1 = flag + 85
		local d21_2 = flag + 86
		local d21_3 = flag + 87
		LOG[#LOG + 1] = d21_0 + d21_1 + d21_2 + d21_3
	end
	do
		local d22_0 = flag + 88
		local d22_1 = flag + 89
		local d22_2 = flag + 90
		local d22_3 = flag + 91
		LOG[#LOG + 1] = d22_0 + d22_1 + d22_2 + d22_3
	end
	do
		local d23_0 = flag + 92
		local d23_1 = flag + 93
		local d23_2 = flag + 94
		local d23_3 = flag + 95
		LOG[#LOG + 1] = d23_0 + d23_1 + d23_2 + d23_3
	end
	do
		local d24_0 = flag + 96
		local d24_1 = flag + 97
		local d24_2 = flag + 98
		local d24_3 = flag + 99
		LOG[#LOG + 1] = d24_0 + d24_1 + d24_2 + d24_3
	end
	do
		local d25_0 = flag + 100
		local d25_1 = flag + 101
		local d25_2 = flag + 102
		local d25_3 = flag + 103
		LOG[#LOG + 1] = d25_0 + d25_1 + d25_2 + d25_3
	end
	do
		local d26_0 = flag + 104
		local d26_1 = flag + 105
		local d26_2 = flag + 106
		local d26_3 = flag + 107
		LOG[#LOG + 1] = d26_0 + d26_1 + d26_2 + d26_3
	end
	do
		local d27_0 = flag + 108
		local d27_1 = flag + 109
		local d27_2 = flag + 110
		local d27_3 = flag + 111
		LOG[#LOG + 1] = d27_0 + d27_1 + d27_2 + d27_3
	end
	do
		local d28_0 = flag + 112
		local d28_1 = flag + 113
		local d28_2 = flag + 114
		local d28_3 = flag + 115
		LOG[#LOG + 1] = d28_0 + d28_1 + d28_2 + d28_3
	end
	do
		local d29_0 = flag + 116
		local d29_1 = flag + 117
		local d29_2 = flag + 118
		local d29_3 = flag + 119
		LOG[#LOG + 1] = d29_0 + d29_1 + d29_2 + d29_3
	end
	do
		local d30_0 = flag + 120
		local d30_1 = flag + 121
		local d30_2 = flag + 122
		local d30_3 = flag + 123
		LOG[#LOG + 1] = d30_0 + d30_1 + d30_2 + d30_3
	end
	do
		local d31_0 = flag + 124
		local d31_1 = flag + 125
		local d31_2 = flag + 126
		local d31_3 = flag + 127
		LOG[#LOG + 1] = d31_0 + d31_1 + d31_2 + d31_3
	end
	do
		local d32_0 = flag + 128
		local d32_1 = flag + 129
		local d32_2 = flag + 130
		local d32_3 = flag + 131
		LOG[#LOG + 1] = d32_0 + d32_1 + d32_2 + d32_3
	end
	do
		local d33_0 = flag + 132
		local d33_1 = flag + 133
		local d33_2 = flag + 134
		local d33_3 = flag + 135
		LOG[#LOG + 1] = d33_0 + d33_1 + d33_2 + d33_3
	end
	do
		local d34_0 = flag + 136
		local d34_1 = flag + 137
		local d34_2 = flag + 138
		local d34_3 = flag + 139
		LOG[#LOG + 1] = d34_0 + d34_1 + d34_2 + d34_3
	end
	do
		local d35_0 = flag + 140
		local d35_1 = flag + 141
		local d35_2 = flag + 142
		local d35_3 = flag + 143
		LOG[#LOG + 1] = d35_0 + d35_1 + d35_2 + d35_3
	end
	do
		local d36_0 = flag + 144
		local d36_1 = flag + 145
		local d36_2 = flag + 146
		local d36_3 = flag + 147
		LOG[#LOG + 1] = d36_0 + d36_1 + d36_2 + d36_3
	end
	do
		local d37_0 = flag + 148
		local d37_1 = flag + 149
		local d37_2 = flag + 150
		local d37_3 = flag + 151
		LOG[#LOG + 1] = d37_0 + d37_1 + d37_2 + d37_3
	end
	do
		local d38_0 = flag + 152
		local d38_1 = flag + 153
		local d38_2 = flag + 154
		local d38_3 = flag + 155
		LOG[#LOG + 1] = d38_0 + d38_1 + d38_2 + d38_3
	end
	do
		local d39_0 = flag + 156
		local d39_1 = flag + 157
		local d39_2 = flag + 158
		local d39_3 = flag + 159
		LOG[#LOG + 1] = d39_0 + d39_1 + d39_2 + d39_3
	end
	local ITEMS = {
		make(1),
		make(2),
		{id = 3, onUse = function(user) return user .. " uses 3" end},
		make(4),
		make(5),
		make(6),
		make(7),
		make(8),
		make(9),
		make(10),
		make(11),
		make(12),
		make(13),
		make(14),
		{id = 15, onUse = function(user) return user .. " uses 15" end},
		make(16),
		make(17),
		make(18),
		make(19),
		{id = 20},
	}
	local last = {#ITEMS, ITEMS[3].onUse("a"), ITEMS[15].id}
	local s = 0
	return s, last[1], last[2], last[3]
end
local env = setmetatable({}, {__index = function(_, k) LOG[#LOG + 1] = "get " .. k return getfenv(0)[k] end})
setfenv(run, env)
print(run(1))
local G = {} for _, e in LOG do if type(e) == "string" then G[#G + 1] = e end end print(#LOG, table.concat(G, ","))
--== R079_RT_GC_placeholder_dead_keys
-- R4: named closure (g1/g2) splits a DUPTABLE ctor; a full GC inside a later item kills nil placeholder keys -> later stores re-insert via newkey -> pairs order changes
local function gc() collectgarbage("collect") return nil end
local function F(v) return v end
local t = {e = F(1), hp = function() return 1 end, x = gc(), g = F(3)}
t.vel = 4
local r = {}
for k, v in pairs(t) do r[#r + 1] = k .. "=" .. (type(v) == "function" and "fn" or tostring(v)) end
print(table.concat(r, ","))
--== R079_READ2_R4_existing_nil_before_missing_duplicate
local calls = 0
local function F()
	calls += 1
	if calls < 0 then
		error("unreachable")
	end
	collectgarbage("collect")
	return 3
end
local t = {a = 1, vel = nil, pos = F(), vel = 2}
t.e = 4
local result = {}
for k, v in pairs(t) do
	result[#result + 1] = k .. "=" .. v
end
print(table.concat(result, ","))
--== R082_GAP_Q01_for_in_while_big
-- fix_s22 known gap (extra/cases/gap_Q01_for_in_while_big.luau): return in a for loop nested in a while loop of an O2-inlined function
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function f(t, n)
	while n > 0 do
		n -= 1
		for _, v in t do
			if v == n then
				return v
			end
		end
	end
	return -1
end
print("q1", f({3, 5}, 4), f({9}, 2), f({}, 3))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)

--== R082_GAPV2_for_in_repeat_big
-- fix_gij gap variant: return from a generic for nested in a repeat loop (big chunk)
local T = {}
for i = 1, 100 do
	T[i] = i * 3 - 1
end
local a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25 = T[1], T[2], T[3], T[4], T[5], T[6], T[7], T[8], T[9], T[10], T[11], T[12], T[13], T[14], T[15], T[16], T[17], T[18], T[19], T[20], T[21], T[22], T[23], T[24], T[25]
local a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50 = T[26], T[27], T[28], T[29], T[30], T[31], T[32], T[33], T[34], T[35], T[36], T[37], T[38], T[39], T[40], T[41], T[42], T[43], T[44], T[45], T[46], T[47], T[48], T[49], T[50]
local a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75 = T[51], T[52], T[53], T[54], T[55], T[56], T[57], T[58], T[59], T[60], T[61], T[62], T[63], T[64], T[65], T[66], T[67], T[68], T[69], T[70], T[71], T[72], T[73], T[74], T[75]
local a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100 = T[76], T[77], T[78], T[79], T[80], T[81], T[82], T[83], T[84], T[85], T[86], T[87], T[88], T[89], T[90], T[91], T[92], T[93], T[94], T[95], T[96], T[97], T[98], T[99], T[100]
local function f(t, n)
	repeat
		n -= 1
		for _, v in t do
			if v == n then
				return v
			end
		end
	until n <= 0
	return -1
end
print("v2", f({3, 5}, 4), f({9}, 2), f({}, 3))
print(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100)


--== R082_R4A_NEW6_return_block_copied_into_guard_printed_again_after_then_branch
-- hunt_r4a instance #3 (NEW6, letter to be assigned by the lead). From tasks/hunt_r4a/gen/fuzz_r4c.py seeds 1366 / 508 /
-- 1558 and tasks/hunt_r4a/gen/fuzz_r4d.py seed 524 (all normal O2g0-O2g2 on k5 and v16j; isolated with
-- tasks/hunt_r4a/tools/isolate.py, reduced with tests/reduce_r3.py against v16j (/tmp only), then by hand: probes
-- tasks/hunt_r4a/probe3/q12.luau (Q12a/Q12d fail, Q12b without the inner `if` / Q12c without the first `if` pass),
-- q13.luau (simpler helper bodies pass). Trigger (O2): `if A then elseif B or C then <then-code> else return x end
-- <after>` where B / C / the then-code are calls of an O2-INLINED helper with statements (here D: reads and bumps the
-- upvalue POS, returns a comparison, logs) -- the inlined operand C has statements, so `B or C` is not one condition
-- chain; plus an inlined call in the then-code. Result: the then-path ends in the else-branch's `return x` (the code
-- after the if never runs). Fails on the target build (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3), the wip
-- build (extra/LuauDecompiler_v16k_wip.luau = k5) and fix_gij's f4c8c074: normal and roblox mode O2g0-O2g2 (6/9);
-- O0/O1 and forced mode pass (tasks/hunt_r4a/logs/new6_verify.txt; this program: same 6/9 on all three).
-- expected: r 40 41 end after end 40 42 j after end 40 41 42 j after r 40 41 end 40 42 j after
-- actual:   r 40 41 end after r 40 42 j r 40 41 42 j r 40 41 r 40 42 j    (after "j": `return x`, no "after")
-- decompiled (O2g0):  if not v2 then                        -- not D(38)
--                       <D(40) inlined>  if not v2 then  <D(41) inlined>  if not v2 then return arg1 end  end
--                       <D(42) inlined>  local v3 = v2  tbl[#tbl + 1] = "j"
--                       return arg1                        <-- second copy of the else-branch's RETURN block
--                     end
--                     tbl[#tbl + 1] = "after"  return "end"
-- Bytecode (O2, f): `24 JUMPIFNOT D(38) -> 26`, `25 JUMP -> 108` (empty then), `26-49 D(40)`, `50 JUMPIF -> 76`,
-- `51-74 D(41)`, `75 JUMPIFNOT -> 107` (else), `76-99 D(42)` (the `and (-1) > 3` part is folded away), `100-105 "j"`,
-- `106 JUMP -> 108` (end of the then-code), `107 RETURN x` (the else-branch), `108-115 "after"; return "end"`.
-- Root cause (instrumented with tasks/hunt_r4a/dbg/dbg_q1.luau = target + DBG_Q prints: `condBody b=0 e=116 exits=108,26`
-- -> `generic-if s=24 ft=26 other=108 merge=108`; `condBody b=26 e=108 exits=51,76` -> `generic-if s=50 ft=51 other=76
-- thenEnd=76 merge=76 e=108`; `condBody b=51 e=76 exits=76,107 ft=76` -> `exitBlockStmts copy s=75 ft=76 other=107
-- e=76`):
--  1. the region of the `not D(38)` branch is [26, 108); `D(40) or D(41)` is structured as nested guards: the D(40)
--     condition (Structurer:conditionalBody, target 6170; generic if-path 6301) becomes `if not D(40) then
--     <range(51, 76)> end` with merge 76 = the then-code;
--  2. inside [51, 76) the D(41) condition's other exit 107 (the else-branch, a RETURN block) lies past the region end,
--     so conditionalBody's exitBlockStmts path (target 6408-6412) prints a COPY: `if not D(41) then return x end`,
--     and returns ft = 76;
--  3. back in Structurer:range (5951) over [26, 108): the then-code 76-106 ends with `106 JUMP -> 108` = the region
--     end (printed as nothing); range then reaches block 107, which is reachable (the jump at 75) and not skipped, and
--     prints it AGAIN in sequence -> the then-path falls into `return x`. Nothing marks a block whose statements
--     were copied into a guard as consumed, and range does not check that something falls into it.
-- Same mechanism through another structuring path: R4A_NEW6b below (fuzz_r4c seed 1558: conditionalBody's "then-branch
-- ending in a conditional jump past the else-region: duplicate the else part" path, target 6325-6346, continues at x
-- while the duplicated else part's exit -- a RETURN block -- lies inside [x, e)). A TRIAGE-ONLY copy that marks
-- exitBlockStmts-copied blocks and lets range skip such a block when no predecessor falls into it
-- (tasks/hunt_r4a/dbg/triage_f5_ae_u2_aa2_copy.luau) passes this case, R4A_NEW6b, the four seeds, found.luau and
-- tests/regress.luau (2223/2223) -- a fix direction, not a validated fix.
local LOG = {}
local SCHED, POS = "", 0
local function D(k)
	POS = POS % #SCHED + 1
	local r = string.byte(SCHED, POS) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(x)
	if D(38) then
	elseif (D(40) or D(41)) then
		if D(42) and (-1) > 3 then
		end
		LOG[#LOG + 1] = "j"
	else
		return x
	end
	LOG[#LOG + 1] = "after"
	return "end"
end
for _, s in {"0", "1", "01", "001", "0001", "011"} do
	SCHED, POS = s, 0
	LOG[#LOG + 1] = f("r")
end
print(table.concat(LOG, " "))

--== R082_R4A_NEW6b_duplicated_else_part_exit_printed_again_after_then_branch
-- hunt_r4a instance #3: second structuring path of R4A_NEW6 (same root cause: a RETURN block whose statements were copied
-- into a condition by conditionalBody's exitBlockStmts path is printed again by the enclosing Structurer:range).
-- From tasks/hunt_r4a/gen/fuzz_r4c.py seed 1558 f1, isolated (tasks/hunt_r4a/tools/isolate.py) and reduced with
-- tests/reduce_r3.py (keeps the generator's 61-line prelude; oracle D / tick T are inlined at O2). Fails on v16j, k5 and
-- f4c8c074: normal and roblox O2g0-O2g2 (6/9), forced 9/9; passes on the triage copy
-- tasks/hunt_r4a/dbg/triage_f5_ae_u2_aa2_copy.luau.
-- expected: `=> RET 1: 50` (the run log has 50 lines)   actual: `=> RET 1: 44`
-- decompiled (O2g0): `elseif v5 then <T(7) inlined> if true then if not (v3 > 0) then return v3 end end
--   elseif not (v3 > 0) then return v3 end  <T(8) inlined>  v3 = 8 + v3  return v3` -- the last `return v3` is the
--   else-branch's RETURN block printed a third time, so `log("s", 4)` after the if never runs.
-- Bytecode (O2, f1 of this program): `73 JUMPIFNOT D(6) -> 94`, `74-89 T(7) inlined` (fuel check + log),
-- `90 LOADN 7`, `91 LOADN 1000`, `92 JUMPIFLT 1000 < 7 -> 97`, `94 LOADN 0`, `95 JUMPIFNOTLT 0 < x -> 116`,
-- `97-114 x = T(8) + x`, `115 JUMP -> 117`, `116 RETURN x` (else), `117-121 log("s", 4)`.
-- Root cause: for the D(6) condition, conditionalBody (target 6170) takes "then-branch ending in a conditional jump past
-- the else-region: duplicate the else part" (6325-6346): the then-branch [74, 94) ends with `92 JUMPIFLT -> 97`, so the
-- else part [94, 97) (the `x > 0` test) is printed twice (inside the then-branch and as the else-branch; in both copies
-- its exit 116 is copied by exitBlockStmts: `if not (x > 0) then return x end`) and the structure continues at x = 97;
-- but block 116 lies inside [97, 117): after the then-code's `115 JUMP -> 117` (the region end, printed as nothing)
-- Structurer:range prints block 116 again in sequence.
-- reduced body to 12 lines, status=mismatch O2g0 normal
local LOG = {}
local CL = {}
local SCHED, POS, FUEL = "", 0, 0
local ON, OFF = true, false
local LIST = {4, 5, 6}
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	local x = a
	if D(3) then
	elseif (D(6) and T(7) > 1000 or x > 0) then
		x = T(8) + x
	else
		return x
	end
	log("s", (3 + 1))
end
RUN("f1", f1, 3)
return #LOG

--== R082_R4A_NEW7_one_shot_loop_exit_past_if_merge_tail_dropped
-- hunt_r4a instance #3 (NEW7, letter to be assigned by the lead). From tasks/hunt_r4a/gen/fuzz_r4c.py seed 1825 f33
-- (normal O1g0-O1g2 on k5 and v16j: `repeat if D(98) then for k34 in next, LIST do end elseif (2 >= x and D(104) or
-- 3 == 2) then return else continue end x = T(106) + x until ON`), isolated (tasks/hunt_r4a/tools/isolate.py), reduced
-- with tests/reduce_r3.py against v16j and by hand (probes tasks/hunt_r4a/probe3/q14-q18.luau). Trigger (O1/O2): a
-- loop WITHOUT a live back edge -- `repeat .. until true` (literal, or a constant local like ON folded at O1+) or
-- `while true do .. break end` -- whose body is `if A then <code> elseif B and C or false then return .. else
-- break|continue end <tail>`: the `or false` operand (a jump-only exit block) is needed (`B and C`, `B and C or F(nil)`
-- and `B or false` pass: q17/q18), the first branch is needed (q18 Q18b passes). O0 (real back jump) and forced mode
-- pass. These one-shot loops are the usual Lua substitute for `goto`, so the shape is not exotic.
-- Fails on the target build (builds/LuauDecompiler_v16j_verified.luau = BASE_v16j3), the wip build
-- (extra/LuauDecompiler_v16k_wip.luau = k5), fix_gij's f4c8c074 and my best triage copy
-- tasks/hunt_r4a/dbg/triage_f5_ae_u2_aa2_copy.luau: normal and roblox mode O1g0-O2g2 (3/9 pass); forced 9/9
-- (tasks/hunt_r4a/logs/new7_verify.txt).
-- expected: nil	nil	r	nil	nil	r	end	end	r
--           true t 106 107 false 1 false 1 false 3 true ... (x 3)
-- actual:   nil	nil	r	nil	nil	r	end	end	r
--           true t 106 107 false 1 false 106 107 false 3 true ... (x 3)   (the break/continue path runs the tail
--           `x = F(106) + x` that it must skip)
-- decompiled (O1g0), f1:  if fn1(arg1) then fn1("t") elseif fn1(arg2) and fn1(arg2 > 2) then return "r" end
--                         arg2 = fn1(106) + arg2   fn1(arg2)          (the loop and the skip edge are gone)
-- Bytecode (O1, f1): `3 JUMPIFNOT F(a) -> 8`, `4-6 F("t")`, `7 JUMP -> 24` (end of the then-branch), `8-10 F(x)`,
-- `11 JUMPIFNOT -> 28` (the else: continue = jump to the loop end), `12-18 F(x > 2)`, `19 JUMPIF -> 21`,
-- `20 JUMP -> 28` (the `or false` exit), `21-22 return "r"`, `23 JUMP -> 28` (dead), `24-27 x = F(106) + x` (the
-- tail, reached only by 7), `28-31 F(x); RETURN`. No back jump: `until ON` is folded to true.
-- Root cause (instrumented with tasks/hunt_r4a/dbg/dbg_q1.luau: `condBody b=0 e=32 exits=4,8` -> `generic-if s=3 ft=4
-- other=8 thenEnd=7 merge=24 e=32`; `chain nodes 8-12,12-20 exits 28,21`, `condBody b=8 e=24 exits=28,21 ft=20`,
-- `exitBlockStmts copy s=11 ft=28 other=21 e=24`):
--  1. Structurer:conditionalBody's generic if-path (target 6301-6370) takes the if/else boundary from the then-branch's
--     last jump `7 JUMP -> 24`: then [4, 7), else [8, 24), merge 24 -- the tail [24, 28) becomes code after the if,
--     although only the then-branch reaches it;
--  2. in the else-region [8, 24) the chain `F(x) and F(x > 2) or false` has exits {28 (via the jump-only `20 JUMP`),
--     21}; conditionalBody prints `if <cond> then return "r" end` (exitBlockStmts copy, 6408-6412) and returns
--     ft = 28 > e = 24 -- the jump past the merge tail is never emitted (Structurer:range just stops at pc >= e);
--     there is no loop to `break` from (fix_gij's U fix appends a break only when pc is a loop exit), so the skip
--     of [24, 28) is lost and the tail runs on every path.
-- Same "continuation past the region end is dropped" pattern as bug U, but without any loop in the bytecode.
-- Fix direction (not tried): when an if/else's else-region exits past the merge point x to t (x < t <= e) and
-- [x, t) is reachable only from the then-branch, make [x, t) the tail of the then-branch and merge at t (or
-- re-create the one-shot loop: `repeat .. until true` with `break`); never drop a returned pc > e silently.
local L = {}
local function F(x)
	L[#L + 1] = tostring(x)
	return x
end
local ON = true
local function f1(a, x)
	repeat
		if F(a) then
			F("t")
		elseif F(x) and F(x > 2) or false then
			return "r"
		else
			continue
		end
		x = F(106) + x
	until ON
	F(x)
end
local function f2(a, x)
	repeat
		if F(a) then
			F("t")
		elseif F(x) and F(x > 2) or false then
			return "r"
		else
			break
		end
		x = F(106) + x
	until true
	F(x)
end
local function f3(a, x)
	while true do
		if F(a) then
			F("t")
		elseif F(x) and F(x > 2) or false then
			return "r"
		else
			break
		end
		x = F(106) + x
		break
	end
	F(x)
	return "end"
end
print(f1(true, 1), f1(false, 1), f1(false, 3), f2(true, 1), f2(false, 1), f2(false, 3), f3(true, 1), f3(false, 1), f3(false, 3))
print(table.concat(L, " "))

--== R082_AJ_counter_copy_rule_fuzz_r4c2_s1558_f10
-- fix_gij: GUARD case (creator 05:02): passes on k5 by design; must keep passing with the AJ fix (Structurer:copied / routedSkip).
-- PASSES on v16j / k5 / f4c8c074 (normal 9/9) but FAILS O2g0-O2g2 with the triage-only copy rule of
-- tasks/hunt_r4a/dbg/triage_f5_ae_u2_aa2_copy.luau: a counterexample showing that rule is NOT a valid AJ fix.
-- From tasks/hunt_r4a/gen/fuzz_r4c2.py seed 1558 f10, reduced with tests/reduce_r3.py against that triage copy.
-- reduced body to 12 lines, status=mismatch O2g0 normal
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
local function f10(a)
	repeat
		if (not D(26) and D(27) or 1 ~= 2) then
			if D(29) then
			elseif (D(30) and D(31) or not D(32)) then
			end
		end
	until ON
	return x
end
RUN("f10", f10, 3)
print(table.concat(LOG, "\n"))

--== R082_R4A_NEW7b_one_shot_repeat_continue_past_tail_dropped_all_levels
-- hunt_r4a instance #3: AL (= R4A_NEW7) family variant that fails at ALL nine configs. From tasks/hunt_r4a/gen/fuzz_r4e.py
-- seed 2101 (--size 0; goto-substitute generator), normal O1g0-O1g2 in the run; isolated (tools/isolate.py --size 0)
-- and reduced with tests/reduce_r3.py against v16j (keeps the generator prelude; `return x` reads a global = nil).
-- Shape: `repeat if <A or B and false> then (empty) elseif D(82) or KF() then continue else return (-1) end T(84)
-- until true` inside `if T(71) > 0 then .. end`: the `continue` must skip the tail T(84).
-- Fails on v16j, k5 and f4c8c074: normal and roblox O0g0-O2g2 (0/9 pass); forced 9/9; passes on the triage copy
-- tasks/hunt_r4a/dbg/triage_f5_ae_u2_aa2_copy_al.luau (forced exact fallback) (tasks/hunt_r4a/logs/new7b_verify.txt).
-- expected: `=> RET 1: 54`   actual: `=> RET 1: 57` (the continue path also runs T(84))
-- decompiled (O0g0): repeat
--                      if fn2(73) and (not fn2(74) or true) then
--                        if not fn2(82) and not fn4() then return -1 end
--                      end
--                      fn3(84)                       <-- also reached when D(82) or KF() is true (continue)
--                    until true
-- Bytecode (O0, f8): `9 JUMPIFNOT D(73) -> 16`, `13 JUMPIF D(74) -> 17`, `15 JUMPIFNOT -> 17`, `16 JUMP -> 28` (empty
-- then), `20 JUMPIF D(82) -> 24`, `23 JUMPIFNOT KF() -> 25`, `24 JUMP -> 31` (the continue: to the until-condition),
-- `25-27 return -1`, `28-30 T(84)` (tail), `31 LOADB true`, `32 JUMPIF -> 34`, `33 JUMPBACK -> 6`, `34 ..`.
-- Root cause (dbg/dbg_q1.luau at O0g0: `condBody b=6 e=31 exits=28,17` -> `generic-if s=9 ft=17 other=28 thenEnd=28
-- merge=28 e=31 brk=34`; `chain nodes 17-21,21-24 exits 31,25`, `condBody b=17 e=28 exits=31,25 ft=24`,
-- `exitBlockStmts copy s=20 ft=31 other=25 e=28`): in the region [17, 28) conditionalBody (target 6170) prints the
-- RETURN copy (exitBlockStmts, 6408-6412) and returns ft = 31 > e = 28; 31 is the until-condition start, which is not
-- usable as a `continue` target here (the until block holds a statement at O0), not a break target and not a follow
-- target of the enclosing if, so nothing emits the jump: the tail T(84) runs on the continue path. Same "returned
-- pc > e silently dropped" step as R4A_NEW7 / bug U (fix_gij's U fix only appends a break; my U2 triage rule only a
-- backward continue).
-- reduced body to 16 lines, status=mismatch O1g0 normal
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
local function f8(a)
	if T(71) > 0 then
		repeat
			if not D(73) or not D(74) and false then
			elseif D(82) or KF() then
				continue
			else
				return (-1)
			end
			T(84)
		until true
	end
	return x
end
RUN("f8", f8, 3)
return #LOG

--== R082_S1_fuzz_r2_seed65849
-- fuzz_r2 seed 65849 (raw generated program, NOT reduced), found by fix_r4a_cdeh (its work/s65849.luau = tasks/fix_r4a_cdeh/resume/work/s65849.luau).
-- Claimed by fix_r4a_cdeh: fails at O2 in normal + roblox mode on its base_AB, BASE_v16j3 and the WIP (pre-existing O2 structuring bug); forced passes.
-- ops repro 2026-11-02 22:13 (harness_r3): stable v16j 9f81ae72 = WIP k5 e4a24fcc: normal + roblox fail O2g0-O2g2 (6/9 pass), forced 9/9.
local LOG = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do local v = select(i, ...) t[i] = type(v) == 'number' and string.format('%.6g', v) or tostring(v) end
	LOG[#LOG + 1] = table.concat(t, ' ')
end
local function T(x) LOG[#LOG + 1] = 'T' .. tostring(x) return x end
local KC = 0
local function K(k) KC += 1 return k end
local CT = {0, 0, 0}
local VM = {}
VM.__index = function(t, k) return 'idx:' .. tostring(k) end
VM.__add = function(a, b) return setmetatable({n = a.n + b.n}, VM) end
VM.__eq = function(a, b) return a.n == b.n end
VM.__lt = function(a, b) return a.n < b.n end
VM.__le = function(a, b) return a.n <= b.n end
VM.__concat = function(a, b) return 'V' .. tostring(a.n) .. tostring(b) end
VM.__len = function(a) return a.n * 10 end
VM.__call = function(a, x) return a.n + x end
local function V(n) return setmetatable({n = n}, VM) end
local function VA(...) return select('#', ...), ... end
local function RANGE(n) local i = 0 return function() i += 1 if i <= n then return i, i * i end end end
local PL = {}
local PX = setmetatable({}, {__newindex = function(t, k, v) PL[#PL + 1] = k rawset(t, k, v) end})
local x1 = 7
local x2 = -4
local x3 = 5
local x4 = 0
local x5 = -1
local function main(a0)
	local s5 = string.format('%d-%s', math.floor(a0), tostring(a0 > 2))
	log(s5:upper(), #s5, s5:sub(1, 2) .. '|' .. s5:rep(2, ','), s5 < 'm')
	local w6 = 0
	while T(w6 < 1) and (w6 >= 0 or T(nil)) do
		w6 += 1
		local x7 = a0
		if (w6 > 7) == (x7 % 2 == 0) then
			local x8 = -4
		elseif (1 >= 2) and T(2) ~= nil then
			for i9 = 1, 0, 1 do
				local x10 = i9
				CT[K(2)] += i9
				log(CT[1], CT[2], CT[3], KC)
			end
			local ok10, e10 = pcall(function(z) if z > 3 then error({code = z}) end return z * 2 end, w6)
			log(ok10, type(e10) == 'table' and e10.code or e10)
		elseif x7 < a0 then
			CT[K(3)] += a0
			log(CT[1], CT[2], CT[3], KC)
		elseif x7 > a0 then
			a0, w6 = w6, a0 + 1
			log(a0, w6)
		elseif not (x7 ~= a0) or T(false) then
			if (1 <= x7) == (a0 % 2 == 0) then
				continue
			end
		elseif (10 < x7) and T(x7) ~= nil then
			x7, a0 = a0, x7 + 1
			log(x7, a0)
			for it11a, it11b in RANGE(0) do
				log(it11a, it11b)
				if 5 < -4 then
					return w6, 'early'
				end
			end
		else
			local arr12 = {1, 2, nil, 4}
			for i, v in ipairs(arr12) do log('ip', i, v) end
			for _, v in ipairs({x7}) do log('one', v) end
			local ok12, e12 = pcall(function(z) if z > 3 then error({code = z}) end return z * 2 end, w6)
			log(ok12, type(e12) == 'table' and e12.code or e12)
		end
		local o12 = V(w6) + V(2)
		log(o12.n, #o12, o12 == V(w6 + 2), V(1) < o12, o12 <= V(1), tostring(o12 .. 'x'), o12(3), o12.missing)
		if 0 ~= -1 then
			continue
		end
	end
	local c13 = 0
	local function mk13(base)
		return function(d) return function() c13 += d base += 1 return base + c13 end end
	end
	local g13 = mk13(a0)(2)
	log(g13(), g13(), c13)
	return a0
end
log(main(3))
log(main(-2))
print(table.concat(LOG, '\n'))

--== R083_R_62127_A_inlined_dead_branch_int_key_before_positional
-- fuzz_r1 seed 62127 (forced O2g0-O2g2), reduced. O2 inlines h2(3) as `LOADN r 2; JUMP; LOADN r 8` (dead else),
-- cutting the constructor between its [4] item and its SETLISTs. k5 forced: markConstructors saw no positional
-- items before the cut, demoted `[4] = G0` to a statement, the table was printed split with `_ = nil` hash padding
-- (dead key) -> extra rehash -> #t = 4. Expected `1 2 nil 0 nil`.
local function h2(a)
	if a > 1 then return a - 1 end
	return a * 2 + 2
end
G0 = G0 or 0
local t = {[4] = G0, h2(3), k2 = G1, nil}
print(#t, t[1], t[2], t[4], t.k2)
--== R083_R_62127_B_same_in_loop
-- same shape inside a numeric loop (the table is re-created every iteration). k5 forced O2: `4 4 4`.
local function h2(a)
	if a > 1 then return a - 1 end
	return a * 2 + 2
end
local out = {}
for i = 1, 3 do
	local t = {[4] = i, h2(3), k2 = nil, nil}
	out[#out + 1] = #t
end
print(table.concat(out, " "))
--== R083_R_62127_C_effects_order_around_cut
-- the moved store's value (F("a")) still runs before the inlined helper's effect, k2's value after it; #t and
-- next() order must match the original's NEWTABLE B=2 aux=2 layout
local L = {}
function F(x) L[#L + 1] = x return #L end
local function h(a)
	F("h")
	if a > 1 then return a - 1 end
	return a * 2 + 2
end
local t = {[4] = F("a"), h(3), k2 = F("b"), nil}
local ks = {}
for k, v in pairs(t) do ks[#ks + 1] = tostring(k) .. "=" .. tostring(v) end
print(#t, table.concat(L, " "), table.concat(ks, " "))
--== R083_R_62127_D_ctor_nil_key_error_before_inlined_effect
-- review R1 (fix_62127 attempt 3): the constructor's [nil] key raises at the creation, before the O2-inlined
-- adjust(5) logs "between". k5 / v16j / 08f9f491 forced O2g0-g2 move the creation into the block of `t[2] = x`
-- (after the log): expected `false\ttable index is nil\tnil\t`, got `...\tbetween`.
local events = {}
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function note(v)
	events[#events + 1] = "note"
	return v
end
local function try(f, ...)
	local ok, a, b = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, table.concat(events, "|"))
	table.clear(events)
end
local function run()
	local t = {[nil] = 1}
	local x = adjust(5)
	t[2] = x
	return #t
end
try(run)
--== R083_R_62127_E_ctor_nan_key_error_before_inlined_effect
-- review R1: same with a NaN key (`table index is NaN`); fails forced O2g0-g2 on k5 / v16j / 08f9f491.
local events = {}
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function note(v)
	events[#events + 1] = "note"
	return v
end
local function try(f, ...)
	local ok, a, b = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, table.concat(events, "|"))
	table.clear(events)
end
local function run()
	local t = {[0 / 0] = 1}
	local x = adjust(5)
	t[2] = x
	return #t
end
try(run)
--== R083_R_62127_F_ctor_dynamic_key_error_before_inlined_effect
-- review R1: a key computed at run time may be nil / NaN: its insertion must still raise at the creation (valid
-- keys "a", 3, false must keep working). Fails forced O2g0-g2 on k5 / v16j / 08f9f491.
local events = {}
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function note(v)
	events[#events + 1] = "note"
	return v
end
local function try(f, ...)
	local ok, a, b = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, table.concat(events, "|"))
	table.clear(events)
end
local function run(k)
	local t = {[k] = 1}
	local x = adjust(5)
	t[2] = x
	return #t, t[k]
end
for _, k in {"a", 3, false} do try(run, k) end
try(run, nil)
try(run, 0 / 0)
--== R083_R_62127_G_ctor_dynamic_key_with_later_store
-- review R1: dynamic key plus a later same-block store `t[1] = 7`: k5 keeps the creation in place (pass), attempt 2c
-- (08f9f491) moved it with the store -> forced O2g0-g2 `...\tbetween` for nil / NaN keys (guards the 2c regression).
local events = {}
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function note(v)
	events[#events + 1] = "note"
	return v
end
local function try(f, ...)
	local ok, a, b = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, table.concat(events, "|"))
	table.clear(events)
end
local function run(k)
	local t = {[k] = 1}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	return #t, t[k]
end
try(run, "a")
try(run, nil)
try(run, 0 / 0)
--== R083_R_62127_RV03_constructor_nil_key_error_before_cut
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 1e0c80a), verbatim below this line; pass on k5,
-- fail forced O2g0-g2 on 08f9f491 (expected `false\t`, got `false\tbetween`): review item R1.
-- A failing key already inside the constructor must error before an intervening helper effect.
local events = {}
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function run()
	local t = {[nil] = 1}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	return #t
end
local ok = pcall(run)
print(ok, table.concat(events, "|"))
--== R083_R_62127_RV04_constructor_nan_key_error_before_cut
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 1e0c80a), verbatim below this line; pass on k5,
-- fail forced O2g0-g2 on 08f9f491 (expected `false\t`, got `false\tbetween`): review item R1.
-- NaN constructor keys fail at insertion, not while snapshotting the key/value expressions.
local events = {}
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function run()
	local t = {[0 / 0] = 1}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	return #t
end
local ok = pcall(run)
print(ok, table.concat(events, "|"))
--== R083_R_62127_RV19_captured_key_invalidated_by_value
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 58bc35e/b134500), verbatim below this line: review
-- item R2 -- pass on k5, fail forced O2g0-g2 on attempt 3 (bfcd74d1: the moved key was snapshotted before the value).
-- A by-reference local key may be changed by the value call before the VM performs the insertion.
local events = {}
function RV_APPLY(fn)
	return fn()
end
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function run()
	local key = 1
	local function mutate()
		key = nil
		events[#events + 1] = "value"
		return 9
	end
	local t = {[key] = RV_APPLY(mutate)}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	return #t
end
local ok = pcall(run)
print(ok, table.concat(events, "|"))
--== R083_R_62127_RV20_captured_key_validated_by_value
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 58bc35e/b134500), verbatim below this line: review
-- item R2 -- pass on k5, fail forced O2g0-g2 on attempt 3 (bfcd74d1: the moved key was snapshotted before the value).
-- Changing a captured nil key to a valid key during the value call must not create an earlier error.
local events = {}
function RV_APPLY(fn)
	return fn()
end
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function run()
	local key = nil
	local function mutate()
		key = 8
		events[#events + 1] = "value"
		return 9
	end
	local t = {[key] = RV_APPLY(mutate)}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	return #t, t[8]
end
local ok, value, entry = pcall(run)
print(ok, if ok then value else "error", entry, table.concat(events, "|"))
--== R083_R_62127_RV21_captured_key_changes_between_valid_values
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 58bc35e/b134500), verbatim below this line: review
-- item R2 -- pass on k5, fail forced O2g0-g2 on attempt 3 (bfcd74d1: the moved key was snapshotted before the value).
-- Late key-register reads also affect successful insertions, not only nil/NaN errors.
function RV_APPLY(fn)
	return fn()
end
local function adjust(a)
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function run()
	local key = 4
	local function mutate()
		key = 8
		return 9
	end
	local t = {[key] = RV_APPLY(mutate)}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	print(key, t[4], t[8], #t)
end
run()
--== R083_R_62127_AF_RV_PRE1_ctor_late_box_keys_min
-- bug AF, authored by rev_fix_p (tasks/rev_fix_p/out/review_tests.luau @ 8b607e3), verbatim below this line: forced
-- O0g0-O1g2 on k5 / v16j / attempt 3 read every box key after all values: expected `1 3 b`, got `nil 3 b`.
-- pre-existing (k5 forced): constructor items `[k] = f(i)` with k captured by reference: each SETTABLE reads k right after its own value
local k = "a"
local function f(i)
	if i == 2 then
		k = "b"
	end
	return i
end
local t = {[k] = f(1), [k] = f(2), [k] = f(3)}
print(t.a, t.b, k)
--== R083_R_62127_AFG1_key_invalidated_by_first_value
-- fails forced O0g0-O2g2 on k5 / v16j / attempt 3; passes attempt 4 in all modes
-- bug AF / review R2 (fix_62127): a by-reference local key, read by each SETTABLE after its value; the value
-- function is called through a global (not inlined), so the insertion error must come before the next item runs
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
function AF_CALL(fn, i) return fn(i) end
local function run(start)
	local k = start
	local function f(i)
		ev[#ev + 1] = "f" .. i
		if i == 1 then k = nil end
		return i
	end
	local t = {[k] = AF_CALL(f, 1), [k] = AF_CALL(f, 2)}
	return t.a, t.b
end
try(run, "a")
--== R083_R_62127_AFG4_computed_key_before_box_key
-- fails forced O0g0-O2g2 on k5 / v16j / attempt 3; passes attempt 4 in all modes
-- bug AF / review R2 (fix_62127): a by-reference local key, read by each SETTABLE after its value; the value
-- function is called through a global (not inlined), so the insertion error must come before the next item runs
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
function AF_CALL(fn, i) return fn(i) end
local function run(hk)
	local k = "a"
	local function h() ev[#ev + 1] = "h" return hk end
	local function f(i)
		ev[#ev + 1] = "f" .. i
		k = "b"
		return i
	end
	local t = {[AF_CALL(h)] = 1, [k] = AF_CALL(f, 2), [k] = AF_CALL(f, 3)}
	return t.a, t.b, t[hk]
end
try(run, "z")
try(run, nil)
try(run, 0 / 0)
--== R083_R_62127_AFG6_key_becomes_nan
-- fails forced O0g0-O2g2 on k5 / v16j / attempt 3; passes attempt 4 in all modes
-- bug AF / review R2 (fix_62127): a by-reference local key, read by each SETTABLE after its value; the value
-- function is called through a global (not inlined), so the insertion error must come before the next item runs
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
function AF_CALL(fn, i) return fn(i) end
local function run()
	local k = 1
	local function f(i)
		ev[#ev + 1] = "f" .. i
		if i == 2 then k = 0 / 0 end
		return i
	end
	local t = {[k] = AF_CALL(f, 1), [k] = AF_CALL(f, 2), [k] = AF_CALL(f, 3)}
	return t[1]
end
try(run)
--== R083_R_62127_AF3_positional_and_vararg_tail
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
local function run(...)
	local k = "a"
	local function f(i)
		ev[#ev + 1] = "f" .. i
		k = (i == 1) and "b" or "c"
		return i
	end
	local t = {f(0), [k] = f(1), [k] = f(2), ...}
	return #t, t.a, t.b
end
try(run, 5, nil, 6)
--== R083_R_62127_AF5_method_value_changes_key
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
local function run()
	local k = 1
	local obj = {}
	function obj:m(i)
		ev[#ev + 1] = "m" .. i
		k += 1
		return i * 10
	end
	local t = {[k] = obj:m(1), [k] = obj:m(2), [k] = obj:m(3)}
	return t[1], t[2], t[3], t[4]
end
try(run)
--== R083_R_62127_AF7_per_iteration_capture
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
local out = {}
for i = 1, 3 do
	local k = i
	local function f(v)
		k = k * 10
		return v
	end
	local t = {[k] = f("x"), [k] = f("y")}
	local ks = {}
	for key, v in t do ks[#ks + 1] = tostring(key) .. "=" .. v end
	table.sort(ks)
	out[#out + 1] = table.concat(ks, ",")
end
print(table.concat(out, " "))
--== R083_R_62127_AF2_nested_in_call_with_named_item
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
local k = "a"
local function f(i)
	ev[#ev + 1] = "f" .. i
	if i == 2 then k = "b" end
	return i
end
local function show(t) return t.a, t.b, t.x end
local function g() ev[#ev + 1] = "g" return 7 end
try(function() return show({[k] = f(1), x = g(), [k] = f(2), [k] = f(3)}) end)
--== R083_R_62127_AF8_box_value_and_box_key
-- bug AF / review R2 (fix_62127): each item in the bytecode's order: computed key, value, then the
-- SETTABLE's read of a register key (by-reference captured here) and the insertion (nil / NaN raise there)
local ev = {}
local function try(f, ...)
	local ok, a, b, c = pcall(f, ...)
	if not ok then
		a = string.gsub(tostring(a), "^.-:%d+: ", "")
	end
	print(ok, a, b, c, table.concat(ev, "|"))
	table.clear(ev)
end
local function run()
	local k, v = "a", 1
	local function f()
		ev[#ev + 1] = "f"
		k, v = "b", 2
		return 3
	end
	local t = {[k] = f(), z = v, [k] = v}
	return t.a, t.b, t.z
end
try(run)
--== R083_R_62127_RV24_value_error_precedes_invalid_key_insertion
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ b1c2d0a9), verbatim below this line (RV25 = review
-- item R3: user value calls keep their caller; RV26 / RV27 = bug AF shapes; RV24 = value error before key error).
-- Value evaluation must fail before nil-key validation; scratch insertion must not mask that error.
local events = {}
local function fail()
	events[#events + 1] = "value"
	error("value-error", 0)
end
local function adjust(a)
	events[#events + 1] = "between"
	if a > 2 then return a - 2 end
	return a * 2 + 1
end
local function run(key)
	local t = {[key] = fail()}
	t[1] = 7
	local x = adjust(5)
	t[2] = x
	return #t
end
local ok, message = pcall(run, nil)
print(ok, message, table.concat(events, "|"))
--== R083_R_62127_RV25_constructor_value_caller_identity
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ b1c2d0a9), verbatim below this line (RV25 = review
-- item R3: user value calls keep their caller; RV26 / RV27 = bug AF shapes; RV24 = value error before key error).
-- Value calls must retain their original Lua caller when constructor keys need per-item snapshots.
local expectedCaller
local function build()
	local key = 1
	local function value(i)
		if i == 99 then key = 2 end
		print("caller", i, debug.info(2, "f") == expectedCaller)
		return i
	end
	local t = {[key] = value(1), [key] = value(2)}
	return t[1], t[2]
end
expectedCaller = build
print(build())
--== R083_R_62127_RV26_multiple_late_keys
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ b1c2d0a9), verbatim below this line (RV25 = review
-- item R3: user value calls keep their caller; RV26 / RV27 = bug AF shapes; RV24 = value error before key error).
-- Each constructor insertion reads the key after its own value, not after all three values.
function RV_STEP(fn, i)
	return fn(i)
end
local key = "start"
local function step(i)
	key = ({"a", "b", "c"})[i]
	return i * 10
end
local t = {[key] = RV_STEP(step, 1), [key] = RV_STEP(step, 2), [key] = RV_STEP(step, 3)}
print(t.a, t.b, t.c, key)
--== R083_R_62127_RV27_late_keys_and_vararg_tail
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ b1c2d0a9), verbatim below this line (RV25 = review
-- item R3: user value calls keep their caller; RV26 / RV27 = bug AF shapes; RV24 = value error before key error).
-- Per-item key snapshots must coexist with positional nils and an untruncated vararg tail.
function RV_STEP(fn, i)
	return fn(i)
end
local function build(...)
	local key = "start"
	local function step(i)
		key = ({"a", "b"})[i]
		return i * 10
	end
	local t = {[key] = RV_STEP(step, 1), nil, [key] = RV_STEP(step, 2), ...}
	print(t.a, t.b, t[1], t[2], t[3], t[4], #t)
end
build(11, nil, 13)
--== R083_R_62127_RV_AF_UPVALUES_198
-- authored by the reviewer rev_fix_62127 (out/review_upvalue_limits.luau @ 7a836685), verbatim below this line: review
-- item R4 -- attempt 5's IIFE exceeded Luau's 200-upvalue limit (forced recompile error); k5 and attempt 6 pass.
-- A valid function with many source upvalues must not overflow a constructor helper's upvalues.
function RV_STEP(fn, value) return fn(value) end
local u1 = tonumber("1")
local u2 = tonumber("2")
local u3 = tonumber("3")
local u4 = tonumber("4")
local u5 = tonumber("5")
local u6 = tonumber("6")
local u7 = tonumber("7")
local u8 = tonumber("8")
local u9 = tonumber("9")
local u10 = tonumber("10")
local u11 = tonumber("11")
local u12 = tonumber("12")
local u13 = tonumber("13")
local u14 = tonumber("14")
local u15 = tonumber("15")
local u16 = tonumber("16")
local u17 = tonumber("17")
local u18 = tonumber("18")
local u19 = tonumber("19")
local u20 = tonumber("20")
local u21 = tonumber("21")
local u22 = tonumber("22")
local u23 = tonumber("23")
local u24 = tonumber("24")
local u25 = tonumber("25")
local u26 = tonumber("26")
local u27 = tonumber("27")
local u28 = tonumber("28")
local u29 = tonumber("29")
local u30 = tonumber("30")
local u31 = tonumber("31")
local u32 = tonumber("32")
local u33 = tonumber("33")
local u34 = tonumber("34")
local u35 = tonumber("35")
local u36 = tonumber("36")
local u37 = tonumber("37")
local u38 = tonumber("38")
local u39 = tonumber("39")
local u40 = tonumber("40")
local u41 = tonumber("41")
local u42 = tonumber("42")
local u43 = tonumber("43")
local u44 = tonumber("44")
local u45 = tonumber("45")
local u46 = tonumber("46")
local u47 = tonumber("47")
local u48 = tonumber("48")
local u49 = tonumber("49")
local u50 = tonumber("50")
local u51 = tonumber("51")
local u52 = tonumber("52")
local u53 = tonumber("53")
local u54 = tonumber("54")
local u55 = tonumber("55")
local u56 = tonumber("56")
local u57 = tonumber("57")
local u58 = tonumber("58")
local u59 = tonumber("59")
local u60 = tonumber("60")
local u61 = tonumber("61")
local u62 = tonumber("62")
local u63 = tonumber("63")
local u64 = tonumber("64")
local u65 = tonumber("65")
local u66 = tonumber("66")
local u67 = tonumber("67")
local u68 = tonumber("68")
local u69 = tonumber("69")
local u70 = tonumber("70")
local u71 = tonumber("71")
local u72 = tonumber("72")
local u73 = tonumber("73")
local u74 = tonumber("74")
local u75 = tonumber("75")
local u76 = tonumber("76")
local u77 = tonumber("77")
local u78 = tonumber("78")
local u79 = tonumber("79")
local u80 = tonumber("80")
local u81 = tonumber("81")
local u82 = tonumber("82")
local u83 = tonumber("83")
local u84 = tonumber("84")
local u85 = tonumber("85")
local u86 = tonumber("86")
local u87 = tonumber("87")
local u88 = tonumber("88")
local u89 = tonumber("89")
local u90 = tonumber("90")
local u91 = tonumber("91")
local u92 = tonumber("92")
local u93 = tonumber("93")
local u94 = tonumber("94")
local u95 = tonumber("95")
local u96 = tonumber("96")
local u97 = tonumber("97")
local u98 = tonumber("98")
local u99 = tonumber("99")
local u100 = tonumber("100")
local u101 = tonumber("101")
local u102 = tonumber("102")
local u103 = tonumber("103")
local u104 = tonumber("104")
local u105 = tonumber("105")
local u106 = tonumber("106")
local u107 = tonumber("107")
local u108 = tonumber("108")
local u109 = tonumber("109")
local u110 = tonumber("110")
local u111 = tonumber("111")
local u112 = tonumber("112")
local u113 = tonumber("113")
local u114 = tonumber("114")
local u115 = tonumber("115")
local u116 = tonumber("116")
local u117 = tonumber("117")
local u118 = tonumber("118")
local u119 = tonumber("119")
local u120 = tonumber("120")
local u121 = tonumber("121")
local u122 = tonumber("122")
local u123 = tonumber("123")
local u124 = tonumber("124")
local u125 = tonumber("125")
local u126 = tonumber("126")
local u127 = tonumber("127")
local u128 = tonumber("128")
local u129 = tonumber("129")
local u130 = tonumber("130")
local u131 = tonumber("131")
local u132 = tonumber("132")
local u133 = tonumber("133")
local u134 = tonumber("134")
local u135 = tonumber("135")
local u136 = tonumber("136")
local u137 = tonumber("137")
local u138 = tonumber("138")
local u139 = tonumber("139")
local u140 = tonumber("140")
local u141 = tonumber("141")
local u142 = tonumber("142")
local u143 = tonumber("143")
local u144 = tonumber("144")
local u145 = tonumber("145")
local u146 = tonumber("146")
local u147 = tonumber("147")
local u148 = tonumber("148")
local u149 = tonumber("149")
local u150 = tonumber("150")
local u151 = tonumber("151")
local u152 = tonumber("152")
local u153 = tonumber("153")
local u154 = tonumber("154")
local u155 = tonumber("155")
local u156 = tonumber("156")
local u157 = tonumber("157")
local u158 = tonumber("158")
local u159 = tonumber("159")
local u160 = tonumber("160")
local u161 = tonumber("161")
local u162 = tonumber("162")
local u163 = tonumber("163")
local u164 = tonumber("164")
local u165 = tonumber("165")
local u166 = tonumber("166")
local u167 = tonumber("167")
local u168 = tonumber("168")
local u169 = tonumber("169")
local u170 = tonumber("170")
local u171 = tonumber("171")
local u172 = tonumber("172")
local u173 = tonumber("173")
local u174 = tonumber("174")
local u175 = tonumber("175")
local u176 = tonumber("176")
local u177 = tonumber("177")
local u178 = tonumber("178")
local u179 = tonumber("179")
local u180 = tonumber("180")
local u181 = tonumber("181")
local u182 = tonumber("182")
local u183 = tonumber("183")
local u184 = tonumber("184")
local u185 = tonumber("185")
local u186 = tonumber("186")
local u187 = tonumber("187")
local u188 = tonumber("188")
local u189 = tonumber("189")
local u190 = tonumber("190")
local u191 = tonumber("191")
local u192 = tonumber("192")
local u193 = tonumber("193")
local u194 = tonumber("194")
local u195 = tonumber("195")
local u196 = tonumber("196")
local u197 = tonumber("197")
local u198 = tonumber("198")
local function build(arg)
	local key = 1
	local function step(i)
		if i == 99 then key = 2 end
		return i
	end
	return {[key] = RV_STEP(step, arg), [key] = RV_STEP(step, arg + 1), u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11, u12, u13, u14, u15, u16, u17, u18, u19, u20, u21, u22, u23, u24, u25, u26, u27, u28, u29, u30, u31, u32, u33, u34, u35, u36, u37, u38, u39, u40, u41, u42, u43, u44, u45, u46, u47, u48, u49, u50, u51, u52, u53, u54, u55, u56, u57, u58, u59, u60, u61, u62, u63, u64, u65, u66, u67, u68, u69, u70, u71, u72, u73, u74, u75, u76, u77, u78, u79, u80, u81, u82, u83, u84, u85, u86, u87, u88, u89, u90, u91, u92, u93, u94, u95, u96, u97, u98, u99, u100, u101, u102, u103, u104, u105, u106, u107, u108, u109, u110, u111, u112, u113, u114, u115, u116, u117, u118, u119, u120, u121, u122, u123, u124, u125, u126, u127, u128, u129, u130, u131, u132, u133, u134, u135, u136, u137, u138, u139, u140, u141, u142, u143, u144, u145, u146, u147, u148, u149, u150, u151, u152, u153, u154, u155, u156, u157, u158, u159, u160, u161, u162, u163, u164, u165, u166, u167, u168, u169, u170, u171, u172, u173, u174, u175, u176, u177, u178, u179, u180, u181, u182, u183, u184, u185, u186, u187, u188, u189, u190, u191, u192, u193, u194, u195, u196, u197, u198}
end
print(#build(tonumber("2")))
--== R083_R_62127_RV_AF_UPVALUES_198_AND_RHS
-- fix_62127 R4 variant: the 198-upvalue constructor of RV_AF_UPVALUES_198 in another position
-- A valid function with many source upvalues must not overflow a constructor helper's upvalues.
function RV_STEP(fn, value) return fn(value) end
local u1 = tonumber("1")
local u2 = tonumber("2")
local u3 = tonumber("3")
local u4 = tonumber("4")
local u5 = tonumber("5")
local u6 = tonumber("6")
local u7 = tonumber("7")
local u8 = tonumber("8")
local u9 = tonumber("9")
local u10 = tonumber("10")
local u11 = tonumber("11")
local u12 = tonumber("12")
local u13 = tonumber("13")
local u14 = tonumber("14")
local u15 = tonumber("15")
local u16 = tonumber("16")
local u17 = tonumber("17")
local u18 = tonumber("18")
local u19 = tonumber("19")
local u20 = tonumber("20")
local u21 = tonumber("21")
local u22 = tonumber("22")
local u23 = tonumber("23")
local u24 = tonumber("24")
local u25 = tonumber("25")
local u26 = tonumber("26")
local u27 = tonumber("27")
local u28 = tonumber("28")
local u29 = tonumber("29")
local u30 = tonumber("30")
local u31 = tonumber("31")
local u32 = tonumber("32")
local u33 = tonumber("33")
local u34 = tonumber("34")
local u35 = tonumber("35")
local u36 = tonumber("36")
local u37 = tonumber("37")
local u38 = tonumber("38")
local u39 = tonumber("39")
local u40 = tonumber("40")
local u41 = tonumber("41")
local u42 = tonumber("42")
local u43 = tonumber("43")
local u44 = tonumber("44")
local u45 = tonumber("45")
local u46 = tonumber("46")
local u47 = tonumber("47")
local u48 = tonumber("48")
local u49 = tonumber("49")
local u50 = tonumber("50")
local u51 = tonumber("51")
local u52 = tonumber("52")
local u53 = tonumber("53")
local u54 = tonumber("54")
local u55 = tonumber("55")
local u56 = tonumber("56")
local u57 = tonumber("57")
local u58 = tonumber("58")
local u59 = tonumber("59")
local u60 = tonumber("60")
local u61 = tonumber("61")
local u62 = tonumber("62")
local u63 = tonumber("63")
local u64 = tonumber("64")
local u65 = tonumber("65")
local u66 = tonumber("66")
local u67 = tonumber("67")
local u68 = tonumber("68")
local u69 = tonumber("69")
local u70 = tonumber("70")
local u71 = tonumber("71")
local u72 = tonumber("72")
local u73 = tonumber("73")
local u74 = tonumber("74")
local u75 = tonumber("75")
local u76 = tonumber("76")
local u77 = tonumber("77")
local u78 = tonumber("78")
local u79 = tonumber("79")
local u80 = tonumber("80")
local u81 = tonumber("81")
local u82 = tonumber("82")
local u83 = tonumber("83")
local u84 = tonumber("84")
local u85 = tonumber("85")
local u86 = tonumber("86")
local u87 = tonumber("87")
local u88 = tonumber("88")
local u89 = tonumber("89")
local u90 = tonumber("90")
local u91 = tonumber("91")
local u92 = tonumber("92")
local u93 = tonumber("93")
local u94 = tonumber("94")
local u95 = tonumber("95")
local u96 = tonumber("96")
local u97 = tonumber("97")
local u98 = tonumber("98")
local u99 = tonumber("99")
local u100 = tonumber("100")
local u101 = tonumber("101")
local u102 = tonumber("102")
local u103 = tonumber("103")
local u104 = tonumber("104")
local u105 = tonumber("105")
local u106 = tonumber("106")
local u107 = tonumber("107")
local u108 = tonumber("108")
local u109 = tonumber("109")
local u110 = tonumber("110")
local u111 = tonumber("111")
local u112 = tonumber("112")
local u113 = tonumber("113")
local u114 = tonumber("114")
local u115 = tonumber("115")
local u116 = tonumber("116")
local u117 = tonumber("117")
local u118 = tonumber("118")
local u119 = tonumber("119")
local u120 = tonumber("120")
local u121 = tonumber("121")
local u122 = tonumber("122")
local u123 = tonumber("123")
local u124 = tonumber("124")
local u125 = tonumber("125")
local u126 = tonumber("126")
local u127 = tonumber("127")
local u128 = tonumber("128")
local u129 = tonumber("129")
local u130 = tonumber("130")
local u131 = tonumber("131")
local u132 = tonumber("132")
local u133 = tonumber("133")
local u134 = tonumber("134")
local u135 = tonumber("135")
local u136 = tonumber("136")
local u137 = tonumber("137")
local u138 = tonumber("138")
local u139 = tonumber("139")
local u140 = tonumber("140")
local u141 = tonumber("141")
local u142 = tonumber("142")
local u143 = tonumber("143")
local u144 = tonumber("144")
local u145 = tonumber("145")
local u146 = tonumber("146")
local u147 = tonumber("147")
local u148 = tonumber("148")
local u149 = tonumber("149")
local u150 = tonumber("150")
local u151 = tonumber("151")
local u152 = tonumber("152")
local u153 = tonumber("153")
local u154 = tonumber("154")
local u155 = tonumber("155")
local u156 = tonumber("156")
local u157 = tonumber("157")
local u158 = tonumber("158")
local u159 = tonumber("159")
local u160 = tonumber("160")
local u161 = tonumber("161")
local u162 = tonumber("162")
local u163 = tonumber("163")
local u164 = tonumber("164")
local u165 = tonumber("165")
local u166 = tonumber("166")
local u167 = tonumber("167")
local u168 = tonumber("168")
local u169 = tonumber("169")
local u170 = tonumber("170")
local u171 = tonumber("171")
local u172 = tonumber("172")
local u173 = tonumber("173")
local u174 = tonumber("174")
local u175 = tonumber("175")
local u176 = tonumber("176")
local u177 = tonumber("177")
local u178 = tonumber("178")
local u179 = tonumber("179")
local u180 = tonumber("180")
local u181 = tonumber("181")
local u182 = tonumber("182")
local u183 = tonumber("183")
local u184 = tonumber("184")
local u185 = tonumber("185")
local u186 = tonumber("186")
local u187 = tonumber("187")
local u188 = tonumber("188")
local u189 = tonumber("189")
local u190 = tonumber("190")
local u191 = tonumber("191")
local u192 = tonumber("192")
local u193 = tonumber("193")
local u194 = tonumber("194")
local u195 = tonumber("195")
local u196 = tonumber("196")
local u197 = tonumber("197")
local u198 = tonumber("198")
local function build(arg)
	local key = 1
	local function step(i)
		if i == 99 then key = 2 end
		return i
	end
	local t = arg > 0 and {[key] = RV_STEP(step, arg), [key] = RV_STEP(step, arg + 1), u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11, u12, u13, u14, u15, u16, u17, u18, u19, u20, u21, u22, u23, u24, u25, u26, u27, u28, u29, u30, u31, u32, u33, u34, u35, u36, u37, u38, u39, u40, u41, u42, u43, u44, u45, u46, u47, u48, u49, u50, u51, u52, u53, u54, u55, u56, u57, u58, u59, u60, u61, u62, u63, u64, u65, u66, u67, u68, u69, u70, u71, u72, u73, u74, u75, u76, u77, u78, u79, u80, u81, u82, u83, u84, u85, u86, u87, u88, u89, u90, u91, u92, u93, u94, u95, u96, u97, u98, u99, u100, u101, u102, u103, u104, u105, u106, u107, u108, u109, u110, u111, u112, u113, u114, u115, u116, u117, u118, u119, u120, u121, u122, u123, u124, u125, u126, u127, u128, u129, u130, u131, u132, u133, u134, u135, u136, u137, u138, u139, u140, u141, u142, u143, u144, u145, u146, u147, u148, u149, u150, u151, u152, u153, u154, u155, u156, u157, u158, u159, u160, u161, u162, u163, u164, u165, u166, u167, u168, u169, u170, u171, u172, u173, u174, u175, u176, u177, u178, u179, u180, u181, u182, u183, u184, u185, u186, u187, u188, u189, u190, u191, u192, u193, u194, u195, u196, u197, u198} or nil
	return t
end
local r = build(tonumber("2"))
print(#r, r.n)
--== R083_R_62127_RV_AF_UPVALUES_198_IFEXPR
-- fix_62127 R4 variant: the 198-upvalue constructor of RV_AF_UPVALUES_198 in another position
-- A valid function with many source upvalues must not overflow a constructor helper's upvalues.
function RV_STEP(fn, value) return fn(value) end
local u1 = tonumber("1")
local u2 = tonumber("2")
local u3 = tonumber("3")
local u4 = tonumber("4")
local u5 = tonumber("5")
local u6 = tonumber("6")
local u7 = tonumber("7")
local u8 = tonumber("8")
local u9 = tonumber("9")
local u10 = tonumber("10")
local u11 = tonumber("11")
local u12 = tonumber("12")
local u13 = tonumber("13")
local u14 = tonumber("14")
local u15 = tonumber("15")
local u16 = tonumber("16")
local u17 = tonumber("17")
local u18 = tonumber("18")
local u19 = tonumber("19")
local u20 = tonumber("20")
local u21 = tonumber("21")
local u22 = tonumber("22")
local u23 = tonumber("23")
local u24 = tonumber("24")
local u25 = tonumber("25")
local u26 = tonumber("26")
local u27 = tonumber("27")
local u28 = tonumber("28")
local u29 = tonumber("29")
local u30 = tonumber("30")
local u31 = tonumber("31")
local u32 = tonumber("32")
local u33 = tonumber("33")
local u34 = tonumber("34")
local u35 = tonumber("35")
local u36 = tonumber("36")
local u37 = tonumber("37")
local u38 = tonumber("38")
local u39 = tonumber("39")
local u40 = tonumber("40")
local u41 = tonumber("41")
local u42 = tonumber("42")
local u43 = tonumber("43")
local u44 = tonumber("44")
local u45 = tonumber("45")
local u46 = tonumber("46")
local u47 = tonumber("47")
local u48 = tonumber("48")
local u49 = tonumber("49")
local u50 = tonumber("50")
local u51 = tonumber("51")
local u52 = tonumber("52")
local u53 = tonumber("53")
local u54 = tonumber("54")
local u55 = tonumber("55")
local u56 = tonumber("56")
local u57 = tonumber("57")
local u58 = tonumber("58")
local u59 = tonumber("59")
local u60 = tonumber("60")
local u61 = tonumber("61")
local u62 = tonumber("62")
local u63 = tonumber("63")
local u64 = tonumber("64")
local u65 = tonumber("65")
local u66 = tonumber("66")
local u67 = tonumber("67")
local u68 = tonumber("68")
local u69 = tonumber("69")
local u70 = tonumber("70")
local u71 = tonumber("71")
local u72 = tonumber("72")
local u73 = tonumber("73")
local u74 = tonumber("74")
local u75 = tonumber("75")
local u76 = tonumber("76")
local u77 = tonumber("77")
local u78 = tonumber("78")
local u79 = tonumber("79")
local u80 = tonumber("80")
local u81 = tonumber("81")
local u82 = tonumber("82")
local u83 = tonumber("83")
local u84 = tonumber("84")
local u85 = tonumber("85")
local u86 = tonumber("86")
local u87 = tonumber("87")
local u88 = tonumber("88")
local u89 = tonumber("89")
local u90 = tonumber("90")
local u91 = tonumber("91")
local u92 = tonumber("92")
local u93 = tonumber("93")
local u94 = tonumber("94")
local u95 = tonumber("95")
local u96 = tonumber("96")
local u97 = tonumber("97")
local u98 = tonumber("98")
local u99 = tonumber("99")
local u100 = tonumber("100")
local u101 = tonumber("101")
local u102 = tonumber("102")
local u103 = tonumber("103")
local u104 = tonumber("104")
local u105 = tonumber("105")
local u106 = tonumber("106")
local u107 = tonumber("107")
local u108 = tonumber("108")
local u109 = tonumber("109")
local u110 = tonumber("110")
local u111 = tonumber("111")
local u112 = tonumber("112")
local u113 = tonumber("113")
local u114 = tonumber("114")
local u115 = tonumber("115")
local u116 = tonumber("116")
local u117 = tonumber("117")
local u118 = tonumber("118")
local u119 = tonumber("119")
local u120 = tonumber("120")
local u121 = tonumber("121")
local u122 = tonumber("122")
local u123 = tonumber("123")
local u124 = tonumber("124")
local u125 = tonumber("125")
local u126 = tonumber("126")
local u127 = tonumber("127")
local u128 = tonumber("128")
local u129 = tonumber("129")
local u130 = tonumber("130")
local u131 = tonumber("131")
local u132 = tonumber("132")
local u133 = tonumber("133")
local u134 = tonumber("134")
local u135 = tonumber("135")
local u136 = tonumber("136")
local u137 = tonumber("137")
local u138 = tonumber("138")
local u139 = tonumber("139")
local u140 = tonumber("140")
local u141 = tonumber("141")
local u142 = tonumber("142")
local u143 = tonumber("143")
local u144 = tonumber("144")
local u145 = tonumber("145")
local u146 = tonumber("146")
local u147 = tonumber("147")
local u148 = tonumber("148")
local u149 = tonumber("149")
local u150 = tonumber("150")
local u151 = tonumber("151")
local u152 = tonumber("152")
local u153 = tonumber("153")
local u154 = tonumber("154")
local u155 = tonumber("155")
local u156 = tonumber("156")
local u157 = tonumber("157")
local u158 = tonumber("158")
local u159 = tonumber("159")
local u160 = tonumber("160")
local u161 = tonumber("161")
local u162 = tonumber("162")
local u163 = tonumber("163")
local u164 = tonumber("164")
local u165 = tonumber("165")
local u166 = tonumber("166")
local u167 = tonumber("167")
local u168 = tonumber("168")
local u169 = tonumber("169")
local u170 = tonumber("170")
local u171 = tonumber("171")
local u172 = tonumber("172")
local u173 = tonumber("173")
local u174 = tonumber("174")
local u175 = tonumber("175")
local u176 = tonumber("176")
local u177 = tonumber("177")
local u178 = tonumber("178")
local u179 = tonumber("179")
local u180 = tonumber("180")
local u181 = tonumber("181")
local u182 = tonumber("182")
local u183 = tonumber("183")
local u184 = tonumber("184")
local u185 = tonumber("185")
local u186 = tonumber("186")
local u187 = tonumber("187")
local u188 = tonumber("188")
local u189 = tonumber("189")
local u190 = tonumber("190")
local u191 = tonumber("191")
local u192 = tonumber("192")
local u193 = tonumber("193")
local u194 = tonumber("194")
local u195 = tonumber("195")
local u196 = tonumber("196")
local u197 = tonumber("197")
local u198 = tonumber("198")
local function build(arg)
	local key = 1
	local function step(i)
		if i == 99 then key = 2 end
		return i
	end
	return if arg > 0 then {[key] = RV_STEP(step, arg), [key] = RV_STEP(step, arg + 1), u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11, u12, u13, u14, u15, u16, u17, u18, u19, u20, u21, u22, u23, u24, u25, u26, u27, u28, u29, u30, u31, u32, u33, u34, u35, u36, u37, u38, u39, u40, u41, u42, u43, u44, u45, u46, u47, u48, u49, u50, u51, u52, u53, u54, u55, u56, u57, u58, u59, u60, u61, u62, u63, u64, u65, u66, u67, u68, u69, u70, u71, u72, u73, u74, u75, u76, u77, u78, u79, u80, u81, u82, u83, u84, u85, u86, u87, u88, u89, u90, u91, u92, u93, u94, u95, u96, u97, u98, u99, u100, u101, u102, u103, u104, u105, u106, u107, u108, u109, u110, u111, u112, u113, u114, u115, u116, u117, u118, u119, u120, u121, u122, u123, u124, u125, u126, u127, u128, u129, u130, u131, u132, u133, u134, u135, u136, u137, u138, u139, u140, u141, u142, u143, u144, u145, u146, u147, u148, u149, u150, u151, u152, u153, u154, u155, u156, u157, u158, u159, u160, u161, u162, u163, u164, u165, u166, u167, u168, u169, u170, u171, u172, u173, u174, u175, u176, u177, u178, u179, u180, u181, u182, u183, u184, u185, u186, u187, u188, u189, u190, u191, u192, u193, u194, u195, u196, u197, u198} else nil
end
local r = build(tonumber("2"))
print(#r, r.n)
--== R083_R_62127_RV_AF_UPVALUES_198_CALLARG
-- fix_62127 R4 variant: the 198-upvalue constructor of RV_AF_UPVALUES_198 in another position
-- A valid function with many source upvalues must not overflow a constructor helper's upvalues.
function RV_STEP(fn, value) return fn(value) end
local u1 = tonumber("1")
local u2 = tonumber("2")
local u3 = tonumber("3")
local u4 = tonumber("4")
local u5 = tonumber("5")
local u6 = tonumber("6")
local u7 = tonumber("7")
local u8 = tonumber("8")
local u9 = tonumber("9")
local u10 = tonumber("10")
local u11 = tonumber("11")
local u12 = tonumber("12")
local u13 = tonumber("13")
local u14 = tonumber("14")
local u15 = tonumber("15")
local u16 = tonumber("16")
local u17 = tonumber("17")
local u18 = tonumber("18")
local u19 = tonumber("19")
local u20 = tonumber("20")
local u21 = tonumber("21")
local u22 = tonumber("22")
local u23 = tonumber("23")
local u24 = tonumber("24")
local u25 = tonumber("25")
local u26 = tonumber("26")
local u27 = tonumber("27")
local u28 = tonumber("28")
local u29 = tonumber("29")
local u30 = tonumber("30")
local u31 = tonumber("31")
local u32 = tonumber("32")
local u33 = tonumber("33")
local u34 = tonumber("34")
local u35 = tonumber("35")
local u36 = tonumber("36")
local u37 = tonumber("37")
local u38 = tonumber("38")
local u39 = tonumber("39")
local u40 = tonumber("40")
local u41 = tonumber("41")
local u42 = tonumber("42")
local u43 = tonumber("43")
local u44 = tonumber("44")
local u45 = tonumber("45")
local u46 = tonumber("46")
local u47 = tonumber("47")
local u48 = tonumber("48")
local u49 = tonumber("49")
local u50 = tonumber("50")
local u51 = tonumber("51")
local u52 = tonumber("52")
local u53 = tonumber("53")
local u54 = tonumber("54")
local u55 = tonumber("55")
local u56 = tonumber("56")
local u57 = tonumber("57")
local u58 = tonumber("58")
local u59 = tonumber("59")
local u60 = tonumber("60")
local u61 = tonumber("61")
local u62 = tonumber("62")
local u63 = tonumber("63")
local u64 = tonumber("64")
local u65 = tonumber("65")
local u66 = tonumber("66")
local u67 = tonumber("67")
local u68 = tonumber("68")
local u69 = tonumber("69")
local u70 = tonumber("70")
local u71 = tonumber("71")
local u72 = tonumber("72")
local u73 = tonumber("73")
local u74 = tonumber("74")
local u75 = tonumber("75")
local u76 = tonumber("76")
local u77 = tonumber("77")
local u78 = tonumber("78")
local u79 = tonumber("79")
local u80 = tonumber("80")
local u81 = tonumber("81")
local u82 = tonumber("82")
local u83 = tonumber("83")
local u84 = tonumber("84")
local u85 = tonumber("85")
local u86 = tonumber("86")
local u87 = tonumber("87")
local u88 = tonumber("88")
local u89 = tonumber("89")
local u90 = tonumber("90")
local u91 = tonumber("91")
local u92 = tonumber("92")
local u93 = tonumber("93")
local u94 = tonumber("94")
local u95 = tonumber("95")
local u96 = tonumber("96")
local u97 = tonumber("97")
local u98 = tonumber("98")
local u99 = tonumber("99")
local u100 = tonumber("100")
local u101 = tonumber("101")
local u102 = tonumber("102")
local u103 = tonumber("103")
local u104 = tonumber("104")
local u105 = tonumber("105")
local u106 = tonumber("106")
local u107 = tonumber("107")
local u108 = tonumber("108")
local u109 = tonumber("109")
local u110 = tonumber("110")
local u111 = tonumber("111")
local u112 = tonumber("112")
local u113 = tonumber("113")
local u114 = tonumber("114")
local u115 = tonumber("115")
local u116 = tonumber("116")
local u117 = tonumber("117")
local u118 = tonumber("118")
local u119 = tonumber("119")
local u120 = tonumber("120")
local u121 = tonumber("121")
local u122 = tonumber("122")
local u123 = tonumber("123")
local u124 = tonumber("124")
local u125 = tonumber("125")
local u126 = tonumber("126")
local u127 = tonumber("127")
local u128 = tonumber("128")
local u129 = tonumber("129")
local u130 = tonumber("130")
local u131 = tonumber("131")
local u132 = tonumber("132")
local u133 = tonumber("133")
local u134 = tonumber("134")
local u135 = tonumber("135")
local u136 = tonumber("136")
local u137 = tonumber("137")
local u138 = tonumber("138")
local u139 = tonumber("139")
local u140 = tonumber("140")
local u141 = tonumber("141")
local u142 = tonumber("142")
local u143 = tonumber("143")
local u144 = tonumber("144")
local u145 = tonumber("145")
local u146 = tonumber("146")
local u147 = tonumber("147")
local u148 = tonumber("148")
local u149 = tonumber("149")
local u150 = tonumber("150")
local u151 = tonumber("151")
local u152 = tonumber("152")
local u153 = tonumber("153")
local u154 = tonumber("154")
local u155 = tonumber("155")
local u156 = tonumber("156")
local u157 = tonumber("157")
local u158 = tonumber("158")
local u159 = tonumber("159")
local u160 = tonumber("160")
local u161 = tonumber("161")
local u162 = tonumber("162")
local u163 = tonumber("163")
local u164 = tonumber("164")
local u165 = tonumber("165")
local u166 = tonumber("166")
local u167 = tonumber("167")
local u168 = tonumber("168")
local u169 = tonumber("169")
local u170 = tonumber("170")
local u171 = tonumber("171")
local u172 = tonumber("172")
local u173 = tonumber("173")
local u174 = tonumber("174")
local u175 = tonumber("175")
local u176 = tonumber("176")
local u177 = tonumber("177")
local u178 = tonumber("178")
local u179 = tonumber("179")
local u180 = tonumber("180")
local u181 = tonumber("181")
local u182 = tonumber("182")
local u183 = tonumber("183")
local u184 = tonumber("184")
local u185 = tonumber("185")
local u186 = tonumber("186")
local u187 = tonumber("187")
local u188 = tonumber("188")
local u189 = tonumber("189")
local u190 = tonumber("190")
local u191 = tonumber("191")
local u192 = tonumber("192")
local u193 = tonumber("193")
local u194 = tonumber("194")
local u195 = tonumber("195")
local u196 = tonumber("196")
local u197 = tonumber("197")
local u198 = tonumber("198")
local function build(arg)
	local key = 1
	local function step(i)
		if i == 99 then key = 2 end
		return i
	end
	return (function(x) return x end)({[key] = RV_STEP(step, arg), [key] = RV_STEP(step, arg + 1), u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11, u12, u13, u14, u15, u16, u17, u18, u19, u20, u21, u22, u23, u24, u25, u26, u27, u28, u29, u30, u31, u32, u33, u34, u35, u36, u37, u38, u39, u40, u41, u42, u43, u44, u45, u46, u47, u48, u49, u50, u51, u52, u53, u54, u55, u56, u57, u58, u59, u60, u61, u62, u63, u64, u65, u66, u67, u68, u69, u70, u71, u72, u73, u74, u75, u76, u77, u78, u79, u80, u81, u82, u83, u84, u85, u86, u87, u88, u89, u90, u91, u92, u93, u94, u95, u96, u97, u98, u99, u100, u101, u102, u103, u104, u105, u106, u107, u108, u109, u110, u111, u112, u113, u114, u115, u116, u117, u118, u119, u120, u121, u122, u123, u124, u125, u126, u127, u128, u129, u130, u131, u132, u133, u134, u135, u136, u137, u138, u139, u140, u141, u142, u143, u144, u145, u146, u147, u148, u149, u150, u151, u152, u153, u154, u155, u156, u157, u158, u159, u160, u161, u162, u163, u164, u165, u166, u167, u168, u169, u170, u171, u172, u173, u174, u175, u176, u177, u178, u179, u180, u181, u182, u183, u184, u185, u186, u187, u188, u189, u190, u191, u192, u193, u194, u195, u196, u197, u198})
end
local r = build(tonumber("2"))
print(#r, r.n)
--== R083_R_62127_RV_AF_UPVALUES_198_LEN_OPERAND
-- fix_62127 R4 variant: the 198-upvalue constructor of RV_AF_UPVALUES_198 in another position
-- A valid function with many source upvalues must not overflow a constructor helper's upvalues.
function RV_STEP(fn, value) return fn(value) end
local u1 = tonumber("1")
local u2 = tonumber("2")
local u3 = tonumber("3")
local u4 = tonumber("4")
local u5 = tonumber("5")
local u6 = tonumber("6")
local u7 = tonumber("7")
local u8 = tonumber("8")
local u9 = tonumber("9")
local u10 = tonumber("10")
local u11 = tonumber("11")
local u12 = tonumber("12")
local u13 = tonumber("13")
local u14 = tonumber("14")
local u15 = tonumber("15")
local u16 = tonumber("16")
local u17 = tonumber("17")
local u18 = tonumber("18")
local u19 = tonumber("19")
local u20 = tonumber("20")
local u21 = tonumber("21")
local u22 = tonumber("22")
local u23 = tonumber("23")
local u24 = tonumber("24")
local u25 = tonumber("25")
local u26 = tonumber("26")
local u27 = tonumber("27")
local u28 = tonumber("28")
local u29 = tonumber("29")
local u30 = tonumber("30")
local u31 = tonumber("31")
local u32 = tonumber("32")
local u33 = tonumber("33")
local u34 = tonumber("34")
local u35 = tonumber("35")
local u36 = tonumber("36")
local u37 = tonumber("37")
local u38 = tonumber("38")
local u39 = tonumber("39")
local u40 = tonumber("40")
local u41 = tonumber("41")
local u42 = tonumber("42")
local u43 = tonumber("43")
local u44 = tonumber("44")
local u45 = tonumber("45")
local u46 = tonumber("46")
local u47 = tonumber("47")
local u48 = tonumber("48")
local u49 = tonumber("49")
local u50 = tonumber("50")
local u51 = tonumber("51")
local u52 = tonumber("52")
local u53 = tonumber("53")
local u54 = tonumber("54")
local u55 = tonumber("55")
local u56 = tonumber("56")
local u57 = tonumber("57")
local u58 = tonumber("58")
local u59 = tonumber("59")
local u60 = tonumber("60")
local u61 = tonumber("61")
local u62 = tonumber("62")
local u63 = tonumber("63")
local u64 = tonumber("64")
local u65 = tonumber("65")
local u66 = tonumber("66")
local u67 = tonumber("67")
local u68 = tonumber("68")
local u69 = tonumber("69")
local u70 = tonumber("70")
local u71 = tonumber("71")
local u72 = tonumber("72")
local u73 = tonumber("73")
local u74 = tonumber("74")
local u75 = tonumber("75")
local u76 = tonumber("76")
local u77 = tonumber("77")
local u78 = tonumber("78")
local u79 = tonumber("79")
local u80 = tonumber("80")
local u81 = tonumber("81")
local u82 = tonumber("82")
local u83 = tonumber("83")
local u84 = tonumber("84")
local u85 = tonumber("85")
local u86 = tonumber("86")
local u87 = tonumber("87")
local u88 = tonumber("88")
local u89 = tonumber("89")
local u90 = tonumber("90")
local u91 = tonumber("91")
local u92 = tonumber("92")
local u93 = tonumber("93")
local u94 = tonumber("94")
local u95 = tonumber("95")
local u96 = tonumber("96")
local u97 = tonumber("97")
local u98 = tonumber("98")
local u99 = tonumber("99")
local u100 = tonumber("100")
local u101 = tonumber("101")
local u102 = tonumber("102")
local u103 = tonumber("103")
local u104 = tonumber("104")
local u105 = tonumber("105")
local u106 = tonumber("106")
local u107 = tonumber("107")
local u108 = tonumber("108")
local u109 = tonumber("109")
local u110 = tonumber("110")
local u111 = tonumber("111")
local u112 = tonumber("112")
local u113 = tonumber("113")
local u114 = tonumber("114")
local u115 = tonumber("115")
local u116 = tonumber("116")
local u117 = tonumber("117")
local u118 = tonumber("118")
local u119 = tonumber("119")
local u120 = tonumber("120")
local u121 = tonumber("121")
local u122 = tonumber("122")
local u123 = tonumber("123")
local u124 = tonumber("124")
local u125 = tonumber("125")
local u126 = tonumber("126")
local u127 = tonumber("127")
local u128 = tonumber("128")
local u129 = tonumber("129")
local u130 = tonumber("130")
local u131 = tonumber("131")
local u132 = tonumber("132")
local u133 = tonumber("133")
local u134 = tonumber("134")
local u135 = tonumber("135")
local u136 = tonumber("136")
local u137 = tonumber("137")
local u138 = tonumber("138")
local u139 = tonumber("139")
local u140 = tonumber("140")
local u141 = tonumber("141")
local u142 = tonumber("142")
local u143 = tonumber("143")
local u144 = tonumber("144")
local u145 = tonumber("145")
local u146 = tonumber("146")
local u147 = tonumber("147")
local u148 = tonumber("148")
local u149 = tonumber("149")
local u150 = tonumber("150")
local u151 = tonumber("151")
local u152 = tonumber("152")
local u153 = tonumber("153")
local u154 = tonumber("154")
local u155 = tonumber("155")
local u156 = tonumber("156")
local u157 = tonumber("157")
local u158 = tonumber("158")
local u159 = tonumber("159")
local u160 = tonumber("160")
local u161 = tonumber("161")
local u162 = tonumber("162")
local u163 = tonumber("163")
local u164 = tonumber("164")
local u165 = tonumber("165")
local u166 = tonumber("166")
local u167 = tonumber("167")
local u168 = tonumber("168")
local u169 = tonumber("169")
local u170 = tonumber("170")
local u171 = tonumber("171")
local u172 = tonumber("172")
local u173 = tonumber("173")
local u174 = tonumber("174")
local u175 = tonumber("175")
local u176 = tonumber("176")
local u177 = tonumber("177")
local u178 = tonumber("178")
local u179 = tonumber("179")
local u180 = tonumber("180")
local u181 = tonumber("181")
local u182 = tonumber("182")
local u183 = tonumber("183")
local u184 = tonumber("184")
local u185 = tonumber("185")
local u186 = tonumber("186")
local u187 = tonumber("187")
local u188 = tonumber("188")
local u189 = tonumber("189")
local u190 = tonumber("190")
local u191 = tonumber("191")
local u192 = tonumber("192")
local u193 = tonumber("193")
local u194 = tonumber("194")
local u195 = tonumber("195")
local u196 = tonumber("196")
local u197 = tonumber("197")
local u198 = tonumber("198")
local function build(arg)
	local key = 1
	local function step(i)
		if i == 99 then key = 2 end
		return i
	end
	return {n = 1 + #{[key] = RV_STEP(step, arg), [key] = RV_STEP(step, arg + 1), u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11, u12, u13, u14, u15, u16, u17, u18, u19, u20, u21, u22, u23, u24, u25, u26, u27, u28, u29, u30, u31, u32, u33, u34, u35, u36, u37, u38, u39, u40, u41, u42, u43, u44, u45, u46, u47, u48, u49, u50, u51, u52, u53, u54, u55, u56, u57, u58, u59, u60, u61, u62, u63, u64, u65, u66, u67, u68, u69, u70, u71, u72, u73, u74, u75, u76, u77, u78, u79, u80, u81, u82, u83, u84, u85, u86, u87, u88, u89, u90, u91, u92, u93, u94, u95, u96, u97, u98, u99, u100, u101, u102, u103, u104, u105, u106, u107, u108, u109, u110, u111, u112, u113, u114, u115, u116, u117, u118, u119, u120, u121, u122, u123, u124, u125, u126, u127, u128, u129, u130, u131, u132, u133, u134, u135, u136, u137, u138, u139, u140, u141, u142, u143, u144, u145, u146, u147, u148, u149, u150, u151, u152, u153, u154, u155, u156, u157, u158, u159, u160, u161, u162, u163, u164, u165, u166, u167, u168, u169, u170, u171, u172, u173, u174, u175, u176, u177, u178, u179, u180, u181, u182, u183, u184, u185, u186, u187, u188, u189, u190, u191, u192, u193, u194, u195, u196, u197, u198}}
end
local r = build(tonumber("2"))
print(#r, r.n)
--== R083_R_62127_RV28_constructor_computed_key_caller_identity
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 8ef995d7), verbatim below this line (RV33 = review
-- item R5: a local method receiver is read by NAMECALL after the arguments).
-- Earlier computed-key calls also retain their caller when a later item needs a late captured-key read.
local expectedCaller
function RV_INVOKE(fn)
	return fn()
end
local function build()
	local key = 1
	function RV_READ_KEY()
		print("key-caller", debug.info(2, "f") == expectedCaller)
		return key
	end
	function RV_VALUE(i)
		if i == 99 then key = 2 end
		print("value-caller", debug.info(2, "f") == expectedCaller)
		return i
	end
	local t = {[RV_READ_KEY()] = 1, [key] = RV_VALUE(2)}
	return t[1], t[2]
end
expectedCaller = build
print(RV_INVOKE(build))
--== R083_R_62127_RV29_nested_argument_order_and_early_error
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 8ef995d7), verbatim below this line (RV33 = review
-- item R5: a local method receiver is read by NAMECALL after the arguments).
-- Staging a constructor argument preserves callee/earlier-argument effects and their early errors.
local events = {}
function RV_STEP(fn, i) return fn(i) end
local function callee()
	events[#events + 1] = "callee"
	return function(a, t, b) print("values", a, t.a, t.b, b) end
end
local function before(fail)
	events[#events + 1] = "before"
	if fail then error("early", 0) end
	return 1
end
local function after()
	events[#events + 1] = "after"
	return 2
end
local function run(fail)
	local key = "start"
	local function step(i)
		events[#events + 1] = "value" .. i
		key = if i == 1 then "a" else "b"
		return i * 10
	end
	callee()(before(fail), {[key] = RV_STEP(step, 1), [key] = RV_STEP(step, 2)}, after())
end
for _, fail in {false, true} do
	table.clear(events)
	local ok, message = pcall(run, fail)
	print(ok, if ok then "ok" else message, table.concat(events, "|"))
end
--== R083_R_62127_RV30_lazy_constructor_branch
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 8ef995d7), verbatim below this line (RV33 = review
-- item R5: a local method receiver is read by NAMECALL after the arguments).
-- Constructor temporaries remain inside the selected and/or branch, including repeated calls.
local events = {}
function RV_STEP(fn, i) return fn(i) end
function RV_LAZY(flag)
	local key = "start"
	local function step(i)
		events[#events + 1] = "value" .. i
		key = if i == 1 then "a" else "b"
		return i * 10
	end
	local t = flag and {[key] = RV_STEP(step, 1), [key] = RV_STEP(step, 2)} or {fallback = 1}
	print(flag, t.a, t.b, t.fallback, table.concat(events, "|"))
end
RV_LAZY(false)
RV_LAZY(true)
table.clear(events)
RV_LAZY(false)
--== R083_R_62127_RV31_constructor_return_preserves_multret
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 8ef995d7), verbatim below this line (RV33 = review
-- item R5: a local method receiver is read by NAMECALL after the arguments).
-- Earlier return operands stay early; staging the table does not truncate a later multret call.
local events = {}
function RV_STEP(fn, i) return fn(i) end
local function before()
	events[#events + 1] = "before"
	return 99
end
local function tail(...)
	events[#events + 1] = "tail"
	return ...
end
function RV_RETURN(...)
	local key = "start"
	local function step(i)
		events[#events + 1] = "value" .. i
		key = if i == 1 then "a" else "b"
		return i * 10
	end
	return before(), {[key] = RV_STEP(step, 1), [key] = RV_STEP(step, 2)}, tail(...)
end
local result = table.pack(RV_RETURN(11, nil, 13))
print(result.n, result[1], result[2].a, result[2].b, result[3], result[4], result[5], table.concat(events, "|"))
--== R083_R_62127_RV33_method_receiver_read_after_argument_effects
-- authored by the reviewer rev_fix_62127 (out/review_tests.luau @ 8ef995d7), verbatim below this line (RV33 = review
-- item R5: a local method receiver is read by NAMECALL after the arguments).
-- NAMECALL's direct captured receiver read must not be snapshotted before constructor-argument effects.
function RV_STEP(fn, i) return fn(i) end
local first = {tag = "first"}
local second = {tag = "second"}
local function take(self, t)
	print(self.tag, t[1])
end
first.take = take
second.take = take
function RV_METHOD()
	local receiver = first
	local key = 1
	local function step(i)
		if i == 99 then key = 2 end
		receiver = second
		return i
	end
	receiver:take({[key] = RV_STEP(step, 1), [key] = RV_STEP(step, 2)})
end
RV_METHOD()
--== R083_PRE6_78132_reduced_forced_ctor_border
-- fuzz_r1 seed 78132 reduced (reduce_r3.py, k10 forced O2g0): #t of a constructor with a nil positional item
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local F = {}
local O = {v = 0}
function O:add(x) self.v += x return self end
local function h1(a)
	if a > 2 then return a - 1 end
	return a * 2 + 0
end
local function h2(a)
	if a > 2 then return a - 1 end
	return a * 2 + 2
end
local function m3(a, ...)
	if a % 2 == 0 then return a, nil, ... end
end
v6 = v6 or 0
local v7, v8 = m3((select('#', m3(v6))))
local t56 = {[3] = -3, k2 = h2(3), nil, v7}
log(#t56, t56.k1, t56[2])
print(table.concat(Lg, '\n'))

--== READ2_BT_NUMERIC_2_SPLIT_0_GC0
-- BT: folding split numeric stores into a literal can change table length when the array has holes.
local LOG = {}
local function V(n)
    LOG[#LOG + 1] = tostring(n)
    if n == 3 then return nil, 99 end
    return n, 99
end
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = {x = V(11), h = function(u) return "h" .. tostring(u) end, [1] = V(1), [2] = V(2), off = V(12), kind = V(13), b = V(14)}
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = tostring(k) end
    print(#t, t[1], t[2], t[3], t.h(8), table.concat(keys, ","))
end
run(true, 1, nil, 3)
print(table.concat(LOG, ","))

--== READ2_BT_NUMERIC_3_SPLIT_0_GC1
local LOG = {}
local function V(n)
    LOG[#LOG + 1] = tostring(n)
    collectgarbage("collect")
    if n == 3 then return nil, 99 end
    return n, 99
end
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = {x = V(11), h = function(u) return "h" .. tostring(u) end, [1] = V(1), [2] = V(2), [3] = V(3), off = V(12), kind = V(13), b = V(14)}
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = tostring(k) end
    print(#t, t[1], t[2], t[3], t.h(8), table.concat(keys, ","))
end
run(true, 1, nil, 3)
print(table.concat(LOG, ","))

--== R26S_R063H_SUPERSET
-- R26 superset twin (rev_read2): O0g0 twin of R063h: `["k"]` as a statement (LOADK + SETTABLE at O0, like the item)
local function f(x)
	local t = {[1] = 7, [2] = nil, [3] = 3}
	t["k"] = x
	print(#t, t[1], t[2], t[3], t.k)
	t[5] = 5
	print(#t)
	local ks = {}
	for k in next, t do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ",")
end
print(f("v"))

--== CFS_COND_conditional_later_store
-- CG1b2: preserve table allocation sizes so length on sparse tables agrees after recompilation.
local function K(x) return x end
local function mk(c)
	local t = {}
	t.a = K(1)
	if c then
		t.b = K(2)
	end
	t.c = K(3)
	return t
end
local u = mk(false)
print(u.a, u.b, u.c)
local n = 0
for k, v in u do
	n += 1
end
print(n)

--== CFS_READ_before_store
local function K(x) return x end
local function mk()
	local t = {}
	t.a = K(1)
	local s = t.b
	t.b = K(2)
	return t, s
end
local u, s = mk()
print(s, u.a, u.b)

--== CFS_META_newindex_index_observe_each_store
local LOG = {}
local function K(x) return x end
local mt = {
	__newindex = function(t, k, v)
		table.insert(LOG, "new " .. tostring(k))
		rawset(t, k, v)
	end,
	__index = function(t, k)
		table.insert(LOG, "idx " .. tostring(k))
		return nil
	end,
}
local function mk()
	local t = {}
	t.a = K(1)
	setmetatable(t, mt)
	local _ = t.b
	t.b = K(2)
	local _ = t.c
	t.c = K(3)
	t.a = K(4)
	return t
end
local u = mk()
print(table.concat(LOG, ","), u.a, u.b, u.c)

--== CFS_NIL_runtime_nil_value_pairs_order
local function K(x) return x end
local function mk(v)
	local t = {}
	t.k1 = K(v)
	t.k2 = K(2)
	t.k3 = K(3)
	t.k4 = K(4)
	t.k5 = K(5)
	t.k6 = K(6)
	t.k7 = K(7)
	t.k8 = K(8)
	return t
end
local function mk2(v)
	local t = {}
	t.alpha = K(v)
	t.beta = K(v)
	t.gamma = K(3)
	t.delta = K(4)
	t.eps = K(5)
	t.zeta = K(6)
	t.eta = K(7)
	return t
end
local function mk3(v)
	local t = {}
	t.x = K(1)
	t.y = K(v)
	t.z = K(3)
	t.w = K(4)
	t.y = K(5)
	return t
end
for _, f in {mk, mk2, mk3} do
	for _, v in {nil, 1} do
		local u = f(v)
		local ks = {}
		for k, x in u do
			table.insert(ks, tostring(k) .. "=" .. tostring(x))
		end
		print(table.concat(ks, " "))
	end
end

--== CFS_ERR_store_errors_part_way
local function K(x) return x end
local function mk(f)
	local t = {}
	t.a = K(1)
	t.b = f()
	t.c = K(3)
	return t
end
print(pcall(mk, function() error("boom", 0) end))
local u = mk(function() return 2 end)
local ks = {}
for k, x in u do
	table.insert(ks, tostring(k) .. "=" .. tostring(x))
end
print(table.concat(ks, " "))

--== CGH_BRANCH_ONLY_LATER_STORE
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(c, n)
	local m = setmetatable({}, MTN)
	m.y = n
	m.g = n + 1
	if c then
		m.c = 65
		m.vel = n * 2
	else
		m.on = false
	end
	L(tostring(m.vel))
	m.tag = "t"
	return m
end
for _, c in {true, false} do
	print(keys(f(c, 3)))
end
print(table.concat(LOG, " "))

--== CGH_REASSIGNED_LOCAL_SYNTHETIC
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(v)
	local m = setmetatable({}, MTN)
	m.first = v
	local keep = m
	m = setmetatable({}, MTN)
	m.a = 1
	m.b = 2
	m.c = v
	m.d = 4
	m.e = 5
	return keep, m
end
local k, m = f("x")
print(keys(k))
print(keys(m))
print(table.concat(LOG, " "))

--== CGH_ARRAY_HINTS
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(c)
	local t = {}
	t.n = 0
	if c then
		t[1] = "a"
		t[2] = "b"
		t[3] = "c"
	end
	t.tag = c
	return t
end
for _, c in {true, false} do
	local t = f(c)
	print(#t, keys(t))
end

--== CGH_NIL_VALUES_ORDER
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(a, b, c)
	local m = setmetatable({}, MTN)
	L(tostring(m.q))
	m.pos = a
	m.off = b
	if c then
		m.x = nil
		m.kind = c
	end
	m.zz = a
	return m
end
print(keys(f(1, nil, 3)))
print(keys(f(nil, 2, nil)))
print(keys(f(nil, nil, "k")))
print(table.concat(LOG, " "))

--== CGH_STORE_ERRORS_PART_WAY
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTE = {__newindex = function(s, k, v) L("new." .. tostring(k)) if k == "boom" then error("boom!", 0) end rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local saved
local function f(c)
	local m = setmetatable({}, MTE)
	saved = m
	L(tostring(c))
	m.a = 1
	if c then
		m.boom = 2
	end
	m.b = 3
	return m
end
print(pcall(f, true))
print(keys(saved))
print(pcall(function() return keys(f(false)) end))
print(table.concat(LOG, " "))

--== CGH_PLAIN_EMPTY_READ_FIRST
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. (type(v) == "table" and "table" or tostring(v)) end return table.concat(o, ",") end
local function f(a)
	local t = {}
	local seen = t.y
	t.zz = a
	t.e = "s"
	t.on = 86
	t.hp = {a}
	t.name = tostring(seen)
	return t
end
print(keys(f(1)))
print(keys(f("w")))

--== CG_BOUNDARY_P190
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a190)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190))

--== CG_BOUNDARY_P191
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190, a191)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a191)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191))

--== CG_BOUNDARY_P192
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190, a191, a192)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a192)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192))

--== CG_BOUNDARY_P193
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190, a191, a192, a193)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a193)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193))

--== RU1P_01
-- U1e: retain unused function declarations without changing local scope or register pressure.
-- read1 U1b guard (planner hook H1): 60 never-called local functions in a source do-block (printed flattened, U1
-- prints them) before 150 locals used at the end; y1, y8, y15, y22, y29 appear later as FIELDS (t.y1, ...): v13b's
-- token safety net rejected the merged wrap of all 60 (U1 e999d319 at g1/g2: 211 active locals -> `Out of local
-- registers`); H1 wraps the groups between those five. bc92e7e8 prints none of the 60 functions (passes).
local t = {}
do
	local function y1(v) return v + 1 end
	local function y2(v) return v + 2 end
	local function y3(v) return v + 3 end
	local function y4(v) return v + 4 end
	local function y5(v) return v + 5 end
	local function y6(v) return v + 6 end
	local function y7(v) return v + 7 end
	local function y8(v) return v + 8 end
	local function y9(v) return v + 9 end
	local function y10(v) return v + 10 end
	local function y11(v) return v + 11 end
	local function y12(v) return v + 12 end
	local function y13(v) return v + 13 end
	local function y14(v) return v + 14 end
	local function y15(v) return v + 15 end
	local function y16(v) return v + 16 end
	local function y17(v) return v + 17 end
	local function y18(v) return v + 18 end
	local function y19(v) return v + 19 end
	local function y20(v) return v + 20 end
	local function y21(v) return v + 21 end
	local function y22(v) return v + 22 end
	local function y23(v) return v + 23 end
	local function y24(v) return v + 24 end
	local function y25(v) return v + 25 end
	local function y26(v) return v + 26 end
	local function y27(v) return v + 27 end
	local function y28(v) return v + 28 end
	local function y29(v) return v + 29 end
	local function y30(v) return v + 30 end
	local function x1(v) return v * 1 end
	local function x2(v) return v * 2 end
	local function x3(v) return v * 3 end
	local function x4(v) return v * 4 end
	local function x5(v) return v * 5 end
	local function x6(v) return v * 6 end
	local function x7(v) return v * 7 end
	local function x8(v) return v * 8 end
	local function x9(v) return v * 9 end
	local function x10(v) return v * 10 end
	local function x11(v) return v * 11 end
	local function x12(v) return v * 12 end
	local function x13(v) return v * 13 end
	local function x14(v) return v * 14 end
	local function x15(v) return v * 15 end
	local function x16(v) return v * 16 end
	local function x17(v) return v * 17 end
	local function x18(v) return v * 18 end
	local function x19(v) return v * 19 end
	local function x20(v) return v * 20 end
	local function x21(v) return v * 21 end
	local function x22(v) return v * 22 end
	local function x23(v) return v * 23 end
	local function x24(v) return v * 24 end
	local function x25(v) return v * 25 end
	local function x26(v) return v * 26 end
	local function x27(v) return v * 27 end
	local function x28(v) return v * 28 end
	local function x29(v) return v * 29 end
	local function x30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print(t.total, t.y1, t.y8, t.y15, t.y22, t.y29)

--== RU1P_02
-- read1 U1b guard: as RU1P_01 with the functions interleaved (y1, x1, y2, x2, ...): H1 splits the run at the five
-- groups whose names appear later (y1, y8, y15, y22, y29) and wraps the runs between them.
local t = {}
do
	local function y1(v) return v + 1 end
	local function x1(v) return v * 1 end
	local function y2(v) return v + 2 end
	local function x2(v) return v * 2 end
	local function y3(v) return v + 3 end
	local function x3(v) return v * 3 end
	local function y4(v) return v + 4 end
	local function x4(v) return v * 4 end
	local function y5(v) return v + 5 end
	local function x5(v) return v * 5 end
	local function y6(v) return v + 6 end
	local function x6(v) return v * 6 end
	local function y7(v) return v + 7 end
	local function x7(v) return v * 7 end
	local function y8(v) return v + 8 end
	local function x8(v) return v * 8 end
	local function y9(v) return v + 9 end
	local function x9(v) return v * 9 end
	local function y10(v) return v + 10 end
	local function x10(v) return v * 10 end
	local function y11(v) return v + 11 end
	local function x11(v) return v * 11 end
	local function y12(v) return v + 12 end
	local function x12(v) return v * 12 end
	local function y13(v) return v + 13 end
	local function x13(v) return v * 13 end
	local function y14(v) return v + 14 end
	local function x14(v) return v * 14 end
	local function y15(v) return v + 15 end
	local function x15(v) return v * 15 end
	local function y16(v) return v + 16 end
	local function x16(v) return v * 16 end
	local function y17(v) return v + 17 end
	local function x17(v) return v * 17 end
	local function y18(v) return v + 18 end
	local function x18(v) return v * 18 end
	local function y19(v) return v + 19 end
	local function x19(v) return v * 19 end
	local function y20(v) return v + 20 end
	local function x20(v) return v * 20 end
	local function y21(v) return v + 21 end
	local function x21(v) return v * 21 end
	local function y22(v) return v + 22 end
	local function x22(v) return v * 22 end
	local function y23(v) return v + 23 end
	local function x23(v) return v * 23 end
	local function y24(v) return v + 24 end
	local function x24(v) return v * 24 end
	local function y25(v) return v + 25 end
	local function x25(v) return v * 25 end
	local function y26(v) return v + 26 end
	local function x26(v) return v * 26 end
	local function y27(v) return v + 27 end
	local function x27(v) return v * 27 end
	local function y28(v) return v + 28 end
	local function x28(v) return v * 28 end
	local function y29(v) return v + 29 end
	local function x29(v) return v * 29 end
	local function y30(v) return v + 30 end
	local function x30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print(t.total, t.y1, t.y8, t.y15, t.y22, t.y29)

--== RU1P_03_method_names_and_constructor_keys
-- read1 U1c guard (review R1, precise token test): 60 never-called local functions in a source do-block, 150 locals
-- used later; the names reappear only as METHOD names (`function obj:m1()`, `obj:m1()`) and as CONSTRUCTOR KEYS on
-- one line (`{k1 = 1, k2 = 2, ...}`): not references, so the planner may wrap them (9e64d508: 213 locals at g1/g2)
local t = {}
do
	local function m1(v) return v + 1 end
	local function m2(v) return v + 2 end
	local function m3(v) return v + 3 end
	local function m4(v) return v + 4 end
	local function m5(v) return v + 5 end
	local function m6(v) return v + 6 end
	local function m7(v) return v + 7 end
	local function m8(v) return v + 8 end
	local function m9(v) return v + 9 end
	local function m10(v) return v + 10 end
	local function m11(v) return v + 11 end
	local function m12(v) return v + 12 end
	local function m13(v) return v + 13 end
	local function m14(v) return v + 14 end
	local function m15(v) return v + 15 end
	local function m16(v) return v + 16 end
	local function m17(v) return v + 17 end
	local function m18(v) return v + 18 end
	local function m19(v) return v + 19 end
	local function m20(v) return v + 20 end
	local function m21(v) return v + 21 end
	local function m22(v) return v + 22 end
	local function m23(v) return v + 23 end
	local function m24(v) return v + 24 end
	local function m25(v) return v + 25 end
	local function m26(v) return v + 26 end
	local function m27(v) return v + 27 end
	local function m28(v) return v + 28 end
	local function m29(v) return v + 29 end
	local function m30(v) return v + 30 end
	local function k1(v) return v * 1 end
	local function k2(v) return v * 2 end
	local function k3(v) return v * 3 end
	local function k4(v) return v * 4 end
	local function k5(v) return v * 5 end
	local function k6(v) return v * 6 end
	local function k7(v) return v * 7 end
	local function k8(v) return v * 8 end
	local function k9(v) return v * 9 end
	local function k10(v) return v * 10 end
	local function k11(v) return v * 11 end
	local function k12(v) return v * 12 end
	local function k13(v) return v * 13 end
	local function k14(v) return v * 14 end
	local function k15(v) return v * 15 end
	local function k16(v) return v * 16 end
	local function k17(v) return v * 17 end
	local function k18(v) return v * 18 end
	local function k19(v) return v * 19 end
	local function k20(v) return v * 20 end
	local function k21(v) return v * 21 end
	local function k22(v) return v * 22 end
	local function k23(v) return v * 23 end
	local function k24(v) return v * 24 end
	local function k25(v) return v * 25 end
	local function k26(v) return v * 26 end
	local function k27(v) return v * 27 end
	local function k28(v) return v * 28 end
	local function k29(v) return v * 29 end
	local function k30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
local obj = {}
function obj:m1() return 1 end
function obj:m2() return 2 end
function obj:m3() return 3 end
function obj:m4() return 4 end
function obj:m5() return 5 end
function obj:m6() return 6 end
function obj:m7() return 7 end
function obj:m8() return 8 end
function obj:m9() return 9 end
function obj:m10() return 10 end
function obj:m11() return 11 end
function obj:m12() return 12 end
function obj:m13() return 13 end
function obj:m14() return 14 end
function obj:m15() return 15 end
function obj:m16() return 16 end
function obj:m17() return 17 end
function obj:m18() return 18 end
function obj:m19() return 19 end
function obj:m20() return 20 end
function obj:m21() return 21 end
function obj:m22() return 22 end
function obj:m23() return 23 end
function obj:m24() return 24 end
function obj:m25() return 25 end
function obj:m26() return 26 end
function obj:m27() return 27 end
function obj:m28() return 28 end
function obj:m29() return 29 end
function obj:m30() return 30 end
local keys = {k1 = 1, k2 = 2, k3 = 3, k4 = 4, k5 = 5, k6 = 6, k7 = 7, k8 = 8, k9 = 9, k10 = 10, k11 = 11, k12 = 12, k13 = 13, k14 = 14, k15 = 15, k16 = 16, k17 = 17, k18 = 18, k19 = 19, k20 = 20, k21 = 21, k22 = 22, k23 = 23, k24 = 24, k25 = 25, k26 = 26, k27 = 27, k28 = 28, k29 = 29, k30 = 30}
print(t.total, obj:m1(), obj:m30(), keys.k1, keys.k30)

--== RU1P_04_multiline_constructor_keys
-- read1 U1c guard: as RU1P_03 but the names k1..k30 reappear only as keys of a constructor passed to a call, which
-- the printer prints over several lines (one entry of the output): keys inside the braces are no references
local t = {}
do
	local function m1(v) return v + 1 end
	local function m2(v) return v + 2 end
	local function m3(v) return v + 3 end
	local function m4(v) return v + 4 end
	local function m5(v) return v + 5 end
	local function m6(v) return v + 6 end
	local function m7(v) return v + 7 end
	local function m8(v) return v + 8 end
	local function m9(v) return v + 9 end
	local function m10(v) return v + 10 end
	local function m11(v) return v + 11 end
	local function m12(v) return v + 12 end
	local function m13(v) return v + 13 end
	local function m14(v) return v + 14 end
	local function m15(v) return v + 15 end
	local function m16(v) return v + 16 end
	local function m17(v) return v + 17 end
	local function m18(v) return v + 18 end
	local function m19(v) return v + 19 end
	local function m20(v) return v + 20 end
	local function m21(v) return v + 21 end
	local function m22(v) return v + 22 end
	local function m23(v) return v + 23 end
	local function m24(v) return v + 24 end
	local function m25(v) return v + 25 end
	local function m26(v) return v + 26 end
	local function m27(v) return v + 27 end
	local function m28(v) return v + 28 end
	local function m29(v) return v + 29 end
	local function m30(v) return v + 30 end
	local function k1(v) return v * 1 end
	local function k2(v) return v * 2 end
	local function k3(v) return v * 3 end
	local function k4(v) return v * 4 end
	local function k5(v) return v * 5 end
	local function k6(v) return v * 6 end
	local function k7(v) return v * 7 end
	local function k8(v) return v * 8 end
	local function k9(v) return v * 9 end
	local function k10(v) return v * 10 end
	local function k11(v) return v * 11 end
	local function k12(v) return v * 12 end
	local function k13(v) return v * 13 end
	local function k14(v) return v * 14 end
	local function k15(v) return v * 15 end
	local function k16(v) return v * 16 end
	local function k17(v) return v * 17 end
	local function k18(v) return v * 18 end
	local function k19(v) return v * 19 end
	local function k20(v) return v * 20 end
	local function k21(v) return v * 21 end
	local function k22(v) return v * 22 end
	local function k23(v) return v * 23 end
	local function k24(v) return v * 24 end
	local function k25(v) return v * 25 end
	local function k26(v) return v * 26 end
	local function k27(v) return v * 27 end
	local function k28(v) return v * 28 end
	local function k29(v) return v * 29 end
	local function k30(v) return v * 30 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
local function count(x) local n = 0 for _ in pairs(x) do n += 1 end return n end
print(t.total, count({k1 = a1 * 2, k2 = a2 * 2, k3 = a3 * 2, k4 = a4 * 2, k5 = a5 * 2, k6 = a6 * 2, k7 = a7 * 2, k8 = a8 * 2, k9 = a9 * 2, k10 = a10 * 2, k11 = a11 * 2, k12 = a12 * 2, k13 = a13 * 2, k14 = a14 * 2, k15 = a15 * 2, k16 = a16 * 2, k17 = a17 * 2, k18 = a18 * 2, k19 = a19 * 2, k20 = a20 * 2, k21 = a21 * 2, k22 = a22 * 2, k23 = a23 * 2, k24 = a24 * 2, k25 = a25 * 2, k26 = a26 * 2, k27 = a27 * 2, k28 = a28 * 2, k29 = a29 * 2, k30 = a30 * 2}), count({m1 = a1 + 1, m2 = a2 + 1, m3 = a3 + 1, m4 = a4 + 1, m5 = a5 + 1, m6 = a6 + 1, m7 = a7 + 1, m8 = a8 + 1, m9 = a9 + 1, m10 = a10 + 1, m11 = a11 + 1, m12 = a12 + 1, m13 = a13 + 1, m14 = a14 + 1, m15 = a15 + 1, m16 = a16 + 1, m17 = a17 + 1, m18 = a18 + 1, m19 = a19 + 1, m20 = a20 + 1, m21 = a21 + 1, m22 = a22 + 1, m23 = a23 + 1, m24 = a24 + 1, m25 = a25 + 1, m26 = a26 + 1, m27 = a27 + 1, m28 = a28 + 1, m29 = a29 + 1, m30 = a30 + 1}))

--== RU1P_05_rev_string_margin
-- read1 U1d guard = rev_read1's R1 witness tasks/rev_read1/out/U1_R1_string_margin.luau (sha256 4984645426e0c70f..., program verbatim): 112
-- never-called local functions, 96 live locals; the names reappear only inside quoted strings
-- (`print("parked1")`). RDB1 passes 9/9 in every mode (lead); U1c c27b1183 does not (lexical net)
-- Unused functions have closed lifetimes; later matching tokens are not references to them.
local record = {0}
do
	local function parked1(value) return value + 1 end
	local function parked2(value) return value + 2 end
	local function parked3(value) return value + 3 end
	local function parked4(value) return value + 4 end
	local function parked5(value) return value + 5 end
	local function parked6(value) return value + 6 end
	local function parked7(value) return value + 7 end
	local function parked8(value) return value + 8 end
	local function parked9(value) return value + 9 end
	local function parked10(value) return value + 10 end
	local function parked11(value) return value + 11 end
	local function parked12(value) return value + 12 end
	local function parked13(value) return value + 13 end
	local function parked14(value) return value + 14 end
	local function parked15(value) return value + 15 end
	local function parked16(value) return value + 16 end
	local function parked17(value) return value + 17 end
	local function parked18(value) return value + 18 end
	local function parked19(value) return value + 19 end
	local function parked20(value) return value + 20 end
	local function parked21(value) return value + 21 end
	local function parked22(value) return value + 22 end
	local function parked23(value) return value + 23 end
	local function parked24(value) return value + 24 end
	local function parked25(value) return value + 25 end
	local function parked26(value) return value + 26 end
	local function parked27(value) return value + 27 end
	local function parked28(value) return value + 28 end
	local function parked29(value) return value + 29 end
	local function parked30(value) return value + 30 end
	local function parked31(value) return value + 31 end
	local function parked32(value) return value + 32 end
	local function parked33(value) return value + 33 end
	local function parked34(value) return value + 34 end
	local function parked35(value) return value + 35 end
	local function parked36(value) return value + 36 end
	local function parked37(value) return value + 37 end
	local function parked38(value) return value + 38 end
	local function parked39(value) return value + 39 end
	local function parked40(value) return value + 40 end
	local function parked41(value) return value + 41 end
	local function parked42(value) return value + 42 end
	local function parked43(value) return value + 43 end
	local function parked44(value) return value + 44 end
	local function parked45(value) return value + 45 end
	local function parked46(value) return value + 46 end
	local function parked47(value) return value + 47 end
	local function parked48(value) return value + 48 end
	local function parked49(value) return value + 49 end
	local function parked50(value) return value + 50 end
	local function parked51(value) return value + 51 end
	local function parked52(value) return value + 52 end
	local function parked53(value) return value + 53 end
	local function parked54(value) return value + 54 end
	local function parked55(value) return value + 55 end
	local function parked56(value) return value + 56 end
	local function parked57(value) return value + 57 end
	local function parked58(value) return value + 58 end
	local function parked59(value) return value + 59 end
	local function parked60(value) return value + 60 end
	local function parked61(value) return value + 61 end
	local function parked62(value) return value + 62 end
	local function parked63(value) return value + 63 end
	local function parked64(value) return value + 64 end
	local function parked65(value) return value + 65 end
	local function parked66(value) return value + 66 end
	local function parked67(value) return value + 67 end
	local function parked68(value) return value + 68 end
	local function parked69(value) return value + 69 end
	local function parked70(value) return value + 70 end
	local function parked71(value) return value + 71 end
	local function parked72(value) return value + 72 end
	local function parked73(value) return value + 73 end
	local function parked74(value) return value + 74 end
	local function parked75(value) return value + 75 end
	local function parked76(value) return value + 76 end
	local function parked77(value) return value + 77 end
	local function parked78(value) return value + 78 end
	local function parked79(value) return value + 79 end
	local function parked80(value) return value + 80 end
	local function parked81(value) return value + 81 end
	local function parked82(value) return value + 82 end
	local function parked83(value) return value + 83 end
	local function parked84(value) return value + 84 end
	local function parked85(value) return value + 85 end
	local function parked86(value) return value + 86 end
	local function parked87(value) return value + 87 end
	local function parked88(value) return value + 88 end
	local function parked89(value) return value + 89 end
	local function parked90(value) return value + 90 end
	local function parked91(value) return value + 91 end
	local function parked92(value) return value + 92 end
	local function parked93(value) return value + 93 end
	local function parked94(value) return value + 94 end
	local function parked95(value) return value + 95 end
	local function parked96(value) return value + 96 end
	local function parked97(value) return value + 97 end
	local function parked98(value) return value + 98 end
	local function parked99(value) return value + 99 end
	local function parked100(value) return value + 100 end
	local function parked101(value) return value + 101 end
	local function parked102(value) return value + 102 end
	local function parked103(value) return value + 103 end
	local function parked104(value) return value + 104 end
	local function parked105(value) return value + 105 end
	local function parked106(value) return value + 106 end
	local function parked107(value) return value + 107 end
	local function parked108(value) return value + 108 end
	local function parked109(value) return value + 109 end
	local function parked110(value) return value + 110 end
	local function parked111(value) return value + 111 end
	local function parked112(value) return value + 112 end
end
local live1 = record[1] + 1
local live2 = record[1] + 2
local live3 = record[1] + 3
local live4 = record[1] + 4
local live5 = record[1] + 5
local live6 = record[1] + 6
local live7 = record[1] + 7
local live8 = record[1] + 8
local live9 = record[1] + 9
local live10 = record[1] + 10
local live11 = record[1] + 11
local live12 = record[1] + 12
local live13 = record[1] + 13
local live14 = record[1] + 14
local live15 = record[1] + 15
local live16 = record[1] + 16
local live17 = record[1] + 17
local live18 = record[1] + 18
local live19 = record[1] + 19
local live20 = record[1] + 20
local live21 = record[1] + 21
local live22 = record[1] + 22
local live23 = record[1] + 23
local live24 = record[1] + 24
local live25 = record[1] + 25
local live26 = record[1] + 26
local live27 = record[1] + 27
local live28 = record[1] + 28
local live29 = record[1] + 29
local live30 = record[1] + 30
local live31 = record[1] + 31
local live32 = record[1] + 32
local live33 = record[1] + 33
local live34 = record[1] + 34
local live35 = record[1] + 35
local live36 = record[1] + 36
local live37 = record[1] + 37
local live38 = record[1] + 38
local live39 = record[1] + 39
local live40 = record[1] + 40
local live41 = record[1] + 41
local live42 = record[1] + 42
local live43 = record[1] + 43
local live44 = record[1] + 44
local live45 = record[1] + 45
local live46 = record[1] + 46
local live47 = record[1] + 47
local live48 = record[1] + 48
local live49 = record[1] + 49
local live50 = record[1] + 50
local live51 = record[1] + 51
local live52 = record[1] + 52
local live53 = record[1] + 53
local live54 = record[1] + 54
local live55 = record[1] + 55
local live56 = record[1] + 56
local live57 = record[1] + 57
local live58 = record[1] + 58
local live59 = record[1] + 59
local live60 = record[1] + 60
local live61 = record[1] + 61
local live62 = record[1] + 62
local live63 = record[1] + 63
local live64 = record[1] + 64
local live65 = record[1] + 65
local live66 = record[1] + 66
local live67 = record[1] + 67
local live68 = record[1] + 68
local live69 = record[1] + 69
local live70 = record[1] + 70
local live71 = record[1] + 71
local live72 = record[1] + 72
local live73 = record[1] + 73
local live74 = record[1] + 74
local live75 = record[1] + 75
local live76 = record[1] + 76
local live77 = record[1] + 77
local live78 = record[1] + 78
local live79 = record[1] + 79
local live80 = record[1] + 80
local live81 = record[1] + 81
local live82 = record[1] + 82
local live83 = record[1] + 83
local live84 = record[1] + 84
local live85 = record[1] + 85
local live86 = record[1] + 86
local live87 = record[1] + 87
local live88 = record[1] + 88
local live89 = record[1] + 89
local live90 = record[1] + 90
local live91 = record[1] + 91
local live92 = record[1] + 92
local live93 = record[1] + 93
local live94 = record[1] + 94
local live95 = record[1] + 95
local live96 = record[1] + 96
record[1] += live1
record[1] += live2
record[1] += live3
record[1] += live4
record[1] += live5
record[1] += live6
record[1] += live7
record[1] += live8
record[1] += live9
record[1] += live10
record[1] += live11
record[1] += live12
record[1] += live13
record[1] += live14
record[1] += live15
record[1] += live16
record[1] += live17
record[1] += live18
record[1] += live19
record[1] += live20
record[1] += live21
record[1] += live22
record[1] += live23
record[1] += live24
record[1] += live25
record[1] += live26
record[1] += live27
record[1] += live28
record[1] += live29
record[1] += live30
record[1] += live31
record[1] += live32
record[1] += live33
record[1] += live34
record[1] += live35
record[1] += live36
record[1] += live37
record[1] += live38
record[1] += live39
record[1] += live40
record[1] += live41
record[1] += live42
record[1] += live43
record[1] += live44
record[1] += live45
record[1] += live46
record[1] += live47
record[1] += live48
record[1] += live49
record[1] += live50
record[1] += live51
record[1] += live52
record[1] += live53
record[1] += live54
record[1] += live55
record[1] += live56
record[1] += live57
record[1] += live58
record[1] += live59
record[1] += live60
record[1] += live61
record[1] += live62
record[1] += live63
record[1] += live64
record[1] += live65
record[1] += live66
record[1] += live67
record[1] += live68
record[1] += live69
record[1] += live70
record[1] += live71
record[1] += live72
record[1] += live73
record[1] += live74
record[1] += live75
record[1] += live76
record[1] += live77
record[1] += live78
record[1] += live79
record[1] += live80
record[1] += live81
record[1] += live82
record[1] += live83
record[1] += live84
record[1] += live85
record[1] += live86
record[1] += live87
record[1] += live88
record[1] += live89
record[1] += live90
record[1] += live91
record[1] += live92
record[1] += live93
record[1] += live94
record[1] += live95
record[1] += live96
print("parked1")
print("parked2")
print("parked3")
print("parked4")
print("parked5")
print("parked6")
print("parked7")
print("parked8")
print("parked9")
print("parked10")
print("parked11")
print("parked12")
print("parked13")
print("parked14")
print("parked15")
print("parked16")
print("parked17")
print("parked18")
print("parked19")
print("parked20")
print("parked21")
print("parked22")
print("parked23")
print("parked24")
print("parked25")
print("parked26")
print("parked27")
print("parked28")
print("parked29")
print("parked30")
print("parked31")
print("parked32")
print("parked33")
print("parked34")
print("parked35")
print("parked36")
print("parked37")
print("parked38")
print("parked39")
print("parked40")
print("parked41")
print("parked42")
print("parked43")
print("parked44")
print("parked45")
print("parked46")
print("parked47")
print("parked48")
print("parked49")
print("parked50")
print("parked51")
print("parked52")
print("parked53")
print("parked54")
print("parked55")
print("parked56")
print("parked57")
print("parked58")
print("parked59")
print("parked60")
print("parked61")
print("parked62")
print("parked63")
print("parked64")
print("parked65")
print("parked66")
print("parked67")
print("parked68")
print("parked69")
print("parked70")
print("parked71")
print("parked72")
print("parked73")
print("parked74")
print("parked75")
print("parked76")
print("parked77")
print("parked78")
print("parked79")
print("parked80")
print("parked81")
print("parked82")
print("parked83")
print("parked84")
print("parked85")
print("parked86")
print("parked87")
print("parked88")
print("parked89")
print("parked90")
print("parked91")
print("parked92")
print("parked93")
print("parked94")
print("parked95")
print("parked96")
print("parked97")
print("parked98")
print("parked99")
print("parked100")
print("parked101")
print("parked102")
print("parked103")
print("parked104")
print("parked105")
print("parked106")
print("parked107")
print("parked108")
print("parked109")
print("parked110")
print("parked111")
print("parked112")
print("sum", record[1])

--== RU1P_06_names_in_interpolated_string_text
-- read1 U1d guard: 60 never-called local functions in a source do-block, 150 locals used later; the names
-- reappear only as TEXT of interpolated strings, whose {expr} parts read live locals (`p1 {a1}`)
local t = {total = 0}
do
	local function p1(v) return v + 1 end
	local function p2(v) return v + 2 end
	local function p3(v) return v + 3 end
	local function p4(v) return v + 4 end
	local function p5(v) return v + 5 end
	local function p6(v) return v + 6 end
	local function p7(v) return v + 7 end
	local function p8(v) return v + 8 end
	local function p9(v) return v + 9 end
	local function p10(v) return v + 10 end
	local function p11(v) return v + 11 end
	local function p12(v) return v + 12 end
	local function p13(v) return v + 13 end
	local function p14(v) return v + 14 end
	local function p15(v) return v + 15 end
	local function p16(v) return v + 16 end
	local function p17(v) return v + 17 end
	local function p18(v) return v + 18 end
	local function p19(v) return v + 19 end
	local function p20(v) return v + 20 end
	local function p21(v) return v + 21 end
	local function p22(v) return v + 22 end
	local function p23(v) return v + 23 end
	local function p24(v) return v + 24 end
	local function p25(v) return v + 25 end
	local function p26(v) return v + 26 end
	local function p27(v) return v + 27 end
	local function p28(v) return v + 28 end
	local function p29(v) return v + 29 end
	local function p30(v) return v + 30 end
	local function p31(v) return v + 31 end
	local function p32(v) return v + 32 end
	local function p33(v) return v + 33 end
	local function p34(v) return v + 34 end
	local function p35(v) return v + 35 end
	local function p36(v) return v + 36 end
	local function p37(v) return v + 37 end
	local function p38(v) return v + 38 end
	local function p39(v) return v + 39 end
	local function p40(v) return v + 40 end
	local function p41(v) return v + 41 end
	local function p42(v) return v + 42 end
	local function p43(v) return v + 43 end
	local function p44(v) return v + 44 end
	local function p45(v) return v + 45 end
	local function p46(v) return v + 46 end
	local function p47(v) return v + 47 end
	local function p48(v) return v + 48 end
	local function p49(v) return v + 49 end
	local function p50(v) return v + 50 end
	local function p51(v) return v + 51 end
	local function p52(v) return v + 52 end
	local function p53(v) return v + 53 end
	local function p54(v) return v + 54 end
	local function p55(v) return v + 55 end
	local function p56(v) return v + 56 end
	local function p57(v) return v + 57 end
	local function p58(v) return v + 58 end
	local function p59(v) return v + 59 end
	local function p60(v) return v + 60 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print(`p1 {a1}`)
print(`p2 {a2}`)
print(`p3 {a3}`)
print(`p4 {a4}`)
print(`p5 {a5}`)
print(`p6 {a6}`)
print(`p7 {a7}`)
print(`p8 {a8}`)
print(`p9 {a9}`)
print(`p10 {a10}`)
print(`p11 {a11}`)
print(`p12 {a12}`)
print(`p13 {a13}`)
print(`p14 {a14}`)
print(`p15 {a15}`)
print(`p16 {a16}`)
print(`p17 {a17}`)
print(`p18 {a18}`)
print(`p19 {a19}`)
print(`p20 {a20}`)
print(`p21 {a21}`)
print(`p22 {a22}`)
print(`p23 {a23}`)
print(`p24 {a24}`)
print(`p25 {a25}`)
print(`p26 {a26}`)
print(`p27 {a27}`)
print(`p28 {a28}`)
print(`p29 {a29}`)
print(`p30 {a30}`)
print(`p31 {a31}`)
print(`p32 {a32}`)
print(`p33 {a33}`)
print(`p34 {a34}`)
print(`p35 {a35}`)
print(`p36 {a36}`)
print(`p37 {a37}`)
print(`p38 {a38}`)
print(`p39 {a39}`)
print(`p40 {a40}`)
print(`p41 {a41}`)
print(`p42 {a42}`)
print(`p43 {a43}`)
print(`p44 {a44}`)
print(`p45 {a45}`)
print(`p46 {a46}`)
print(`p47 {a47}`)
print(`p48 {a48}`)
print(`p49 {a49}`)
print(`p50 {a50}`)
print(`p51 {a51}`)
print(`p52 {a52}`)
print(`p53 {a53}`)
print(`p54 {a54}`)
print(`p55 {a55}`)
print(`p56 {a56}`)
print(`p57 {a57}`)
print(`p58 {a58}`)
print(`p59 {a59}`)
print(`p60 {a60}`)
print(t.total)

--== RU1P_07_names_in_long_strings
-- read1 U1d guard: as RU1P_06, the names reappear only inside long strings (`[[p1]]`, `[=[p2]=]`,
-- `[==[ p3 ]] p3 ]==]`, multi-line)
local t = {total = 0}
do
	local function p1(v) return v + 1 end
	local function p2(v) return v + 2 end
	local function p3(v) return v + 3 end
	local function p4(v) return v + 4 end
	local function p5(v) return v + 5 end
	local function p6(v) return v + 6 end
	local function p7(v) return v + 7 end
	local function p8(v) return v + 8 end
	local function p9(v) return v + 9 end
	local function p10(v) return v + 10 end
	local function p11(v) return v + 11 end
	local function p12(v) return v + 12 end
	local function p13(v) return v + 13 end
	local function p14(v) return v + 14 end
	local function p15(v) return v + 15 end
	local function p16(v) return v + 16 end
	local function p17(v) return v + 17 end
	local function p18(v) return v + 18 end
	local function p19(v) return v + 19 end
	local function p20(v) return v + 20 end
	local function p21(v) return v + 21 end
	local function p22(v) return v + 22 end
	local function p23(v) return v + 23 end
	local function p24(v) return v + 24 end
	local function p25(v) return v + 25 end
	local function p26(v) return v + 26 end
	local function p27(v) return v + 27 end
	local function p28(v) return v + 28 end
	local function p29(v) return v + 29 end
	local function p30(v) return v + 30 end
	local function p31(v) return v + 31 end
	local function p32(v) return v + 32 end
	local function p33(v) return v + 33 end
	local function p34(v) return v + 34 end
	local function p35(v) return v + 35 end
	local function p36(v) return v + 36 end
	local function p37(v) return v + 37 end
	local function p38(v) return v + 38 end
	local function p39(v) return v + 39 end
	local function p40(v) return v + 40 end
	local function p41(v) return v + 41 end
	local function p42(v) return v + 42 end
	local function p43(v) return v + 43 end
	local function p44(v) return v + 44 end
	local function p45(v) return v + 45 end
	local function p46(v) return v + 46 end
	local function p47(v) return v + 47 end
	local function p48(v) return v + 48 end
	local function p49(v) return v + 49 end
	local function p50(v) return v + 50 end
	local function p51(v) return v + 51 end
	local function p52(v) return v + 52 end
	local function p53(v) return v + 53 end
	local function p54(v) return v + 54 end
	local function p55(v) return v + 55 end
	local function p56(v) return v + 56 end
	local function p57(v) return v + 57 end
	local function p58(v) return v + 58 end
	local function p59(v) return v + 59 end
	local function p60(v) return v + 60 end
end
local a1 = #t + 1
local a2 = #t + 2
local a3 = #t + 3
local a4 = #t + 4
local a5 = #t + 5
local a6 = #t + 6
local a7 = #t + 7
local a8 = #t + 8
local a9 = #t + 9
local a10 = #t + 10
local a11 = #t + 11
local a12 = #t + 12
local a13 = #t + 13
local a14 = #t + 14
local a15 = #t + 15
local a16 = #t + 16
local a17 = #t + 17
local a18 = #t + 18
local a19 = #t + 19
local a20 = #t + 20
local a21 = #t + 21
local a22 = #t + 22
local a23 = #t + 23
local a24 = #t + 24
local a25 = #t + 25
local a26 = #t + 26
local a27 = #t + 27
local a28 = #t + 28
local a29 = #t + 29
local a30 = #t + 30
local a31 = #t + 31
local a32 = #t + 32
local a33 = #t + 33
local a34 = #t + 34
local a35 = #t + 35
local a36 = #t + 36
local a37 = #t + 37
local a38 = #t + 38
local a39 = #t + 39
local a40 = #t + 40
local a41 = #t + 41
local a42 = #t + 42
local a43 = #t + 43
local a44 = #t + 44
local a45 = #t + 45
local a46 = #t + 46
local a47 = #t + 47
local a48 = #t + 48
local a49 = #t + 49
local a50 = #t + 50
local a51 = #t + 51
local a52 = #t + 52
local a53 = #t + 53
local a54 = #t + 54
local a55 = #t + 55
local a56 = #t + 56
local a57 = #t + 57
local a58 = #t + 58
local a59 = #t + 59
local a60 = #t + 60
local a61 = #t + 61
local a62 = #t + 62
local a63 = #t + 63
local a64 = #t + 64
local a65 = #t + 65
local a66 = #t + 66
local a67 = #t + 67
local a68 = #t + 68
local a69 = #t + 69
local a70 = #t + 70
local a71 = #t + 71
local a72 = #t + 72
local a73 = #t + 73
local a74 = #t + 74
local a75 = #t + 75
local a76 = #t + 76
local a77 = #t + 77
local a78 = #t + 78
local a79 = #t + 79
local a80 = #t + 80
local a81 = #t + 81
local a82 = #t + 82
local a83 = #t + 83
local a84 = #t + 84
local a85 = #t + 85
local a86 = #t + 86
local a87 = #t + 87
local a88 = #t + 88
local a89 = #t + 89
local a90 = #t + 90
local a91 = #t + 91
local a92 = #t + 92
local a93 = #t + 93
local a94 = #t + 94
local a95 = #t + 95
local a96 = #t + 96
local a97 = #t + 97
local a98 = #t + 98
local a99 = #t + 99
local a100 = #t + 100
local a101 = #t + 101
local a102 = #t + 102
local a103 = #t + 103
local a104 = #t + 104
local a105 = #t + 105
local a106 = #t + 106
local a107 = #t + 107
local a108 = #t + 108
local a109 = #t + 109
local a110 = #t + 110
local a111 = #t + 111
local a112 = #t + 112
local a113 = #t + 113
local a114 = #t + 114
local a115 = #t + 115
local a116 = #t + 116
local a117 = #t + 117
local a118 = #t + 118
local a119 = #t + 119
local a120 = #t + 120
local a121 = #t + 121
local a122 = #t + 122
local a123 = #t + 123
local a124 = #t + 124
local a125 = #t + 125
local a126 = #t + 126
local a127 = #t + 127
local a128 = #t + 128
local a129 = #t + 129
local a130 = #t + 130
local a131 = #t + 131
local a132 = #t + 132
local a133 = #t + 133
local a134 = #t + 134
local a135 = #t + 135
local a136 = #t + 136
local a137 = #t + 137
local a138 = #t + 138
local a139 = #t + 139
local a140 = #t + 140
local a141 = #t + 141
local a142 = #t + 142
local a143 = #t + 143
local a144 = #t + 144
local a145 = #t + 145
local a146 = #t + 146
local a147 = #t + 147
local a148 = #t + 148
local a149 = #t + 149
local a150 = #t + 150
t.total = 0
t.total += a1
t.total += a2
t.total += a3
t.total += a4
t.total += a5
t.total += a6
t.total += a7
t.total += a8
t.total += a9
t.total += a10
t.total += a11
t.total += a12
t.total += a13
t.total += a14
t.total += a15
t.total += a16
t.total += a17
t.total += a18
t.total += a19
t.total += a20
t.total += a21
t.total += a22
t.total += a23
t.total += a24
t.total += a25
t.total += a26
t.total += a27
t.total += a28
t.total += a29
t.total += a30
t.total += a31
t.total += a32
t.total += a33
t.total += a34
t.total += a35
t.total += a36
t.total += a37
t.total += a38
t.total += a39
t.total += a40
t.total += a41
t.total += a42
t.total += a43
t.total += a44
t.total += a45
t.total += a46
t.total += a47
t.total += a48
t.total += a49
t.total += a50
t.total += a51
t.total += a52
t.total += a53
t.total += a54
t.total += a55
t.total += a56
t.total += a57
t.total += a58
t.total += a59
t.total += a60
t.total += a61
t.total += a62
t.total += a63
t.total += a64
t.total += a65
t.total += a66
t.total += a67
t.total += a68
t.total += a69
t.total += a70
t.total += a71
t.total += a72
t.total += a73
t.total += a74
t.total += a75
t.total += a76
t.total += a77
t.total += a78
t.total += a79
t.total += a80
t.total += a81
t.total += a82
t.total += a83
t.total += a84
t.total += a85
t.total += a86
t.total += a87
t.total += a88
t.total += a89
t.total += a90
t.total += a91
t.total += a92
t.total += a93
t.total += a94
t.total += a95
t.total += a96
t.total += a97
t.total += a98
t.total += a99
t.total += a100
t.total += a101
t.total += a102
t.total += a103
t.total += a104
t.total += a105
t.total += a106
t.total += a107
t.total += a108
t.total += a109
t.total += a110
t.total += a111
t.total += a112
t.total += a113
t.total += a114
t.total += a115
t.total += a116
t.total += a117
t.total += a118
t.total += a119
t.total += a120
t.total += a121
t.total += a122
t.total += a123
t.total += a124
t.total += a125
t.total += a126
t.total += a127
t.total += a128
t.total += a129
t.total += a130
t.total += a131
t.total += a132
t.total += a133
t.total += a134
t.total += a135
t.total += a136
t.total += a137
t.total += a138
t.total += a139
t.total += a140
t.total += a141
t.total += a142
t.total += a143
t.total += a144
t.total += a145
t.total += a146
t.total += a147
t.total += a148
t.total += a149
t.total += a150
print([=[p1]=], a1)
print([==[ p2 ]] p2 ]==], a2)
print([[
p3
]], a3)
print([[p4]], a4)
print([=[p5]=], a5)
print([==[ p6 ]] p6 ]==], a6)
print([[
p7
]], a7)
print([[p8]], a8)
print([=[p9]=], a9)
print([==[ p10 ]] p10 ]==], a10)
print([[
p11
]], a11)
print([[p12]], a12)
print([=[p13]=], a13)
print([==[ p14 ]] p14 ]==], a14)
print([[
p15
]], a15)
print([[p16]], a16)
print([=[p17]=], a17)
print([==[ p18 ]] p18 ]==], a18)
print([[
p19
]], a19)
print([[p20]], a20)
print([=[p21]=], a21)
print([==[ p22 ]] p22 ]==], a22)
print([[
p23
]], a23)
print([[p24]], a24)
print([=[p25]=], a25)
print([==[ p26 ]] p26 ]==], a26)
print([[
p27
]], a27)
print([[p28]], a28)
print([=[p29]=], a29)
print([==[ p30 ]] p30 ]==], a30)
print([[
p31
]], a31)
print([[p32]], a32)
print([=[p33]=], a33)
print([==[ p34 ]] p34 ]==], a34)
print([[
p35
]], a35)
print([[p36]], a36)
print([=[p37]=], a37)
print([==[ p38 ]] p38 ]==], a38)
print([[
p39
]], a39)
print([[p40]], a40)
print([=[p41]=], a41)
print([==[ p42 ]] p42 ]==], a42)
print([[
p43
]], a43)
print([[p44]], a44)
print([=[p45]=], a45)
print([==[ p46 ]] p46 ]==], a46)
print([[
p47
]], a47)
print([[p48]], a48)
print([=[p49]=], a49)
print([==[ p50 ]] p50 ]==], a50)
print([[
p51
]], a51)
print([[p52]], a52)
print([=[p53]=], a53)
print([==[ p54 ]] p54 ]==], a54)
print([[
p55
]], a55)
print([[p56]], a56)
print([=[p57]=], a57)
print([==[ p58 ]] p58 ]==], a58)
print([[
p59
]], a59)
print([[p60]], a60)
print(t.total)

--== RU1P_08_binding_references_keep_locals
-- read1 U1d guard (correctness of binding-based wraps): the block declares > 120 locals, so wrapScopes wraps
-- every closed group; ref1..ref12 are read only near the end, through an interpolation expression, a
-- method-call object, a closure (by value and by reference), a constructor value and key, a compound and a
-- multiple assignment, a loop bound, a condition, `..` and a call argument. Wrapping any of them away would
-- turn the later read into a global (nil)
local t = {total = 0}
local D = {3, 4, "str"}
local ref1 = D[1] + 1
do
	local function parked1(v) return v .. 1 end
end
local f1_1 = #t + 101
t.total += f1_1
local f1_2 = #t + 102
t.total += f1_2
local f1_3 = #t + 103
t.total += f1_3
local f1_4 = #t + 104
t.total += f1_4
local f1_5 = #t + 105
t.total += f1_5
local f1_6 = #t + 106
t.total += f1_6
local f1_7 = #t + 107
t.total += f1_7
local f1_8 = #t + 108
t.total += f1_8
local f1_9 = #t + 109
t.total += f1_9
local f1_10 = #t + 110
t.total += f1_10
local f1_11 = #t + 111
t.total += f1_11
local ref2 = D[3] .. "x"
do
	local function parked2(v) return v .. 2 end
end
local f2_1 = #t + 201
t.total += f2_1
local f2_2 = #t + 202
t.total += f2_2
local f2_3 = #t + 203
t.total += f2_3
local f2_4 = #t + 204
t.total += f2_4
local f2_5 = #t + 205
t.total += f2_5
local f2_6 = #t + 206
t.total += f2_6
local f2_7 = #t + 207
t.total += f2_7
local f2_8 = #t + 208
t.total += f2_8
local f2_9 = #t + 209
t.total += f2_9
local f2_10 = #t + 210
t.total += f2_10
local f2_11 = #t + 211
t.total += f2_11
local ref3 = D[1] * 2
do
	local function parked3(v) return v .. 3 end
end
local f3_1 = #t + 301
t.total += f3_1
local f3_2 = #t + 302
t.total += f3_2
local f3_3 = #t + 303
t.total += f3_3
local f3_4 = #t + 304
t.total += f3_4
local f3_5 = #t + 305
t.total += f3_5
local f3_6 = #t + 306
t.total += f3_6
local f3_7 = #t + 307
t.total += f3_7
local f3_8 = #t + 308
t.total += f3_8
local f3_9 = #t + 309
t.total += f3_9
local f3_10 = #t + 310
t.total += f3_10
local f3_11 = #t + 311
t.total += f3_11
local ref4 = D[2] + 5
do
	local function parked4(v) return v .. 4 end
end
local f4_1 = #t + 401
t.total += f4_1
local f4_2 = #t + 402
t.total += f4_2
local f4_3 = #t + 403
t.total += f4_3
local f4_4 = #t + 404
t.total += f4_4
local f4_5 = #t + 405
t.total += f4_5
local f4_6 = #t + 406
t.total += f4_6
local f4_7 = #t + 407
t.total += f4_7
local f4_8 = #t + 408
t.total += f4_8
local f4_9 = #t + 409
t.total += f4_9
local f4_10 = #t + 410
t.total += f4_10
local f4_11 = #t + 411
t.total += f4_11
local ref5 = D[3]
do
	local function parked5(v) return v .. 5 end
end
local f5_1 = #t + 501
t.total += f5_1
local f5_2 = #t + 502
t.total += f5_2
local f5_3 = #t + 503
t.total += f5_3
local f5_4 = #t + 504
t.total += f5_4
local f5_5 = #t + 505
t.total += f5_5
local f5_6 = #t + 506
t.total += f5_6
local f5_7 = #t + 507
t.total += f5_7
local f5_8 = #t + 508
t.total += f5_8
local f5_9 = #t + 509
t.total += f5_9
local f5_10 = #t + 510
t.total += f5_10
local f5_11 = #t + 511
t.total += f5_11
local ref6 = D[1] - 1
do
	local function parked6(v) return v .. 6 end
end
local f6_1 = #t + 601
t.total += f6_1
local f6_2 = #t + 602
t.total += f6_2
local f6_3 = #t + 603
t.total += f6_3
local f6_4 = #t + 604
t.total += f6_4
local f6_5 = #t + 605
t.total += f6_5
local f6_6 = #t + 606
t.total += f6_6
local f6_7 = #t + 607
t.total += f6_7
local f6_8 = #t + 608
t.total += f6_8
local f6_9 = #t + 609
t.total += f6_9
local f6_10 = #t + 610
t.total += f6_10
local f6_11 = #t + 611
t.total += f6_11
local ref7 = D[2] * 3
do
	local function parked7(v) return v .. 7 end
end
local f7_1 = #t + 701
t.total += f7_1
local f7_2 = #t + 702
t.total += f7_2
local f7_3 = #t + 703
t.total += f7_3
local f7_4 = #t + 704
t.total += f7_4
local f7_5 = #t + 705
t.total += f7_5
local f7_6 = #t + 706
t.total += f7_6
local f7_7 = #t + 707
t.total += f7_7
local f7_8 = #t + 708
t.total += f7_8
local f7_9 = #t + 709
t.total += f7_9
local f7_10 = #t + 710
t.total += f7_10
local f7_11 = #t + 711
t.total += f7_11
local ref8 = D[1] + D[2]
do
	local function parked8(v) return v .. 8 end
end
local f8_1 = #t + 801
t.total += f8_1
local f8_2 = #t + 802
t.total += f8_2
local f8_3 = #t + 803
t.total += f8_3
local f8_4 = #t + 804
t.total += f8_4
local f8_5 = #t + 805
t.total += f8_5
local f8_6 = #t + 806
t.total += f8_6
local f8_7 = #t + 807
t.total += f8_7
local f8_8 = #t + 808
t.total += f8_8
local f8_9 = #t + 809
t.total += f8_9
local f8_10 = #t + 810
t.total += f8_10
local f8_11 = #t + 811
t.total += f8_11
local ref9 = D[2] - 1
do
	local function parked9(v) return v .. 9 end
end
local f9_1 = #t + 901
t.total += f9_1
local f9_2 = #t + 902
t.total += f9_2
local f9_3 = #t + 903
t.total += f9_3
local f9_4 = #t + 904
t.total += f9_4
local f9_5 = #t + 905
t.total += f9_5
local f9_6 = #t + 906
t.total += f9_6
local f9_7 = #t + 907
t.total += f9_7
local f9_8 = #t + 908
t.total += f9_8
local f9_9 = #t + 909
t.total += f9_9
local f9_10 = #t + 910
t.total += f9_10
local f9_11 = #t + 911
t.total += f9_11
local ref10 = D[1] % 2 == 1
do
	local function parked10(v) return v .. 10 end
end
local f10_1 = #t + 1001
t.total += f10_1
local f10_2 = #t + 1002
t.total += f10_2
local f10_3 = #t + 1003
t.total += f10_3
local f10_4 = #t + 1004
t.total += f10_4
local f10_5 = #t + 1005
t.total += f10_5
local f10_6 = #t + 1006
t.total += f10_6
local f10_7 = #t + 1007
t.total += f10_7
local f10_8 = #t + 1008
t.total += f10_8
local f10_9 = #t + 1009
t.total += f10_9
local f10_10 = #t + 1010
t.total += f10_10
local f10_11 = #t + 1011
t.total += f10_11
local ref11 = D[3] .. "!"
do
	local function parked11(v) return v .. 11 end
end
local f11_1 = #t + 1101
t.total += f11_1
local f11_2 = #t + 1102
t.total += f11_2
local f11_3 = #t + 1103
t.total += f11_3
local f11_4 = #t + 1104
t.total += f11_4
local f11_5 = #t + 1105
t.total += f11_5
local f11_6 = #t + 1106
t.total += f11_6
local f11_7 = #t + 1107
t.total += f11_7
local f11_8 = #t + 1108
t.total += f11_8
local f11_9 = #t + 1109
t.total += f11_9
local f11_10 = #t + 1110
t.total += f11_10
local f11_11 = #t + 1111
t.total += f11_11
local ref12 = #D
do
	local function parked12(v) return v .. 12 end
end
local f12_1 = #t + 1201
t.total += f12_1
local f12_2 = #t + 1202
t.total += f12_2
local f12_3 = #t + 1203
t.total += f12_3
local f12_4 = #t + 1204
t.total += f12_4
local f12_5 = #t + 1205
t.total += f12_5
local f12_6 = #t + 1206
t.total += f12_6
local f12_7 = #t + 1207
t.total += f12_7
local f12_8 = #t + 1208
t.total += f12_8
local f12_9 = #t + 1209
t.total += f12_9
local f12_10 = #t + 1210
t.total += f12_10
local f12_11 = #t + 1211
t.total += f12_11
print(`ref1={ref1}`)
print(ref2:upper())
local get3 = function() return ref3 end
local bump4 = function() ref4 += 1 return ref4 end
print(get3(), bump4(), ref4)
local tbl = {key = ref5, [ref6] = "six"}
print(tbl.key, tbl[ref6])
ref7 += 10
ref8, ref9 = ref9, ref8
print(ref7, ref8, ref9)
local acc = 0
for i = 1, ref1 do acc += i end
if ref10 then acc += 100 end
print(acc, "v=" ..ref11, select("#", ref12, ref12))
print(t.total)

--== RU1P_09_rev_debugname_ref_store
-- read1 U1e guard = rev_read1's R3 witness tasks/rev_read1/out/U1_debugname_ref_store.luau (sha256 f8002f42f66443d0..., program verbatim): an
-- anonymous function stored into a by-reference captured local; U1 keeps the store and printed it
-- `function callback()`, which names it (debug.info -> "callback" instead of ""). U1e = U1d + CP prints
-- `callback = function()`. bc92e7e8 9/9 x3 (dropped the store), U1d 7e42586f 3/9 x3
-- A by-reference replacement is observed only through a reader; both source functions are anonymous.
local callback = ({function() return 1 end})[1]
local readers = {function() return callback end}
callback = function() return 1 end
local selected = readers[1]()
print(debug.info(selected, "n"), selected())

--== U1_DEBUGNAME_REF_STORE
-- A by-reference replacement is observed only through a reader; both source functions are anonymous.
local callback = ({function() return 1 end})[1]
local readers = {function() return callback end}
callback = function() return 1 end
local selected = readers[1]()
print(debug.info(selected, "n"), selected())

--== CX_NESTED_IIFE
-- CX: wrapping a vararg expression must preserve its argument list and result count.
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(...)
	local t = {a = 1, z = select("#", ...), [K("b")] = {c = select("#", ...), [K("d")] = select("#", ...), e = (...)}, f = select(2, ...)}
	return t.b.d, t.b.e, t.f
end
print(f(7, 8, nil))
print(f())
print(table.concat(LOG, " "))

--== CX_NESTED_CLOSURE_VARARG_NO_TRIGGER
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function f(flag)
	local t = {a = 1, b = tostring(flag), [K("g")] = function(...) return select("#", ...) end, h = flag}
	return t.g(1, nil, nil), t.h
end
local function v(...)
	local t = {a = 1, m = select("#", ...), [K("g")] = function(...) return ... end, n = select("#", ...)}
	return t.g(4, 5), t.n
end
print(f(true))
print(v(1, nil))
print(table.concat(LOG, " "))

--== CXG_NONVARARG_IIFE
-- fix_62127 CX guard: an evaluation-order IIFE in a NON-vararg function must stay `(function() .. end)()` (no `...`)
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, a, b)
	local t = {d = N(flag), b = (if flag then 2 else a), [K(3)] = (if flag then b else 0), tag = 2.5}
	return t[3], t.b, t.d
end
print(f(true, 1, 2))
print(f(false, nil, 3))
print(cnt, table.concat(LOG, " "))

--== CXG_VARARG_FN_IIFE_WITHOUT_VARARG
-- fix_62127 CX guard: an IIFE inside a vararg function whose body does not use `...` stays `(function() .. end)()`
local LOG = {}
local cnt = 0
local function L(s) LOG[#LOG + 1] = s end
local function K(x) cnt += 1 L("K" .. tostring(x)) return x end
local function N(x) L("N" .. tostring(x)) return x end
local function f(flag, ...)
	local n = select("#", ...)
	local t = {d = N(flag), b = (if flag then 2 else n), [K(3)] = (if flag then n else 0), tag = 2.5}
	return t[3], t.b, t.d
end
print(f(true, 1, nil, nil))
print(f(false))
print(cnt, table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_empty_else_continue_tail_return
-- CN/CU/CV: preserve exit targets and the side effects on each branch.
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_body_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do LOG[#LOG + 1] = i end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_condbreak_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do if i == 2 then break end LOG[#LOG + 1] = i end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_forin_next_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k, v in next, {7, 8} do if v == 8 then break end LOG[#LOG + 1] = v end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_forin_pairs_breakonly_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k in pairs({x = 1}) do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_while_zero_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = a while w < 0 do w += 1 LOG[#LOG + 1] = w end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_while_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 while true do w += 1 if w > a then break end LOG[#LOG + 1] = w end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_repeat_until_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 repeat w += 1 LOG[#LOG + 1] = w until w >= a
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_nested_for_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = 1, a do for j = i, 2 do LOG[#LOG + 1] = j end end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_fornum_empty_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_fornum_body_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do LOG[#LOG + 1] = i end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_break_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do break end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_fornum_condbreak_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do if i == 2 then break end LOG[#LOG + 1] = i end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_forin_next_break_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k, v in next, {7, 8} do if v == 8 then break end LOG[#LOG + 1] = v end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_forin_ipairs_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for _, v in ipairs({5, 6}) do LOG[#LOG + 1] = v end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_forin_pairs_breakonly_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k in pairs({x = 1}) do break end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_while_zero_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = a while w < 0 do w += 1 LOG[#LOG + 1] = w end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_while_break_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 while true do w += 1 if w > a then break end LOG[#LOG + 1] = w end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_repeat_until_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 repeat w += 1 LOG[#LOG + 1] = w until w >= a
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_nested_for_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = 1, a do for j = i, 2 do LOG[#LOG + 1] = j end end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_fornum_fornum_empty_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	for o = 1, 4 do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_forin_forin_next_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	for _, o in ipairs({1, 2, 3, 4}) do
		if D(1) or D(2) then
			for k, v in next, {7, 8} do if v == 8 then break end LOG[#LOG + 1] = v end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CU_U1_base_until_true
local LOG = {}
local CL = {}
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

--== FGIJ_CU_U2_code_after_repeat
local LOG = {}
local CL = {}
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
	LOG[#LOG + 1] = "after"
	return x
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== FGIJ_CU_U3_while_true_break
local LOG = {}
local CL = {}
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
	while true do
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
		break
	end
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== GUARD_CU_U4_or_chain
local LOG = {}
local CL = {}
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
		if D(82) or D(83) then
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

--== FGIJ_CU_U5_elseif_call
local LOG = {}
local CL = {}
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
		elseif D(84) then
			LOG[#LOG + 1] = "e"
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

--== RV_BUP_A_anchor_in_refused
-- P rollback: preserve evaluation order in the R21/R22 cases.
-- R22 (rev_fix_p): BU2 x P refusal path. Main: fix_62127 BUV8 (O0-direction BU refusal); `big` is refused in forced mode (register budget) and holds `local q = {}` + `q.k = x1` (O0: empty NEWTABLE -> keyed store = BU2 anchor). Check with tasks/fix_62127/resume/work/crosso.py BUILD FILE normal forced: BU2 builds k26_bu2 b43fe0d9 / chain_d k49+ forced O0->O1/O2 mismatch 6 (normal 27/27); + suggest_5 27/27.
local bt = {a = 1, b = 2, c = 3, d = 4, [1] = 1}
bt.a = 0
local br = {}
for k in pairs(bt) do br[#br + 1] = tostring(k) end
print(table.concat(br, ","))
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {sum = function(self, ...)
	return select("#", ...) + (self.base or 0)
end}
M.__index = M
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	local q = {}
	q.k = x1
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				acc += q.k
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))

--== RV_BUP_B_no_anchor
-- R22 control: same program with `q` built as `{k = x1}` (no anchor): BU2 builds pass crosso normal and forced.
local bt = {a = 1, b = 2, c = 3, d = 4, [1] = 1}
bt.a = 0
local br = {}
for k in pairs(bt) do br[#br + 1] = tostring(k) end
print(table.concat(br, ","))
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {sum = function(self, ...)
	return select("#", ...) + (self.base or 0)
end}
M.__index = M
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	local q = {k = x1}
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				acc += q.k
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))

--== RV_BUP_C_anchor_no_bu
-- R22 control: anchor in the refused `big`, no BU snippet: passes everywhere (no BU refusal to turn off).
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {sum = function(self, ...)
	return select("#", ...) + (self.base or 0)
end}
M.__index = M
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	local q = {}
	q.k = x1
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				acc += q.k
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))

--== RV_AOD_PRNL_9_L77_M30_iter
-- R18 / AO-d (rev_fix_p): native generic for (fix_wx) in a spilled state machine under register pressure; generator
-- tasks/rev_fix_p/work/gen_pressure_nl.py seeds 0-299 (same text). injected normal/roblox O0-O1: P5 pass, v2/k20 loud budget refusal.
-- Acceptance for an AO-d fix: forced pass 9/9 and injected (tasks/rev_fix_p/work/inject.py) pass in normal/forced/roblox.
-- gen_pressure_nl seed 9 scale 1.00: 77 locals, 31-variable generic for (outer: iter), statements near the register limit
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {}
M.__index = M
function M:sum(...)
	return select("#", ...) + (self.base or 0)
end
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 30)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34, x35, x36, x37, x38, x39 = a + 30, a + 31, a + 32, a + 33, a + 34, a + 35, a + 36, a + 37, a + 38, a + 39
	local x40, x41, x42, x43, x44, x45, x46, x47, x48, x49 = a + 40, a + 41, a + 42, a + 43, a + 44, a + 45, a + 46, a + 47, a + 48, a + 49
	local x50, x51, x52, x53, x54, x55, x56, x57, x58, x59 = a + 50, a + 51, a + 52, a + 53, a + 54, a + 55, a + 56, a + 57, a + 58, a + 59
	local x60, x61, x62, x63, x64, x65, x66, x67, x68, x69 = a + 60, a + 61, a + 62, a + 63, a + 64, a + 65, a + 66, a + 67, a + 68, a + 69
	local x70, x71, x72, x73, x74, x75, x76 = a + 70, a + 71, a + 72, a + 73, a + 74, a + 75, a + 76
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	for ii, iv in Iter do
		for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30 in gen, data, 0 do
			acc += select(2, cnt(x56 .. "", #tostring(x42), x33 * x54, x24 * x55, x20 .. "", x66 .. "", x51 * x7, -x10, #tostring(x48), #tostring(x40), x28 .. "", x24 * x33, #tostring(x6), x64 .. "", -x64, x13 * x58, x48 * x49, x48 .. "", x63 * x60, -x43, x22 .. "", -x51, -x42, x0 * x37, x61 * x51, -x25, x21 .. "", -x48, #tostring(x14), -x76, x16 * x2, #tostring(x73), -x17, x9 * x71, x40 .. "", -x37, x33 * x67, x2 .. "", -x14, x55 .. "", #tostring(x36), -x29, -x30, -x37, #tostring(x0), x15 * x9, -x30, #tostring(x76), -x1, x42 * x20, x43 * x9, #tostring(x2), #tostring(x15), x59 .. "", #tostring(x31), x59 * x51, -x64, -x20, x71 * x41, #tostring(x51), x38 .. "", -x17, x40 .. "", #tostring(x52), -x26, #tostring(x58), #tostring(x74), x52 * x35, x56 * x48, #tostring(x17), x4 .. "", #tostring(x6), x16 .. "", #tostring(x20), -x42, -x6, x73 * x0, -x41, x49 * x20, #tostring(x65)))
			acc += x62 - (x35 - (x11 - (x59 - (x27 - (x53 - (x2 - (x20 - (x21 - (x20 - (x42 - (x43 - (x46 - (x52 - (x70 - (x56 - (x37 - (x25 - (x14 - (x45 - (x49 - (x10 - (x17 - (x33 - (x27 - (x10 - (x58 - (x44 - (x26 - (x54 - (x51 - (x44 - (x60 - (x22 - (x25 - (x13 - (x34 - (x32 - (x28 - (x51 - (x11 - (x48 - (x17 - (x47 - (x41 - (x12 - (x74 - (x0 - (x47 - (x69 - (x6 - (x24 - (x0 - (x56)))))))))))))))))))))))))))))))))))))))))))))))))))))
			acc += #("s" .. x75 .. x43 .. "s" .. "s" .. x36 .. "s" .. "s" .. tostring(g(x28)) .. "s" .. x15 .. "s" .. "s" .. x52 .. tostring(g(x17)) .. "s" .. "s" .. "s" .. "s" .. tostring(g(x0)) .. x44 .. x49 .. x11 .. "s" .. "s" .. x59 .. x67 .. x47 .. "s" .. tostring(g(x15)) .. tostring(g(x2)) .. "s" .. tostring(g(x61)) .. x10 .. x71 .. "s" .. "s" .. "s" .. "s" .. "s" .. "s" .. x57 .. x31 .. tostring(g(x0)) .. "s" .. tostring(g(x29)) .. tostring(g(x56)) .. tostring(g(x39)) .. tostring(g(x69)) .. "s" .. x20 .. x26 .. "s" .. tostring(g(x1)) .. tostring(g(x0)) .. tostring(g(x58)) .. tostring(g(x29)) .. "s" .. x2 .. tostring(g(x39)) .. tostring(g(x54)) .. tostring(g(x61)) .. x6 .. x33 .. tostring(g(x30)) .. "s" .. "s" .. tostring(g(x64)) .. x40 .. "s" .. x67 .. x54 .. "s" .. tostring(g(x67)) .. x56 .. "s" .. tostring(g(x41)) .. tostring(g(x19)) .. "s" .. "s" .. "s" .. tostring(g(x59)) .. "s" .. "s" .. tostring(g(x23)) .. "s" .. x17 .. tostring(g(x0)) .. x1 .. tostring(g(x23)) .. "s" .. x12 .. x64 .. "s" .. x18 .. "s" .. x4 .. x0 .. tostring(g(x14)) .. x46 .. tostring(g(x24)) .. x58 .. x51 .. tostring(g(x59)) .. x63 .. tostring(g(x16)) .. tostring(g(x67)) .. tostring(g(x73)) .. tostring(g(x71)) .. "s" .. x42 .. tostring(g(x21)) .. tostring(g(x8)) .. x30 .. tostring(g(x44)) .. "s" .. x18 .. "s" .. tostring(g(x20)) .. "s" .. x2 .. tostring(g(x7)) .. "s" .. x38 .. tostring(g(x15)) .. x0 .. x45)
			acc += select(2, cnt(k, 4, g(x66), x11, x16, k, x47, g(x44), x74, 4, x24, g(x23), k, k, x34, k, x68, 3, x26, g(x63), k, k, k, k, x6, 4, g(x20), k, x59, 4, g(x59), 4, x27, x47, k, 2, x36, g(x50), x67, x36, g(x67), 0, 3, 0, k, 9, k, 2, k, k, x30, x34, k, k, g(x65), 7, k, k, g(x69), k, g(x44)))
			obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37 = x43, g(x33), g(x63), x12, g(x65), g(x69), g(x0), g(x58), g(x49), x43, g(x10), g(x69), g(x20), x39, x70, x74, g(x39), x27, x8, g(x70), x72, g(x37), x50, x51, x51, g(x41), x0, x21, x51, g(x59), x57, x28, g(x40), g(x0), x57, x69, x51, x63
			acc += obj.f0 + obj.f37
			acc += w1 + w30
			if k == 9 or (if x3 ~= k then k else x5) > g(20) then
				print("then", k)
			elseif k == 2 then
				print("elseif", k)
			end
			print("after", k, acc)
		end
	end
	return acc, x0, x76
end
print(pcall(big, 0, 1))

--== RV_AOD_PRNL_142_L80_M16_both
-- R18 / AO-d (rev_fix_p): native generic for (fix_wx) in a spilled state machine under register pressure; generator
-- tasks/rev_fix_p/work/gen_pressure_nl.py seeds 0-299 (same text). injected normal/roblox O0-O1 loud refusal; forced O0g0-O2g2: v2/k20 refuse forced dispatch -> structured body overflows 255 registers (recompile); P5 forced pass 9/9.
-- Acceptance for an AO-d fix: forced pass 9/9 and injected (tasks/rev_fix_p/work/inject.py) pass in normal/forced/roblox.
-- gen_pressure_nl seed 142 scale 1.00: 80 locals, 17-variable generic for (outer: both), statements near the register limit
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {}
M.__index = M
function M:sum(...)
	return select("#", ...) + (self.base or 0)
end
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 16)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34, x35, x36, x37, x38, x39 = a + 30, a + 31, a + 32, a + 33, a + 34, a + 35, a + 36, a + 37, a + 38, a + 39
	local x40, x41, x42, x43, x44, x45, x46, x47, x48, x49 = a + 40, a + 41, a + 42, a + 43, a + 44, a + 45, a + 46, a + 47, a + 48, a + 49
	local x50, x51, x52, x53, x54, x55, x56, x57, x58, x59 = a + 50, a + 51, a + 52, a + 53, a + 54, a + 55, a + 56, a + 57, a + 58, a + 59
	local x60, x61, x62, x63, x64, x65, x66, x67, x68, x69 = a + 60, a + 61, a + 62, a + 63, a + 64, a + 65, a + 66, a + 67, a + 68, a + 69
	local x70, x71, x72, x73, x74, x75, x76, x77, x78, x79 = a + 70, a + 71, a + 72, a + 73, a + 74, a + 75, a + 76, a + 77, a + 78, a + 79
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16 in gen, data, 0 do
				acc += x38 - (x58 - (x64 - (x77 - (x10 - (x46 - (x30 - (x11 - (x62 - (x24 - (x29 - (x25 - (x52))))))))))))
				acc += (if x38 > x28 then (if x49 > x4 then (if x44 > x62 then (if x79 > x7 then (if x49 > x29 then (if x69 > x40 then (if x21 > x79 then (if x33 > x46 then (if x73 > x43 then (if x19 > x39 then (if x7 > x52 then (if x22 > x8 then (if x39 > x34 then (if x50 > x11 then (if x69 > x15 then (if x41 > x62 then (if x17 > x42 then (if x45 > x17 then (if x35 > x42 then (if x16 > x22 then (if x56 > x27 then (if x76 > x47 then (if x66 > x77 then (if x33 > x26 then (if x0 > x1 then (if x36 > x24 then (if x46 > x67 then (if x41 > x26 then (if x35 > x40 then (if x23 > x8 then (if x12 > x50 then (if x53 > x61 then (if x8 > x23 then (if x65 > x52 then (if x15 > x60 then (if x27 > x51 then (if x50 > x0 then (if x51 > x46 then (if x20 > x0 then (if x67 > x65 then x21 else g(x57)) else g(x77)) else g(x60)) else g(x33)) else g(x16)) else g(x62)) else g(x0)) else g(x23)) else g(x14)) else g(x72)) else g(x7)) else g(x11)) else g(x41)) else g(x0)) else g(x13)) else g(x39)) else g(x78)) else g(x65)) else g(x1)) else g(x37)) else g(x38)) else g(x20)) else g(x4)) else g(x50)) else g(x23)) else g(x79)) else g(x24)) else g(x45)) else g(x24)) else g(x31)) else g(x18)) else g(x0)) else g(x43)) else g(x69)) else g(x24)) else g(x23)) else g(x70)) else g(x43)) else g(x6)) else g(x55))
				acc += x48 - (x27 - (x44 - (x64 - (x27 - (x0 - (x16 - (x53 - (x59 - (x62 - (x61 - (x49 - (x11 - (x13 - (x70 - (x70 - (x34 - (x36 - (x23 - (x52 - (x62 - (x18 - (x24 - (x26 - (x73 - (x55 - (x75 - (x11 - (x18 - (x41 - (x36 - (x63 - (x1 - (x11 - (x12 - (x64 - (x48 - (x27 - (x16 - (x77 - (x52 - (x37 - (x50 - (x73 - (x20 - (x23 - (x65 - (x44 - (x68 - (x32 - (x46 - (x15 - (x38 - (x28 - (x25 - (x25 - (x18 - (x9 - (x77 - (x69 - (x21 - (x57 - (x6 - (x0 - (x31 - (x53 - (x43 - (x65 - (x31 - (x0 - (x61 - (x30 - (x57 - (x46 - (x51 - (x32 - (x37 - (x72 - (x8 - (x45 - (x72 - (x47 - (x0 - (x70 - (x67 - (x12 - (x69 - (x0 - (x2 - (x60 - (x73 - (x0 - (x6 - (x62 - (x22 - (x76 - (x79 - (x51 - (x55 - (x40 - (x24 - (x35 - (x78 - (x41 - (x73 - (x31 - (x48 - (x10 - (x0 - (x76 - (x48 - (x22 - (x15 - (x8 - (x46 - (x61 - (x65 - (x44 - (x35 - (x67 - (x59 - (x38 - (x10 - (x57 - (x60 - (x59 - (x44 - (x41 - (x16 - (x9 - (x77 - (x65)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				acc += select(2, cnt(#tostring(x56), #tostring(x39), -x76, x23 .. "", x2 .. "", #tostring(x26), x25 * x56, x43 * x47, -x77, x77 .. "", #tostring(x33), x9 * x18, x68 * x51, x55 .. "", x12 .. "", #tostring(x59), x19 * x37, x25 * x71, x32 * x36, #tostring(x58), -x70, #tostring(x4), x44 .. "", x20 * x43, -x29, x32 .. "", #tostring(x52), x47 * x22, #tostring(x43), x0 .. "", #tostring(x0), #tostring(x24), -x36, #tostring(x6), x77 * x44, x34 * x47, #tostring(x67), x0 .. "", #tostring(x18), x76 * x64, -x0, x14 * x4, -x28, x2 .. "", -x24, #tostring(x51), x2 .. "", -x45, #tostring(x19), -x65, -x57, #tostring(x48), -x24, -x61, #tostring(x1), #tostring(x39), x75 * x51, #tostring(x4), x22 .. "", x73 * x34, -x68, x74 .. "", x73 .. "", #tostring(x1), x14 .. "", #tostring(x74), #tostring(x6), -x65, x22 .. "", x27 .. "", #tostring(x30), x26 * x72, #tostring(x27), x44 * x39, x12 .. "", -x23, x19 .. "", #tostring(x63), x35 * x70, -x19, x60 * x30, -x28, x1 * x4, x65 * x60, -x31, x16 * x8, x29 * x17, x47 * x66, -x11))
				acc += #(x68 .. "s" .. "s" .. tostring(g(x0)) .. x58 .. "s" .. tostring(g(x21)) .. "s" .. tostring(g(x29)) .. tostring(g(x55)) .. x55 .. tostring(g(x30)) .. tostring(g(x65)) .. x29 .. x24 .. tostring(g(x78)) .. tostring(g(x16)) .. tostring(g(x48)) .. "s" .. tostring(g(x60)) .. "s" .. x43 .. "s" .. x33 .. "s" .. tostring(g(x78)) .. x34 .. tostring(g(x74)) .. tostring(g(x17)) .. x55 .. tostring(g(x49)) .. "s" .. tostring(g(x46)) .. tostring(g(x71)) .. "s" .. x32 .. "s" .. "s" .. x25 .. "s" .. x34 .. x20 .. tostring(g(x18)) .. "s" .. "s" .. "s" .. tostring(g(x15)) .. x22 .. tostring(g(x22)) .. "s" .. x24 .. x41 .. x7 .. tostring(g(x19)) .. x60 .. tostring(g(x79)) .. tostring(g(x67)) .. x51 .. x62 .. tostring(g(x25)) .. x56 .. x60 .. tostring(g(x59)) .. tostring(g(x16)) .. tostring(g(x16)) .. x19 .. tostring(g(x8)) .. x57 .. x13 .. x14 .. tostring(g(x2)) .. "s" .. x8 .. x0 .. "s" .. "s" .. "s" .. "s" .. x31 .. x53 .. "s" .. tostring(g(x66)) .. "s" .. x51 .. tostring(g(x72)) .. tostring(g(x18)) .. x0 .. "s" .. "s" .. x78 .. x41 .. x71 .. x23 .. tostring(g(x34)) .. "s" .. x55 .. tostring(g(x45)) .. "s" .. tostring(g(x0)) .. x55 .. "s" .. x30 .. "s" .. tostring(g(x66)) .. "s" .. x32 .. "s" .. "s" .. tostring(g(x68)) .. "s" .. x1 .. "s" .. "s" .. x65 .. tostring(g(x72)) .. "s" .. tostring(g(x50)) .. x4 .. "s" .. "s" .. x13 .. x27 .. "s" .. "s" .. x29 .. "s" .. tostring(g(x33)) .. tostring(g(x78)) .. "s" .. "s" .. "s" .. x77 .. tostring(g(x72)))
				acc += w1 + w16
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x79
end
print(pcall(big, 0, 1))

--== RV_AOD_PRNL_160_L34_M15_both
-- R18 / AO-d (rev_fix_p): native generic for (fix_wx) in a spilled state machine under register pressure; generator
-- tasks/rev_fix_p/work/gen_pressure_nl.py seeds 0-299 (same text). injected normal/roblox O0-O1: P5 pass, v2/k20 loud budget refusal.
-- Acceptance for an AO-d fix: forced pass 9/9 and injected (tasks/rev_fix_p/work/inject.py) pass in normal/forced/roblox.
-- gen_pressure_nl seed 160 scale 1.00: 34 locals, 16-variable generic for (outer: both), statements near the register limit
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {}
M.__index = M
function M:sum(...)
	return select("#", ...) + (self.base or 0)
end
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 15)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33 = a + 30, a + 31, a + 32, a + 33
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15 in gen, data, 0 do
				acc += obj:sum(x30, g(x19), g(x15), g(x22), x30, x10, x25, g(x4), g(x26), x29, x4, g(x24), x2, g(x8), g(x2), x11, g(x25), x12, x13, g(x32), g(x23), x4, g(x24), g(x24), g(x24), x21, g(x1), g(x27), x0, g(x1), g(x27), g(x33), g(x9), x14, x14, x32, g(x0), g(x33), g(x31), g(x8), x4, x27, g(x27), x0, x22, g(x21), g(x1), g(x31), g(x0), g(x1), x4, g(x26), g(x21), g(x18), g(x27), x13, g(x15), x8, x13, x15, x16, g(x15), x2, x24, g(x13), g(x6), x2, x7, x29, x21, g(x15), g(x17), x0, g(x13), g(x1), g(x28), x15, g(x4), g(x31), x19, g(x13), g(x27), g(x10), g(x30), x27, g(x23), g(x19), g(x10), x19, x16, g(x32), g(x17), g(x19), g(x23), g(x12), x7, x12, g(x15), x27, g(x19), x27, g(x7), g(x26), x13, g(x0), g(x12), x18, x30, x11, g(x24), g(x0), g(x29), g(x28), x0, g(x12), x0, x25, g(x17), g(x9), x18, x30, g(x14), x12, g(x1), g(x26), g(x24), g(x26), x13, x0, g(x22), g(x16), x9, g(x0), x20, g(x22), x16, x9, g(x15), g(x21), x6, g(x0), x13, g(x30), g(x15), g(x27), g(x23), g(x8), x24, x19, g(x21), x6, x21, g(x7), x15, g(x16), g(x20), g(x0), x23, x25, g(x0), x17, x9, g(x26), x6, g(x16), g(x0), x16, x15, x19, x2)
				acc += #("s" .. tostring(g(x29)) .. x0 .. tostring(g(x29)) .. tostring(g(x20)) .. "s" .. x11 .. x23 .. "s" .. "s" .. tostring(g(x11)) .. x10 .. x30 .. "s" .. x24 .. "s" .. "s" .. "s" .. "s" .. tostring(g(x20)) .. "s" .. x25 .. x18 .. x31 .. "s" .. x19 .. tostring(g(x0)) .. tostring(g(x15)) .. tostring(g(x2)) .. x19 .. "s" .. tostring(g(x4)) .. tostring(g(x26)) .. x22 .. x33 .. tostring(g(x26)) .. "s" .. tostring(g(x0)) .. tostring(g(x12)) .. "s" .. x6 .. x18 .. "s" .. "s" .. "s" .. x8 .. x23 .. "s" .. "s" .. x0 .. x13 .. tostring(g(x12)) .. x28 .. x7 .. x14 .. tostring(g(x29)) .. x0 .. tostring(g(x23)) .. x1 .. x0 .. x24 .. tostring(g(x32)) .. x21 .. x21 .. x4 .. x17 .. tostring(g(x10)) .. tostring(g(x26)) .. "s")
				acc += #(x27 .. x10 .. "s" .. x15 .. x22 .. "s" .. x33 .. tostring(g(x9)) .. tostring(g(x7)) .. tostring(g(x29)) .. x12 .. "s" .. tostring(g(x12)) .. x6 .. "s" .. "s" .. "s" .. tostring(g(x24)) .. tostring(g(x11)) .. x31 .. "s" .. "s" .. tostring(g(x8)) .. tostring(g(x4)) .. tostring(g(x28)) .. "s" .. tostring(g(x28)) .. tostring(g(x12)) .. "s" .. "s" .. tostring(g(x27)) .. tostring(g(x16)) .. x21 .. tostring(g(x2)) .. tostring(g(x28)) .. x31 .. "s" .. x32 .. x1 .. tostring(g(x29)) .. tostring(g(x17)) .. x26 .. tostring(g(x11)) .. x9 .. "s" .. "s" .. tostring(g(x24)) .. x1 .. x14 .. tostring(g(x7)) .. tostring(g(x26)) .. tostring(g(x22)) .. "s" .. "s" .. tostring(g(x6)) .. "s" .. x17 .. tostring(g(x33)) .. x27 .. x26 .. "s" .. tostring(g(x0)) .. tostring(g(x30)) .. x8 .. x23 .. tostring(g(x29)) .. "s" .. tostring(g(x0)) .. "s" .. tostring(g(x19)) .. tostring(g(x0)) .. tostring(g(x20)) .. tostring(g(x7)) .. tostring(g(x0)) .. x4 .. x0 .. tostring(g(x29)) .. "s" .. "s" .. x19 .. "s" .. "s" .. tostring(g(x17)) .. x16 .. x6 .. "s" .. x10 .. tostring(g(x26)) .. x32 .. x32 .. tostring(g(x0)) .. x0 .. x0 .. x17 .. "s" .. "s" .. "s" .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x11)) .. x2 .. "s" .. x24 .. "s" .. x6 .. "s" .. x10 .. tostring(g(x8)) .. x31 .. tostring(g(x27)) .. "s" .. x1 .. x24 .. "s" .. "s" .. "s" .. tostring(g(x27)) .. x6 .. tostring(g(x12)) .. x10 .. "s" .. x27 .. x15 .. x16 .. "s" .. "s" .. tostring(g(x21)) .. x23 .. tostring(g(x25)) .. x0 .. tostring(g(x11)) .. "s" .. tostring(g(x9)) .. x14 .. "s" .. tostring(g(x26)) .. "s" .. tostring(g(x0)) .. tostring(g(x17)) .. tostring(g(x14)))
				acc += w1 + w15
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x33
end
print(pcall(big, 0, 1))

--== RV_AOD_PRNL_187_L32_M22_ipairs
-- R18 / AO-d (rev_fix_p): native generic for (fix_wx) in a spilled state machine under register pressure; generator
-- tasks/rev_fix_p/work/gen_pressure_nl.py seeds 0-299 (same text). injected normal/roblox O0-O1: P5 pass, v2/k20 loud budget refusal.
-- Acceptance for an AO-d fix: forced pass 9/9 and injected (tasks/rev_fix_p/work/inject.py) pass in normal/forced/roblox.
-- gen_pressure_nl seed 187 scale 1.00: 32 locals, 23-variable generic for (outer: ipairs), statements near the register limit
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {}
M.__index = M
function M:sum(...)
	return select("#", ...) + (self.base or 0)
end
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 22)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31 = a + 30, a + 31
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	for oi, ov in ipairs({4, 5}) do
		for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22 in gen, data, 0 do
			obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46 = x4, g(x29), g(x24), x4, g(x25), x19, x0, x0, x31, x17, x15, x29, x14, x12, g(x7), x21, x25, g(x4), g(x25), x24, g(x18), g(x7), x2, x24, g(x30), x17, g(x22), g(x13), x8, g(x18), x21, x24, x0, g(x21), x7, g(x11), g(x21), x7, x16, x28, x23, x28, g(x4), x0, x22, x17, g(x10)
			acc += obj.f0 + obj.f46
			acc += #("s" .. tostring(g(x8)) .. "s" .. x12 .. "s" .. x24 .. x0 .. "s" .. x10 .. tostring(g(x15)) .. x1 .. x22 .. x14 .. "s" .. x24 .. tostring(g(x17)) .. x21 .. "s" .. tostring(g(x21)) .. "s" .. "s" .. tostring(g(x24)) .. tostring(g(x24)) .. tostring(g(x7)) .. x28 .. x30 .. tostring(g(x11)) .. x24 .. x29 .. "s" .. "s" .. "s" .. x19 .. x30 .. x23 .. "s" .. "s" .. "s" .. x8 .. tostring(g(x19)) .. "s" .. "s" .. "s" .. x9 .. tostring(g(x14)) .. tostring(g(x26)) .. x28 .. x0 .. x31 .. x4 .. x4 .. "s" .. "s" .. x31 .. x16 .. "s" .. "s" .. "s" .. tostring(g(x13)) .. tostring(g(x17)) .. tostring(g(x21)) .. x30 .. tostring(g(x0)) .. "s" .. "s" .. tostring(g(x4)) .. x24 .. x0 .. "s" .. tostring(g(x10)) .. "s" .. "s" .. tostring(g(x2)) .. "s" .. tostring(g(x7)) .. "s" .. "s" .. "s" .. x29 .. x7 .. tostring(g(x18)) .. tostring(g(x26)) .. x25 .. "s" .. x14 .. "s" .. tostring(g(x18)) .. tostring(g(x1)) .. x7 .. x28 .. x13 .. x27 .. tostring(g(x22)) .. x1 .. x2 .. tostring(g(x7)) .. x20 .. "s" .. "s" .. tostring(g(x17)) .. tostring(g(x18)) .. tostring(g(x22)) .. tostring(g(x27)) .. tostring(g(x6)) .. "s" .. tostring(g(x0)) .. "s" .. x30 .. tostring(g(x27)) .. "s" .. "s" .. tostring(g(x9)) .. tostring(g(x10)) .. "s" .. tostring(g(x2)) .. x22 .. tostring(g(x16)) .. tostring(g(x22)) .. "s" .. tostring(g(x22)) .. tostring(g(x0)) .. x0 .. x22 .. tostring(g(x20)) .. x27 .. "s" .. "s" .. x7 .. x26 .. "s" .. tostring(g(x25)) .. "s")
			obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x18), g(x11), x30, g(x17), x20, g(x1), g(x0), g(x23), g(x9), g(x6), g(x0), g(x13), x26, x16, g(x15), g(x21), x24, x26, g(x1), g(x18), x9, x8, g(x21), g(x17), g(x6), x31, x31, x19, g(x21), g(x16), g(x0), g(x10), x19, g(x18), x2, x19, g(x22), g(x8), x9, g(x16), g(x21), g(x12), x27, x4, g(x16), g(x0), x14, x16, x6, g(x21), x31, g(x16), x18, g(x12), x0, g(x21), x6, x29, g(x18), g(x26)
			acc += obj.f0 + obj.f59
			do
				local t = {x11, x21, k2 = x28, [x0 + 1000] = g(x10), x0, x10, x19, [x25 + 1000] = g(x13), k8 = x0, [x6 + 1000] = g(x18), [x29 + 1000] = g(x19), g(x4), [x2 + 1000] = g(x13), x1, [x8 + 1000] = g(x24), x15, [x21 + 1000] = g(x1), g(x1), x0, [x0 + 1000] = g(x22), g(x30), k21 = x2, g(x6), k23 = x27, g(x20), [x23 + 1000] = g(x21), x0, g(x11), [x14 + 1000] = g(x9), x7, [x15 + 1000] = g(x11), k31 = x28, [x8 + 1000] = g(x13), k33 = x30, g(x8), x8, k36 = x15, [x8 + 1000] = g(x23), x30, k39 = x6, g(x4), g(x12), x26, k43 = x4, x9, x0, g(x27), [x4 + 1000] = g(x12), k48 = x2, g(x11), x18, [x0 + 1000] = g(x29), [x2 + 1000] = g(x4), k53 = x30, x11, k55 = x8, x8, [x6 + 1000] = g(x6), x28, g(x30), [x13 + 1000] = g(x0), x29, x11}
				acc += #t + (t.k1 or 0)
			end
			acc += obj:sum(x29, x22, x21, g(x11), x11, g(x29), x26, g(x8), x30, g(x26), x21, g(x15), x0, x8, g(x0), x22, g(x20), x0, g(x28), x10, g(x19), g(x13), g(x0), g(x24), x31, g(x25), g(x15), g(x15), g(x13), x11, x25, x30, g(x4), g(x8), x0, g(x10), x15, x10, x29, x13, g(x31), x1, x25, g(x1), g(x0), g(x28), g(x10), g(x12), x7, x6, x19, g(x10), g(x24), g(x9), x22, x2, g(x20), g(x16), x30, g(x31), g(x13), g(x11), x30, x14, x25, x4, g(x6), g(x9), x7, x20, x28, g(x14), x15, g(x31), x0, x31, g(x0), x19, x15, x9, g(x4), g(x9), x29, g(x17), x7, g(x23), x15, g(x24), g(x22), x19, x14, x0, x28, g(x19), g(x31), g(x13), g(x18), x12, x26, x0, x0, g(x10), x27, g(x18), x0, g(x12))
			acc += w1 + w22
			if k == 9 or (if x3 ~= k then k else x5) > g(20) then
				print("then", k)
			elseif k == 2 then
				print("elseif", k)
			end
			print("after", k, acc)
		end
	end
	return acc, x0, x31
end
print(pcall(big, 0, 1))

--== RV_AOD_PRNL_209_L35_M35_both
-- R18 / AO-d (rev_fix_p): native generic for (fix_wx) in a spilled state machine under register pressure; generator
-- tasks/rev_fix_p/work/gen_pressure_nl.py seeds 0-299 (same text). injected normal/roblox O0-O1: P5 pass, v2/k20 loud budget refusal.
-- Acceptance for an AO-d fix: forced pass 9/9 and injected (tasks/rev_fix_p/work/inject.py) pass in normal/forced/roblox.
-- gen_pressure_nl seed 209 scale 1.00: 35 locals, 36-variable generic for (outer: both), statements near the register limit
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {}
M.__index = M
function M:sum(...)
	return select("#", ...) + (self.base or 0)
end
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))

--== DAM01_index_metamethod_order_ge
-- DA: comparisons must preserve operand order and branch polarity.
local LOG = {}
local t = setmetatable({}, { __index = function(_, k) LOG[#LOG + 1] = k return #k end })
local function f()
	if t.xx >= t.y then
		return "ge"
	end
	return "lt"
end
print(f(), table.concat(LOG, ","))

--== DAM02_index_metamethod_order_gt_value
local LOG = {}
local t = setmetatable({}, { __index = function(_, k) LOG[#LOG + 1] = k return #k end })
local function f()
	local b = t.xx > t.y
	return b
end
print(f(), table.concat(LOG, ","))

--== DAM03_global_reads_order_ge
local LOG = {}
local env = setmetatable({}, { __index = function(_, k) LOG[#LOG + 1] = k return #k end })
local function f()
	if AAA >= BB then
		return "ge"
	end
	return "lt"
end
setfenv(f, env)
print(f(), table.concat(LOG, ","))

--== DAM04_le_metamethod_args
local LOG = {}
local mt = { __le = function(a, b) LOG[#LOG + 1] = a.n .. "<=" .. b.n return a.n <= b.n end,
	__lt = function(a, b) LOG[#LOG + 1] = a.n .. "<" .. b.n return a.n < b.n end }
local function O(n) LOG[#LOG + 1] = "mk" .. n return setmetatable({ n = n }, mt) end
local r1 = O(1) >= O(2)
local r2 = O(3) > O(4)
local r3 = not (O(5) >= O(6))
print(r1, r2, r3, table.concat(LOG, ","))

--== DAM05_nan
local function N(v) return v end
local nan = 0 / 0
local a = N(nan) >= N(1)
local b = not (N(nan) >= N(1))
local c = N(1) > N(nan)
local d = not (N(1) > N(nan))
local e
if N(nan) >= N(nan) then e = "x" else e = "y" end
print(a, b, c, d, e)

--== AYC01_callbacks_depth6
-- AYC-k: nested rendering must preserve the enclosing expression and its result.
local function node(k, kids)
	return { name = "node " .. k, onClick = function(x) return x + k end, kids = kids }
end
local tree = {
	name = "root",
	onClick = function(x) return x * 2 end,
	kids = {
		{
			name = "a",
			onClick = function(x) return x - 1 end,
			kids = {
				{
					name = "b",
					onClick = function(x) return x + 10 end,
					kids = {
						{
							name = "c",
							onClick = function(x) return x .. "!" end,
							kids = { node(1, {}), node(2, { node(3, {}) }) },
						},
					},
				},
			},
		},
	},
}
local n, t = 0, tree
while t do
	local r = t.onClick(3)
	n += type(r) == "number" and r or #r
	t = t.kids[1]
end
print(n)

--== AYC02_captures_by_value_and_reference
local base = tonumber("5")
local counter = 0
local cfg = {
	label = "cfg",
	handlers = {
		inc = function() counter += base return counter end,
		get = function() return counter end,
		nested = {
			twice = function(x) return x * base end,
			deeper = {
				add = function(a, b) return a + b + base end,
			},
		},
	},
}
counter = 100
print(cfg.handlers.inc(), cfg.handlers.get(), cfg.handlers.nested.twice(3), cfg.handlers.nested.deeper.add(1, 2))

--== AYC03_closure_in_closure_in_table
local mk = {
	outer = function(seed)
		local inner = {
			step = function(v) return v + seed end,
			list = { function() return seed * 2 end, function() return seed * 3 end },
		}
		return inner.step(1) + inner.list[1]() + inner.list[2]()
	end,
	other = { val = 7, f = function() return 8 end },
}
print(mk.outer(4), mk.other.val + mk.other.f())

--== AYC04_loop_captures
local fns = {}
for i = 1, 3 do
	fns[i] = {
		id = i,
		get = function() return i end,
		sub = { mul = function(x) return x * i end, tag = "t" .. i },
	}
end
local s = 0
for _, f in fns do
	s += f.get() + f.sub.mul(2)
end
print(s, fns[2].sub.tag)

--== AYC05_mixed_long_items
local long = string.rep("x", 30)
local t = {
	alpha = long,
	beta = { long, long, { long, function(y) return #long + y end } },
	gamma = { delta = { epsilon = function() return "deep" end, zeta = long .. long } },
}
print(t.beta[3][2](1), t.gamma.delta.epsilon(), #t.gamma.delta.zeta)

--== AYC06_iife_inside_closure_inside_table
local function helper(x)
	local y = x * 2
	print("h", y)
	return y + 1
end
local k = tonumber("3")
local cfg = {
	name = "c",
	run = function(v)
		local t = { a = v, b = helper(v + k), c = k }
		return t.a + t.b + t.c
	end,
	more = { x = 1, y = function() return k end },
}
print(cfg.run(1), cfg.more.y())

--== AYC07_iife_directly_in_nested_table_with_closure
local function twice(x)
	local z = x + x
	print("t", z)
	return z
end
local k = tonumber("4")
local cfg = {
	first = function() return k end,
	inner = { a = twice(k), b = { c = twice(k + 1), d = function() return k * 2 end } },
}
print(cfg.first(), cfg.inner.a, cfg.inner.b.c, cfg.inner.b.d())

--== AYC08_closure_returning_table_with_inlined_call
local function helper(x)
	local y = x * 2
	print("h", y)
	return y + 1
end
local k = tonumber("3")
local list = { function(v) return { v, helper(v + k), k } end, { 2, function() return k end } }
local r = list[1](1)
print(r[1] + r[2] + r[3], list[2][2]())
