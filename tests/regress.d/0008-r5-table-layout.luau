-- Reduced fuzz_r5 table layout cases for #8 #14 #17.

--== CG_R5_788
-- fuzz_r5 seed 788 (#14); main triage 50682972774, reduction 50656282424.
-- Same-level triage 50701835922: forced O1g0 O1g1 O1g2 O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
-- Passes on main 6955605 (run 51576997104).
local function tick(v)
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
local MTN = {__newindex = function(s, k, v)
    rawset(s, k, v)
end}
local function make(flag, ...)
    local t = setmetatable({}, MTN)
    t.f = 50
    t.kind = "w"
    t.d = flag and "w" or "v"
    return t
end
show("t1", make(true, 1, nil, 3))

--== CJ_R5_112667
-- fuzz_r5 seed 112667 (#17); main triage 50682972774, reduction 50683744898.
-- Same-level triage 50701835922: normal/roblox O1g0 O1g1 O1g2 O2g0 O2g1 O2g2.
-- Passes on main 6955605 (run 51576997104).
local count = 0
local function tick(v)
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
local MTN = {__newindex = function(s, k, v)
end}
local function make(flag, ...)
    local z, t = 0, {e = 1, [1] = 1}
    t[1] = {}
    t.h = "w"
    t.off = "w"
    t[2] = flag and "w" or "v"
    t.off = 46
    return t
end
show("t1", make(true, 1, nil, 3))

--== CJ_R5_126284
-- fuzz_r5 seed 126284 (#17); main triage 50682972774, reduction 50683758890.
-- Same-level triage 50701835922: normal/roblox O1g0 O1g1 O2g0 O2g1.
-- Passes on main 6955605 (run 51576997104).
local count = 0
local function tick(v)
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
local MTN = {__newindex = function(s, k, v)
end}
local flag = true
local t = {on = 1, [1] = 1}
t[1] = flag
t.c = count
t.kind = {}
t.e = flag
show("t", t)

--== BT_R5_117859
-- fuzz_r5 seed 117859 (#8); main triage 50682972774, reduction 50675692429.
-- Same-level triage 50701835922: normal/roblox/forced O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
-- Passes on main 6955605 (run 51576997104).
local function tick(v)
end
local function key(k)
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
local t = {[1] = select("#", ...), [2] = nil, [3] = K(a), [key('kind')] = if flag then nil else 1, draw = if flag then nil else 5}
show("t", t)

--== BT_R5_150520
-- fuzz_r5 seed 150520 (#8); main triage 50682972774, reduction 50679033180.
-- Same-level triage 50701835922: normal/roblox O1g1 O1g2 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
-- Passes on main 6955605 (run 51576997104).
local log = {}
local cfg = {n = 1}
local function tick(v)
end
local function key(k)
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
end
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {[1] = cfg.n, [2] = K(a), [4] = #log, if flag then 5 else {id = 5}, [false] = a, b = missing, select("#", ...), pos = function() return 1 end, [1] = if flag then nil else 4, [key(1)] = K(a), off = 7}
        show("t", t)
    end, ...)
end
run(true, 1, nil, 3)

--== BT_R5_145822
-- fuzz_r5 seed 145822 (#8); main triage 50682972774, reduction 50684829125.
-- Same-level triage 50701835922: normal/roblox O2g1 O2g2.
-- Passes on main 6955605 (run 51576997104).
local count = 0
local a = tonumber("3")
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
end
local flag = true
local t = {[key('draw')] = function() return 1 end, a, [4] = tick(6), c = missing, if flag then 4 else {id = 4}, c = function() return 1 end}
show("t", t)

--== CJ_R5_141791
-- fuzz_r5 seed 141791 (#17); main triage 50682972774, reduction 50679044933.
-- Same-level triage 50701835922: normal/roblox O1g0 O1g1 O1g2 O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
-- Passes on main 6955605 (run 51576997104).
local function tick(v)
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
local MTN = {__newindex = function(s, k, v)
end}
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {id = 1, [1] = 1}
        t[1] = flag and "w" or "v"
        t[2] = 62
        t[4] = {}
        t.on = flag
        t.pos = {}
        show("t", t)
    end, ...)
end
run(true, 1, nil, 3)

--== BT_R5_193063
-- fuzz_r5 seed 193063 (#8); main triage 50695381150, reduction 50701583623.
-- Same-level triage 50701835922: normal/roblox/forced O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
-- Passes on main 6955605 (run 51576997104).
local count = 0
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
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
    return v
end
local flag = true
local t = {draw = cfg.n, [1] = missing, [2] = K(a), kind = if flag then 2 else {id = 2}, [key('on')] = nil, [key('f')] = if flag then nil else 2}
show("before", t)

--== BT_R5_181039
-- fuzz_r5 seed 181039 (#8); main triage 50682972774, reduction 50686495252.
-- Original pairs order varied between runs 51576997104 and 51585064039.
-- Sort entries to compare contents without depending on the order of reinserted keys.
-- Stable original and passing round trips on 05f600b (runs 51676232146 and 51676262517).
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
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
    table.sort(keys)
    print(tag, #t, n, tostring((next(t))), table.concat(keys, ","), count)
end
local b = tostring("b")
local function K(v)
end
local function make(flag, ...)
    local t = {flag and 9 or nil, [5] = flag and 3 or nil, [1] = select("#", ...), [true] = if flag then nil else 6, on = if flag then nil else 8, [key(5)] = false, [2] = tostring(7), 4, [key('c')] = if flag then nil else 3}
    t.on = 1
    t.hp = flag and 6 or nil
    t[7] = {3}
    return t
end
show("t1", make(true, 1, nil, 3))
