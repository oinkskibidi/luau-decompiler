-- removes two bit32 members and installs a getter on the library table: each read returns the member's name and the
-- read's position (the program's own module; the decompiler never sees it)
local count = 0
bit32.band = nil
bit32.bor = nil
setmetatable(bit32, {
	__index = function(_, key)
		if key == "band" or key == "bor" then
			count += 1
			return key .. "#" .. count
		end
		return nil
	end,
})
return true
