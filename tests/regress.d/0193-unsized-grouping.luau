--== DG193_DYNAMIC_CAPTURE
-- Captures and loops made the register scan inconclusive, but neither
-- dynamic key lets Luau size the empty declaration.
local cache = {}
local seen = {}
local function add(k, v)
	cache[k] = v
	seen[#seen + 1] = k
end
add("c", 1)
add("on", 2)
print(#seen, cache[seen[1]])
return add

--== DG193_GENERIC_LOOP
local function build(list)
	local out = {}
	for i, v in list do
		out[v] = i
	end
	return out
end
for k, v in build({"c", "on", "name"}) do print(k, v) end
return build

--== DG193_SPLIT_FIELDS
-- Splitting the declaration must not let later stores change allocation.
local function build(a)
	local z, t = 0, {}
	t.c = a
	t.on = a
	return z, t
end
local z, t = build(1)
for k in t do print(z, k) end
return build

--== DG193_FIRST_INDEX
local z, t = 0, {}
if ... then t[1] = true end
t[2] = true
print(z, #t)

--== DG193_LOOP_INDEX
local z, t = 0, {}
for i = 1, 4 do
	if ... then t[i] = true end
end
t[2] = true
print(z, #t)

--== DG193_NESTED_STORE
local z, t = 0, {}
local function outer()
	return function()
		t.c, t.on = 1, 2
		t.name = 3
	end
end
outer()()
for k in t do print(z, k) end

--== DG193_METHOD
local z, t = 0, {}
function t.m() return z end
function t:n() return self.m() end
for k in t do print(k, t:n()) end
