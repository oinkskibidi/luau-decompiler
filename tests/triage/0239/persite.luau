--== PS01_GSUB_CALLBACK
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local function cb(c)
	print("cb", names())
	return c
end
local function F(x)
	local s = string.gsub("ab", "a", cb)
	return s .. x
end
local function G(x)
	local s = string.gsub("ab", "a", "z")
	return s .. x
end
local function run(v)
	return F(v) .. G(v)
end
print(run(1))

--== PS02_SORT_COMPARATOR
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local seen = false
local function cmp(a, b)
	if not seen then
		seen = true
		print("cmp", names())
	end
	return a < b
end
local function F(x)
	local t = { 3, 1, x }
	table.sort(t, cmp)
	return t[1]
end
local function G(x)
	local t = { 3, 1, x }
	table.sort(t)
	return t[1]
end
local function run(v)
	return F(v) + G(v)
end
print(run(2))

--== PS03_FOREACH_CALLBACK
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local function each(k, v)
	print("each", k, names())
end
local function F(x)
	table.foreach({ x }, each)
	return x + 1
end
local function G(x)
	local n = 0
	table.foreach({ x, x }, function() n += 1 end)
	return x + n
end
local function run(v)
	return F(v) * G(v)
end
print(run(2))

--== PS04_REPLACED_MEMBER
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
string.rep = function(s, n, ...)
	print("rep", names())
	return s
end
local function F(x)
	local s = string.rep("a", x)
	return s .. x
end
local function G(x)
	local s = string.upper("a")
	return s .. x
end
local function run(v)
	return F(v) .. G(v)
end
print(run(2))

--== PS05_REPLACED_MEMBER_ALIAS
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local S = string
S.len = function(s, ...)
	print("len", names())
	return 1
end
local function F(x)
	local n = string.len(tostring(x))
	return n + x
end
local function G(x)
	local s = string.sub("abc", 1, x)
	return #s + x
end
local function run(v)
	return F(v) + G(v)
end
print(run(2))

--== PS06_STRING_METATABLE_KEYS
-- Same mechanism, different keys: only F's method key reaches the observer.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
getmetatable("").__index = {
	upper = string.upper,
	watch = function(s, ...)
		print("watch", names())
		return s
	end,
}
local function F(x)
	local s = ("a"):watch()
	return s .. x
end
local function G(x)
	local s = ("a"):upper()
	return s .. x
end
local function run(v)
	return F(v) .. G(v)
end
print(run(2))

--== PS07_LATE_INDEX_AFTER_SITE
-- run (holding both sites) is defined before the metatable exists.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local obj = { w = 5 }
local plain = { v = 2 }
local function F(x)
	return x + obj.v
end
local function G(x)
	return x * plain.v + obj.w
end
local function run(v)
	return F(v) + G(v)
end
setmetatable(obj, { __index = function(t, k)
	print("index", k, names())
	return 1
end })
print(run(3))

--== PS08_LATE_CALL_AND_LT
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site H refuse H(v)=>NOINL(H)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local a, b = {}, {}
local function F(x)
	return a(x) + 1
end
local function H(x)
	return (a < b) and x or -x
end
local function G(x)
	return (x < 3) and x or -x
end
local function run(v)
	return F(v) + H(v) + G(v)
end
local mt = {
	__call = function(self, x)
		print("call", names())
		return x
	end,
	__lt = function(p, q)
		print("lt", names())
		return true
	end,
}
setmetatable(a, mt)
setmetatable(b, mt)
print(run(2))

--== PS09_LATE_NEWINDEX_EQ_LEN
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site H refuse H(v)=>NOINL(H)(v)
-- @site K refuse K(v)=>NOINL(K)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local p, q = {}, {}
local plain = {}
local function F(x)
	p.k = x
	return x
end
local function H(x)
	return p == q and x or 0
end
local function K(x)
	return #p + x
end
local function G(x)
	plain.k = x
	return #plain + x
end
local function run(v)
	return F(v) + H(v) + K(v) + G(v)
end
local mt = {
	__newindex = function(t, k, v) print("newindex", names()) end,
	__eq = function() print("eq", names()) return true end,
	__len = function() print("len", names()) return 1 end,
}
setmetatable(p, mt)
setmetatable(q, mt)
print(run(2))

--== PS10_LATE_TOSTRING
-- tostring reaches __tostring for F's operand only.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local obj = setmetatable({}, { __tostring = function()
	print("tostring", names())
	return "obj"
end })
local function F(x)
	return tostring(obj) .. x
end
local function G(x)
	return tostring(x) .. x
end
local function run(v)
	return F(v) .. G(v)
end
print(run(2))

