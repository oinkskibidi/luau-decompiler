--== REV_MOD_01_MUTABLE_UPVALUES
-- Covers distinct factory states and shared mutation through sibling closures.
local function factory(start)
	local value = start
	local function add(delta)
		value += delta
		return value
	end
	local function read()
		return value
	end
	return add, read
end
local addA, readA = factory(7)
local addB, readB = factory(40)
print(addA(3), addB(-2), readA(), readB(), addA(6), readB())

--== REV_MOD_02_CONSTANTS
-- Covers escaped strings, signed numeric constants and bitwise builtin aliases.
local text = "a\000b\n\t\\\"'\255"
local band, rshift = bit32.band, bit32.rshift
print(#text, string.byte(text, 2), string.byte(text, #text))
print(-0.25, 0x7fff, band(0x1234, 255), rshift(0x1234, 4))

--== REV_MOD_03_VARARG_HOLES
-- Covers multi-return arity and nil holes through nested calls.
local function relay(...)
	return ...
end
local function describe(...)
	local values = table.pack(...)
	print(values.n, values[1], values[2], values[3], values[4])
	return select("#", ...), select(3, ...)
end
print(describe(relay("head", nil, 9, nil)))

--== REV_MOD_04_EFFECT_ORDER
-- Covers eager operand evaluation and preserving effects before table stores.
local log = {}
local function mark(name, value)
	log[#log + 1] = name
	return value
end
local data = {}
data[mark("key", "x")] = mark("left", 5) + mark("right", 8)
print(data.x, table.concat(log, ","))

--== REV_MOD_05_LOOP_CLOSURES
-- Covers close/upvalue lifetimes for closures surviving numeric-loop iterations.
local functions = {}
for index = 1, 5 do
	local value = index * 3
	functions[index] = function(delta)
		value += delta
		return value
	end
end
for index = 5, 1, -1 do
	print(index, functions[index](2), functions[index](-1))
end

--== REV_MOD_06_SHORT_CIRCUIT
-- Covers conditional value regions with observable calls in each arm.
local log = {}
local function choose(name, value)
	log[#log + 1] = name
	return value
end
local a = choose("a", false) and choose("skip", 10) or choose("b", 20)
local b = choose("c", true) and choose("d", 0) or choose("skip2", 30)
print(a, b, table.concat(log, ","))

--== REV_MOD_07_METATABLE
-- Covers method calls and effects in a missing-key getter.
local reads = 0
local object = setmetatable({value = 12}, {
	__index = function(_, key)
		reads += 1
		return "missing:" .. key
	end,
})
function object:add(amount)
	self.value += amount
	return self.value
end
print(object:add(5), object.absent, reads, object.value)

--== REV_MOD_08_SPARSE_TABLE
-- Covers sparse numeric storage without relying on pointer-key iteration order.
local data = {[1] = "one", [3] = "three", [8] = "eight"}
data[3] = nil
data[2] = "two"
local keys = {}
for key in pairs(data) do
	keys[#keys + 1] = key
end
table.sort(keys)
for _, key in ipairs(keys) do
	print(key, data[key])
end

--== REV_MOD_09_ENVIRONMENT
-- Covers genuine global reads through a function environment.
local function readGlobal()
	return REVIEW_MOD_VALUE
end
local env = setmetatable({REVIEW_MOD_VALUE = 13}, {__index = getfenv()})
setfenv(readGlobal, env)
print(readGlobal())
env.REVIEW_MOD_VALUE = 21
print(readGlobal())

--== REV_MOD_10_LOOP_EXITS
-- Covers continue, break, repeat conditions and loop-carried updates.
local total = 0
for index = 1, 9 do
	if index % 2 == 0 then
		continue
	end
	total += index
	if total > 12 then
		break
	end
end
local count = 0
repeat
	count += 1
	total -= 2
until count == 3
print(total, count)

--== REV_MOD_11_BUFFER
-- Covers binary data builtins and embedded byte values.
local data = buffer.create(12)
buffer.writeu32(data, 0, 0x12345678)
buffer.writei16(data, 4, -1234)
buffer.writef32(data, 8, 1.5)
print(buffer.len(data), buffer.readu8(data, 0), buffer.readu32(data, 0))
print(buffer.readi16(data, 4), buffer.readf32(data, 8))

--== REV_MOD_12_MULTI_RETURN
-- Covers multiple assignments, truncation and forwarding tail results.
local function values(x)
	return x, x + 1, x + 2
end
local function forward(x)
	return values(x)
end
local a, b = forward(4)
a, b = b, a
local c, d, e = 10, forward(20)
print(a, b, c, d, e, forward(30))

--== REV_MOD_13_LITERAL_TOKENS
-- Covers source-like tokens in strings that must not affect lexical handling.
local text = [==[local __E = {}
-- module footer end
return require("not-executed")
]==]
print(#text, string.sub(text, 1, 5), string.find(text, "not-executed", 1, true))

--== REV_MOD_14_NESTED_CAPTURE
-- Covers a grandchild closing over a reassigned ancestor local.
local function outer(seed)
	local current = seed
	local function middle(delta)
		current += delta
		return function()
			current += 1
			return current
		end
	end
	return middle
end
local middle = outer(10)
local first = middle(2)
local second = middle(3)
print(first(), second(), first())
