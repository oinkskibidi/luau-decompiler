-- removes math.ceil; a getter counts its reads and returns the real function; CeilReads() reports the count
local real = math.ceil
local count = 0
math.ceil = nil
setmetatable(math, {
	__index = function(_, key)
		if key == "ceil" then
			count += 1
			return real
		end
		return nil
	end,
})
_G.CeilReads = function()
	return count
end
return true
