--== FGIJ_CNM_while_fornum_empty_else_continue_tail_return
-- CN/CU/CV: preserve exit targets and the side effects on each branch.
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_body_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do LOG[#LOG + 1] = i end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_condbreak_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do if i == 2 then break end LOG[#LOG + 1] = i end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_forin_next_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k, v in next, {7, 8} do if v == 8 then break end LOG[#LOG + 1] = v end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_forin_pairs_breakonly_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k in pairs({x = 1}) do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_while_zero_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = a while w < 0 do w += 1 LOG[#LOG + 1] = w end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_while_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 while true do w += 1 if w > a then break end LOG[#LOG + 1] = w end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_repeat_until_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 repeat w += 1 LOG[#LOG + 1] = w until w >= a
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_nested_for_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = 1, a do for j = i, 2 do LOG[#LOG + 1] = j end end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_fornum_empty_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_fornum_body_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do LOG[#LOG + 1] = i end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CNM_while_fornum_break_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do break end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_fornum_condbreak_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do if i == 2 then break end LOG[#LOG + 1] = i end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_forin_next_break_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k, v in next, {7, 8} do if v == 8 then break end LOG[#LOG + 1] = v end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_forin_ipairs_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for _, v in ipairs({5, 6}) do LOG[#LOG + 1] = v end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_forin_pairs_breakonly_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for k in pairs({x = 1}) do break end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_while_zero_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = a while w < 0 do w += 1 LOG[#LOG + 1] = w end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_while_break_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 while true do w += 1 if w > a then break end LOG[#LOG + 1] = w end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_repeat_until_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			local w = 0 repeat w += 1 LOG[#LOG + 1] = w until w >= a
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_while_nested_for_else_none_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = 1, a do for j = i, 2 do LOG[#LOG + 1] = j end end
		else
			D(3)
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_fornum_fornum_empty_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	for o = 1, 4 do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== GUARD_CNM_forin_forin_next_break_else_continue_tail_return
local LOG = {}
local T = {}
local N = 0
local function D(k)
	N += 1
	if N > 30 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	for _, o in ipairs({1, 2, 3, 4}) do
		if D(1) or D(2) then
			for k, v in next, {7, 8} do if v == 8 then break end LOG[#LOG + 1] = v end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		return
	end
	LOG[#LOG + 1] = "after"
end
for _, sched in ipairs({{0, 0, 0, 0, 1}, {1}, {0, 1}, {0, 0, 0, 1}}) do
	T, N = sched, 0
	local ok, err = pcall(f, 1)
	LOG[#LOG + 1] = tostring(ok) .. ":" .. tostring(err)
end
print(table.concat(LOG, " "))

--== FGIJ_CU_U1_base_until_true
local LOG = {}
local CL = {}
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
	until true
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== FGIJ_CU_U2_code_after_repeat
local LOG = {}
local CL = {}
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
	until true
	LOG[#LOG + 1] = "after"
	return x
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== FGIJ_CU_U3_while_true_break
local LOG = {}
local CL = {}
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	while true do
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
		break
	end
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== GUARD_CU_U4_or_chain
local LOG = {}
local CL = {}
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if D(82) or D(83) then
			do break end
			x = x + 1
		elseif x >= 1 then
		end
		CL[#CL + 1] = function() return x end
	until true
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== FGIJ_CU_U5_elseif_call
local LOG = {}
local CL = {}
local S, P = "", 0
local function D(k)
	P += 1
	if P > 50 then error("fuel", 0) end
	local r = string.byte(S, P) == 49
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	local x = a
	repeat
		if D(82) and not D(83) then
			do break end
			x = x + 1
		elseif D(84) then
			LOG[#LOG + 1] = "e"
		end
		CL[#CL + 1] = function() return x end
	until true
end
for _, s in {"0", "10", "11", "1"} do
	S, P = s .. "000000", 0
	table.clear(CL)
	print(s, pcall(f, 3), #CL, table.concat(LOG, " "))
	table.clear(LOG)
end

--== CN_R4A_NEW19_O2_or_cond_dup_then_for_threaded_exit_edge_unregistered_copied_return_tail_reprinted_on_continue_path
-- hunt_r4a instance #8 (fuzz_r4p --size 0 seed 5063 O2g2 on integ k28, r4w1; isolated with tools/isolate.py, reduced with
-- reduce_r3, then rebuilt by hand with a faithful helper). D is O2-INLINED (a statement-bearing helper: fuel check, a
-- comparison, a log write), so `D(1) or D(2)` has statements between its two tests and conditionalBody duplicates the
-- then-arm (a numeric for) into both condition exits; the arm continues into the RETURN tail block x (`tail; break` at
-- the end of the function) and each copy prints x via exitBlockStmts. AJ's skip rule (Structurer:routedSkip, v4n
-- d4d5ef03 5831-5838) skips x later only if every reachable edge into x was registered by Structurer:copied, but Luau
-- threads the for loop's other exits to x and those edges are never registered: here FORNPREP's zero-trip skip (only
-- the post-loop `JUMP -> x` is registered, by range's JUMP case 6638-6641). So routedSkip(x) is false, range's JUMP case
-- takes the else arm's `continue` (JUMP to the loop's back-edge block = the region end e) as "falls to the end of the
-- region" (6620-6622) and keeps printing x in sequence: the continue path runs the tail and leaves the loop.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
-- VERIFIED (results/hr4a_r4y1/v19_*.txt, all 7 NEW19 entries; logs/new19_verify_extra.txt): normal + roblox O2g0-O2g2
-- mismatch (19d: O2g2 only) = 44/63 on v16j, WIP k16, k23, k28, integ trials k43' f9d2e295 and k43'' f273b9e4, fix_gij
-- v4m d12f9a61 and v4n d4d5ef03, fix_close 92e297e7; forced 63/63 everywhere. Pre-existing; family AJ (owner fix_gij).
-- Rungs (NOT fixes): dbg/triage_v4n_new19.luau c0701ca6 (= v4n + the threaded numeric-for exit edges into x are registered
-- as copied: in Structurer:copied for the post-FORNLOOP jump block, and for the FORNPREP case's jumpTo copy) 57/63 (19e /
-- 19f need every loop kind); dbg/triage_v4n_new19b.luau 15f57214 (= v4n + range's JUMP case: a jump to the region end over
-- live, not-skipped blocks prints `continue` when the region end is the loop's empty back-edge block) 63/63 x3 but prints
-- `do continue end` + a dead copy of the tail. Rung c0701ca6: tests/regress.luau and found.luau fail sets identical to v4n.
local LOG = {}
local T = {0, 0, 0, 0, 1}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19b_break_only_for_body_jumpTo_copies_return_tail_without_registering
-- hunt_r4a instance #8: NEW19 with a `break`-only for body: the natural exit (after FORNLOOP) is dead, so the FORNPREP
-- case of Structurer:range (v4n 6578-6583, bug I's path) prints the exit through Structurer:jumpTo (6406-6427), which
-- appends the copy of x (exitBlockStmts) WITHOUT any Structurer:copied registration (FORNPREP's skip and the body's
-- `break` both jump to x) -> the same AJ skip miss.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19c_generator_shape_empty_elseif_and_false_before_else_continue
-- hunt_r4a instance #8: NEW19 in the generator's shape: an empty `elseif D(3) and false` arm before `else continue`.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do end
		elseif D(3) and false then
		else
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19d_fuzz_r4p_5063_origin_reduced_g2_only
-- hunt_r4a instance #8: the ORIGIN (fuzz_r4p --size 0 seed 5063, function f11, reduce_r3 at O2g2 on k28): fails O2g2
-- ONLY -- at g0/g1 the dead `local v19 = 0` is dropped and the tail block x is a bare RETURN (handled as the loop exit);
-- with debug locals x keeps the store and is printed again on the continue path (`... local v1 = not r2; local v19 = 0;
-- return` instead of the loop's next iteration). Same root as R4A_NEW19.
local LOG = {}
local CL = {}
local SCHED, POS, FUEL = "", 0, 0
local ON, OFF = true, false
local LIST = {4, 5, 6}
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		local v = t[i]
		if type(v) == "function" then
			v = "fn"
		elseif type(v) == "table" then
			v = "tbl"
		end
		t[i] = tostring(v)
	end
	LOG[#LOG + 1] = table.concat(t, " ", 1, t.n)
end
local function D(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	POS = POS % #SCHED + 1
	local r = string.byte(SCHED, POS) == 49
	log("D", k, r)
	return r
end
local function T(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	log("T", k)
	return k
end
local function KT()
	return true
end
local function KF()
	return false
end
local function IT(n)
	local i = 0
	return function()
		i += 1
		FUEL -= 1
		if FUEL < 0 then
			error("fuel", 0)
		end
		log("it", i)
		if i <= n then
			return i
		end
		return nil
	end
end
local function RUN(name, f, a)
	for _, s in {"0", "1", "10", "01", "110", "001", "1101", "0010", "100110", "011001", "1110100", "0001011"} do
		SCHED, POS, FUEL = s, 0, 40
		table.clear(CL)
		log("R", name, a, s, pcall(f, a))
		for i, c in CL do
			log("c", i, pcall(c))
		end
	end
end
local function f11(a)
	while true do
		if (D(32) or D(33)) and true then
			for i12 = a, 3 do
			end
		elseif not D(35) and (-1) > 3 then
		else
			continue
		end
		local v19 = 0
		break
	end
end
RUN("f11", f11, 1)
return #LOG

--== CN_R4A_NEW19e_generic_for_break_arm_threaded_exits_also_unregistered
-- hunt_r4a instance #8: NEW19 with a generic-for then-arm whose body is `break` (Luau threads the loop's exits to the
-- RETURN tail x). NOT fixed by the numeric-for rung dbg/triage_v4n_new19.luau (c0701ca6): a fix must cover every loop
-- kind; fixed by the safety-net rung dbg/triage_v4n_new19b.luau (15f57214).
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local L = {7, 8}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for _, v in L do break end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19f_zero_trip_while_arm_threaded_exit_also_unregistered
-- hunt_r4a instance #8: NEW19 with a `while` then-arm that never runs (its exit jump is threaded to x). NOT fixed by
-- c0701ca6; fixed by 15f57214.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local L = {7, 8}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			while N < 0 do N += 1 end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))

--== CN_R4A_NEW19g_numeric_for_with_body_statement
-- hunt_r4a instance #8: NEW19 with an ordinary numeric for (a body statement; FORNPREP's zero-trip skip threaded to x).
-- Fixed by c0701ca6 and 15f57214.
-- expected: 1 2 3 1 2 tail     actual: 1 2 3 tail   (normal + roblox O2g0-O2g2; forced passes)
local LOG = {}
local T = {0, 0, 0, 0, 1}
local L = {7, 8}
local N = 0
local function D(k)
	N += 1
	if N > 20 then error("fuel", 0) end
	local r = T[N] == 1
	LOG[#LOG + 1] = k
	return r
end
local function f(a)
	while true do
		if D(1) or D(2) then
			for i = a, 3 do LOG[#LOG + 1] = i end
		else
			D(3)
			continue
		end
		LOG[#LOG + 1] = "tail"
		break
	end
end
f(1)
print(table.concat(LOG, " "))
