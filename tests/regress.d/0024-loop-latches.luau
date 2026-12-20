--== CV_GUARD_LATCH_01_else_continue_before_merge_return
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x = a
	local n = 0
	while true do
		n += 1
		if D(1, n > 5) then
			break
		elseif D(2, n == 2) then
			LOG[#LOG + 1] = "two"
		else
			x += 1
			do continue end
		end
		return x, n
	end
	return -x, n
end
print(f(1))
print(table.concat(LOG, " "))

--== CV_FGIJ_LATCH_02_else_continue_dead_tail_before_merge_return
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x = a
	local n = 0
	while true do
		n += 1
		if D(1, n > 5) then
			break
		elseif D(2, n == 3) then
			for k = 1, 2 do
				LOG[#LOG + 1] = k
			end
		else
			x += n
			do continue end
			LOG[#LOG + 1] = "dead"
		end
		if not (2 == 3 and D(9, true)) then
			return x, n
		end
	end
	return -x, n
end
print(f(1))
print(table.concat(LOG, " "))

--== CV_GUARD_LATCH_03_while_cond_else_continue_merge_code
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x, n = a, 0
	while n < 6 do
		n += 1
		if D(1, n == 5) then
			break
		elseif D(2, n % 2 == 0) then
			LOG[#LOG + 1] = "even"
		else
			x += n
			do continue end
			LOG[#LOG + 1] = "dead"
		end
		x *= 2
		LOG[#LOG + 1] = x
	end
	return x, n
end
print(f(1))
print(table.concat(LOG, " "))

--== CV_GUARD_LATCH_04_nested_if_continue_before_merge
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x, n = a, 0
	while true do
		n += 1
		if D(1, n > 4) then
			return x, n
		end
		if D(2, n ~= 2) then
			if D(3, n == 3) then
				x += 10
				do continue end
				LOG[#LOG + 1] = "dead"
			else
				x += 1
			end
		end
		if not (1 == 2 and D(9, true)) then
			LOG[#LOG + 1] = "merge" .. x
		end
	end
end
print(f(0))
print(table.concat(LOG, " "))

--== CV_GUARD_LATCH_05_else_continue_merge_return_twice
local LOG = {}
local function D(k, v)
	LOG[#LOG + 1] = k
	return v
end
local function f(a)
	local x, n = a, 0
	while true do
		n += 1
		if D(1, n == 2) then
			LOG[#LOG + 1] = "two"
		else
			x += n
			if D(2, n < 4) then
				do continue end
			end
			LOG[#LOG + 1] = "late"
		end
		return x, n
	end
end
print(f(5))
print(table.concat(LOG, " "))
