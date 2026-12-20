--== AYC01_callbacks_depth6
-- AYC-k: nested rendering must preserve the enclosing expression and its result.
local function node(k, kids)
	return { name = "node " .. k, onClick = function(x) return x + k end, kids = kids }
end
local tree = {
	name = "root",
	onClick = function(x) return x * 2 end,
	kids = {
		{
			name = "a",
			onClick = function(x) return x - 1 end,
			kids = {
				{
					name = "b",
					onClick = function(x) return x + 10 end,
					kids = {
						{
							name = "c",
							onClick = function(x) return x .. "!" end,
							kids = { node(1, {}), node(2, { node(3, {}) }) },
						},
					},
				},
			},
		},
	},
}
local n, t = 0, tree
while t do
	local r = t.onClick(3)
	n += type(r) == "number" and r or #r
	t = t.kids[1]
end
print(n)

--== AYC02_captures_by_value_and_reference
local base = tonumber("5")
local counter = 0
local cfg = {
	label = "cfg",
	handlers = {
		inc = function() counter += base return counter end,
		get = function() return counter end,
		nested = {
			twice = function(x) return x * base end,
			deeper = {
				add = function(a, b) return a + b + base end,
			},
		},
	},
}
counter = 100
print(cfg.handlers.inc(), cfg.handlers.get(), cfg.handlers.nested.twice(3), cfg.handlers.nested.deeper.add(1, 2))

--== AYC03_closure_in_closure_in_table
local mk = {
	outer = function(seed)
		local inner = {
			step = function(v) return v + seed end,
			list = { function() return seed * 2 end, function() return seed * 3 end },
		}
		return inner.step(1) + inner.list[1]() + inner.list[2]()
	end,
	other = { val = 7, f = function() return 8 end },
}
print(mk.outer(4), mk.other.val + mk.other.f())

--== AYC04_loop_captures
local fns = {}
for i = 1, 3 do
	fns[i] = {
		id = i,
		get = function() return i end,
		sub = { mul = function(x) return x * i end, tag = "t" .. i },
	}
end
local s = 0
for _, f in fns do
	s += f.get() + f.sub.mul(2)
end
print(s, fns[2].sub.tag)

--== AYC05_mixed_long_items
local long = string.rep("x", 30)
local t = {
	alpha = long,
	beta = { long, long, { long, function(y) return #long + y end } },
	gamma = { delta = { epsilon = function() return "deep" end, zeta = long .. long } },
}
print(t.beta[3][2](1), t.gamma.delta.epsilon(), #t.gamma.delta.zeta)

--== AYC06_iife_inside_closure_inside_table
local function helper(x)
	local y = x * 2
	print("h", y)
	return y + 1
end
local k = tonumber("3")
local cfg = {
	name = "c",
	run = function(v)
		local t = { a = v, b = helper(v + k), c = k }
		return t.a + t.b + t.c
	end,
	more = { x = 1, y = function() return k end },
}
print(cfg.run(1), cfg.more.y())

--== AYC07_iife_directly_in_nested_table_with_closure
local function twice(x)
	local z = x + x
	print("t", z)
	return z
end
local k = tonumber("4")
local cfg = {
	first = function() return k end,
	inner = { a = twice(k), b = { c = twice(k + 1), d = function() return k * 2 end } },
}
print(cfg.first(), cfg.inner.a, cfg.inner.b.c, cfg.inner.b.d())

--== AYC08_closure_returning_table_with_inlined_call
local function helper(x)
	local y = x * 2
	print("h", y)
	return y + 1
end
local k = tonumber("3")
local list = { function(v) return { v, helper(v + k), k } end, { 2, function() return k end } }
local r = list[1](1)
print(r[1] + r[2] + r[3], list[2][2]())
