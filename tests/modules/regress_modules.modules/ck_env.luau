-- rebinds `math` in the REQUIRING chunk's environment only (getfenv(2) = the requirer, as for a C require)
local real = math
getfenv(2).math = setmetatable({ floor = function(x)
	return real.floor(x), "env"
end }, { __index = real })
return true
