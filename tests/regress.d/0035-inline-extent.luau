--== DH01_prefix_if_upvalue_callee
-- DH: moving an expression beyond its valid extent can reorder side effects.
-- DH/R26: q hand-writes P's head (if flag then OBS; t.n += 1 end) right before a genuine P(false, tt) whose inline folds that head away; P is an upvalue of q
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function P(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	if f then
		OBS("w")
		tt.n = tt.n + 1
	end
	local r = P(false, tt)
	return r
end
REF.P, REF.q = P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH02_prefix_if_statement_call
-- DH/R26: as DH01 with the call used as a statement (result stored into the table by P)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function P(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
end
local function q(...)
	local f, tt = ...
	if f then
		OBS("w")
		tt.n = tt.n + 1
	end
	P(false, tt)
	return tt.m
end
REF.P, REF.q = P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH03_prefix_if_local_callee
-- DH/R26: P is a local function of q (local candidate), the hand-written head follows P's definition
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function q(...)
	local f, tt = ...
	local function P(flag, t)
		if flag then
			OBS("w")
			t.n = t.n + 1
		end
		local a = t.n * 2
		local b = a + t.n
		local c = b * a + 1
		local d = c - b * 3
		local e = d + a * c
		local g = e % 7 + b
		return g
	end
	REF.P = P
	if f then
		OBS("w")
		tt.n = tt.n + 1
	end
	local r = P(false, tt)
	return r
end
REF.q = q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH04_suffix_if_folded_tail
-- DH/R26: the genuine P(tt, false) inline loses P's tail (if z then OBS; t.n += 1 end); q hand-writes that tail right after the call
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function P(t, z)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
	if z then
		OBS("w")
		t.n = t.n + 1
	end
end
local function q(...)
	local f, tt = ...
	P(tt, false)
	if f then
		OBS("w")
		tt.n = tt.n + 1
	end
	return tt.m, tt.n
end
REF.P, REF.q = P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH05_prefix_other_callee_inline
-- DH/R26: the head is a GENUINE inline of another function G whose body equals P's head; P(false, tt) follows (its head folded)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	G(f, tt)
	local r = P(false, tt)
	return r
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH07_prefix_if_in_loop
-- DH/R26: hand-written head + folded genuine call inside a numeric for loop body
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function P(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	local s = 0
	for i = 1, 2 do
		if f then
			OBS("w")
			tt.n = tt.n + 1
		end
		local r = P(false, tt)
		s = s + r
	end
	return s
end
REF.P, REF.q = P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH08_prefix_nested_callee_composition
-- DH (producer refinement): P calls G unconditionally (G inlined into P's template => prefix carries G's lines); q does G(f, tt); P(false, tt)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(flag, t)
	G(flag, t)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	G(f, tt)
	local r = P(false, tt)
	return r
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH10_statement_composition
-- DH (statement calls): P(flag, t) = G(flag, t) + own tail (no result); q does G(f, tt); P(false, tt)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(flag, t)
	G(flag, t)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
end
local function q(...)
	local f, tt = ...
	G(f, tt)
	P(false, tt)
	return tt.m
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH11_suffix_composition
-- DH (suffix): P(t, z) = own tail + G(z, t) at the end; q does P(tt, false); G(f, tt)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(t, z)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
	G(z, t)
end
local function q(...)
	local f, tt = ...
	P(tt, false)
	G(f, tt)
	return tt.m, tt.n
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH12_sandwich_composition
-- DH composition with own code at both ends: P(f,tt,false,false); G(g,tt); P(false,tt,false,h) where P = own T1 (if a) + G(b,t) + own T2 (if c)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(a, t, b, c)
	if a then
		t.x = t.x * 2 + 1
		t.y = t.x - 3
	end
	G(b, t)
	if c then
		t.z = t.x * t.n + 7
		t.w = t.z % 5
	end
end
local function q(...)
	local f, tt, g, h = ...
	P(f, tt, false, false)
	G(g, tt)
	P(false, tt, false, h)
	return tt.x, tt.n, tt.z, tt.w
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { x = 1, n = 1 }, true, true))
print(q(false, { x = 2, n = 2 }, false, true))

--== WIP_DH_NIL_SPECIALIZED_PREFIX
-- A caller-owned conditional prefix must not become part of a nil-specialized call.
function TRACE_DEPTH(label)
	local depth = 0
	while debug.info(depth + 1, "f") do
		depth += 1
	end
	print(label, depth)
end
local function calculate(enabled, box)
	if enabled ~= nil then
		TRACE_DEPTH("prefix")
		box.value += 2
	end
	local a = box.value * 3
	local b = a - box.value
	local c = b * a + 5
	local d = c + b * 4
	local e = d - a * c
	local f = e % 11 + b
	return f
end
local function launch(...)
	local enabled, box = ...
	if enabled ~= nil then
		TRACE_DEPTH("prefix")
		box.value += 2
	end
	return calculate(nil, box)
end
print(launch(true, {value = 4}))
print(launch(nil, {value = 6}))

--== DH06_prefix_metamethod_arith_g1
-- DH/R26 (producer's hypothesis): P's first effect `local _ = x + 1` is dead but may run __add; P(5, tt) folds it (g1 drops the constant local); q hand-writes `local _ = v + 1` with v a table whose __add observes the frame
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local mt = { __add = function(a, b)
	OBS("add")
	return 0
end }
local function P(x, t)
	local _ = x + 1
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local v, tt = ...
	local _ = v + 1
	local r = P(5, tt)
	return r
end
REF.P, REF.q = P, q
print(q(setmetatable({}, mt), { n = 1 }))
print(q(3, { n = 2 }))

--== DH09_twin_control_direct_call
-- DH08's twin: q calls P(f, tt) directly (same O2 bytecode and lines at g1?); restoring P(f, tt) is right here, wrong in DH08
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(flag, t)
	G(flag, t)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	local g = e % 7 + b
	return g
end
local function q(...)
	local f, tt = ...
	local r = P(f, tt)
	return r
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH10b_statement_twin
-- DH10's twin: q calls P(f, tt) (a comment line keeps every line number aligned)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(flag, t)
	G(flag, t)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
end
local function q(...)
	local f, tt = ...
	-- (G runs inside P here)
	P(f, tt)
	return tt.m
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH11b_suffix_twin
-- DH11's twin: q calls P(tt, f)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(t, z)
	local a = t.n * 2
	local b = a + t.n
	local c = b * a + 1
	local d = c - b * 3
	local e = d + a * c
	t.m = e % 7 + b
	G(z, t)
end
local function q(...)
	local f, tt = ...
	P(tt, f)
	-- (G runs inside P here)
	return tt.m, tt.n
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH12b_sandwich_twin
-- DH12's twin: q calls P(f, tt, g, h) once (comment lines keep line numbers aligned)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.G and "G" or f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function G(flag, t)
	if flag then
		OBS("w")
		t.n = t.n + 1
	end
end
local function P(a, t, b, c)
	if a then
		t.x = t.x * 2 + 1
		t.y = t.x - 3
	end
	G(b, t)
	if c then
		t.z = t.x * t.n + 7
		t.w = t.z % 5
	end
end
local function q(...)
	local f, tt, g, h = ...
	P(f, tt, g, h)
	-- (G runs inside P here)
	-- (second half)
	return tt.x, tt.n, tt.z, tt.w
end
REF.G, REF.P, REF.q = G, P, q
print(q(true, { x = 1, n = 1 }, true, true))
print(q(false, { x = 2, n = 2 }, false, true))

--== DH13_p_halves
-- two partial calls of P (each folds the other half): restoring ONE call P(f, tt, h) must stay unobservable
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function P(a, t, c)
	if a then
		OBS("t1")
		t.x = t.x * 2 + 1
		t.y = t.x - 3
	end
	if c then
		OBS("t2")
		t.z = t.x * t.y + 7
		t.w = t.z % 5
	end
end
local function q(...)
	local f, tt, h = ...
	P(f, tt, false)
	P(false, tt, h)
	return tt.x, tt.y, tt.z, tt.w
end
REF.P, REF.q = P, q
print(q(true, { x = 1 }, true))
print(q(false, { x = 2, y = 0 }, true))

--== DH13b_p_halves_twin
-- DH13's twin: one call P(f, tt, h)
REF = {}
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	local f = debug.info(2, "f")
	print(tag, d, f == REF.P and "P" or f == REF.q and "q" or "other")
end
local function P(a, t, c)
	if a then
		OBS("t1")
		t.x = t.x * 2 + 1
		t.y = t.x - 3
	end
	if c then
		OBS("t2")
		t.z = t.x * t.y + 7
		t.w = t.z % 5
	end
end
local function q(...)
	local f, tt, h = ...
	P(f, tt, h)
	-- (second half)
	return tt.x, tt.y, tt.z, tt.w
end
REF.P, REF.q = P, q
print(q(true, { x = 1 }, true))
print(q(false, { x = 2, y = 0 }, true))

--== WIP_DH_NO_COPIED_PREFIX_CONTROL
-- A genuine specialized call with no neighboring copy must retain its value and observer order.
function TRACE_DEPTH(label)
	local depth = 0
	while debug.info(depth + 1, "f") do
		depth += 1
	end
	print(label, depth)
end
local function calculate(enabled, box)
	if enabled ~= nil then
		TRACE_DEPTH("prefix")
		box.value += 2
	end
	local a = box.value * 3
	local b = a - box.value
	local c = b * a + 5
	local d = c + b * 4
	local e = d - a * c
	local f = e % 11 + b
	return f
end
local function launch(...)
	local enabled, box = ...
	TRACE_DEPTH("outside")
	return calculate(nil, box)
end
print(launch(true, {value = 4}))
print(launch(nil, {value = 6}))
