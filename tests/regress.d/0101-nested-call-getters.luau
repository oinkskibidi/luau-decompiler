--== R101_nested_call_getter_order
-- All 48 callee lookups must precede the lookup of x. Calls then run in reverse
-- lookup order, forwarding every result (including the nil in the middle).
local function chain()
	return f(f(f(f(f(f(f(f(
		f(f(f(f(f(f(f(f(
		f(f(f(f(f(f(f(f(
		f(f(f(f(f(f(f(f(
		f(f(f(f(f(f(f(f(
		f(f(f(f(f(f(f(f(x))))))))
		)))))))) )))))))) )))))))) )))))))) ))))))))
end
local reads = 0
setfenv(chain, setmetatable({}, { __index = function(_, key)
	reads += 1
	local pos = reads
	if key == "x" then
		return pos
	end
	return function(...)
		print(key, pos, reads, ...)
		return pos, nil, select("#", ...)
	end
end }))
print(chain())
