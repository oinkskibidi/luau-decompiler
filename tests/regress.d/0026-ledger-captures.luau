--== CY_COB01_byref_capture_in_branch_outlives_it_first_web_folded
-- fix_scopes 2026-11-04 03:22 UTC (found while validating the CO change; NEW, pre-existing, WRONG VALUE).
-- Normal/roblox O1g0 O1g1 O2g0 O2g1 (O0 and g2 pass): expected `q` / `3`, printed program gives `q` / `1`.
-- Fails on stable v16j 9f81ae72, WIP k16 789eb582, D2'' v2 8405aa13, integ k43' f9d2e295 and the CO builds; passes
-- with CO-b (work/co/fix_cob prototype). Printed (O1g0): `fn1(fn2({q = tbl4.f(0), _ = nil}))` (acc's first table
-- folded into the call: no printed variable for the register), then `if ... then local tbl5 = {tbl4.f(1)} ...
-- function v1() return #tbl5 end end` and `local tbl5 = {1, 2, 3}` after the if: the closure captured the
-- branch-local, the write after the branch (the capture is still open: acc is declared outside the if, no
-- CLOSEUPVALS at the branch end) declares another local.
-- Root cause: Printer:assign declares a fresh local at the first write of a register that has no active variable,
-- in the current (nested) block; Structurer:hoistInfo hoists a branch's register only when the branch's VALUE is
-- read after it, not when a by-reference capture made in the branch outlives it (the closure reads it through the
-- upvalue, and the later write is another web). Fix CO-b: Printer:hoist also declares, before the statement, a
-- by-reference-captured register the statement writes, that has no active variable, when a capture of it can be
-- open on an edge leaving the statement (FuncCtx:captureLeaves).
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
log(keys(acc))
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N1_nil_local_first_write_in_branch
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local get
local acc
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N2_folded_first_web
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
log(keys(acc))
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N3_read_first_web_after
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local acc = {}
acc.q = G.f(0)
local get
if D[2] < D[3] then
	acc = {G.f(1)}
	get = function() return #acc end
end
log(keys(acc))
acc = {1, 2, 3}
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N4_number_no_table
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local x = 0
local get
if D[2] < D[3] then
	x = G.f(1)
	get = function() return x end
end
x = 7
log(get and get())
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N5_closure_writes_then_outer_reads
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local x = 0
local set
if D[2] < D[3] then
	x = G.f(1)
	set = function(v) x = v end
end
if set then set(9) end
log(x)
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))

--== CY_N6_in_function_param
local Lg = {}
local function log(...)
	local n = select('#', ...)
	local t = {}
	for i = 1, n do t[i] = tostring((select(i, ...))) end
	Lg[#Lg + 1] = table.concat(t, ' ')
end
local function keys(t)
	local ks = {}
	for k in pairs(t) do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ',')
end
local D = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5, 8}
local CAP = {}
local G = {n = 0}
function G.f(x)
	G.n += 1
	return x
end
local function run(x)
	local get
	if D[2] < D[3] then
		x = G.f(1)
		get = function() return x end
	end
	x = 7
	return get and get()
end
log(run(0))
for _, f in CAP do log(f()) end
print(table.concat(Lg, '\n'))
