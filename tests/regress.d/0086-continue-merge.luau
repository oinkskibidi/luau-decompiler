--== RD11_continue_empty_arm
-- The empty arm reaches a folded continue. Only the other outer paths
-- may run the trailing test and the side effect after the if.
local function test(x)
	print("test", x)
	return x
end
local function finish(...)
	print("finish", ...)
	return ...
end
local function run(a, b, c, d, ...)
	repeat
		if test(a) then
		elseif test(b) then
			if test(c) then
				repeat return "inner" until test(a)
			elseif test(d) then
			elseif test(b) then
				return "arm"
			else
				break
			end
			continue
		elseif test(c) then
			print("last")
		end
		print("tail")
	until true
	return finish(...)
end
for _, a in {false, true} do
	for _, b in {false, true} do
		for _, c in {false, true} do
			print(run(a, b, c, false, "end", nil, 3))
			print(run(a, b, c, true, "end", nil, 3))
		end
	end
end

--== RD11_continue_live_merge_return
-- The short-circuit arm can reach the final return from two different
-- tests. The other path must still execute the live, effectful merge.
local log = {}
local function mark(x)
	log[#log + 1] = tostring(x)
	return x
end
local function choose(a, b, c)
	repeat
		if mark(a) then
			while true do return mark("first") end
		elseif (mark(b) and mark(c) or false) or not mark(c) then
			continue
		end
		if (mark(b) and mark(c) or false) or true then
			return mark("merge")
		end
	until true
	mark("exit")
	return "done"
end
for _, b in {false, true} do
	for _, c in {false, true} do print(choose(false, b, c)) end
end
print(table.concat(log, ","))
