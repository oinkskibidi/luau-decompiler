-- replaces math.floor in the shared library table: a different (single) result
local real = math.floor
math.floor = function(x)
	return real(x) + 100
end
return true
