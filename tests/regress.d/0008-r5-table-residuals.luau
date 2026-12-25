-- Remaining fuzz_r5 table constructor cases for #8: split SETLIST array growth and leading array padding.

--== BT_R5_SPLIT_TAIL_AFTER_STRING_KEYS
-- Hand-written for #8 (r5 residuals): string-keyed items, an integer key that overwrites a positional slot and a
-- branch-valued positional tail with nil holes. Cut constructors replay the tail as table.move into the printed
-- prefix; the replay must grow the array part like SETLIST does, or #t and pairs order change.
local count = 0
local function tick(v)
    count += 1
    return v
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function make(flag)
    local t = {a = tick(1), b = if flag then 2 else {id = 2}, c = tick(3), [1] = count, tick(nil), if flag then 1 else {id = 1}, nil, 4}
    return t
end
show("s1", make(false))
show("s2", make(true))

--== BT_R5_SPLIT_TAIL_HASH_REHASH
-- Hand-written for #8 (r5 residuals): computed string and integer keys before a positional tail cut by a
-- branch-valued item. Inserting them can rehash the table (an integer key outside the array part recomputes the array
-- size and can shrink it), so the replayed tail must grow the array part like SETLIST.
local count = 0
local function tick(v)
    count += 1
    return v
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function key(k)
    return k
end
local function make(flag)
    local t = {[key("p")] = tick(0), [key("q")] = 1, [key(9)] = 2, tick(nil), if flag then 2 else {id = 2}, nil, tick(4)}
    t.x = 1
    t.y = count
    t.z = flag
    return t
end
show("h1", make(false))
show("h2", make(true))

--== BT_R5_1660
-- fuzz_r5 seed 1660 (#8); main triage 50682972774, reduction 50682875544.
-- Same-level triage 50701835922: normal/roblox/forced O2g1 O2g2.
-- Still fails on main 6955605 (run 51576997104): normal/roblox/forced O2g1 O2g2 (pairs order).
-- Passes after #8 r5 residuals: leading nils reserve the key-only prefix's array part (Printer:leadingArrayPad).
local count = 0
local cfg = {n = 1}
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function K(v)
    return 7
end
local flag = true
local t = {[1] = if flag then nil else 8, [2] = count, [3] = K(a), [key('d')] = missing, cfg.n, [5] = 2, [1] = if flag then 7 else {id = 7}, tostring(4), [3] = tostring(8), kind = function() return 1 end, [9] = flag and 6 or nil, f = tick(7)}
show("t", t)

--== CG_R5_2389
-- fuzz_r5 seed 2389 (#14); main triage 50682972774, reduction 50682887407.
-- Same-level triage 50701835922: forced O1g0 O1g1 O1g2 O2g0 O2g1 O2g2.
-- Still fails on main 6955605 (run 51576997104): forced O1g0 O1g1 O1g2 O2g0 O2g1 O2g2.
-- Moved from #14 (port stack triage 51672505165: a BT case). Passes after #8 r5 residuals: the forced
-- replay of the final split SETLIST grows the array part like SETLIST (Lifter:setlistMayResize).
local count = 0
local function tick(v)
    count += 1
    return v
end
local function key(k)
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function K(v)
    return 7
end
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {c = 0, [1] = flag and 4 or nil, [2] = function() return 1 end, [3] = tick(nil), [4] = tick(5), [5] = K(a), draw = tick(4), [true] = tick(6), if flag then 4 else {id = 4}}
        show("t", t)
    end, ...)
end
run(true, 1, nil, 3)
run(false)

--== BT_R5_126436
-- fuzz_r5 seed 126436 (#8); main triage 50682972774, reduction 50676726260.
-- Same-level triage 50701835922: normal/roblox/forced O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
-- Still fails on main 6955605 (run 51576997104): normal/roblox/forced O2g1 O2g2 (#t changes from 5 to 1).
-- Passes after #8 r5 residuals: the multret SETLIST replay grows the array part like SETLIST (rtRef "setlist").
local cfg = {n = 1}
local function tick(v)
end
local function key(k)
    return k
end
local function tail(...)
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local function K(v)
end
local function make(flag, ...)
    local t = {if flag then 5 else {id = 5}, [4] = 5, flag and 1 or nil, [key('b')] = function() return 1 end, [key(5)] = cfg.n, function() return 1 end, tail(9, nil)}
    return t
end
show("t2", make(false))
