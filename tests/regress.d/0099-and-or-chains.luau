--== R099_counted_chains
-- An and / or chain into one register used to collapse only its last few operands (the size check counted the
-- collapsed tail as one instruction) and printed the rest as nested ifs; an and-chain was also refused because a
-- write of the target after a test of it looked like it discarded the tested value. Every operand must still run
-- once, in order, and stop at the first operand that decides the result.
local log = {}
local t = setmetatable({}, { __index = function(_, k)
	table.insert(log, k)
	return if k == "a5" then false else k
end })
local v = t.a0 and t.a1 and t.a2 and t.a3 and t.a4 and t.a5 and t.a6 and t.a7 and t.a8 and t.a9 and t.a10 and t.a11
local w = t.a5 or t.a0 or t.a1 or t.a2 or t.a3 or t.a4 or t.a6 or t.a7 or t.a8 or t.a9 or t.a10 or t.a11
local x = t.b0 and t.b1 and t.b2 and t.b3 and t.b4 and t.b5 and t.b6 and t.b7 and t.b8 and t.b9 and t.b10 and t.b11
local y = t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5 or t.a5
print(v, w, x, y, #log, table.concat(log, " "))

--== R099_tested_value_reused
-- A tested value that the next operand reads again must not be duplicated into the expression (its getter would
-- run twice): `v.b` reads v, and v is an index with a getter.
local n = 0
local t = setmetatable({}, { __index = function(_, k)
	n += 1
	return setmetatable({}, { __index = function(_, k2)
		n += 10
		return k .. k2
	end })
end })
local v = t.a
if v then
	v = v.b
end
local u = t.c
if u then
	u = u.d
	if u then
		u = t.e
	end
end
local w = t.f
if w then
	if w then
		w = t.g
	end
end
print(v, u, w, n)

--== R099_copy_before_test
-- T copied to another register before the test: the copy keeps the first value, the chain continues in T.
local n = 0
local t = setmetatable({}, { __index = function(_, k)
	n += 1
	return k
end })
local v = t.a
local c = v
if v then
	v = t.b
	if v then
		v = t.c
	end
end
print(v, c, n)

--== R099_mixed_and_or
-- `a and b or c` chains: the falsy path of the and part joins the or part.
local log = {}
local t = setmetatable({}, { __index = function(_, k)
	table.insert(log, k)
	return if k == "f" then false else k
end })
local v = t.a and t.b or t.c
local w = t.f and t.b or t.c
local x = t.a and t.f or t.c and t.d or t.e
local y = (t.f or t.a) and (t.f or t.b) and (t.c or t.f)
print(v, w, x, y, table.concat(log, " "))

--== R099_long_chain
-- A chain long enough that its expression exceeds the inline depth limit still evaluates each operand once.
local log = 0
local t = setmetatable({}, { __index = function(_, k)
	log += 1
	return k
end })
local v = t.a0 and t.a1 and t.a2 and t.a3 and t.a4 and t.a5 and t.a6 and t.a7 and t.a8 and t.a9
	and t.a10 and t.a11 and t.a12 and t.a13 and t.a14 and t.a15 and t.a16 and t.a17 and t.a18 and t.a19
	and t.a20 and t.a21 and t.a22 and t.a23 and t.a24 and t.a25 and t.a26 and t.a27 and t.a28 and t.a29
	and t.a30 and t.a31 and t.a32 and t.a33 and t.a34 and t.a35 and t.a36 and t.a37 and t.a38 and t.a39
	and t.a40 and t.a41 and t.a42 and t.a43 and t.a44 and t.a45 and t.a46 and t.a47 and t.a48 and t.a49
	and t.a50 and t.a51 and t.a52 and t.a53 and t.a54 and t.a55 and t.a56 and t.a57 and t.a58 and t.a59
local w = t.a0 or t.a1 or t.a2 or t.a3 or t.a4 or t.a5 or t.a6 or t.a7 or t.a8 or t.a9
	or t.a10 or t.a11 or t.a12 or t.a13 or t.a14 or t.a15 or t.a16 or t.a17 or t.a18 or t.a19
	or t.a20 or t.a21 or t.a22 or t.a23 or t.a24 or t.a25 or t.a26 or t.a27 or t.a28 or t.a29
	or t.a30 or t.a31 or t.a32 or t.a33 or t.a34 or t.a35 or t.a36 or t.a37 or t.a38 or t.a39
	or t.a40 or t.a41 or t.a42 or t.a43 or t.a44 or t.a45 or t.a46 or t.a47 or t.a48 or t.a49
	or t.a50 or t.a51 or t.a52 or t.a53 or t.a54 or t.a55 or t.a56 or t.a57 or t.a58 or t.a59
print(v, w, log)
