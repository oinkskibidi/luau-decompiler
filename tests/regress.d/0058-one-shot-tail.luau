--== R082_one_shot_owner_write
-- Only the first arm reaches the assignment, whose result is live at the
-- shared exit. The other arm either returns immediately or skips the write.
local function mark(k, v)
	print(k, v)
	return v
end
local function choose(a, b, c, x)
	repeat
		if mark("first", a) then
			print("owner")
		elseif mark("second", b) and mark("third", c) or false then
			return "early"
		else
			break
		end
		x = mark("tail", x + 1)
	until true
	return mark("join", x)
end
print(choose(true, false, false, 10))
print(choose(false, false, true, 20))
print(choose(false, true, false, 30))
print(choose(false, true, true, 40))

--== R082_one_shot_empty_owner_diamond
-- The empty arm enters a tail with its own diamond. Both sides must
-- rejoin before the shared exit, and neither runs on continue or return.
local function test(k, x)
	print(k, x)
	return x
end
local function choose(a, b, c, d)
	if test("guard", a) then
		repeat
			if not test("first", b) or not test("second", c) and false then
			elseif test("skip", c) or test("also", d) then
				continue
			else
				return "early"
			end
			if test("diamond", d) then
				print("inside")
			end
			print("tail")
		until true
	end
	print("join")
	return "done"
end
for _, b in {false, true} do
	for _, c in {false, true} do
		for _, d in {false, true} do print(choose(true, b, c, d)) end
	end
end
print(choose(false, true, true, true))
