-- counts the requiring chunk's environment lookups of `string` (an __index getter: the key is not in the
-- environment table itself); EnvCount() reports the count
local env = getfenv(2)
local count = 0
setmetatable(env, {
	__index = function(_, key)
		if key == "string" then
			count += 1
		end
		return _G[key]
	end,
})
_G.EnvCount = function()
	return count
end
return true
