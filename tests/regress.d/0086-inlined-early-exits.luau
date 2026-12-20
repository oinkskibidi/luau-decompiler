--== RD11_inlined_closed_for_exit
-- Both returns close the same captured local. The early result must survive the
-- skipped normal return, and the next invocation must get a fresh capture.
local readers = {}
local function count(items)
	local n = 0
	readers[#readers + 1] = function() return n end
	for _, v in items do
		if v < 0 then return -n end
		n += 1
	end
	return n
end
print(count({1, -1, 2}), count({1, 2, 3}), count({}))
for _, read in readers do print(read()) end

--== RD11_inlined_unused_loop_result
-- With an unused result the early exit is a bare jump to the caller's last
-- block. Do not run the trailing result expression on the early path.
local total = 0
local function accumulate(n)
	for i = 1, n do
		total += i
		if total > 3 then return total end
	end
	return -total
end
accumulate(5)
print(total)
local read = function() return total end
print(read())

--== RD11_inlined_dead_arm_suffix
-- The jump joining the two returns precedes unreachable code in each arm.
local function choose(x)
	print("start", x)
	if x > 1 then
		do return "early" end
		print("dead then")
	end
	print("late", x)
	do return x end
	print("dead tail")
	return false
end
for x = 0, 3 do print("result", choose(x)) end
