--== RD11_large_shared_else_effects
-- Both the first test and the folded false operand can enter the large else.
-- Only the second path evaluates the right operand; neither may replay it.
local calls = 0
local function mark(tag, value)
	calls += 1
	print(tag, calls)
	return value
end
local function run(a, b)
	if mark("left", a) and mark("right", b) or false then
		for i = 1, 2 do return "yes" end
	else
		print("first", mark(1, a))
		print("second", mark(2, b))
		print("third", mark(3, a))
		print("last", mark(4, b))
	end
	return "done"
end
print(pcall(run, false, true))
print(pcall(run, true, false))
print(pcall(run, true, true))

--== RD11_large_shared_else_empty_then
-- An inlined value diamond precedes the test that skips the entire else.
local calls = 0
local function pair(x)
	calls += 1
	if x == 0 then return nil end
	return {x, x + 1, f = x}
end
local function run(x)
	if pair(x) and pair(x).f ~= 2 then
	elseif x >= 0 then
		print(pair(1).f, pair(2).f, pair(3).f, pair(4).f)
		print(pair(5).f, pair(6).f, pair(7).f, pair(8).f)
	end
	print("after", x, calls)
end
for x = 0, 3 do print(pcall(run, x)) end
