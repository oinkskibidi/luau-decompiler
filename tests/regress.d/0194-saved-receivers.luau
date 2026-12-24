--== CS_GHOST_RETURNED
-- Calling update from a sibling still reads ghost as an upvalue. Neither
-- closure is called in the frame where ghost is a register.
local ghost = nil
local function update(ok)
	if not ok then
		ghost.Color3 = Color3.fromRGB(136, 0, 0)
		ghost.SurfaceColor3 = Color3.fromRGB(111, 0, 0)
	else
		ghost.Color3 = Color3.fromRGB(0, 0, 0)
		ghost.SurfaceColor3 = Color3.fromRGB(0, 0, 0)
	end
end
local function spawnGhost(part)
	ghost = part
	update(false)
end
return spawnGhost, update

--== CS_RECEIVER_DIRECT
-- Inlining into the owner must not redirect the store to the new table.
local original = {}
local current = original
local function replace()
	current = {}
	return 42
end
local function update()
	local saved = current
	saved.value = replace()
end
update()
print(original.value, current.value)

--== CS_RECEIVER_ALIAS
local original = {}
local current = original
local function replace()
	current = {}
	return 42
end
local function update()
	local saved = current
	saved.value = replace()
end
local alias = update
alias()
print(original.value, current.value)

--== CS_RECEIVER_WRAPPER
local original = {}
local current = original
local function replace()
	current = {}
	return 42
end
local function update()
	local saved = current
	saved.value = replace()
end
local function wrapper()
	update()
end
wrapper()
print(original.value, current.value)

--== CS_RECEIVER_LOOP
-- One creation instruction can produce several distinct captured cells.
local callbacks = {}
for i = 1, 3 do
	local original = {}
	local current = original
	local function replace()
		current = {}
		return i
	end
	local function update()
		local saved = current
		saved.value = replace()
	end
	callbacks[i] = function()
		update()
		print(original.value, current.value)
	end
end
for _, callback in callbacks do
	callback()
end
