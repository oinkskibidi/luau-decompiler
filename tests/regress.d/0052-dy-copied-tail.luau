--== DY_copied_tail_value_snapshot
-- At O2 the inlined keep captures v in a copied return tail. Sibling stores
-- of 9 and 2 must update the joined local, not declare block locals that
-- leave both the log and the escaped closures reading nil.
local saved, events = {}, {}
local function log(tag, value)
	events[#events + 1] = tag .. "=" .. tostring(value)
end
local function keep(tag, value)
	saved[#saved + 1] = function() return tag, value end
end
local t = {x = 1, y = 2, 5, 6, 7}
local function fallback(value)
	return 2
end
local function run(a, b)
	local v = (b > a) and (b < t.y and t.x or 9) or fallback(t[1])
	log("g", v)
	keep("tail", v)
end
for _, pair in {{4, 7}, {0, 1}, {3, 1}} do
	print(run(pair[1], pair[2]))
end
for i = 1, #saved do print(saved[i]()) end
print(table.concat(events, " "))

--== DY_break_capture_after_sibling_write
-- The write runs before the capturing iteration. The break arm cannot
-- reach another iteration, and both readers must see the updated value.
local function run(stop)
	local x, i, saved = 1, 0, nil
	while i < 3 do
		i += 1
		if i == stop then
			local snapshot = x
			local f = function() return x, snapshot end
			saved = f
			break
		else
			x = 2
		end
	end
	local live, captured = saved()
	print(live, captured, x)
end
run(1)
run(3)
