--== DT_DALG07_import_then_nil_and_false
-- O2 still reads unused arguments. The getter must run in item order
-- without replacing either falsy result of the inlined calls.
local function N(v)
	return nil
end
local function F(v)
	return false
end
local log = {}
setmetatable(_G, {__index = function(_, k)
	table.insert(log, k)
	return true
end})
local ok = pcall(function()
	local t = {id = first, [1] = 1, [2] = N(g1), [3] = F(g2), [4] = 9}
	print(#t, t[2], t[3], t[4])
end)
print(ok, table.concat(log, ","))

--== DT_DALG08_multipart_import_error
-- The unused a.b.c lookup must fail after first but before last.
local function K(v)
	return 7
end
local log = {}
setmetatable(_G, {__index = function(_, k)
	table.insert(log, k)
	if k == "a" then return {b = 123} end
end})
local ok = pcall(function()
	local t = {id = first, [1] = 1, [2] = K(a.b.c), [3] = last}
	print(t[2])
end)
print(ok, table.concat(log, ","))

--== DT_DALG09_import_before_positional_items
-- The keyed store must consume the buffered read before SETLIST.
local function K(v)
	return 7
end
local log = {}
setmetatable(_G, {__index = function(_, k)
	table.insert(log, k)
	return k
end})
local ok = pcall(function()
	local t = {id = first, tag = K(unused), 11, 22, last}
	print(t.tag, #t, t[1], t[2], t[3])
end)
print(ok, table.concat(log, ","))

--== DT_DALG10_import_inside_loop
-- Each iteration must evaluate the getter once and preserve the array
-- boundary across the hole, rather than splitting off the final store.
local function K(v)
	return 7
end
local log = {}
setmetatable(_G, {__index = function(_, k)
	table.insert(log, k)
	return true
end})
local ok = pcall(function()
	for i = 1, 3 do
		local t = {id = #log, [1] = i, [2] = nil, [3] = K(unused)}
		print(t.id, #t, t[1], t[3], #log)
	end
end)
print(ok, table.concat(log, ","))
