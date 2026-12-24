-- Regression cases for #232 (if-expressions preserve `~=` polarity and `__eq` evaluation order).

--== RD232_if_expr_neq_eq_order
-- Both `~=` and `==` invoke `__eq` in Luau; restoring `~=` when no simplification rule consumes
-- the swap must preserve exact operand evaluation order, `__eq` calls, and branch selection.
local log = {}
local mt = {
	__eq = function(a, b)
		log[#log + 1] = "eq:" .. a.v .. ":" .. b.v
		return a.v == b.v
	end,
}
local function box(v)
	log[#log + 1] = "box:" .. v
	return setmetatable({ v = v }, mt)
end
local function branch(tag)
	log[#log + 1] = "br:" .. tag
	return tag
end
local function choose(x, y)
	return if box(x) ~= box(y) then branch("neq") else branch("eq")
end
print(choose(1, 2), choose(3, 3), table.concat(log, ","))
