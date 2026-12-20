--== DK_R4A_NEW22_ctor_record_function_renamed_by_name_collision_loses_debug_name
-- Both constructor fields must keep the debug name "new" even if a temporary needs a unique name.
local A = {new = function() return debug.info(1, "n") end}
local B = {new = function() return debug.info(1, "n") end}
print(debug.info(A.new, "n"), debug.info(B.new, "n"), A.new(), B.new())

--== DK_R4A_NEW22b_param_named_like_record_key
-- The closure captures a parameter with the same name as its record key.
local function mk(init)
	return {init = function() return debug.info(1, "n"), init end}
end
local o = mk(7)
print(debug.info(o.init, "n"), o.init())

--== DK_R4A_NEW22c_local_named_like_record_key_used_later
-- The outer local remains live after the record field takes its name.
local new = 5
local A = {new = function() return debug.info(1, "n") end}
print(debug.info(A.new, "n"), A.new(), new)
