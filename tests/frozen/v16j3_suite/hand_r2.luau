--== reuse_after_do_then_loop_capture
local fs = {}
do
	local a = 5
	print(a)
end
for i = 1, 3 do
	local x = i
	fs[i] = function() return x end
end
print(fs[1](), fs[2](), fs[3]())
--== reuse_after_do_while_capture
local fs = {}
do
	local a, b = 1, 2
	print(a + b)
end
local i = 0
while i < 3 do
	i += 1
	local x = i
	local y = x * 2
	fs[i] = function() x += 1 return x + y end
end
print(fs[1](), fs[1](), fs[2](), fs[3]())
--== reuse_temp_then_capture_in_repeat
local fs = {}
print(("x"):rep(2))
local n = 0
repeat
	n += 1
	local v = n
	fs[n] = function() v += 10 return v end
until n == 3
print(fs[1](), fs[1](), fs[2](), fs[3]())
--== capture_then_reassign_outside_loop
local x = 1
local f = function() return x end
x = 2
local g = function() return x end
x = 3
print(f(), g(), x)
--== capture_by_value_then_new_local_same_reg
local fs = {}
for i = 1, 2 do
	local a = i
	fs[#fs + 1] = function() return a end
	local b = i + 10
	fs[#fs + 1] = function() return b end
end
print(fs[1](), fs[2](), fs[3](), fs[4]())
--== loop_capture_mutated_after_closure
local fs = {}
for i = 1, 3 do
	local c = 0
	fs[i] = function() return c end
	c = i * 5
end
print(fs[1](), fs[2](), fs[3]())
--== nested_loops_captures
local fs = {}
for i = 1, 2 do
	local a = i
	for j = 1, 2 do
		local b = j
		fs[#fs + 1] = function() a += 100 return a + b end
	end
end
local r = {}
for _, f in fs do r[#r + 1] = f() end
print(table.concat(r, ","))
--== break_out_of_capture_loop_then_reuse
local fs = {}
local k = 0
while true do
	k += 1
	local z = k
	fs[k] = function() return z end
	if k >= 2 then break end
end
do
	local q = 42
	print(q)
end
print(fs[1](), fs[2]())
--== if_branch_capture_no_loop
local function mk(c)
	local f
	if c then
		local a = 1
		f = function() a += 1 return a end
	else
		local b = 10
		f = function() b += 1 return b end
	end
	return f() + f()
end
print(mk(true), mk(false))
--== table_holes_insertion_history
local t = {}
t[1] = 1
t[2] = 2
t[4] = 4
local u = {1, 2}
u[4] = 4
local w = {[1] = 1, [2] = 2, [4] = 4}
local x = {1, 2, nil, 4}
print(#t, #u, #w, #x)
--== table_ctor_cut_by_condition_length
local function f(c)
	local t = {1, 2, c and 3 or nil, 4}
	local u = {c and 1 or nil, 2, 3}
	return #t, #u
end
print(f(true))
print(f(false))
--== table_hash_ctor_vs_assign
local function f(a, b)
	local t = {x = a, y = b, [1] = a, [2] = b}
	t[3] = a
	local n = 0
	for _ in t do n += 1 end
	return #t, n
end
print(f(1, 2))
print(f(1, nil))
--== table_ctor_side_effect_between
local log = {}
local function s(v) log[#log + 1] = v return v end
local t = {a = s(1), b = s(2)}
s(3)
t.c = s(4)
local u = {s(5), s(6), [s(7)] = s(8)}
print(table.concat(log, ","), t.a, t.c, u[1], u[7])
--== multret_into_table_holes
local function g() return nil, 2, nil end
local t = {g()}
local u = {g(), g()}
print(#t, #u, select("#", g()))
--== multret_tail_and_parens
local function g() return 1, 2, 3 end
local function a() return g() end
local function b() return (g()) end
local function c() return g(), 9 end
print(select("#", a()), select("#", b()), select("#", c()))
--== inlined_multret_O2
local function pair(x) return x, x * 2 end
local function wrap(...) return select("#", ...), ... end
print(wrap(pair(3)))
print(wrap(pair(3), pair(4)))
--== metamethod_order_compare
local log = {}
local mt = { __lt = function(a, b) log[#log + 1] = "lt" return a.v < b.v end,
	__le = function(a, b) log[#log + 1] = "le" return a.v <= b.v end,
	__eq = function(a, b) log[#log + 1] = "eq" return a.v == b.v end }
local x, y = setmetatable({v = 1}, mt), setmetatable({v = 2}, mt)
print(x < y, x <= y, x > y, x >= y, x == y, x ~= y)
print(table.concat(log, ","))
--== concat_order_side_effects
local n = 0
local function c() n += 1 return tostring(n) end
local s = c() .. c() .. (c() .. c())
print(s)
--== and_or_with_calls
local log = {}
local function f(v) log[#log + 1] = tostring(v) return v end
local r = f(nil) or f(false) or f(3) and f(4) or f(5)
local q = f(1) and (f(nil) or f(2)) and f(false)
print(r, q, table.concat(log, ","))
--== while_with_break_and_return
local function f(t)
	local i = 0
	while i < #t do
		i += 1
		if t[i] == "stop" then break end
		if t[i] == "ret" then return "ret@" .. i end
	end
	return "end@" .. i
end
print(f({"a", "stop", "c"}), f({"a", "ret"}), f({"a"}))
--== repeat_with_inner_function_until
local fs = {}
local i = 0
repeat
	i += 1
	local cur = i
	fs[i] = function() return cur end
until fs[i]() >= 3
print(i, fs[1](), fs[3]())
--== deep_nesting_mix
local out = {}
for i = 1, 3 do
	local j = 0
	repeat
		j += 1
		if (i + j) % 2 == 0 then
			local w = i * j
			while w > 0 do
				w -= 2
				if w == 1 then break end
			end
			out[#out + 1] = w
		elseif j == 2 then
			continue
		else
			out[#out + 1] = -j
		end
	until j >= i
end
print(table.concat(out, ","))
