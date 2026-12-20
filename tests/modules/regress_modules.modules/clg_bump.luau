-- the requiring chunk's environment (getfenv(2)) gets a getter for `tonumber` that first calls the program's own
-- global function Bump (defined later by the requiring chunk), then returns the real tonumber
local env = getfenv(2)
local real = tonumber
setmetatable(env, {
	__index = function(t, key)
		if key == "tonumber" then
			local bump = rawget(t, "Bump")
			if bump then
				bump()
			end
			return real
		end
		return _G[key]
	end,
})
return true
