--== S001_tail_if_in_loops_not_continue
-- issue 4 (v16h): `if c then <rest of loop body> end` compiles exactly like `if not c then continue end <rest>` in
-- for / for-in / repeat loops; the decompiler must print the if-form the source most likely had.
--@ absent: continue
--@ present: .on == true then
--@ present: if i ~= 2 then
local out = {}
local list = {{n = "a", on = true}, {n = "b", on = false}, {n = "c", on = true}}
for _, v in ipairs(list) do
	if v.on == true then
		out[#out + 1] = v.n
	end
end
for i = 1, #list do
	if i ~= 2 then
		out[#out + 1] = tostring(i)
	end
end
local k = 0
repeat
	k += 1
	if k % 2 == 1 then
		out[#out + 1] = "r" .. k
	end
until k >= 3
for _, v in ipairs(list) do
	if v.on then
		out[#out + 1] = v.n
		if v.n ~= "a" then
			out[#out + 1] = "!"
		end
	end
end
print(table.concat(out, ","))
--== S002_nested_continue_kept
-- a `continue` inside a nested if that is followed by more loop-body code cannot become an if around the rest: keep it
--@ present: continue
local out = {}
for i = 1, select("#", ...) + 5 do
	if i > 1 then
		if i % 2 == 0 then
			continue
		end
		out[#out + 1] = "a" .. i
	end
	out[#out + 1] = i
end
print(table.concat(out, ","))
--== S003_deinline_helpers
-- v16 de-inlining (R041): O2-inlined local function calls come back as calls
--@ configs: O2g2
--@ present: local r1 = h(v)
--@ present: local r2 = T(w) or h(v + 1)
--@ present: local r3 = find(v, w)
local LOG = {}
local function T(x) LOG[#LOG + 1] = tostring(x) return x end
local function h(a) if a > 1 then return a - 1 end return a * 2 + 3 end
local function find(x, stop)
	while true do
		if x.box then return x end
		if x == stop then return nil end
		x = x.parent
	end
end
local v, w = ...
local r1 = h(v)
local r2 = T(w) or h(v + 1)
T(v)
local r3 = find(v, w)
print(r1, r2, r3)
--== S004_function_definitions
-- v16 (R042): definitions like the source
--@ configs: O0g2 O1g2 O2g2
--@ present: function GlobalF(a)
--@ present: function M.field(a)
--@ present: function M:method(a)
--@ present: local function localF(a)
local M = {}
local helper = 5
function GlobalF(a) return a + helper end
function M.field(a) return a * 2 end
function M:method(a) return a - 1 end
local function localF(a) return GlobalF(a) end
print(GlobalF(1), M.field(2), M:method(3), localF(4))
--== S005_multiple_assignment
-- v16 (R043): swaps / rotations rebuilt as one multiple assignment
--@ configs: O0g2 O1g2 O2g2
--@ present: a, b = b, a + 1
local a, b = ...
a = a or 1
b = b or 2
for i = 1, select("#", ...) + 3 do
	a, b = b, a + 1
end
print(a, b)
--== S006_empty_if_plain_condition
-- v16 (R044): `if v then end` must not print as `if not v or true then end`
--@ absent: or true
--@ absent: and false
local t = ...
local n = 0
for _, v in pairs(t or {}) do
	if v then
	end
	n += 1
end
print(n)
--== S007_and_or_chains_flat
-- v16h: `and` / `or` chains print without nested parentheses (`a and b and c`, not `a and (b and c)`)
--@ absent: and (
--@ absent: or (
local a, b, c = ...
local out = {}
if a == 1 and b == 2 and c ~= 3 then
	out[#out + 1] = "x"
end
if a or b or c then
	out[#out + 1] = "y"
end
local v = a and b and c
local w = a or b or c
print(table.concat(out, ","), v, w)
--== S008_two_guards_nest
-- v16i: up to MAX_GUARD_RUN (2) sequential guards print as nested ifs
--@ absent: continue
local out = {}
for _, v in ipairs({{a = true, b = true}, {a = true, b = false}, {a = false, b = true}}) do
	if v.a then
		if v.b then
			out[#out + 1] = "ab"
		end
	end
end
print(table.concat(out, ","))
--== S009_long_guard_run_is_guard_clauses
-- v16i: a run of more than 2 guards (with work between them) prints as guard clauses, not 4 nested ifs
--@ present: continue
--@ absent: 				out[
local out = {}
for i = 1, 6 do
	out[#out + 1] = "a" .. i
	if i == 1 then continue end
	out[#out + 1] = "b" .. i
	if i == 3 then continue end
	out[#out + 1] = "c" .. i
	if i == 5 then continue end
	out[#out + 1] = "d" .. i
	if i == 6 then continue end
	out[#out + 1] = i
end
print(table.concat(out, ","))
--== S010_call_with_arith_argument_not_split
-- v16i: when evaluation order forces a value out, the whole late value is written (`local v = math.floor(x / 2)`),
-- not its pieces (`local floor = math.floor` ...)
--@ present: math.floor(
--@ absent: local floor = math.floor
local x = ...
x = x or 7
local z = math.floor(x / 2)
print(x + z)
--== S011_SN001_or_default_g2
-- problem 1+2 (v16i): `x = x or 1` printed as `local v1 = x or 1` / `local v2 = v1` (O0: the value-region temp is
-- written out because it reads x, then the MOVE into x starts a new local) or folded into its only use
-- `print(x or 1, ...)` (O1/O2). With -g2 the debug info says x / y are ONE local each over the whole chunk: every
-- write to them is an assignment the source made.
--@ configs: O0g2 O1g2 O2g2
--@ present: x = x or 1
--@ present: y = y or 2
--@ present: print(x, y)
--@ absent: local v
local x, y = ...
x = x or 1
y = y or 2
print(x, y)
--== S011_SN002_or_default_g0
-- same program without debug info: `v1 = v1 or 1` updates the variable (the value reads the variable's old value),
-- it is not a temporary
--@ configs: O0g0 O1g0 O2g0 O0g1 O1g1 O2g1
--@ present: v1 = v1 or 1
--@ present: v2 = v2 or 2
--@ present: print(v1, v2)
--@ absent: local v3
local x, y = ...
x = x or 1
y = y or 2
print(x, y)
--== S011_SN003_or_default_later_local_g2
-- problem 3: the O0 temporary of `x = x or 1` was named after `tmp`, a local declared later in the same register
-- (`local tmp = x or 1` ... `local tmp2 = y`)
--@ configs: O0g2 O1g2 O2g2
--@ present: x = x or 1
--@ present: y = y or 2
--@ present: local tmp = y
--@ present: print(x, y, tmp)
--@ absent: tmp2
--@ absent: local v
local x, y = ...
x = x or 1
y = y or 2
local tmp = y
print(x, y, tmp)
--== S011_SN004_swap_named_tmp_g2
-- a swap through a named local: O0 printed `local tmp = x or 1` / `tmp2 = tmp2` / `local v2 = v1`, O1 merged the
-- defaults into the swap (`local tmp = y or 2` / `y = x or 1`)
--@ configs: O0g2 O1g2 O2g2
--@ present: x = x or 1
--@ present: y = y or 2
--@ present: local tmp = y
--@ present: y = x
--@ present: x = tmp
--@ present: print(x, y)
--@ absent: tmp2
--@ absent: local v
local x, y = ...
x = x or 1
y = y or 2
local tmp = y
y = x
x = tmp
print(x, y)
--== S011_SN005_default_params_g2
-- `a = a or 1` on a parameter: O0 printed `local v1 = a or 1` / `a = v1`, O1/O2 folded it into its use
--@ configs: O0g2 O1g2 O2g2
--@ present: a = a or 1
--@ present: b = b or {}
--@ present: b.n = (b.n or 0) + a
--@ absent: local v1
local function f(a, b)
	a = a or 1
	b = b or {}
	b.n = (b.n or 0) + a
	return b.n
end
print(f(), f(2), f(nil, {n = 5}))
--== S011_SN006_default_params_g0
--@ configs: O0g0 O1g0 O2g0
--@ present: arg1 = arg1 or 1
--@ present: arg2 = arg2 or {}
--@ absent: local v1
local function f(a, b)
	a = a or 1
	b = b or {}
	b.n = (b.n or 0) + a
	return b.n
end
print(f(), f(2), f(nil, {n = 5}))
--== S011_SN007_param_reassigned_from_call_g2
-- `s = tostring(s)`: the call result was written to a new local first (`local v1 = tostring(s)` / `s = v1`)
-- because the pending call reads s, the register the MOVE overwrites
--@ configs: O0g2 O1g2 O2g2
--@ present: s = tostring(s)
--@ present: s = string.lower(s)
--@ absent: return string.lower
--@ absent: local v
local function norm(s)
	s = tostring(s)
	s = string.lower(s)
	return s
end
print(norm("AbC"), norm(12))
--== S011_SN008_param_reassigned_from_call_g0
--@ configs: O0g0 O1g0 O2g0
--@ present: arg1 = tostring(arg1)
--@ present: arg1 = string.lower(arg1)
--@ present: return arg1
--@ absent: return string.lower
--@ absent: local v
local function norm(s)
	s = tostring(s)
	s = string.lower(s)
	return s
end
print(norm("AbC"), norm(12))
--== S011_SN009_update_then_single_read_g2
-- an update of a named local whose new value is read once must stay an assignment (was `print(s .. "b")`)
--@ configs: O0g2 O1g2 O2g2
--@ present: n += 1
--@ present: print(n)
--@ present: local s = tostring(n)
--@ present: s ..= "b"
--@ present: print(s)
local n = select("#", ...)
n = n + 1
print(n)
local s = tostring(n)
s = s .. "b"
print(s)
--== S011_SN010_assign_value_regions_g2
-- and/or / if-expression values assigned to an existing local were folded into the only read (`print(b or a)`)
-- and the declaration `local x = 0` was left dangling
--@ configs: O0g2 O1g2 O2g2
--@ present: local x = 0
--@ present: x = if a then 1 else 2
--@ present: x = b or a
--@ absent: print(if
--@ absent: print(b or a)
local a, b = ...
local x = 0
x = a and 1 or 2
print(x)
x = if b then 3 else 4
print(x)
x = b or a
print(x)
--== S011_SN011_named_temp_not_merged_with_later_local_g2
-- problem 3: the metatable temporary was printed as `local tmp = {}` (named after `tmp`, declared later in the same
-- register) and the real `tmp` became `tmp2`
--@ configs: O0g2 O1g2 O2g2
--@ present: local r = mt + 1
--@ present: local tmp = r * 2
--@ present: print(r, tmp, #log)
--@ absent: local tmp = {}
--@ absent: tmp2
local log = {}
local mt = setmetatable({}, {__add = function(p, q) log[#log + 1] = "add" return 5 end})
local r = mt + 1
local tmp = r * 2
print(r, tmp, #log)
--== S011_SN012_call_temp_not_named_after_later_local_g2
-- problem 3: the call result `get()` is read twice by the compound assignment (a temporary that has to be printed
-- as a local); it was named `later` after the local declared afterwards in the same register
--@ configs: O0g2 O1g2
--@ present: local later = store.n
--@ present: print(later)
--@ absent: local later = get()
--@ absent: later2
local store = {n = 1}
local function get()
	return store
end
get().n += 5
local later = store.n
print(later)
--== S011_SN013_swap_in_loop_g2
-- guard: swap through a named local inside a loop
--@ configs: O0g2 O1g2
--@ present: local t = a
--@ present: a = b
--@ present: b = t + i
--@ present: print(a, b)
local a, b = 1, 2
for i = 1, 3 do
	local t = a
	a = b
	b = t + i
end
print(a, b)
--== S011_SN014_same_name_in_two_branches_g2
-- guard: a name declared in two sibling branches is reused, not numbered
--@ configs: O0g2 O1g2 O2g2
--@ present: local msg = "yes" .. tostring(x)
--@ absent: msg2
local x = ...
if x then
	local msg = "yes" .. tostring(x)
	print(msg)
else
	local msg = "no"
	print(msg)
end
--== S011_SN015_register_reuse_after_do_g2
-- guard: locals of consecutive do-blocks share registers but keep their own names
--@ configs: O0g2 O1g2 O2g2
--@ present: local a = select("#", ...) + 10
--@ present: local b = "x" .. #out
--@ present: local c = {select("#", ...)}
--@ present: local d = #out
--@ present: print(table.concat(out, ","), d)
local out = {}
do
	local a = select("#", ...) + 10
	out[#out + 1] = a * 2
end
local b = "x" .. #out
out[#out + 1] = b
do
	local c = {select("#", ...)}
	out[#out + 1] = #c
end
local d = #out
print(table.concat(out, ","), d)
--== S011_SN016_counter_accumulator_g2
-- guard: counters / accumulators keep compound assignments
--@ configs: O0g2 O1g2 O2g2
--@ present: local total = 0
--@ present: local count = 0
--@ present: total += v
--@ present: count += 1
--@ present: local avg = count > 0 and total / count or 0
local items = {3, 1, 4, 1, 5}
local total, count = 0, 0
for _, v in ipairs(items) do
	if v > 1 then
		total = total + v
		count += 1
	end
end
local avg = count > 0 and total / count or 0
print(total, count, avg)
--== S011_SN017_counter_accumulator_g0
--@ configs: O0g0 O1g0 O2g0
--@ present: v1 += v
--@ present: v2 += 1
local items = {3, 1, 4, 1, 5}
local total, count = 0, 0
for _, v in ipairs(items) do
	if v > 1 then
		total = total + v
		count += 1
	end
end
local avg = count > 0 and total / count or 0
print(total, count, avg)
--== S011_SN018_sum_with_default_g2
-- guard: default + accumulator on a parameter inside a loop
--@ configs: O0g2 O1g2
--@ present: init = init or 0
--@ present: init += v
--@ present: return init
local function sum(t, init)
	init = init or 0
	for _, v in ipairs(t) do
		init = init + v
	end
	return init
end
print(sum({1, 2, 3}), sum({4}, 10))
--== S011_SN019_unused_and_multi_locals_keep_names_g2
-- guard for the debug-name fix: an unused local and the locals of one `local a, b = ...` statement keep their names
--@ configs: O0g2 O1g2
--@ present: local unused = f()
--@ present: local first = 1
--@ present: local second = 2
local function f()
	return 1
end
local unused = f()
local first, second = 1, 2
print(first + second)
--== S011_SN020_while_counter_g2
-- guard: loop counter updated in the body, copied into another local on a break path
--@ configs: O0g2 O1g2 O2g2
--@ present: i += 1
--@ present: found = i
--@ present: print(i, found)
local i = 0
local found = nil
local list = {5, 7, 9}
while i < #list do
	i = i + 1
	if list[i] == 7 then
		found = i
		break
	end
end
print(i, found)
--== S011_SN021_local_assigned_in_branches_g2
-- `local kind` assigned on every branch of an if: the assignments were collapsed into an if-expression that was
-- folded into the only read, leaving `local kind = nil` dangling
--@ configs: O0g2 O1g2
--@ present: kind = "pos"
--@ present: kind = "neg"
--@ present: return kind .. "!"
--@ absent: local kind2
local function classify(n)
	local kind
	if n > 0 then
		kind = "pos"
	elseif n < 0 then
		kind = "neg"
	else
		kind = "zero"
	end
	return kind .. "!"
end
print(classify(1), classify(-1), classify(0))
--== S011_SN022_assign_from_temp_chain_g2
-- assignments to an existing local from calls / concatenations (MOVE from a temporary) stay assignments
--@ configs: O0g2 O1g2 O2g2
--@ present: name = string.upper(name)
--@ present: name ..= "!"
--@ present: print(name)
local name = tostring(select("#", ...))
name = string.upper(name)
name = name .. "!"
print(name)
--== S011_SN023_event_callback_params_g0
-- problem 4 (no debug info): parameters of callbacks of well-known Roblox events are named like the event's arguments
-- (was `function(arg1)`)
--@ configs: O0g0 O1g0 O2g0 O0g1 O1g1 O2g1
--@ present: workspace.ChildAdded:Connect(function(child)
--@ present: workspace.DescendantAdded:Connect(function(descendant)
--@ present: Players.PlayerAdded:Connect(function(player)
--@ absent: Connect(function(arg
local log = {}
local function signal(...)
	local args = {...}
	return {Connect = function(self, f) f(table.unpack(args)) return "conn" end}
end
local part = {Name = "Part", IsA = function(self, c) return c == "Part" end}
workspace = {ChildAdded = signal(part), DescendantAdded = signal(part)}
Players = {PlayerAdded = signal({Name = "p1"})}
workspace.ChildAdded:Connect(function(child)
	if child:IsA("Part") then
		log[#log + 1] = "child " .. child.Name
	end
end)
workspace.DescendantAdded:Connect(function(d)
	log[#log + 1] = "desc " .. d.Name
end)
Players.PlayerAdded:Connect(function(plr)
	log[#log + 1] = "player " .. plr.Name
end)
print(table.concat(log, ","))
--== S011_SN024_input_callback_params_g0
-- problem 4: `UserInputService.InputBegan:Connect(function(input, gameProcessed)` (was `arg1, arg2`)
--@ configs: O0g0 O1g0 O2g0 O0g1 O1g1 O2g1
--@ present: UserInputService.InputBegan:Connect(function(input, gameProcessed)
--@ present: if gameProcessed then
--@ present: input.KeyCode == Enum.KeyCode.E
--@ absent: Connect(function(arg
local log = {}
Enum = {KeyCode = {E = "E", Q = "Q"}}
UserInputService = {InputBegan = {Connect = function(self, f)
	f({KeyCode = "E"}, false)
	f({KeyCode = "Q"}, true)
end}}
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then
		return
	end
	if input.KeyCode == Enum.KeyCode.E then
		log[#log + 1] = "E"
	end
end)
print(table.concat(log, ","))
--== S011_SN025_wait_and_or_values_g0
-- problem 4: `local Character = player.Character or player.CharacterAdded:Wait()` (was `local v1 = ...`)
--@ configs: O0g0 O1g0 O2g0 O0g1 O1g1 O2g1
--@ present: local Character = player.Character or player.CharacterAdded:Wait()
--@ present: local character = player.CharacterAdded:Wait()
--@ absent: local v1
local function signal(v)
	return {Wait = function(self) return v end}
end
player = {Character = nil, CharacterAdded = signal({Name = "char"})}
local Character = player.Character or player.CharacterAdded:Wait()
print(Character.Name, Character.Name)
local character = player.CharacterAdded:Wait()
print(character.Name, character.Name)
--== S011_SN026_pcall_results_g0
-- problem 4: `local success, result = pcall(f)` (was `local v1, v2 = pcall(...)`)
--@ configs: O0g0 O1g0 O2g0 O0g1 O1g1 O2g1
--@ present: local success, result = pcall(
--@ absent: local v1, v2
local function risky(n)
	if n > 1 then
		error("too big", 0)
	end
	return n * 2
end
local ok, res = pcall(risky, 1)
print(ok, res)
local ok2, err = pcall(risky, 5)
print(ok2, err)
--== S011_SN027_param_used_as_input_g0
-- problem 4: a parameter used with InputObject-only fields is named `input`
--@ configs: O0g0 O1g0 O2g0 O0g1 O1g1 O2g1
--@ present: (input)
--@ present: input.UserInputType
--@ absent: arg1
Enum = {UserInputType = {Keyboard = 1}, KeyCode = {E = 2}}
local function isKey(inp)
	return inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == Enum.KeyCode.E
end
print(isKey({UserInputType = 1, KeyCode = 2}), isKey({UserInputType = 1, KeyCode = 3}))
--== S011_SN028_if_expression_keeping_old_value_g2
-- the if-statement form (SN021) is not used when a path keeps the variable's value: `v = if c then v else v + 1`
-- would print as `if c then v = v else v += 1 end`
--@ configs: O0g2 O1g2 O2g2
--@ present: v = v or 3
--@ present: v = if c then v else v + 1
--@ absent: 	v = v
local v, c = ...
v = v or 3
v = if c then v else v + 1
print(v)
--== S011_SN029_elseif_chain_assigning_local_g2
-- an if / elseif / else chain assigning a declared local on every path stays a statement (not an if-expression)
--@ configs: O0g2 O1g2 O2g2
--@ present: local m = 0
--@ present: elseif b then
--@ present: 	m = 2
--@ absent: if a then 1
local a, b = ...
local m = 0
if a then
	m = 1
elseif b then
	m = 2
else
	m = 3
end
print(m)
--== S011_SN030_inlined_calls_do_not_reuse_dead_local_g2
-- O2 inlines both calls of `sum` (not de-inlined: loop body). The second call's table argument lives in the register
-- of the first call's `init` after that local ended; it was printed as `init = {4}` (a dead `local init = nil` was
-- kept as the variable of the register)
--@ configs: O2g2
--@ absent: init = {4}
--@ present: = {4}
local function sum(t, init)
	init = init or 0
	for _, v in ipairs(t) do
		init = init + v
	end
	return init
end
print(sum({1, 2, 3}), sum({4}, 10))
--== S011_SN031_swap_temporaries_then_named_locals_g2
-- (names2, nm3 on BASE_v16j0) the two field reads of `t[i], t[j] = t[j], t[i]` stay temporaries since R057 (Lifter:emit
-- writes them out before the stores) and were given the store's pc instead of their own: initDebugName (nm3) then
-- correctly refused the name `a` for the temporary, but `local a, b = 1, 2` in the same registers could not start a
-- new variable (`v1 = 1` / `v1, b = b, v1`); before nm3 the temporary itself was named after `a`
--@ configs: O0g2 O1g2 O2g2
--@ present: local a = 1
--@ present: a, b = b, a
--@ present: print(t[1], t[2], t[3], a, b)
--@ absent: v1 = 1
--@ absent: local a = t[
local t = {1, 2, 3}
local i, j = 1, 3
t[i], t[j] = t[j], t[i]
local a, b = 1, 2
a, b = b, a
print(t[1], t[2], t[3], a, b)
--== S012_SF001_staged_constants_and_positive_flag
-- v16j (R047): an O2-inlined helper needs a staged predicate, not triple negation or `if not v1`.
--@ configs: O2g0 O2g1 O2g2
--@ present: local cond
--@ present: cond = false
--@ present: cond = true
--@ present: if cond then
--@ absent: not not
--@ absent: if not cond
--@ absent: state machine
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a0)
	if not (a0 <= 1) or T(false) then
		local s = string.format("%d-%s", math.floor(a0), tostring(a0 > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif a0 == 0 then
		log("zero")
	else
		log("other")
	end
	log("after", a0)
end
main(3) main(-2) main(0) main(1)
print(table.concat(LOG, "\n"))
--== S012_SF002_staged_dynamic_truth_conversion
-- v16j (R050): arbitrary helper results still need boolean conversion; only the synthetic flag is negated.
--@ configs: O2g0 O2g1 O2g2
--@ present: local cond
--@ present: cond = not not
--@ present: if cond then
--@ absent: not not not
--@ absent: if not cond
--@ absent: state machine
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(a, b)
	if a or T(b) then
		local s = string.format("%d-%s", 7, tostring(b ~= nil))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif T(nil) then
		log("unreachable")
	else
		log("else")
	end
	log("after")
end
main(false, false) main(false, true) main(true, false)
main(nil, 0) main(nil, nil) main(false, "yes")
print(table.concat(LOG, "\n"))
--== S012_SF003_staged_boolean_comparison
-- v16j: a comparison already returns a boolean. Its metamethod runs after the helper's logging, once.
--@ configs: O2g0 O2g1 O2g2
--@ present: local cond
--@ present: if cond then
--@ absent: not not
--@ absent: if not cond
--@ absent: state machine
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(a) LOG[#LOG + 1] = "compare-next" return a end
local MT = {__le = function(a, b) log("compare", a.n, b.n) return a.n <= b.n end}
local function V(n) return setmetatable({n = n}, MT) end
local function main(skip, a, b)
	if skip or T(a) <= b then
		local s = string.format("%d-%s", 7, tostring(skip))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif skip == nil then
		log("nil")
	else
		log("else")
	end
	log("after")
end
main(false, V(1), V(2)) main(false, V(3), V(2)) main(true, V(3), V(2))
main(nil, 0/0, 1) main(false, 2, 2)
print(table.concat(LOG, "\n"))
--== S012_SF004_resolved_break_stays_structured
-- v16j (RF01): recover the loop-exit edge as a normal if/break without a flag or dispatcher.
--@ present: break
--@ absent: state machine
--@ absent: _pc
--@ absent: local cond
local LOG = {}
local function run(stop)
	local n = 0
	for i = 1, 4 do
		if (i == stop) and (5 > 1) then
			break
		end
		n += i
		LOG[#LOG + 1] = n
	end
	LOG[#LOG + 1] = "end:" .. n
end
run(1) run(3) run(9)
print(table.concat(LOG, ","))
--== S012_SF005_condition_name_collision
-- v16j (R047): a real parameter called cond must keep its binding; the synthetic flag uses cond2.
--@ configs: O2g2
--@ present: local cond2
--@ present: if cond2 then
--@ absent: if not cond2
--@ absent: not not
--@ absent: state machine
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(x) LOG[#LOG + 1] = "T:" .. tostring(x) return x end
local function main(cond, a0)
	if not (a0 <= 1) or T(false) then
		local s = string.format("%d-%s", math.floor(a0), tostring(a0 > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif a0 == 0 then
		log("zero")
	else
		log("other")
	end
	log("after", cond, a0)
end
main("original", 3) main("unchanged", 0)
print(table.concat(LOG, "\n"))
--== S012_SF006_staging_preserves_unrelated_condition_regions
-- v16j (RF12): only the large shared body needs a flag; retain the ordinary neighboring small regions.
--@ configs: O2g2
--@ present: local cond
--@ present: if cond then
--@ present: if small then
--@ absent: cond = not not
--@ absent: state machine
local LOG = {}
local function log(...)
	local a = table.pack(...)
	for i = 1, a.n do a[i] = tostring(a[i]) end
	LOG[#LOG + 1] = table.concat(a, ",", 1, a.n)
end
local function T(label, x) LOG[#LOG + 1] = label .. ":" .. tostring(x) return x end
local function main(a0, small)
	if a0 == 1 or T("before", small) then
		log("small-before", a0)
	end
	if not (a0 <= 1) or T("large", false) then
		local s = string.format("%d-%s", math.floor(a0), tostring(a0 > 2))
		log(s:upper(), #s, s:sub(1, 2) .. "|" .. s:rep(2, ","), s < "m")
	elseif a0 == 0 then
		log("zero")
	else
		log("other")
	end
	if a0 == 0 or T("after", small) then
		log("small-after", a0)
	end
	log("after", a0)
end
main(3, false) main(-2, true) main(0, 0) main(1, nil)
print(table.concat(LOG, "\n"))
--== S013_M001_live_local_refusal_reanalyzed_before_recovery
-- v16j merge (names x fallback): with -g2, names keeps a value region that assigns a live debug local as statements
-- (`if c then v4 = a else v4 = b end`). Here that leaves a condition with one resolved exit (`(v4 == 6) and (3 > 4)`
-- folds to `v4 == 6 and false`) that ordinary structuring cannot express; names then analyzes the function again
-- with the region collapsed (`v4 = if v4 == 6 then 8 else 8`). Combined with fallback's single-exit recovery, the
-- recovery structured the refused version first and printed `if v4 ~= 6 then end` + `v4 = 8`, which neither
-- component prints. The second analysis must come before the loop-exit / single-exit recoveries (analyzeProto).
--@ configs: O1g2 O2g2
--@ absent: if v4 ~= 6 then
--@ present: v4 = if v4 == 6 then 8 else 8
local v4 = 9
local g8 = 0
while g8 < 1 do
	g8 += 1
	v4 = if (v4 == 6) and (3 > 4) then g8 else 8
	v4 += 1
end
print(v4)
