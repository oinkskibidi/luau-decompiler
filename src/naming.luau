----------------------------------------------------------------------------------------------------
-- Naming
----------------------------------------------------------------------------------------------------
local RESERVED = {}
for _, k in { "and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in", "local",
	"nil", "not", "or", "repeat", "return", "then", "true", "until", "while" } do
	RESERVED[k] = true
end
-- names we never pick for new locals (contextual keywords / confusing)
-- v16k read1: `self` is allowed (RD4: `local self = setmetatable({}, C)` printed `self2`). A variable printed `self`
-- captured by a `:` method would be shadowed by the method's implicit self: the fix-self guard handles every
-- capture printed `self` (Printer:selfAliases in Printer:assign's sugar branch, the check in Printer:closure);
-- de-inlined calls and globals named `self` are handled in Printer:assign's sugar branch (methodSelfConflict) and
-- Printer:expr "outerlocal" (review R1, R2)
local AVOID = { continue = true, export = true, type = true, typeof = true }

local function isIdent(s)
	-- v16j: identifiers are ASCII only (regress R061)
	return type(s) == "string" and string.match(s, "^[A-Za-z_][A-Za-z0-9_]*$") ~= nil and not RESERVED[s]
end

local function sanitize(name, exact)
	if type(name) ~= "string" then
		return nil
	end
	-- Debug names are observable via debug.info; only shorten inferred names. "_" is still a placeholder.
	if exact and name ~= "_" and isIdent(name) then
		return name
	end
	name = string.gsub(name, "[^A-Za-z0-9_]", "_")
	name = string.gsub(name, "_+", "_")
	if name == "" or name == "_" then
		return nil
	end
	if string.match(name, "^%d") then
		name = "_" .. name
	end
	if #name > 40 then
		name = string.sub(name, 1, 40)
	end
	return name
end

local function lowerFirst(s)
	return (string.gsub(s, "^[A-Z]", string.lower))
end

local function singular(s)
	if not s then
		return nil
	end
	local lower = string.lower(s)
	if lower == "children" then
		return string.sub(s, 1, -4)
	elseif lower == "descendants" then
		return "descendant"
	elseif string.match(s, "ies$") then
		return string.sub(s, 1, -4) .. "y"
	elseif string.match(s, "sses$") or string.match(s, "xes$") then
		return string.sub(s, 1, -3)
	elseif string.match(s, "[^s]s$") then
		return string.sub(s, 1, -2)
	end
	return nil
end

local SERVICE_LIKE = { GetService = true, FindService = true, FindFirstChild = true, WaitForChild = true,
	FindFirstChildOfClass = true, FindFirstChildWhichIsA = true, FindFirstAncestor = true,
	FindFirstAncestorOfClass = true, FindFirstAncestorWhichIsA = true }

-- v16j: parameter names of well-known Roblox event callbacks (`x.ChildAdded:Connect(function(child) ... end)`) and the
-- first value of `event:Wait()` (style_names SN023-SN025)
local EVENT_PARAMS = {
	ChildAdded = { "child" }, ChildRemoved = { "child" },
	DescendantAdded = { "descendant" }, DescendantRemoving = { "descendant" },
	PlayerAdded = { "player" }, PlayerRemoving = { "player" },
	CharacterAdded = { "character" }, CharacterRemoving = { "character" }, CharacterAppearanceLoaded = { "character" },
	Touched = { "hit" }, TouchEnded = { "hit" },
	InputBegan = { "input", "gameProcessed" }, InputEnded = { "input", "gameProcessed" },
	InputChanged = { "input", "gameProcessed" },
	Heartbeat = { "deltaTime" }, RenderStepped = { "deltaTime" }, Stepped = { "time", "deltaTime" },
	AncestryChanged = { "child", "parent" },
	HealthChanged = { "health" }, StateChanged = { "oldState", "newState" }, Seated = { "active", "seatPart" },
	MoveToFinished = { "reached" }, Chatted = { "message" }, Equipped = { "mouse" },
	FocusLost = { "enterPressed", "inputObject" }, OnServerEvent = { "player" }, MouseClick = { "player" },
}
-- v16j: names for the values of `local a, b = f(...)` (style_names SN026)
local function multiNames(e)
	if not (e and e.t == "call") then
		return nil
	end
	if not e.method and e.fn.t == "global" and (e.fn.name == "pcall" or e.fn.name == "xpcall") then
		return { "success", "result" }
	end
	if e.method == "FindPartOnRay" or e.method == "FindPartOnRayWithWhitelist" or e.method == "FindPartOnRayWithIgnoreList" then
		return { "hit", "position", "normal", "material" }
	end
	return nil
end
-- v16j: without debug info, a parameter whose initial value is used with fields / methods only an InputObject or a
-- Player has is named after it (style_names SN027)
local INPUT_FIELDS = { KeyCode = true, UserInputType = true, UserInputState = true }
local PLAYER_FIELDS = { Character = true, UserId = true, CharacterAdded = true }
local PLAYER_METHODS = { GetMouse = true, LoadCharacter = true, Kick = true }
local function paramUsageName(p, r)
	if not p.insns then
		return nil
	end
	local kind = nil
	for _, i in p.insns do
		local ud = (i.op == OP.GETTABLEKS or i.op == OP.NAMECALL) and i.b == r and i.useDefs and i.useDefs[r]
		if ud and table.find(ud, -1) then
			local key = p.k[i.aux] and p.k[i.aux].value
			local k2
			if i.op == OP.GETTABLEKS then
				k2 = (INPUT_FIELDS[key] and "input") or (PLAYER_FIELDS[key] and "player") or nil
			else
				k2 = PLAYER_METHODS[key] and "player" or nil
			end
			if k2 then
				if kind and kind ~= k2 then
					return nil
				end
				kind = k2
			end
		end
	end
	return kind
end
local function inferName(e, fctx)
	if not e then
		return nil
	end
	local t = e.t
	if t == "call" then
		local a1 = e.args[1]
		local strArg = a1 and a1.t == "k" and a1.kind == "string" and a1.v or nil
		if e.method then
			if SERVICE_LIKE[e.method] and strArg then
				return sanitize(strArg)
			end
			if e.method == "GetAttribute" and strArg then
				return sanitize(lowerFirst(strArg))
			end
			if e.method == "Clone" then
				local n = inferName(e.obj, fctx)
				return n and sanitize(lowerFirst(n) .. "Clone") or "clone"
			end
			local rest = string.match(e.method, "^[gG]et([A-Z][A-Za-z0-9]*)$")
			if rest then
				return sanitize(lowerFirst(rest))
			end
			if e.method == "Connect" or e.method == "Once" or e.method == "ConnectParallel" then
				return "connection"
			end
			-- v16j: `player.CharacterAdded:Wait()` -> character; `remotes.GetPlotOwner:InvokeServer(...)` -> plotOwner
			-- (explicit ASCII classes, as everywhere since R061)
			local ev = e.obj.t == "index" and e.obj.key.t == "k" and e.obj.key.kind == "string" and e.obj.key.v
			if ev then
				if e.method == "Wait" and EVENT_PARAMS[ev] then
					return EVENT_PARAMS[ev][1]
				end
				local remote = (e.method == "InvokeServer" or e.method == "InvokeClient") and string.match(ev, "^Get([A-Z][A-Za-z0-9]*)$")
				if remote then
					return sanitize(lowerFirst(remote))
				end
			end
			return nil
		end
		local fn = e.fn
		if fn.t == "global" and fn.name == "require" and a1 then
			return inferName(a1, fctx)
		end
		-- v16j: `local ok = pcall(f)`
		if fn.t == "global" and (fn.name == "pcall" or fn.name == "xpcall") then
			return "success"
		end
		if fn.t == "index" and fn.key.t == "k" and fn.key.v == "new" and fn.obj.t == "global" then
			if fn.obj.name == "Instance" and strArg then
				return sanitize(lowerFirst(strArg))
			end
			return sanitize(lowerFirst(fn.obj.name))
		end
		local fname = fn.t == "global" and fn.name or (fn.t == "index" and fn.key.t == "k" and fn.key.v)
		if type(fname) == "string" then
			local rest = string.match(fname, "^[gG]et([A-Z][A-Za-z0-9]*)$")
			if rest then
				return sanitize(lowerFirst(rest))
			end
		end
		return nil
	elseif t == "index" then
		if e.key.t == "k" and e.key.kind == "string" then
			return sanitize(e.key.v)
		end
	elseif t == "global" then
		return sanitize(e.name)
	elseif t == "table" then
		return "tbl"
	elseif t == "k" and e.kind == "string" then
		return "str"
	elseif t == "bin" and e.op == "or" then
		-- v16j: `local character = player.Character or player.CharacterAdded:Wait()`
		for _, side in { e.l, e.r } do
			if side.t == "index" or side.t == "call" then
				local n = inferName(side, fctx)
				if n then
					return n
				end
			end
		end
	end
	return nil
end

