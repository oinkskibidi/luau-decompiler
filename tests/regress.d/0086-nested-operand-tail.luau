--== RD11_nested_operand_effects
-- At O2 each inlined operand has its own diamond. The second test may
-- jump past the third, which must still run when the first is false.
local schedule, pos, fuel = "", 0, 0
local function test(label)
	fuel -= 1
	if fuel < 0 then error("fuel", 0) end
	pos = pos % #schedule + 1
	local value = string.byte(schedule, pos) == 49
	print(label, value, pos)
	return value
end
local function run(s)
	schedule, pos, fuel = s, 0, 3
	if (test("a") and test("b") or false) or test("c") then
		print("then", s, pos)
	else
		print("else", s, pos)
	end
	print("join", fuel)
end
for _, s in {"00", "01", "100", "101", "11"} do run(s) end

--== RD11_continue_shared_sibling_tail
-- The folded continue jumps over a single closure registration reached
-- from two sibling arms. The first iteration must not suppress later ones.
local saved = {}
local function test(k, n)
	print("test", k, n)
	return k == n
end
local function run()
	local x = 0
	for _, k in {1, 2, 3, 5, 4} do
		local stop = false
		repeat
			repeat
				if test(k, 5) then
					stop = true
					break
				end
				print("enter", k)
				if test(k, 4) then
					while true do return x end
				elseif test(k, 2) then
					print("left", k)
				elseif test(k, 1) then
					print("skip", k)
					continue
				elseif test(k, 3) then
					print("right", k)
				else
					while true do return -1 end
				end
				saved[#saved + 1] = function() x += 1 return x end
			until true
			if stop then break end
			print("after", k)
		until true
		print("join", k, stop, #saved)
	end
end
print(run())
for _, f in saved do print("saved", f()) end
