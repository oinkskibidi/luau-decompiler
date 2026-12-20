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
