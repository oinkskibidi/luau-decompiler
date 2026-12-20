-- a lazily loaded global: the requiring chunk's environment (getfenv(2)) resolves `Counter` through an __index getter
-- that counts the lookups; LazyCount() reports the count
local env = getfenv(2)
local count = 0
local store = { n = 0 }
setmetatable(env, {
	__index = function(_, key)
		if key == "Counter" then
			count += 1
			return store
		end
		return _G[key]
	end,
})
_G.LazyCount = function()
	return count
end
return true
