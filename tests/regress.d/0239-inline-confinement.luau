--== BQ239_FOLDED_SIBLING
-- The folded copy is a literal. It cannot inspect the frame of the generic copy.
local function scale(x)
	local n = x * 2
	return n + 1
end
local function run(x)
	local first = scale(x)
	local second = scale(2)
	return first, second
end
print(pcall(run, 7))
print(pcall(run, -3))

--== BQ239_INDEPENDENT_TRUTH
-- One frame-observed copy is specialized, one is generic. The unrelated
-- truth conversion can still be a call at every optimization level.
local function report(tag, value)
	print(tag, debug.info(1, "a"))
	return value
end
local function run(...)
	local function truth(x)
		local n = not x
		return not n
	end
	local a, b = ...
	local x = truth(a)
	local y = report("constant", false)
	local z = report(b, a)
	return x, y, z
end
print(run(false, "generic"))
print(run(1, "second"))

--== BQ239_METAMETHOD_AND_SPECIALIZED
-- Arithmetic with an unknown argument is not transparent. The metamethod
-- and the specialized sibling can observe both frames in the same trace.
local function scale(x)
	local n = x * 2
	return n + 1
end
local function observe(x) print("one", debug.info(1, "a")) return x end
local function run(...)
	local x = ...
	local first = scale(x)
	local second = observe(2)
	return first, second
end
local t = setmetatable({}, {__mul = function()
	print("mul", debug.info(2, "a"))
	return 7
end})
print(run(t))

--== BQ239_SAME_CALLEE_OBSERVER
-- Both calls of f must expose the same frame policy, even across callers.
local function f(x, flag)
	if flag then
		print("special", debug.info(1, "a"))
	end
	print("both", debug.info(1, "a"))
	return x
end
local function run(...)
	local x, flag = ...
	return f(x, true), f(x, flag)
end
print(run(3, false))
print(run(5, true))

--== BQ239_NUMERIC_SITE
-- The length instruction has already delivered a number before the site.
-- The other call uses an arbitrary argument and must remain expanded.
local function observe(x) print("one", debug.info(1, "a")) return x end
local function run(...)
	local function adjust(x)
		local n = x * 3
		return n - 1
	end
	local s, other = ...
	local x = #s
	local a = adjust(x)
	local b = adjust(other)
	return a, b, observe(a)
end
local obj = setmetatable({}, {__mul = function()
	print("mul", debug.info(2, "a"))
	return 9
end})
print(run("abc", obj))

--== BQ239_ANONYMOUS_AND_NAMED
-- An anonymous closure cannot use a named header without changing its debug
-- name. Reject its sites before lifting, keeping the independent named call.
local function run(...)
	local f = function(x)
		local n = not x
		return not n
	end
	local function flip(x)
		local n = not x
		return not n
	end
	local x, y = ...
	local a = f(x)
	local b = flip(y)
	return a, b, debug.info(f, "n")
end
print(run(nil, "yes"))
print(run(true, false))

--== BQ239_ANONYMOUS_OBSERVED
-- A known header refusal must participate in the same endpoint decision as
-- a gap, even when the initial matches covered both observers.
local first = function(x)
	print("first", debug.info(1, "a"))
	return x + 1
end
local function second(x)
	print("second", debug.info(1, "a"))
	return x - 1
end
local function run(...)
	local a, b = ...
	local x = first(a)
	local y = second(b)
	return x, y
end
print(run(3, 7))
