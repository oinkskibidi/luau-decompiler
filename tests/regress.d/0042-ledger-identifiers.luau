--== DO_SAN01_underscore_run_local_function
-- read1 08:1x finding: sanitize() collapses runs of '_' -> `local my_helper = function`, debug.info name changes
local function my__helper(x) return x + 1 end
local t = {my__helper}
print(debug.info(t[1], "n"), t[1](1))

--== DO_SAN02_name_longer_than_40
-- sanitize() truncates names to 40 characters
local function aVeryLongLocalFunctionNameBeyondFortyChars_x(y) return y * 2 end
local t = {aVeryLongLocalFunctionNameBeyondFortyChars_x}
print(debug.info(t[1], "n"), t[1](2))

--== DO_SAN03_leading_double_underscore
local function __private(z) return z - 1 end
local t = {__private}
print(debug.info(t[1], "n"), t[1](3))
