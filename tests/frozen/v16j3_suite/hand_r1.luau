--== basic_arith
local a, b = 7, 3
print(a + b, a - b, a * b, a / b, a // b, a % b, a ^ b, -a, #"abc", "x" .. a)
return a, b
--== multret_basic
local function f(...) return ... end
local function g() return 1, nil, 3 end
print(select("#", f()), select("#", f(nil)), select("#", g()))
print(f(g()))
print((g()))
local t = {g()}
print(#t, t[3])
local u = {g(), g()}
print(u[1], u[2], u[4])
return f(1, g())
--== multret_vararg
local function v(...)
	local a, b = ...
	local t = {...}
	local n = select("#", ...)
	return n, a, b, #t, ...
end
print(v())
print(v(1, nil, nil))
print(v(nil, 2))
--== inline_calls_O2
local function add(a, b) return a + b end
local function twice(x) return add(x, x), add(x, 1) end
local log = {}
local function side(x) table.insert(log, x) return x end
print(add(side(1), side(2)), twice(side(5)))
print(table.concat(log, ","))
--== eval_order_index
local log = {}
local mt = { __index = function(t, k) table.insert(log, "get " .. tostring(k)) return k end,
	__newindex = function(t, k, v) table.insert(log, "set " .. tostring(k) .. "=" .. tostring(v)) end }
local t = setmetatable({}, mt)
local x = t.a
t.b = t.c
t[t.d] = t.e
local y = t.f + t.g
print(x, y, table.concat(log, ";"))
--== eval_order_swap
local t = {1, 2, 3}
local i, j = 1, 3
t[i], t[j] = t[j], t[i]
local a, b = 1, 2
a, b = b, a
print(t[1], t[2], t[3], a, b)
--== eval_order_call_args
local n = 0
local function c() n += 1 return n end
local function show(...) print(...) end
show(c(), c(), c())
local t = {c(), c(), k = c(), c()}
print(t[1], t[2], t[3], t.k)
print(c() + c() * c())
--== closures_capture_loop
local fs = {}
for i = 1, 3 do
	fs[i] = function() return i end
end
local gs = {}
for _, v in {10, 20, 30} do
	local w = v
	table.insert(gs, function() w += 1 return w end)
end
print(fs[1](), fs[2](), fs[3](), gs[1](), gs[1](), gs[2]())
--== closures_while_fresh
local fs = {}
local i = 0
while i < 3 do
	i += 1
	local x = i * 10
	fs[i] = function() x += 1 return x end
end
print(fs[1](), fs[1](), fs[2](), fs[3]())
--== closures_repeat_scope
local fs = {}
local i = 0
repeat
	i += 1
	local x = i
	fs[i] = function() return x end
until x >= 3
print(fs[1](), fs[2](), fs[3]())
--== closures_write_visible
local x = 1
local function get() return x end
local function set(v) x = v end
set(5)
print(get(), x)
x = 9
print(get())
--== close_on_break
local fs = {}
for i = 1, 5 do
	local v = i * 2
	fs[#fs + 1] = function() return v end
	if i == 3 then break end
end
print(#fs, fs[1](), fs[3]())
--== close_on_return_in_loop
local function find(t, want)
	for i, v in t do
		local hit = v
		local f = function() return hit, i end
		if v == want then return f end
	end
	return nil
end
local f = find({5, 6, 7}, 6)
print(f())
print(find({1}, 9))
--== close_sibling_branches
local function mk(c)
	local fs = {}
	for i = 1, 3 do
		local a = i
		if c then
			fs[i] = function() return a end
		else
			local b = i * 100
			fs[i] = function() return b end
		end
	end
	return fs[1]() + fs[3]()
end
print(mk(true), mk(false))
--== close_continue
local fs = {}
for i = 1, 6 do
	local v = i
	if i % 2 == 0 then
		fs[#fs + 1] = function() return v end
		continue
	end
	v = -v
	fs[#fs + 1] = function() return v end
end
local s = {}
for _, f in fs do table.insert(s, f()) end
print(table.concat(s, ","))
--== nested_loop_exits
local out = {}
for i = 1, 4 do
	for j = 1, 4 do
		if j > i then break end
		if (i + j) % 3 == 0 then continue end
		table.insert(out, i * 10 + j)
	end
	if i == 3 then
		local k = 0
		while true do
			k += 1
			if k > 2 then break end
			table.insert(out, -k)
		end
	end
end
print(table.concat(out, ","))
--== repeat_until_local
local n = 0
repeat
	local done = n >= 3
	n += 1
until done
print(n)
local m = 0
repeat
	m += 1
	local stop = m * 2
	if m == 1 then continue end
until stop > 5
print(m)
--== while_complex_cond
local a, b, n = 10, 0, 0
while (a > 0 and b < 20) or n == 0 do
	a -= 3
	b += 4
	n += 1
end
print(a, b, n)
--== if_chains
local function cls(x)
	if x == nil then return "nil"
	elseif type(x) == "number" and x < 0 then return "neg"
	elseif type(x) == "number" then return x > 100 and "big" or "small"
	else return "other" end
end
print(cls(nil), cls(-1), cls(5), cls(500), cls("s"))
--== value_regions
local function f(a, b, c)
	local x = a and b or c
	local y = not a == not b
	local z = if a then b else c
	local w = (a or b) and (b or c)
	local q = a ~= nil and a > 1
	return x, y, z, w, q
end
print(f(1, 2, 3))
print(f(nil, false, 3))
print(f(false, nil, nil))
--== table_ctor_basic
local k = "key"
local t = {1, 2, 3, x = 4, [k] = 5, [10] = 6, "a"}
print(#t, t[4], t.x, t.key, t[10])
--== table_ctor_split_branch
local function mk(c)
	local t = {a = 1, b = c and 2 or 3, c = 4}
	return t.a, t.b, t.c
end
print(mk(true))
print(mk(false))
--== table_ctor_call_inside
local n = 0
local function nx() n += 1 return n end
local t = {first = nx(), nx(), nx(), last = nx()}
print(t.first, t[1], t[2], t.last)
--== table_holes_length
local t = {1, 2, nil, 4}
local u = {nil, nil, 3}
local w = {}
w[1] = 1 w[2] = 2 w[4] = 4
local v = {1, 2, nil, 4, nil}
print(#t, #u, #w, #v)
local h = {n = 1, 1, nil, 3}
print(#h)
--== table_ctor_hash_then_store
local function f(a)
	local t = {x = a}
	t.y = a + 1
	t[1] = a
	t[3] = a
	return #t, t.x, t.y
end
print(f(5))
--== table_ctor_loop_rebuild
local out = {}
for i = 1, 3 do
	local t = {i, i * 2}
	if i == 2 then t[4] = 9 end
	out[i] = #t
end
print(out[1], out[2], out[3])
--== table_setlist_multret
local function g() return 1, 2, 3 end
local t = {0, g()}
local u = {g(), 0}
print(#t, #u, t[4], u[2])
--== numeric_for_edge
local s = 0
for i = 10, 1, -3 do s += i end
for i = 1, 0 do s += 1000 end
for i = 0.5, 2 do s += i end
print(s)
--== generic_for_variants
local t = {"a", "b", "c"}
local r = {}
for i, v in ipairs(t) do table.insert(r, i .. v) end
for k in pairs({x = 1}) do table.insert(r, k) end
for i, v in next, t do table.insert(r, v) end
print(table.concat(r, ","))
--== string_interp
local name, n = "x", 3
print(`hello {name} {n + 1} {"lit"}`)
print(("%s-%d"):format(name, n))
--== method_calls
local obj = {v = 1}
function obj:inc(n) self.v += n return self end
function obj.get(self) return self.v end
obj:inc(2):inc(3)
print(obj:get(), obj.get(obj))
--== upvalue_chain
local function outer()
	local a = 1
	local function mid()
		local b = 2
		return function()
			a += 1
			b += 1
			return a + b
		end
	end
	local f = mid()
	return f(), f(), a
end
print(outer())
--== recursion_local_function
local function fib(n) if n < 2 then return n end return fib(n - 1) + fib(n - 2) end
print(fib(15))
--== error_propagation
local ok, err = pcall(function() error("boom", 0) end)
print(ok, err)
local ok2, err2 = pcall(function() local x = nil; return x.y end)
print(ok2)
error("final", 0)
--== compound_assign_index
local t = {a = 1, [2] = 3}
local k = 2
t.a += 5
t[k] *= 2
t.a ..= "!"
print(t.a, t[2])
--== shadowing
local x = 1
do
	local x = x + 1
	print(x)
end
print(x)
local x = x * 10
print(x)
--== goto_like_break_in_repeat
local i = 0
repeat
	i += 1
	if i == 2 then continue end
	if i == 4 then break end
until i > 10
print(i)
--== long_and_or_conditions
local function f(a, b, c, d)
	if (a and not b) or (c and d) or (not a and not c) then return 1 end
	if a == b or c ~= d then return 2 end
	return 3
end
print(f(1, nil, nil, nil), f(nil, nil, 1, 1), f(1, 1, 1, 2), f(1, 1, 1, 1), f(nil, 1, 1, nil))
--== return_in_nested_loops
local function f(n)
	for i = 1, n do
		for j = 1, n do
			if i * j == 6 then return i, j end
		end
	end
	return -1
end
print(f(3), f(2))
--== varargs_in_ctor_and_call
local function f(...)
	local t = {n = select("#", ...), ...}
	return t.n, #t, math.max(...)
end
print(f(3, 1, 2))
--== globals
G1 = 5
G2 = G1 + 1
print(G1, G2, rawget(_G, "G1"))
--== vector_and_constants
local v = vector.create(1, 2, 3)
print(v.x + v.y + v.z, 1e300 * 10, -0.0, 0.1 + 0.2, 2^53)
