-- one counter for two getters: bit32.bor (removed from the shared library table) and `typeof` (looked up through the
-- requiring chunk's environment, getfenv(2))
local env = getfenv(2)
local count = 0
local function tick(name)
	count += 1
	return name .. "#" .. count
end
bit32.bor = nil
setmetatable(bit32, {
	__index = function(_, key)
		if key == "bor" then
			return tick("bor")
		end
		return nil
	end,
})
setmetatable(env, {
	__index = function(_, key)
		if key == "typeof" then
			return tick("typeof")
		end
		return _G[key]
	end,
})
return true
