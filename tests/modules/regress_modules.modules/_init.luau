-- another script of the program (runs first): hooks the test program calls without naming `require`
local realFloor = math.floor
_G.ReplaceFloor = function()
	math.floor = function(x)
		return realFloor(x), "hook"
	end
end
_G.RebindMath = function()
	-- level 2 = the caller: rebinds `math` in the calling chunk's environment only
	getfenv(2).math = setmetatable({ floor = function(x)
		return realFloor(x) + 1000
	end }, { __index = math })
end
