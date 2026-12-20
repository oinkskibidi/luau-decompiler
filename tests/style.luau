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
--== S014_SF001_self_alias_keeps_method_sugar
-- v16k fix-self: at -O1+ `local signal = self` has no instruction (the alias shares self's register). A `:` method
-- that captures it must read it through the source's alias name, declared before the definition, and keep the `:`
-- sugar (not `function node.Disconnect(self2)`).
--@ configs: O0g2 O1g2 O2g2
--@ present: local signal = self
--@ present: function node:Disconnect()
--@ present: if signal._head == node then
--@ present: signal._head = node.next
--@ absent: self2
local Signal = {}
Signal.__index = Signal
function Signal.new()
	return setmetatable({}, Signal)
end
function Signal:Connect(fn)
	local node = {fn = fn, next = self._head}
	self._head = node
	local signal = self
	function node:Disconnect()
		if signal._head == node then
			signal._head = node.next
		end
	end
	return node
end
local s = Signal.new()
local c = s:Connect(print)
c:Disconnect()
print(s._head == nil, c._head)
--== S014_SF002_self_alias_both_selves
-- v16k fix-self: the method uses its own self and the alias of the outer self: two distinct names, `:` kept.
--@ configs: O0g2 O1g2 O2g2
--@ present: local pool = self
--@ present: function item:release()
--@ present: self.alive = false
--@ present: return self.tag, pool.count
--@ absent: self2
local Pool = {}
Pool.__index = Pool
function Pool:add(tag)
	local item = {tag = tag, alive = true}
	self.count = (self.count or 0) + 1
	local pool = self
	function item:release()
		self.alive = false
		pool.count -= 1
		return self.tag, pool.count
	end
	return item
end
local p = setmetatable({count = 0}, Pool)
local a = p:add("a")
print(a:release())
print(p.count, a.alive)
--== S014_SF003_self_alias_through_upvalue
-- v16k fix-self: the alias reaches the method as an upvalue of a plain closure (captured by value all the way): the
-- closure declares the alias before the definition, the method keeps `:`.
--@ configs: O0g2 O1g2 O2g2
--@ present: local owner = self
--@ present: function t:get()
--@ present: return owner.name, self.v, self == t
--@ absent: self2
local Obj = {}
Obj.__index = Obj
function Obj:maker()
	local owner = self
	return function(v)
		local t = {v = v}
		function t:get()
			return owner.name, self.v, self == t
		end
		return t
	end
end
local o = setmetatable({name = "obj"}, Obj)
local mk = o:maker()
print(mk(10):get())
--== S014_SF004_self_alias_shared_in_scope
-- v16k fix-self: several methods in the same open scope (also in a nested block) share one alias declaration.
--@ configs: O0g2 O1g2 O2g2
--@ present: local store = self
--@ present: function t:put(k, v)
--@ present: function t:get(k)
--@ present: return store.data[k], self.count
--@ absent: local store2
--@ absent: self2
local Store = {}
Store.__index = Store
function Store:open(t, n)
	local store = self
	function t:put(k, v)
		store.data[k] = v
		self.count = (self.count or 0) + 1
	end
	if n > 0 then
		function t:get(k)
			return store.data[k], self.count
		end
	end
	return t
end
local s = setmetatable({data = {}}, Store)
local h = s:open({}, 1)
h:put("a", 1)
print(h:get("a"))
--== S014_SF005_self_alias_nested_methods
-- v16k fix-self: a method inside a method, each capturing an alias of its enclosing self.
--@ configs: O0g2 O1g2 O2g2
--@ present: local outer = self
--@ present: local inner = self
--@ present: function t:mid(u)
--@ present: function u:leaf()
--@ present: return outer.name, inner.name, self.name
--@ absent: self2
local C = {}
C.__index = C
function C:build(t)
	local outer = self
	function t:mid(u)
		local inner = self
		function u:leaf()
			return outer.name, inner.name, self.name
		end
		return u
	end
	return t
end
local c = setmetatable({name = "c"}, C)
print(c:build({name = "t"}):mid({name = "u"}):leaf())
--== S015_SR1_01_vararg_method_sugar
-- read1 RD3: Luau starts the parameters' debug ranges after PREPVARARGS (pc 1): vararg methods lost `:` and `self`
-- (base: `function Signal.Fire(arg1, ...)` / `arg1.fired`)
--@ configs: O0g2 O1g2 O2g2
--@ present: function Signal:Fire(...)
--@ present: self.fired = (self.fired or 0) + 1
--@ absent: arg1
local Signal = {}
Signal.__index = Signal
function Signal:Fire(...)
	self.fired = (self.fired or 0) + 1
	return select("#", ...)
end
local s = setmetatable({}, Signal)
print(s:Fire(1, 2), s:Fire(), s.fired)
--== S015_SR1_02_vararg_param_names
-- read1 RD3: named parameters of a vararg function (base: `local function R(arg1, ...)`)
-- known deviation: X rule parenthesizes tostring((...)) here; ledger RD15 (fix_wx)
--@ configs: O0g2 O1g2
--@ present: local function R(ok, ...)
--@ present: return ok, tostring((...))
--@ absent: arg1
local function R(ok, ...)
	if ok then
		return ok, ...
	end
	return ok, tostring((...))
end
print(R(true, 3), R(false, "e"))
--== S015_SR1_03_local_self
-- read1 RD4: `local self = ...` kept its name (base: `self2`, AVOID contained `self`)
--@ configs: O0g2 O1g2 O2g2
--@ present: local self = setmetatable(
--@ present: self.hp = hp
--@ present: return self
--@ absent: self2
local Npc = {}
Npc.__index = Npc
function Npc.new(name, hp)
	local self = setmetatable({}, Npc)
	self.name = name
	self.hp = hp
	return self
end
local n = Npc.new("a", 3)
print(n.name, n.hp)
--== S015_SR1_04_self_alias_vararg_method_guard
-- read1 RD3 + RD4 safety: more `:` sugar (vararg methods) and variables printed `self` must not reopen bug 1 (fix_self,
-- regress R072_*): an alias of self captured by a `:` method is re-created (`local signal = self` / `local me = self`)
-- or the sugar is dropped, never read through the method's own self
--@ configs: O0g2 O1g2 O2g2
--@ present: function Signal:Connect(fn, ...)
--@ present: local me = self
local Signal = {}
Signal.__index = Signal
function Signal:Connect(fn, ...)
	local node = {fn = fn, next = self._head, n = select("#", ...)}
	self._head = node
	local signal = self
	function node:Disconnect(...)
		if signal._head == node then
			signal._head = node.next
		end
		return select("#", ...)
	end
	return node
end
local s = setmetatable({}, Signal)
local a = s:Connect(print, 1, 2)
print(a:Disconnect(1), s._head == nil, a.n)
local obj = {}
function obj.make(...)
	local self = {tag = {}, v = select("#", ...)}
	local me = self
	function self.tag:get(...)
		return me.v + select("#", ...), self == me
	end
	return self
end
local o = obj.make(1, 2, 3)
print(o.tag:get(9))
--== S015_SR1_05_underscore_local
-- read1 RD10: `local _, n = ...` (base: `local v1, n`; sanitize maps `_` to nil)
--@ configs: O0g2 O1g2 O2g2
--@ present: local _, n = string.gsub(
--@ absent: local v1, n
local function countVowels(s)
	local _, n = string.gsub(s, "[aeiou]", "")
	return n
end
print(countVowels("banana"), countVowels("sky"))
--== S015_SR1_06_underscore_only_when_never_read
-- read1 RD10 safety: a `_` that is read, assigned or captured keeps a unique name; `_` declarations in nested blocks
--@ configs: O0g2 O1g2 O2g2
--@ present: local _, cnt = string.gsub(
--@ absent: return _
local function readUnderscore(x)
	local _ = x * 2
	return _ + 1
end
local function assignUnderscore(x)
	local _, m = string.gsub(x, "a", "b")
	_ = m .. "!"
	return _
end
local function capturedUnderscore(x)
	local _, k = x, x + 1
	return function()
		return _, k
	end
end
local function nested(list)
	local out = {}
	for i = 1, #list do
		local _, cnt = string.gsub(list[i], "%d", "")
		if cnt > 0 then
			local _, more = string.gsub(list[i], "x", "")
			out[#out + 1] = cnt + more
		end
	end
	return table.concat(out, ",")
end
print(readUnderscore(4), assignUnderscore("abc"), capturedUnderscore(5)())
print(nested({"a1x", "b", "22xx"}))
--== S015_SR1_07_underscore_global_with_discard_local
-- read1 RD10 + RR1_01: no local is printed `_` when the chunk uses a global `_` (flattened scopes would hide it)
--@ configs: O0g2 O1g2 O2g2 O0g0 O1g1
--@ absent: local _,
_ = "G"
local function f(s)
	do
		local _, n = string.gsub(s, "a", "")
		print(n)
	end
	return _
end
print(f("banana"))
--== S015_SR1_08_argN_nested_params
-- read1 RD14: parameters without debug names are arg1, arg2, ... in every function (they may shadow an enclosing
-- function's argN that the new function never refers to); a captured outer arg1 forces `arg1_2` (base: `arg12`)
--@ configs: O0g0 O1g0 O0g1 O1g1
--@ present: (arg1)
--@ present: (arg1_2)
--@ absent: arg12
local function outer(a, b)
	local function inner(x)
		return x + 1
	end
	local function adder(y)
		return y + a
	end
	local function deep(z)
		return function(w)
			return z + w + b
		end
	end
	return inner(a) + inner(b) + adder(b) + deep(1)(2)
end
print(outer(1, 2))
--== S015_SR1_09_argN_twelfth_param
-- read1 RD14: a real 12th parameter stays `arg12`; numbered copies of a name ending in a digit use `_` (arg1_2)
--@ configs: O0g1 O1g1
--@ present: arg11, arg12)
--@ present: function(arg1_2)
local function many(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12)
	return function(q)
		return q + p1 + p12
	end
end
print(many(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12)(100))
--== S015_SR1_10_argN_never_hides_deinlined_outer_local_function
-- read1 RD14 safety: an argN parameter must not take the name of an enclosing local function that a de-inlined call
-- in the new function reaches by name (Printer:expr "outerlocal", no upvalue): FuncCtx:canShadow checks the enclosing
-- functions' closure variables. Without that check (probe work/probe_no_closurevars_check.luau) O2g1 prints
-- `local function inner(arg1) return arg1(arg1) + 1 end` -> ERROR attempt to call a number value.
--@ configs: O2g1 O2g0 O1g1 O1g0 O0g1
--@ absent: return arg1(arg1)
X, Y, Z = 5, 1, 2
local function outer()
	local function arg1(x)
		local t = {x, x * 2}
		return t[2] + #t
	end
	local function inner(y)
		return arg1(y) + 1
	end
	local function inner2(y, z)
		return arg1(y) + arg1(z)
	end
	return inner(X), inner2(Y, Z), inner
end
local a, b, f = outer()
print(a, b, f(7))
--== S015_SR1_11_underscore_in_mixed_multiple_assignment
-- read1 RD10 safety: a statement that assigns an existing variable and declares a new `_` (`local _` + `a, _ = f()`);
-- cand_7787ad5c printed the hidden `_` target as `__R2` (a global write; probe work/probes/g_underscore_anynew.luau)
--@ configs: O0g2 O1g2 O2g2
--@ absent: __R2 = f()
local function f()
	return 1, 2
end
local function g(cond)
	do
		local a = 10
		print(a)
	end
	if cond then
		local b, _ = f()
		print(b)
	end
	return rawget(getfenv(), "__R2")
end
print(g(true))
--== S016_RD5_parameter_fields
--@ configs: O0g2 O1g2 O2g2
--@ present: {x = x, y = y}
--@ absent: node.x = x
local function mk(x, y)
	local node = {x = x, y = y}
	return node
end
local ok, node = pcall(mk, 1, 2)
print(ok, node.x, node.y)

--== S016_RD5_error_argument
--@ configs: O0g2 O1g2 O2g2
--@ present: error({code = x, message = "bad"})
--@ absent: local error2 = error
local function fail(x)
	error({code = x, message = "bad"})
end
local ok, err = pcall(fail, 3)
print(ok, err.code, err.message)

--== S016_RD5_metatable_argument
--@ configs: O0g2 O1g2 O2g2
--@ present: {__index = Base}
--@ absent: tbl.__index = Base
local function derive(Base)
	return setmetatable({}, {__index = Base})
end
local ok, derived = pcall(derive, {value = 12})
print(ok, derived.value)

--== S016_RD6_upvalue_compound
--@ configs: O0g2 O1g2 O2g2
--@ present: STATS.bumps += 1
--@ present: STATS.total += delta
--@ absent: = STATS
local STATS = {bumps = 0, total = 0}
local function bump(delta)
	STATS.bumps += 1
	STATS.total += delta
	return STATS.total
end
print(pcall(bump, 2))
print(pcall(bump, 3))
print(STATS.bumps, STATS.total)

--== S016_RD6_import_compound
--@ configs: O1g2 O2g2
--@ present: math.read2Bumps += delta
math.read2Bumps = 0
local function bump(delta)
	math.read2Bumps += delta
end
print(pcall(bump, 3), math.read2Bumps)

--== S016_RD6_numeric_key
-- O0 has a separate two-use key temporary between the load and update.
--@ configs: O1g2 O2g2
--@ present: STATS[1] += delta
local STATS = {0}
local function bump(delta)
	STATS[1] += delta
	return STATS[1]
end
print(pcall(bump, 2))
print(pcall(bump, 3))

--== S016_RD7_setmetatable_prediction
--@ configs: O1g2 O2g2
--@ present: setmetatable({}, Npc)
--@ absent: _ = nil
local Npc = {}
Npc.__index = Npc
function Npc.new(name, hp)
	local self = setmetatable({}, Npc)
	self.name = name
	self.hp = hp
	return self
end
local n = Npc.new("a", 3)
print(n.name, n.hp)

--== S016_RD7_setmetatable_array_prediction
--@ configs: O1g2 O2g2
--@ present: setmetatable({}, mt)
--@ absent: setmetatable({nil
local mt = {}
local function make(a, b)
	local t = setmetatable({}, mt)
	t[1] = a
	t[2] = b
	return t
end
local ok, t = pcall(make, 3, 4)
print(ok, #t, t[1], t[2])

--== S016_R1_duplicate_template_literal
--@ configs: O0g2 O1g2 O2g2
--@ present: {a = 1, a = 2, e = 3}
local t = {a = 1, a = 2, e = 3}
t.b = 4
local result = {}
for k, v in pairs(t) do
	result[#result + 1] = k .. "=" .. v
end
print(table.concat(result, ","))

--== READ2_BT_MODULE_FUNCTIONS
--@ configs: O1g1 O1g2 O2g1 O2g2
--@ present: = {}
--@ present: .f()
--@ absent: ["f"] = false
local M = {}
function M.f() return 1 end
function M.g() return 2 end
print(M.f(), M.g())

--== READ2_BT_MODULE_PREFIX
--@ configs: O1g1 O1g2 O2g1 O2g2
--@ present: = {}
--@ present: .VERSION = "1.0"
--@ absent: ["VERSION"] = false
local M = {}
M.VERSION = "1.0"
function M.f() return 1 end
function M.g() return 2 end
print(M.VERSION, M.f(), M.g())

--== READ2_BT_FIELD_TAIL_ONE_RESULT
--@ configs: O1g2 O2g2
--@ present: (math.abs(a))
local saved = math.abs
math.abs = function(n) return 17, 29 end
local function make(a)
    return {tag = 4, [1] = math.abs(a)}
end
local ok, t = pcall(make, -1)
math.abs = saved
print(ok, #t, t[1], t[2], t.tag)

--== READ2_BT_O0_NUMERIC_SOURCE
--@ configs: O0g2
--@ present: a = x, [1] = x + 1
--@ absent: ["a"] =
local function make(x) return {a = x, [1] = x + 1} end
local ok, t = pcall(make, 3)
print(ok, t.a, t[1], #t)

--== READ2_BT_NON_SEQUENTIAL_KEY
--@ configs: O0g2 O1g2 O2g2
--@ present: a = x, [2] = x + 1
--@ absent: ["a"] =
local function make(x) return {a = x, [2] = x + 1} end
local ok, t = pcall(make, 3)
print(ok, t.a, t[2], #t)

--== READ2_BT_OBSERVED_ARRAY_DECLARATION
--@ configs: O1g2 O2g2
--@ present: local t = {}
--@ absent: [1] = false
local function build(x)
    local t = {}
    t[1] = x
    print(t.q)
    t.a = 1
    t.b = 2
    t.c = 3
    return t
end
local ok, t = pcall(build, 7)
print(ok, #t, t[1], t.a, t.b, t.c)

--== READ2_BT_G0_CLEAN_INLINE
--@ configs: O1g0 O2g0
--@ present: pairs({
--@ absent: ["on"] = false
local t = {on = 7, e = function() return 1 end, hp = 59, c = 2, name = 0, [true] = 1}
local rows = {}
for k in pairs(t) do rows[#rows + 1] = tostring(k) end
print(table.concat(rows, ","))

--== SR1_20_unused_local_function_printed
-- read1 U1 (survey item 1; = style_survey SV17): a never-called local function is in the bytecode; bc92e7e8 dropped it
--@ configs: O0g2 O1g2 O2g2
--@ present: local function rand(n)
--@ present: SEED = (SEED * 7 + 3) % 100
local SEED = 1
local function rand(n)
	SEED = (SEED * 7 + 3) % 100
	return SEED % n + 1
end
local function used(x)
	return x * 2
end
print(used(4))

--== SR1_21_unused_function_expression_printed
-- read1 U1: `local cb = function` that is never called (bc92e7e8 dropped it)
--@ configs: O0g2 O1g2 O2g2
-- (read1 CP: the source function is anonymous, so the faithful form is the anonymous one)
--@ present: local cb = function(x)
local cb = function(x)
	return x * 3
end
print("ok")

--== SR1_22_unused_nested_function_inside_used_function
-- read1 U1: the unused inner function is printed at its defining site, inside `outer`; at O2 `outer` is inlined into
-- the main chunk, which re-creates its nested closures there -- those copies stay skipped (work/u1/dupcheck.py)
--@ configs: O0g2 O1g2 O2g2
--@ present: local function unusedInner(v)
local function outer(t)
	local function helper(v)
		return v + 1
	end
	local function unusedInner(v)
		return v - 1
	end
	return helper(t)
end
print(outer(1))

--== SR1_23_unused_local_function_without_local_names
-- read1 U1: at g1 (function names, no local names) the dropped function is printed with its function name
--@ configs: O0g1 O1g1 O2g1
--@ present: local function rand(
local SEED = 1
local function rand(n)
	SEED = (SEED * 7 + 3) % 100
	return SEED % n + 1
end
print(SEED)

--== DA01_found_case_forin_tail
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
	a = 5
else
	a = 10
end
for _, f in ipairs({}) do print("x", f()) end
print(a)

--== DA02_numeric_for_tail
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
	a = 5
else
	a = 10
end
for i = 1, 2 do print("i", i) end
print(a)

--== DA03_while_tail
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
	a = 5
else
	a = 10
end
local i = 0
while i < 2 do
	i += 1
	print("w", i)
end
print(a)

--== DA04_repeat_tail
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
	a = 5
else
	a = 10
end
local i = 0
repeat
	i += 1
	print("r", i)
until i >= 2
print(a)

--== DA05_loop_not_adjacent
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
	a = 5
else
	a = 10
end
print("between", a)
local t = {}
for k = 1, 3 do t[k] = k * a end
print(#t, t[3])

--== DA06_in_function_body
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(p)
	local a
	if ((M.N(p) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
		a = 5
	else
		a = 10
	end
	for i = 1, 2 do
		a += i
	end
	return a
end
print(g(3), g(20))

--== DA07_two_swapped_in_chain
--@ absent: state machine
--@ present: N(4) >= 
--@ present: N(2) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) >= M.N(1)) and (M.N(2) > M.N(9))) or (M.N(4) >= M.N(4)) then
	a = 5
else
	a = 10
end
for i = 1, 2 do print(i) end
print(a)

--== DA08_not_swapped_in_chain
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if ((M.N(3) > M.N(10)) and not (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
	a = 5
else
	a = 10
end
for i = 1, 2 do print(i) end
print(a)

--== DA09_or_and_mix
--@ absent: state machine
--@ present: N(2) > 
--@ present: N(3) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if (M.N(1) == 1 or M.N(2) > M.N(9)) and (M.N(3) >= M.N(4) or M.N(5) == 5) then
	a = 5
else
	a = 10
end
for i = 1, 2 do print(i) end
print(a)

--== DA10_nested_if_in_else
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if M.N(1) == 2 then
	a = 1
else
	if ((M.N(3) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(1)) then
		a = 5
	else
		a = 10
	end
end
for i = 1, 2 do print(i) end
print(a)

--== DA11_elseif_ladder
--@ absent: state machine
--@ present: N(2) >= 
--@ present: N(7) >= 
--@ present: N(1) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a
if M.N(1) > M.N(2) then
	a = 1
elseif (M.N(3) > M.N(10) and M.N(2) >= M.N(9)) or 6 == M.N(1) then
	a = 5
elseif M.N(7) >= M.N(8) then
	a = 7
else
	a = 10
end
for i = 1, 2 do print(i) end
print(a)

--== DA12_inside_loop_body
--@ absent: state machine
--@ present: N(2) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local s = 0
for k = 1, 3 do
	if ((M.N(k) > M.N(10)) and (M.N(2) >= M.N(9))) or (6 == M.N(k)) then
		s += 1
	else
		s += 10
	end
	for j = 1, 2 do s += j end
end
print(s)

--== DA13_value_context
--@ absent: N(9) <=
--@ absent: N(1) <
--@ present: N(2) >= 
--@ present: N(5) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local b = M.N(2) >= M.N(9)
local c = M.N(5) > M.N(1)
print(b, c)

--== DA14_if_assign_value_region
--@ absent: N(9) <
--@ present: N(2) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local x
if M.N(2) > M.N(9) then
	x = "gt"
else
	x = "le"
end
print(x)

--== DA15_while_condition
--@ absent: <= 
--@ present: N(5) >= 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local i = 0
while M.N(5) >= M.N(i) do
	i += 2
end
print(i)

--== DA16_repeat_until_condition
--@ absent: N(3) <
--@ present: ) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local i = 0
repeat
	i += 1
until M.N(i) > M.N(3)
print(i)

--== DA17_two_operand_and
--@ absent: N(2) <
--@ present: N(5) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a = 0
if M.N(1) == 1 and M.N(5) > M.N(2) then
	a = 1
end
print(a)

--== DA18_return_value
--@ absent: N(4) <
--@ present: ) >= 
--@ present: ) > 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(p)
	return M.N(p) >= M.N(4), M.N(p) > M.N(4)
end
print(g(3), g(4), g(5))

--== DA19_constant_left_kept
-- DA: a constant evaluated before the other operand keeps its side (the Printer FLIP would load it after the call)
--@ absent: >= 5
--@ absent: > 3
--@ present: 5 <= 
--@ present: 3 < 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local a = 0
if 5 <= M.N(9) then
	a = 1
end
local b = 3 < M.N(2)
print(a, b)

--== RD2A_01_SV07_repeat_with_captured_locals
-- read1 survey #2a (SV07): a repeat whose body locals are captured printed as `while true do .. if c then break end end`
--@ configs: O0g2 O1g2 O2g2
--@ present: until g >= 2 or u > 7
--@ absent: while true do
local F = {}
local g = 0
repeat
	g += 1
	local u = g * 3
	F[#F + 1] = function()
		return u
	end
	local c = #F
	F[#F + 1] = function()
		c += 1
		return c
	end
until g >= 2 or u > 7
print(#F, F[1](), F[2](), F[3](), F[4]())

--== RD2A_02_repeat_captured_simple_until
--@ configs: O0g2 O1g2 O2g2
--@ present: until n >= 3
--@ absent: while true do
local F = {}
local function build()
	local n = 0
	repeat
		n += 1
		local k = n * 10
		F[#F + 1] = function()
			return k
		end
	until n >= 3
	return n
end
print(build(), F[1](), F[2](), F[3]())

--== RD2A_03_repeat_captured_with_break
-- O1/O2 only: at O0 the loop's exit is a bare CLOSEUPVALS falling into the return and the closed `break` jumps past it,
-- so Structurer:loop's v13e continuation (tails) prints `while true` first (pre-existing, v4n too; not addressed here)
--@ configs: O1g2 O2g2
--@ present: until i >= 4
--@ absent: while true do
local F = {}
local function run(stop)
	local i = 0
	repeat
		i += 1
		local v = i + 100
		F[#F + 1] = function()
			v += 1
			return v
		end
		if i == stop then
			break
		end
	until i >= 4
	return i
end
print(run(2), run(9), #F, F[1](), F[1](), F[#F]())

--== RD2A_04_repeat_captured_until_reads_captured
--@ configs: O0g2 O1g2 O2g2
--@ present: until total > 20 or s > 8
--@ absent: while true do
local F = {}
local total = 0
repeat
	local s = total + 3
	F[#F + 1] = function()
		s *= 2
		return s
	end
	total += s
until total > 20 or s > 8
print(total, F[1](), F[#F]())

--== RD2A_05_nested_repeat_captured
--@ configs: O0g2 O1g2 O2g2
--@ present: until b >= 2
--@ present: until a >= 2
--@ absent: while true do
local F = {}
local a = 0
repeat
	a += 1
	local b = 0
	repeat
		b += 1
		local p = a * 10 + b
		F[#F + 1] = function()
			return p
		end
	until b >= 2
until a >= 2
print(#F, F[1](), F[2](), F[3](), F[4]())

--== RD2A_06_while_true_break_with_capture_stays_while
-- control: a while-true loop ending in `if c then break end` with a captured local keeps its shape at O0 (its break
-- closes the capture itself: `CLOSEUPVALS; JUMP exit`); at O1/O2 it is bytecode-identical to `repeat .. until n >= 3`
-- (AMBIG), where printing the repeat is fine
--@ configs: O0g2
--@ present: while true do
--@ absent: repeat
local F = {}
local n = 0
while true do
	n += 1
	local q = n
	F[#F + 1] = function()
		return q
	end
	if n >= 3 then
		break
	end
end
print(n, F[1](), F[3]())

--== SR1_36_compound_rhs_without_parentheses
-- read1 survey item 4 (= style_survey SV11): Luau parses `x op= exp` with a whole expression on the right; bc92e7e8
-- printed `value += (step or 1)` and `total += (a + (b or 0))`
--@ configs: O0g2 O1g2 O2g2
--@ present: value += step or 1
--@ present: total += a + (b or 0)
--@ absent: += (
local function bump(value, step, a, b)
	value += step or 1
	local total = 0
	total += a + (b or 0)
	return value, total
end
print(bump(1, nil, 2, nil), bump(1, 5, 2, 3))

--== SR1_37_compound_rhs_other_operators
-- read1 survey item 4: `-=`, `*=`, `//=` with lower-precedence right-hand sides, a table field target and an
-- if-expression on the right
--@ configs: O0g2 O1g2
--@ present: x -= a - b
--@ present: y *= a + b
--@ present: t.n //= a + 1
--@ present: x += if a < b then 1 else 2
--@ absent: = (
local function ops(a, b)
	local x, y = 100, 3
	local t = {n = 50}
	x -= a - b
	y *= a + b
	t.n //= a + 1
	x += if a < b then 1 else 2
	return x, y, t.n
end
print(ops(4, 1), ops(1, 4))

--== SR1_38_local_without_nil_initializer
-- read1 survey item 4 (= style_survey SV13): `local fib` and `local conn` printed as `local fib = nil` /
-- `local conn = nil` (Luau compiles both forms to the same code)
--@ configs: O0g2 O1g2
--@ present: local fib
--@ absent: = nil
local fib
fib = function(n)
	if n < 2 then
		return n
	end
	return fib(n - 1) + fib(n - 2)
end
local function connect(flag)
	local conn
	if flag then
		conn = "on"
	end
	return conn
end
print(fib(10), connect(true), connect(false))

--== DF_or_and_if_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function f(x, y, c)
	local r
	if (x == 1 or c) and y ~= 3 then
		r = "t"
	else
		r = "e"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, true), f(1, 2, false))

--== DF_or_and_in_loop_elseif

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(x, y, c)
	local n = 0
	while n < 3 do
		n += 1
		if (x == 1 or c) and y ~= 3 then
			x += 1
		elseif n == 2 then
			y += 1
		end
	end
	return x, y
end
print(g(1, 2, true), g(2, 3, false), g(1, 3, nil))

--== DF_or_not_and_if_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function f(x, y, c)
	local r
	if (x == 1 or not c) and y ~= 3 then
		r = "t"
	else
		r = "e"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, true), f(1, 2, false))

--== DF_or_not_and_in_loop_elseif

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(x, y, c)
	local n = 0
	while n < 3 do
		n += 1
		if (x == 1 or not c) and y ~= 3 then
			x += 1
		elseif n == 2 then
			y += 1
		end
	end
	return x, y
end
print(g(1, 2, true), g(2, 3, false), g(1, 3, nil))

--== DF_not_or_and_if_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function f(x, y, c)
	local r
	if (not c or x == 1) and y ~= 3 then
		r = "t"
	else
		r = "e"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, true), f(1, 2, false))

--== DF_not_or_and_in_loop_elseif

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(x, y, c)
	local n = 0
	while n < 3 do
		n += 1
		if (not c or x == 1) and y ~= 3 then
			x += 1
		elseif n == 2 then
			y += 1
		end
	end
	return x, y
end
print(g(1, 2, true), g(2, 3, false), g(1, 3, nil))

--== DF_not_and_or_if_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function f(x, y, c)
	local r
	if (not c and x == 1) or y ~= 3 then
		r = "t"
	else
		r = "e"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, true), f(1, 2, false))

--== DF_not_and_or_in_loop_elseif

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(x, y, c)
	local n = 0
	while n < 3 do
		n += 1
		if (not c and x == 1) or y ~= 3 then
			x += 1
		elseif n == 2 then
			y += 1
		end
	end
	return x, y
end
print(g(1, 2, true), g(2, 3, false), g(1, 3, nil))

--== DF_or_and_or_if_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function f(x, y, c)
	local r
	if (x == 1 or c) and (y ~= 3 or not c) then
		r = "t"
	else
		r = "e"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, true), f(1, 2, false))

--== DF_or_and_or_in_loop_elseif

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(x, y, c)
	local n = 0
	while n < 3 do
		n += 1
		if (x == 1 or c) and (y ~= 3 or not c) then
			x += 1
		elseif n == 2 then
			y += 1
		end
	end
	return x, y
end
print(g(1, 2, true), g(2, 3, false), g(1, 3, nil))

--== DF_calls_or_and_if_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function f(x, y, c)
	local r
	if (M.N(x) == 1 or M.N(c)) and M.N(y) ~= 3 then
		r = "t"
	else
		r = "e"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(f(1, 2, true), f(2, 2, false), f(2, 3, false), f(1, 3, true), f(2, 3, true), f(1, 2, false))

--== DF_calls_or_and_in_loop_elseif

--@ absent: if if 
local M = setmetatable({}, nil)
function M.N(i)
	return i
end
local function g(x, y, c)
	local n = 0
	while n < 3 do
		n += 1
		if (M.N(x) == 1 or M.N(c)) and M.N(y) ~= 3 then
			x += 1
		elseif n == 2 then
			y += 1
		end
	end
	return x, y
end
print(g(1, 2, true), g(2, 3, false), g(1, 3, nil))

--== DF2_repeat_tail

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, y, c)
	local r, n = "", 0
	if (x == 1 or c) and y ~= 3 then
		r = "t"
	else
		r = "e"
	end
	repeat
		r ..= "!"
		n += 1
	until n >= 2
	return r
end
print(M.f(1, 2, true), M.f(2, 2, false), M.f(2, 3, false), M.f(1, 3, true), M.f(2, 3, true), M.f(2, 2, nil))

--== DF2_forin_tail

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, y, c, list)
	local r = ""
	if (x == 1 or not c) and y ~= 3 then
		r = "t"
	else
		r = "e"
	end
	for _, v in ipairs(list) do
		r ..= v
	end
	for k, v in { "p", "q" } do
		r ..= k .. v
	end
	return r
end
print(M.f(1, 2, true, { "a" }), M.f(2, 2, false, {}), M.f(2, 3, false, { "b", "c" }), M.f(2, 2, true, { "d" }))

--== DF2_elseif_cond

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(n, x, y, c)
	local r = 0
	if n == 0 then
		r = 5
	elseif (x == 1 or c) and y ~= 3 then
		r = 1
	else
		r = 2
	end
	while r < 7 do
		r += 3
	end
	return r
end
print(M.f(0, 1, 2, false), M.f(1, 1, 2, false), M.f(1, 2, 2, false), M.f(1, 2, 2, true), M.f(1, 1, 3, true))

--== DF2_or3_and

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, c, d, y)
	local r = "e"
	if (x == 1 or c or d) and y ~= 3 then
		r = "t"
	else
		r = "f"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(M.f(1, false, false, 2), M.f(2, true, false, 2), M.f(2, false, 1, 2), M.f(2, nil, nil, 2), M.f(1, true, true, 3))

--== DF2_or_and_and

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, c, y, d)
	local r = "e"
	if (x == 1 or c) and y ~= 3 and d then
		r = "t"
	else
		r = "f"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(M.f(1, false, 2, true), M.f(2, true, 2, false), M.f(2, false, 2, true), M.f(1, nil, 3, true), M.f(2, 1, 2, 1))

--== DF3_or_and_then_or

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(a, b, c, d)
	local r, n = 0, 0
	if ((a or b) and c) or d then
		r = 1
		n = 7
	else
		r = 2
	end
	for i = 1, 2 do
		r += i
	end
	return r, n
end
for _, v in { { 1, nil, 1, nil }, { nil, 1, 1, nil }, { nil, nil, 1, nil }, { 1, nil, nil, 1 }, { nil, nil, nil, nil }, { false, 1, false, false } } do
	print(M.f(v[1], v[2], v[3], v[4]))
end

--== DF3_or_paren_and_then_and

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(x, b, c, y)
	local n = 0
	while n < 3 do
		n += 1
		if (x == 1 or (b and c)) and y ~= 3 then
			x += 1
		end
	end
	return x, n
end
print(M.f(1, nil, nil, 2), M.f(2, 1, 1, 2), M.f(2, 1, nil, 2), M.f(1, 1, 1, 3))

--== DF3_two_shared_groups

--@ absent: if if
--@ absent: (if
local log = {}
local function T(k, v)
	table.insert(log, k)
	return v
end
local M = setmetatable({}, nil)
function M.f(y, c, d, e)
	local r = 0
	if ((c or e) and d) or ((e or d) and (d and T("f", y ~= 2))) then
		r = 1
	end
	return r
end
for _, v in { { 1, 1, 1, nil }, { 2, nil, 1, 1 }, { 3, nil, 1, nil }, { 2, 1, nil, nil }, { 1, nil, nil, 1 }, { 1, false, 1, false } } do
	print(M.f(v[1], v[2], v[3], v[4]), table.concat(log, ","))
	table.clear(log)
end

--== DF3_elseif_or_and_or

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(x, a, b, c)
	local r, n = 0, 0
	if x == 3 then
		r = 5
	elseif ((a or b) and c) or x == 2 then
		r = 1
		n = 7
	else
		r = 2
	end
	for i = 1, 2 do
		r += i
	end
	return r, n
end
print(M.f(3, nil, nil, nil), M.f(1, 1, nil, 1), M.f(2, nil, nil, nil), M.f(1, nil, 1, nil), M.f(1, nil, nil, 1))

--== DF3_while_or_and_and

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(a, b, c)
	local n = 0
	while n < 4 and (a or b) and (c or n == 1) do
		n += 1
	end
	return n
end
print(M.f(1, nil, 1), M.f(nil, 1, nil), M.f(nil, nil, 1), M.f(1, 1, nil))

--== DF3_until_or_and

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(a, b, c)
	local n = 0
	repeat
		n += 1
	until n > 3 or (a or b) and (c or n == 2)
	return n
end
print(M.f(1, nil, 1), M.f(nil, 1, nil), M.f(nil, nil, 1), M.f(1, 1, nil))

--== DF3_continue_in_repeat_then_until

--@ absent: until if
local M = setmetatable({}, nil)
function M.f(k)
	local m = 0
	local stop = 0
	repeat
		m += 1
		stop = m * 2
		if m == k then
			continue
		end
	until stop > 5
	return m, stop
end
print(M.f(1), M.f(2), M.f(9))

--== DF3_cmp_or_not_and_or

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(x, y, c)
	local r = 0
	if (x == 1 or not c) and y ~= 3 or x > y then
		r = 1
	end
	for i = 1, 2 do
		r += i
	end
	return r
end
print(M.f(1, 2, true), M.f(2, 2, false), M.f(2, 3, false), M.f(1, 3, true), M.f(5, 3, true), M.f(0, 2, true))

--== DFR_calls_order

--@ absent: if if 
local log = {}
local function t(n, v) table.insert(log, n) return v end
local function f(a, b, c)
	local r = 0
	if (t("a", a) or t("b", b)) and t("c", c) then
		r = 1
	else
		r = 2
	end
	for i = 1, 2 do r += i end
	return r
end
for _, v in { {1, 2, 3}, {nil, 2, 3}, {nil, nil, 3}, {1, nil, nil}, {false, 2, false} } do
	print(f(v[1], v[2], v[3]), table.concat(log, ","))
	table.clear(log)
end

--== DFR_meta_lt_order

--@ absent: if if 
local seen = {}
local mt = { __lt = function(a, b) table.insert(seen, a.n .. "<" .. b.n) return a.n < b.n end }
local function O(n) return setmetatable({ n = n }, mt) end
local function f(a, b, c, d)
	local r = 0
	if (a < b or c) and d > a then r = 1 end
	repeat r += 1 until r > 3
	return r
end
print(f(O(1), O(2), false, O(3)), table.concat(seen, ";"))
table.clear(seen)
print(f(O(2), O(1), false, O(3)), table.concat(seen, ";"))
table.clear(seen)
print(f(O(2), O(1), true, O(0)), table.concat(seen, ";"))

--== DF2_nested_if

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(a, x, y, c)
	local r = 0
	if a then
		if (x == 1 or c) and y ~= 3 then
			r = 1
		else
			r = 2
		end
	end
	for i = 1, 2 do
		r += i
	end
	return r
end
print(M.f(true, 1, 2, false), M.f(true, 2, 2, false), M.f(false, 1, 2, true), M.f(1, 2, 2, true), M.f(true, 1, 3, true))

--== DF2_while_cond

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(n, m, c)
	local k = 0
	while (n < 3 or c) and m < 5 do
		n += 1
		m += 1
		k += 1
	end
	return k, n, m
end
print(M.f(0, 0, false), M.f(5, 0, true), M.f(5, 0, false), M.f(0, 9, true), M.f(1, 4, nil))

--== DF2_until_cond

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(n, m, c)
	repeat
		n += 1
		m += 1
	until (n > 3 or c) and m > 2
	return n, m
end
print(M.f(0, 0, false), M.f(0, 0, true), M.f(5, -3, false), M.f(0, 5, nil))

--== DF2_not_paren_or_and

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, y, c)
	local r = "e"
	if not (x == 1 or c) and y ~= 3 then
		r = "t"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(M.f(1, 2, false), M.f(2, 2, false), M.f(2, 2, true), M.f(2, 3, nil))

--== DF2_or_and_not

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, c, d)
	local r = "e"
	if (x == 1 or c) and not d then
		r = "t"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(M.f(1, false, false), M.f(2, true, false), M.f(2, false, false), M.f(1, true, 1), M.f(2, nil, nil))

--== DF2_and_or_else_loop

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(x, c, y)
	local r = "e"
	if (x == 1 and c) or y ~= 3 then
		r = "t"
	else
		r = "f"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(M.f(1, true, 3), M.f(1, false, 3), M.f(2, true, 3), M.f(2, nil, 2), M.f(1, 1, 2))

--== DF2_ands_ors

--@ absent: if if 
local M = setmetatable({}, nil)
function M.f(a, b, c, d)
	local r = "e"
	if (a and b) or (c and d) then
		r = "t"
	else
		r = "f"
	end
	for i = 1, 2 do
		r ..= i
	end
	return r
end
print(M.f(1, 1, nil, nil), M.f(1, nil, 1, 1), M.f(nil, 1, 1, nil), M.f(false, false, false, false), M.f(1, false, 1, false))

--== DF3_and_or_and_then_and

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(a, b, c, d, y)
	local r = 0
	if ((a and b) or (c and d)) and y then
		r = 1
	end
	return r
end
for _, v in { { 1, 1, nil, nil, 1 }, { 1, nil, 1, 1, 1 }, { nil, 1, 1, nil, 1 }, { 1, 1, 1, 1, nil }, { nil, nil, 1, 1, 1 }, { false, false, false, false, false } } do
	print(M.f(v[1], v[2], v[3], v[4], v[5]))
end

--== DF3_not_or_and_or

--@ absent: if if
--@ absent: (if
local M = setmetatable({}, nil)
function M.f(a, b, c, d)
	local r = "e"
	if (not a or b) and c or d then
		r = "t"
	end
	repeat
		r ..= "!"
	until #r > 2
	return r
end
print(M.f(1, nil, 1, nil), M.f(nil, nil, 1, nil), M.f(1, 1, nil, 1), M.f(1, nil, nil, nil), M.f(false, false, 1, false))

--== DF3_calls_or_and_or_order

--@ absent: if if
--@ absent: (if
local log = {}
local function T(k, v)
	table.insert(log, k)
	return v
end
local M = setmetatable({}, nil)
function M.f(a, b, c, d)
	local r = 0
	if (T("a", a) or T("b", b)) and T("c", c) or T("d", d) then
		r = 1
	end
	for i = 1, 2 do
		r += i
	end
	return r
end
for _, v in { { 1, nil, 1, nil }, { nil, 1, nil, 1 }, { nil, nil, 1, nil }, { 1, 1, nil, nil }, { false, nil, false, 1 } } do
	print(M.f(v[1], v[2], v[3], v[4]), table.concat(log, ","))
	table.clear(log)
end

--== DFR_nan_not_or_and

--@ absent: if if 
local function f(x, y, c, z)
	local r = "e"
	if (not (x < y) or c) and z ~= 3 then
		r = "t"
	end
	local n = 0
	while n < 2 do n += 1; r ..= n end
	return r
end
local nan = 0 / 0
print(f(nan, 1, false, 1), f(1, nan, false, 1), f(1, 2, false, 1), f(2, 1, false, 1), f(nan, nan, true, 3), f(1, 2, nil, 2))

--== DFG_polarity_not_a_and_not_c

--@ absent: if if
--@ absent: (if
--@ configs: O0g2 O1g2 O2g2
--@ present: not a and not c
local M = setmetatable({}, nil)
function M.f(a, b, c, d)
	if (a and not b) or (c and d) or (not a and not c) then
		return 1
	end
	return 0
end
print(M.f(1, nil, nil, nil), M.f(nil, 1, 1, 1), M.f(nil, nil, nil, nil), M.f(1, 1, nil, 1), M.f(nil, nil, 1, nil))

--== RDFB_01_hunt_FB1_or_of_inlined_guard_helpers_then_if
-- hunt_r4a RD11_R4A_FB1 (probe11/rd11_or_inlined_guard.luau): whole-function state machine at O2 on v4o
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
-- READABILITY case (no behaviour bug: passes every config in normal / forced / roblox; judge the printed code).
-- hunt_r4a instance #9 (2026-11-04), found as the cause of fuzz_r4s's ~14% normal-mode state-machine fallbacks (all O2).
-- Shape: `if check(a) or check(b) then X else Y end` followed by ANY conditional statement (if / while), where `check`
-- is a small local function that Luau O2 inlines and that contains an `if` (here a guard `if hits > 100 then error() end`).
-- Result: at O2g0, O2g1, O2g2 the WHOLE function `classify` is printed as a normal-mode state machine (`_pc` dispatch)
-- on EVERY build checked: v16j 9f81ae72, WIP k16 789eb582, delivered k28 3f0e8871, chain_d k44 502149c7, fix_gij v4n
-- d4d5ef03 and v4o e92c6076. O0 / O1 (no inlining) print it structured.
-- Bytecode (O2g1, proto classify): 0 n = 0; 1-11 inlined check(a) guard; 12-16 r3 = a % 3 == 0 (LOADB pair);
--   17 JUMPIF r3 -> 35 (THREADED: Luau sends the first operand's true exit straight to the then-arm, past the second
--   operand's re-test of the same register); 18-33 inlined check(b) (guard + r3 = b % 3 == 0); 34 JUMPIFNOT r3 -> 37;
--   35 n = 1; 36 JUMP 38; 37 n = 2; 38-46 `if n > 1 then print(..) end`; 47 RETURN.
-- Root cause (k44 502149c7 line numbers; dbg/dbg_k44_fb.luau trace): Structurer:chain (7562-) stops at block 12 (the
-- second operand's block 18 carries statements), so Structurer:conditionalBody (8397-) sees exits {18, 35}, ft = 18,
-- other = 35 and takes the generic path: `if not r3 then range(18, 35) end`. Inside range(18, 35) the second operand's
-- test (block 29, term 34) has exits {35 = the region end, 37 = the else arm OUTSIDE the region}; no rule applies, so
-- conditionalBody ends in `self:unstructured(out, "conditional jump to 37", 34)` (8712-8715) and range's JUMP case
-- reports `unexpected jump to pc 38` at 36 (8202-8204) -> structErrors > 0 -> dispatch fallback for the whole function.
-- Without the trailing conditional (probe11/fb_nat_notail.luau, fb_nat_ret.luau) the else arm's tail is straight-line
-- code ending in RETURN, Structurer:exitBlockStmts copies it into every exit and the function stays structured -- but
-- the tail (`v2 = 1; print(..); return v2`) is printed 3 times. With `and` instead of `or` the threaded edge goes to the
-- else arm and the function is structured (probe11/fb_sub.py: and_chain 000).
-- Probes: probe11/mk_fb_variants.py (helpers WITHOUT an inner if never fall back), probe11/fb_sub.py on probe11/fb_h1.luau
-- (needs: the inner if in the inlined operand helper, `or` (also `not D or D`, `D or D or D`), an else arm, and a
-- conditional statement after the if/else).
-- Suggested direction (owner of RD11 = fix_gij, survey #12): un-thread the edge -- when a chain node's exit jumps to the
-- fall-through of a later conditional block that tests the SAME register with a polarity that would also go there and
-- nothing between writes it, treat the edge as entering that test: then the code is `local c = A; if not c then <stmts>;
-- c = B end; if c then X else Y end` (or, at g1+ with BQ's rules, `if check(a) or check(b) then`).
local hits = 0
local function check(x)
	hits += 1
	if hits > 100 then
		error("too many checks")
	end
	return x % 3 == 0
end
local M = {}
function M.classify(a, b)
	local n = 0
	if check(a) or check(b) then
		n = 1
	else
		n = 2
	end
	if n > 1 then
		print("no multiple of 3", a, b)
	end
	return n
end
for _, p in {{3, 4}, {4, 6}, {4, 5}} do
	print(M.classify(p[1], p[2]))
end
print(hits)

--== RDFB_02_hunt_FB1b_tail_is_a_while_loop
-- hunt_r4a RD11_R4A_FB1b
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
-- READABILITY: as RD11_R4A_FB1, the statement after the if/else is a `while` loop: state machine at O2g0-O2g2 on every
-- build listed above.
local calls = 0
local function ok(x)
	calls += 1
	if calls > 50 then
		error("budget")
	end
	return x > 2
end
local M = {}
function M.run(a, b)
	local level
	if ok(a) or ok(b) then
		level = 3
	else
		level = 1
	end
	while level > 0 do
		print("level", level)
		level -= 1
	end
	return calls
end
print(M.run(1, 5), M.run(4, 0), M.run(0, 1))

--== RDFB_03_fbh1_base
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- fb_h1 base: `if D(1) or D(2) then .. else .. end T(18)` (T has a guard if) (hunt_r4a probe11/fb_h1.luau + fb_sub.py substitution)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	if D(1) or D(2) then
		a = a + 1
	else
		log("s", a)
	end
	T(18)
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== RDFB_04_fbh1_or3
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- fb_h1 or3: `D(1) or D(2) or D(3)` (hunt_r4a probe11/fb_h1.luau + fb_sub.py substitution)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	if D(1) or D(2) or D(3) then
		a = a + 1
	else
		log("s", a)
	end
	T(18)
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== RDFB_05_fbh1_tail_if_plain
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- fb_h1 tail_if_plain: tail `if a > 5 then .. end` (hunt_r4a probe11/fb_h1.luau + fb_sub.py substitution)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	if D(1) or D(2) then
		a = a + 1
	else
		log("s", a)
	end
	if a > 5 then
		log("big")
	end
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== RDFB_06_fbh1_tail_while
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- fb_h1 tail_while: tail `while a > 5 do .. end` (hunt_r4a probe11/fb_h1.luau + fb_sub.py substitution)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	if D(1) or D(2) then
		a = a + 1
	else
		log("s", a)
	end
	while a > 5 do
		a -= 1
	end
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== RDFB_07_fbh1_D_simple_r
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- fb_h1 D_simple_r (hunt_r4a probe11/fb_h1.luau + fb_sub.py substitution)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
	end
	LOG[#LOG + 1] = table.concat(t, " ", 1, t.n)
end
local function D(k)
	FUEL -= 1
	if FUEL < 0 then
		error("fuel", 0)
	end
	POS = POS % #SCHED + 1
	local r = POS % 2 == 1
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
local function f1(a)
	if D(1) or D(2) then
		a = a + 1
	else
		log("s", a)
	end
	T(18)
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== RDFB_08_fbh1_D_err_to_assign
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- fb_h1 D_err_to_assign: the guard assigns instead of error() (hunt_r4a probe11/fb_h1.luau + fb_sub.py substitution)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
	end
	LOG[#LOG + 1] = table.concat(t, " ", 1, t.n)
end
local function D(k)
	FUEL -= 1
	if FUEL < 0 then
		FUEL = 0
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
local function f1(a)
	if D(1) or D(2) then
		a = a + 1
	else
		log("s", a)
	end
	T(18)
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_FB1c_no_trailing_conditional
-- structured on v4o already (tail copied); unchanged by the candidate
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
-- READABILITY: the same `or` without a conditional after the if/else stays structured, but the tail after the if/else is
-- copied into every exit (printed 3 times: `v2 = 1; print(..); return v2`, again after the else, and after the merge).
local hits = 0
local function check(x)
	hits += 1
	if hits > 100 then
		error("too many checks")
	end
	return x % 3 == 0
end
local M = {}
function M.classify(a, b)
	local n = 0
	if check(a) or check(b) then
		n = 1
	else
		n = 2
	end
	print("n", a, b)
	return n
end
for _, p in {{3, 4}, {4, 6}, {4, 5}} do
	print(M.classify(p[1], p[2]))
end
print(hits)

--== GUARD_RDFB_fbh1_and_chain
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- `and` chain: structured on v4o already
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	if D(1) and D(2) then
		a = a + 1
	else
		log("s", a)
	end
	T(18)
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_fbh1_no_or
-- R16 (rev_fix_gij, 2026-11-04): logger fixed to tostring every value (the hunter's fb_h1 logger passed booleans to
-- table.concat, so every original raised in its own logger and only error traces were compared).
-- no `or`: structured on v4o already; plain `if D(1) then`
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local SCHED, POS, FUEL = "", 0, 0
local function log(...)
	local t = table.pack(...)
	for i = 1, t.n do
		t[i] = tostring(t[i])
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
local function f1(a)
	if D(1) then
		a = a + 1
	else
		log("s", a)
	end
	T(18)
	return a
end
for _, s in {"0", "1", "01", "10"} do
	SCHED, POS, FUEL = s, 0, 40
	log("R", s, pcall(f1, 1))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT1_or_value_kept_in_local_then_if_and_later_use
-- hunt_r4a probe11/unthread_variants.luau UT1: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local ok = check(a) or check(b)
	if ok then
		log("then", a)
	else
		log("else", b)
	end
	if c > 2 then
		log("c", c)
	end
	return ok
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT2_while_condition_or_of_inlined_guards
-- hunt_r4a probe11/unthread_variants.luau UT2: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local n = 0
	while check(a + n) or check(b + n) do
		n += 1
		if n > 4 then
			break
		end
	end
	if n > 1 then
		log("n", n)
	end
	return n
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== RDFB_09_hunt_UT3_three_way_or_then_conditional_tail
-- hunt_r4a probe11/unthread_variants.luau UT3 (state machine at O2g0-g2 on v4o; structured by the candidate)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local r
	if check(a) or check(b) or check(c) then
		r = 1
	else
		r = 2
	end
	if r > 1 then
		log("two", r)
	end
	return r
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== RDFB_10_hunt_UT4_and_of_two_ors
-- hunt_r4a probe11/unthread_variants.luau UT4 (state machine at O2g0-g2 on v4o; structured by the candidate)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local r = 0
	if (check(a) or check(b)) and (check(c) or check(d)) then
		r = 1
	else
		r = 2
	end
	while r > 0 do
		r -= 1
		log("w", r)
	end
	return r
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== RDFB_11_hunt_UT5_elseif_chain_of_ors_with_tail
-- hunt_r4a probe11/unthread_variants.luau UT5 (state machine at O2g0-g2 on v4o; structured by the candidate)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local r
	if check(a) or check(b) then
		r = "ab"
	elseif check(c) or check(d) then
		r = "cd"
	else
		r = "none"
	end
	if #r > 2 then
		log("long", r)
	end
	return r
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT6_in_loop_arms_break_continue
-- hunt_r4a probe11/unthread_variants.luau UT6: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local s = 0
	for i = 1, 4 do
		if check(a + i) or check(b + i) then
			s += i
			if s > 5 then
				break
			end
		else
			continue
		end
		if s % 2 == 0 then
			log("even", s)
		end
	end
	return s
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT7_then_arm_returns
-- hunt_r4a probe11/unthread_variants.luau UT7: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	if check(a) or check(b) then
		return "early"
	else
		log("else", c)
	end
	if c > 3 then
		log("big", c)
	end
	return "late"
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== RDFB_12_hunt_UT8_or_inside_value_region
-- hunt_r4a probe11/unthread_variants.luau UT8 (state machine at O2g0-g2 on v4o; structured by the candidate)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local v = (check(a) or check(b)) and c or d
	if v > 4 then
		log("v", v)
	end
	local w = if check(c) or check(d) then a else b
	if w then
		log("w", w)
	end
	return v, w
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== RDFB_13_hunt_UT9_helper_with_or_inlined_twice
-- hunt_r4a probe11/unthread_variants.luau UT9 (state machine at O2g0-g2 on v4o; structured by the candidate)
--@ configs: O2g0 O2g1 O2g2
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
local function both(x, y)
	local r = 0
	if check(x) or check(y) then
		r = 1
	else
		r = -1
	end
	if r > 0 then
		log("pos", x)
	end
	return r
end
function M.f(a, b, c, d)
	local p = both(a, b)
	local q = both(c, d)
	return p + q
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT10_or_register_written_in_then_arm
-- hunt_r4a probe11/unthread_variants.luau UT10: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local ok = check(a) or check(b)
	if ok then
		ok = check(c)
		log("then", ok)
	end
	if ok then
		log("again", d)
	end
	return ok
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT12_or_then_empty_arm
-- hunt_r4a probe11/unthread_variants.luau UT12: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local r = 5
	if check(a) or check(b) then
	else
		r = 7
	end
	if r > 6 then
		log("seven", r)
	end
	return r
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT13_or_with_captured_temp
-- hunt_r4a probe11/unthread_variants.luau UT13: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local ok = check(a) or check(b)
	local get = function() return ok end
	if ok then
		ok = false
	end
	if c > 1 then
		log("get", get())
	end
	return get()
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))

--== GUARD_RDFB_hunt_UT14_repeat_body_or_then_tail
-- hunt_r4a probe11/unthread_variants.luau UT14: structured on v4o in all 9 configs, must stay so
--@ absent: emitted as a state machine
--@ absent: _pc
local LOG = {}
local hits = 0
local function log(...) local t = table.pack(...) for i = 1, t.n do t[i] = tostring(t[i]) end LOG[#LOG + 1] = table.concat(t, " ", 1, t.n) end
local function check(x)
	hits += 1
	if hits > 400 then
		error("too many checks")
	end
	log("chk", x)
	return x % 3 == 0
end
local M = {}
function M.f(a, b, c, d)
	local n = 0
	repeat
		n += 1
		local hit = 0
		if check(a + n) or check(b + n) then
			hit = 1
		end
		if hit > 0 then
			log("hit", n)
		end
	until n >= 3
	return n
end
for _, p in {{3, 4, 5, 6}, {4, 6, 1, 2}, {4, 5, 7, 9}, {1, 2, 3, 4}, {5, 7, 8, 9}} do
	log("R", pcall(M.f, p[1], p[2], p[3], p[4]))
end
print(table.concat(LOG, "\n"))
