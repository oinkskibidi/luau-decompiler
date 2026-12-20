--== DV_conditional_suffix
-- Value-region discovery used to rescan the same statement call for every
-- earlier condition. A blocker inside the if must not reject a value before it.
local a, b, c = tonumber("1"), tonumber("2"), tonumber("3")
local x = a and b and c
if a and b and c then print(x) else print(false) end
