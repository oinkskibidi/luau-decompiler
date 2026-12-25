--== BQ239_K01_INDEX_RETURN_PAST_END
-- Known, Step B (#266): r64 index_return_past_end. The inlined read is attributed
-- past f's recorded end. Pre-existing on main and v16j; not a must-pass case.
local log = {}
local function onOp()
	table.insert(log, tostring(debug.info(2, "n")))
	return 3
end
local mt = {}
mt.__mul = onOp
mt.__add = onOp
mt.__index = onOp
local function keep(v)
	local w = v * 2
	return w
end
local function f(t, k) return t[
k] end
local function use(x)
	local p = keep(x)
	local q = keep(x)
	f(x, "s")
	return p, q
end
print(use(setmetatable({}, mt)))
print(table.concat(log, ","))
return use