--== PS11_WRAP_INSPECTS_MAIN
-- A coroutine.wrap body inside F reads the suspended main thread; G's wrap body is pure.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local MAIN = coroutine.running()
local function stackOf(th, ...)
	local o = {}
	for l = 1, 12 do
		local n = INFO(th, l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local function F(x)
	coroutine.wrap(function()
		print("main", stackOf(MAIN))
	end)()
	return x + 1
end
local function G(x)
	local n = coroutine.wrap(function(a)
		return a * 2
	end)(x)
	return n + 1
end
local function run(v)
	return F(v) + G(v)
end
print(run(2))

--== PS12_SUSPENDED_IN_CALLEE
-- F yields while active; the resumer inspects the suspended coroutine's frames. G never yields.
-- @site F refuse F(a)=>NOINL(F)(a)
-- @site G restore G(v)=>NOINL(G)(v)
-- @site G2 restore G(a)=>NOINL(G)(a)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function stackOf(th, ...)
	local o = {}
	for l = 1, 12 do
		local n = INFO(th, l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local function F(x)
	local y = coroutine.yield(x)
	return y + 1
end
local function G(x)
	return x * 3
end
local function run(v)
	local a = G(v)
	return F(a) + G(a)
end
local co = coroutine.create(run)
coroutine.resume(co, 2)
print("suspended", stackOf(co))
print(coroutine.resume(co, 5))

--== PS13_CLOSURE_CALLED_INSIDE
-- F creates and immediately calls an observing closure (the channel is inside F's extent).
-- G returns an observing closure but never calls it; run calls it after G returned.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function names(...)
	local o = {}
	for l = 2, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local function F(x)
	local c = function() return names() end
	print("inside", c())
	return x + 1
end
local function G(x)
	local k = x * 2
	return function() return names() .. k end
end
local function run(v)
	local a = F(v)
	local later = G(v)
	print("later", later())
	return a
end
print(run(2))

--== PS14_SAME_CALLEE_DIFFERENT_ARGUMENT
-- One callee, two sites: only the site that passes the observer may not be restored.
-- @site F(obs) refuse F(obs,=>NOINL(F)(obs,
-- @site F(pure) restore F(pure,=>NOINL(F)(pure,
local INFO = debug.info
local function NOINL(f, ...) return f end
local function obs(x, ...)
	print("obs", INFO(2, "n"))
	return x
end
local function pure(x)
	return x * 2
end
local function F(fn, x)
	local k = x + 1
	return fn(k)
end
local function run(v)
	local a = F(obs, v)
	local b = F(pure, v)
	return a + b
end
print(run(2))

--== PS15_OBSERVER_THROUGH_RETURNED_CLOSURE
-- H returns the observer; F receives it as an argument and calls it. F's body has no channel token.
-- @site F refuse F(hook,=>NOINL(F)(hook,
-- @site H restore H(v)=>NOINL(H)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function H(x)
	local tag = x + 1
	return function(...)
		print("hook", tag, INFO(2, "n"))
	end
end
local function F(fn, x)
	fn()
	return x * 2
end
local function run(v)
	local hook = H(v)
	return F(hook, v)
end
print(run(2))

--== PS16_HOOK_TABLE_SET_LATER
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local HOOKS = { on = function(x) return x end, off = function(x) return x end }
local function F(x)
	return HOOKS.on(x) + 1
end
local function G(x)
	return HOOKS.off(x) + 1
end
local function run(v)
	return F(v) + G(v)
end
HOOKS.on = function(x, ...)
	print("on", INFO(2, "n"))
	return x
end
print(run(2))

--== PS17_XPCALL_HANDLER_PER_SITE
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function fail(...)
	error("boom")
end
local function handler(e)
	local o = {}
	for l = 1, 12 do
		local n = INFO(l, "n")
		if n == nil then break end
		if n ~= "" then o[#o + 1] = n end
	end
	return table.concat(o, ",")
end
local function F(x)
	local ok, msg = xpcall(fail, handler)
	return msg .. x
end
local function G(x)
	local ok, msg = pcall(fail)
	return tostring(ok) .. x
end
local function run(v)
	return F(v) .. G(v)
end
print(run(2))

--== PS18_ERROR_LEVEL_PER_SITE
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local function NOINL(f, ...) return f end
local function F(x)
	if x > 0 then
		error("boom", 2)
	end
	return x
end
local function G(x)
	if x > 0 then
		error("bang", 1)
	end
	return x
end
local function pos(ok, m)
	return tostring(ok) .. ":" .. (m:find("^t:%d+:") and "pos" or "nopos")
end
local function run(v)
	return F(v)
end
local function run2(v)
	return G(v)
end
print(pos(pcall(run, 1)), pos(pcall(run2, 1)))

--== PS19_NESTED_EXTENT
-- F inlines E, which calls the observer: both the E-in-F site and the outer F site are refused. G is free.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site E refuse E(x)=>NOINL(E)(x)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function watch(...)
	print("watch", INFO(2, "n"), INFO(3, "n"))
end
local function E(x)
	watch()
	return x + 1
end
local function F(x)
	local k = E(x)
	return k * 2
end
local function G(x)
	return x - 1
end
local function run(v)
	return F(v) + G(v)
end
print(run(2))

--== PS20_G_INDEX_ABSENT_VS_PRESENT
-- _G gets a late __index observer: F reads an absent global, G reads a present library.
-- @site F refuse F(v)=>NOINL(F)(v)
-- @site G restore G(v)=>NOINL(G)(v)
local INFO = debug.info
local function NOINL(f, ...) return f end
local function F(x)
	local t = absentGlobal
	return x + (t and 1 or 0)
end
local function G(x)
	return math.max(x, 1)
end
local function run(v)
	return F(v) + G(v)
end
setmetatable(_G, { __index = function(_, k)
	print("global", k, INFO(2, "n"))
	return nil
end })
print(run(3))
