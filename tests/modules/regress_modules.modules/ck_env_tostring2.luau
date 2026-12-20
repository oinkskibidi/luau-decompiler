-- rebinds the global `tostring` in the REQUIRING chunk's environment: two results
local real = tostring
getfenv(2).tostring = function(v)
	return real(v), "two"
end
return true
