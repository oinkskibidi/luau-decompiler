--== DJ_FN01_named_local_function_debug_name
local function hello()
	return 1
end
print(debug.info(hello, "n"), hello())

--== DJ_FN02_named_global_function_debug_name
function greet()
	return 2
end
print(debug.info(greet, "n"), greet())

--== DJ_FN03_anonymous_function_control
local f = function()
	return 3
end
print(debug.info(f, "n"), f())
