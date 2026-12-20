--== K63_global_before_member_getter
-- An imported standard name must be read before a library getter that
-- replaces it. Delaying the first read would print the new value twice.
local env = { tostring = "old" }
env.math = setmetatable({}, { __index = function(_, key)
	env.tostring = "new"
	return key
end })
local function read()
	local first = tostring
	local member = math.ceil
	return first, member, tostring
end
setfenv(read, env)
print(read())

--== K63_member_before_global_getter
-- The reverse order matters too: a global lookup can replace an imported
-- member between two reads, even though neither read calls the member.
local lib = { floor = "old" }
local env = setmetatable({ math = lib }, { __index = function(_, key)
	lib.floor = "new"
	return key
end })
local function read()
	local first = math.floor
	local name = tonumber
	return first, name, math.floor
end
setfenv(read, env)
print(read())
