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
