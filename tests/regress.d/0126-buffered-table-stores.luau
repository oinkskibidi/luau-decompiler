--== DG_BUFFERED_PARAMETER_STORES
-- O2 inlines put without capturing t. The reconstructed IIFE exposes
-- its stores to TableShape, changing iteration from name,on,c to name,c,on
-- if the outer initializer is left bare.
local t = {}
local function put(x)
	x.c = 1
	x.on = 2
	x.name = 3
	return 7
end
local u = {id = missing, tag = put(t), [2] = 9}
print(u.tag, #t)
for k, v in t do print(k, v) end

--== DG_BUFFERED_OTHER_RECEIVER
-- Only other is written inside the IIFE. The unrelated empty local
-- must remain bare even in the same function.
local t = {}
local other = {}
local function put(x)
	x.c = 1
	x.on = 2
	x.name = 3
	return 7
end
local u = {id = missing, tag = put(other), [2] = 9}
print(u.tag, #t, #other)
for k, v in t do print(k, v) end
for k, v in other do print(k, v) end

--== DG_BUFFERED_SIZED_RECEIVER
-- A mixed constructor already has hash capacity. Its allocation must
-- not be replaced by an unsized initializer.
local t = {seed = 1, [3] = 3}
local function put(x)
	x.c = 1
	x.on = 2
	x.name = 3
	return 7
end
local u = {id = missing, tag = put(t), [2] = 9}
print(u.tag, #t)
for k, v in t do print(k, v) end

--== DG_BUFFERED_SETMETATABLE
-- TableShape also looks through the builtin setmetatable initializer.
local mt = {}
local t = setmetatable({}, mt)
local function put(x)
	x.c = 1
	x.on = 2
	x.name = 3
	return 7
end
local u = {id = missing, tag = put(t), [2] = 9}
print(u.tag, #t)
for k, v in t do print(k, v) end
