-- rebinds the global `tostring` in the REQUIRING chunk's environment only
getfenv(2).tostring = function(v)
	return "<" .. type(v) .. ">"
end
return true
