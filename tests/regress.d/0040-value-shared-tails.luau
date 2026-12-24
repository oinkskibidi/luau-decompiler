--== DMS_or_and_local_cmp
-- #40: walking both paths duplicated a single tail in a value expression.
-- Folding it must preserve short circuiting, including nil vs false, call
-- order and result arity. The DMG cases include distinct, equal-looking tails.
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local v = (x == 1 or c) and y ~= 3
	return v
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or_and_return_loc
-- DFV_OPEN_or_and_return_locals shape (plain values)
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c or d) and y
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or3_and_arg
-- DFV_OPEN_or3_and_call_arg shape: three tests share the tail
local M = setmetatable({}, nil)
function M.g(...)
	return select("#", ...), ...
end
function M.f(x, y, c, d, t)
	return M.g((c or d or x == 2) and y)
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or_not_and
-- comparison loaded as false before its jump (IfE(d, false, rest) link)
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local v = (x == 1 or not c) and y ~= 3
	return v
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_not_or_and
-- negated first test: the shared tail is on the false arm
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (not c or x == 1) and y ~= 3
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_not_and_or
-- or-tail
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (not c and x == 1) or y ~= 3
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or_and_and
-- the shared block is itself a test chain
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c or d) and t.p and y
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or_true_and
-- a test whose two outcomes are one block (O0; O1+ prints an empty if statement: structurer)
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (x == 1 or true) and y ~= 3
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_calls_order
-- effects: calls in the first test and in the shared tail, each once, in order (O2 inlines T: statements, not a value)
local log = {}
local function T(k, v)
	table.insert(log, k)
	return v
end
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (T("a", c) or d) and T("y", t.q)
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(1, 1, false, "s", {p = true, q = 0}))
print(table.concat(log, ','))
table.clear(log)

--== DMS_fields_or_and
-- field reads in the first test and the shared tail
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local v = (t.p or d) and t.q
	return v
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_reassign
-- reassigned local
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local v = x
	v = (c or d) and t.q
	return v
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_ctor_item
-- constructor item
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local t2 = { (c or d) and t.q }
	return t2[1]
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_and_or_then_and
-- or group inside an and tail
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return ((c and d) or x == 2) and y ~= 3
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_two_groups_or
-- two independent shared tails
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c or d) and x == 2 or (x == 1 or y == 2) and c
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or_and_concat_tail
-- shared tail computing a value (concat)
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c or x > 1) and (y .. "!")
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMS_or_and_ret2
-- first of two returned values
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c or d) and y, x
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_IF_y_xandy
-- source if-expression: two Y blocks, must stay an if-expression
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return if x == 1 then y ~= 3 else c and y ~= 3
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_IF_xandy_y
-- source if-expression
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return if c then t.p and y ~= 3 else y ~= 3
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_IF_y_xory
-- source if-expression
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local v = if c then y ~= 3 else t.p or y ~= 3
	return v
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_IF_y_y
-- source if-expression with equal arms (two blocks)
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return if x == 1 then t.q else t.q
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_IF_calls
-- source if-expression with calls
local log = {}
local function T(k, v)
	table.insert(log, k)
	return v
end
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return if T("a", c) then T("y", d) else T("b", t.p) and T("y", d)
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(table.concat(log, ','))
table.clear(log)
print(M.f(1, 1, false, "s", {p = true, q = 0}))
print(table.concat(log, ','))
table.clear(log)

--== DMG_IF_or_cond
-- if-expression with a compound condition
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return if c or x == 2 then t.p else d
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_ife_and_tail
-- if-expression operand before a shared tail
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (if c then d else t.p) and y
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_and_paren_or
-- no shared block
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return c and (d or y)
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_and_or
-- or tail (base already and/or)
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c and d) or t.q
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_or_local_and_local
-- right operand compiled to AND (locals): keep its grouping
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	return (c or d) and (y and x)
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))

--== DMG_nan_or_and
-- NaN comparisons keep their operators
local M = setmetatable({}, nil)
function M.f(x, y, c, d, t)
	local n = 0 / 0
	return (x < n or c) and not (n <= y)
end
print(M.f(1, 2, nil, false, {p = 1, q = 2}))
print(M.f(2, 2, 1, true, {p = false, q = 3}))
print(M.f(2, 3, 1, nil, {p = nil, q = false}))
print(M.f(1, 3, nil, 0, {p = 0, q = nil}))
print(M.f(2, 2, nil, nil, {p = "s", q = "s"}))
print(M.f(1, 1, false, "s", {p = true, q = 0}))
