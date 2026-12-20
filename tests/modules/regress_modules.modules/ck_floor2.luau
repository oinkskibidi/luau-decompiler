-- replaces math.floor in the shared library table: two results
local real = math.floor
math.floor = function(x)
	return real(x), "extra"
end
return true
