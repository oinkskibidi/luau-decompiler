--== DH_WX01_folded_head_twin_obs
-- wrong-extent: q hand-writes P's head (if flag then OBS; t.n += 1 end) right before a genuine P(false, tt) whose inline folds that head away
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	print(tag, d)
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
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH_WX02_folded_head_twin_plain
-- wrong-extent without an observer: hand-written head + genuine folded inline (value-equal; checks what the matcher accepts)
local function P(flag, t)
	if flag then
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
		tt.n = tt.n + 1
	end
	local r = P(false, tt)
	return r
end
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))

--== DH_WX03_folded_head_twin_obs_stmt
-- as WX01 with the call used as a statement and the result read from the table afterwards
function OBS(tag)
	local d = 0
	while debug.info(d + 1, "f") do
		d += 1
	end
	print(tag, d)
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
print(q(true, { n = 1 }))
print(q(false, { n = 2 }))
