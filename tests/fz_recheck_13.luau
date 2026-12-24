--== BT_R5_1660
-- fuzz_r5 seed 1660 (#8); main triage 50682972774, reduction 50682875544.
-- Same-level triage 50701835922: normal/roblox/forced O2g1 O2g2.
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

--== CG_R5_788
-- fuzz_r5 seed 788 (#14); main triage 50682972774, reduction 50656282424.
-- Same-level triage 50701835922: forced O1g0 O1g1 O1g2 O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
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

--== BT_R5_131026
-- fuzz_r5 seed 131026 (#8); main triage 50682972774, reduction 50675849115.
-- Same-level triage 50701835922: normal/roblox/forced O1g1 O1g2 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
local log = {}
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
local function K(v)
end
local function make(flag, ...)
    local t = {h = #log, [1] = flag and 8 or nil, [2] = false, [3] = K(a), tick(nil), [1] = count, z = if flag then nil else 3, if flag then 7 else {id = 7}, if flag then nil else 1, on = missing, [true] = tostring(9), kind = function() return 1 end, pos = missing}
    return t
end
show("t2", make(false))

--== BT_R5_117859
-- fuzz_r5 seed 117859 (#8); main triage 50682972774, reduction 50675692429.
-- Same-level triage 50701835922: normal/roblox/forced O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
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

--== BT_R5_126436
-- fuzz_r5 seed 126436 (#8); main triage 50682972774, reduction 50676726260.
-- Same-level triage 50701835922: normal/roblox/forced O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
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

--== BT_R5_150520
-- fuzz_r5 seed 150520 (#8); main triage 50682972774, reduction 50679033180.
-- Same-level triage 50701835922: normal/roblox O1g1 O1g2 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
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

--== BT_R5_181039
-- fuzz_r5 seed 181039 (#8); main triage 50682972774, reduction 50686495252.
-- Original: normal/roblox O0g0 O0g1 O1g0 O1g1 O2g0 O2g1; forced O0g1 O1g0 O1g1 O2g0 O2g1.
-- Same-level triage 50701835922: normal/roblox O0g0 O2g0 O2g1 O2g2; forced O2g0.
-- Tentative BT: the mixed constructor is followed by stores, so CJ (#17) may also apply.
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

--== BT_R5_193063
-- fuzz_r5 seed 193063 (#8); main triage 50695381150, reduction 50701583623.
-- Same-level triage 50701835922: normal/roblox/forced O2g0 O2g1 O2g2.
-- Restored fuzz_r5 show, including the guarded pairs loop and ipairs count.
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

--== FULL_BT_R5_1660
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local flag = true
local t = {[1] = if flag then nil else 8, [2] = count, [3] = K(a), [key('d')] = missing, cfg.n, [5] = 2, [1] = if flag then 7 else {id = 7}, tostring(4), [3] = tostring(8), kind = function() return 1 end, [9] = flag and 6 or nil, f = tick(7)}
show("t", t)

--== FULL_BT_R5_131026
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return v
end
local function make(flag, ...)
    local t = {h = #log, [1] = flag and 8 or nil, [2] = false, [3] = K(a), tick(nil), [1] = count, z = if flag then nil else 3, if flag then 7 else {id = 7}, if flag then nil else 1, on = missing, [true] = tostring(9), kind = function() return 1 end, pos = missing}
    return t
end
show("t1", make(true, 1, nil, 3))
show("t2", make(false))

--== FULL_BT_R5_117859
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local flag = true
local t = {[1] = select("#", ...), [2] = nil, [3] = K(a), [key('kind')] = if flag then nil else 1, draw = if flag then nil else 5}
table.insert(t, function() return 1 end)
t.off = if flag then 9 else {id = 9}
table.insert(t, cfg.n)
t[#t + 1] = count
show("t", t)

--== FULL_BT_R5_126436
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local function make(flag, ...)
    local t = {if flag then 5 else {id = 5}, [4] = 5, flag and 1 or nil, [key('b')] = function() return 1 end, [key(5)] = cfg.n, function() return 1 end, tail(9, nil)}
    table.insert(t, "s6")
    return t
end
show("t1", make(true, 1, nil, 3))
show("t2", make(false))

--== FULL_BT_R5_150520
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {[1] = cfg.n, [2] = K(a), [4] = #log, if flag then 5 else {id = 5}, [false] = a, b = missing, select("#", ...), pos = function() return 1 end, [1] = if flag then nil else 4, [key(1)] = K(a), off = 7}
        table.insert(t, if flag then 1 else {id = 1})
        t.kind = flag and 1 or nil
        show("t", t)
    end, ...)
    print(ok)
end
run(true, 1, nil, 3)
run(false)

--== FULL_BT_R5_145822
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return v
end
local flag = true
local t = {[key('draw')] = function() return 1 end, a, [4] = tick(6), c = missing, if flag then 4 else {id = 4}, c = function() return 1 end}
show("t", t)

--== FULL_BT_R5_181039
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local function make(flag, ...)
    local t = {flag and 9 or nil, [5] = flag and 3 or nil, [1] = select("#", ...), [true] = if flag then nil else 6, on = if flag then nil else 8, [key(5)] = false, [2] = tostring(7), 4, [key('c')] = if flag then nil else 3}
    t.on = 1
    t.hp = flag and 6 or nil
    t[7] = {3}
    return t
end
show("t1", make(true, 1, nil, 3))
show("t2", make(false))

--== FULL_BT_R5_193063
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return v
end
local flag = true
local t = {draw = cfg.n, [1] = missing, [2] = K(a), kind = if flag then 2 else {id = 2}, [key('on')] = nil, [key('f')] = if flag then nil else 2}
show("before", t)
t[#t + 1] = tostring(8)
t.f = if flag then 3 else {id = 3}
show("t", t)

--== FULL_BT_R5_1004209
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
    print(tag, #t, rawlen(t), n, tostring((next(t))), table.concat(keys, ","), count)
end
local b = tostring("b")
local function K(v)
    return v
end
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {{#log, {8}, h = count, #log, c = missing, hp = if flag then 1 else {id = 1}, tail(9, nil)}, inner = {[1] = if flag then nil else 2, [2] = K(a), if flag then 9 else {id = 9}, count, if flag then nil else 2, [4] = if flag then 2 else {id = 2}, if flag then nil else 4, [false] = false, tick(nil), [2] = flag and 1 or nil, tail(...)}}
        show("first", t[1])
        show("inner", t.inner)
        show("t", t)
    end, ...)
    print(ok)
end
run(true, 1, nil, 3)
run(false)

--== FULL_CG_R5_2389
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {c = 0, [1] = flag and 4 or nil, [2] = function() return 1 end, [3] = tick(nil), [4] = tick(5), [5] = K(a), draw = tick(4), [true] = tick(6), if flag then 4 else {id = 4}}
        show("t", t)
    end, ...)
    print(ok)
end
run(true, 1, nil, 3)
run(false)

--== FULL_CG_R5_788
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local LOG = {}
local MTN = {__newindex = function(s, k, v)
    LOG[#LOG + 1] = "new." .. tostring(k)
    rawset(s, k, v)
end}
local function make(flag, ...)
    local t = setmetatable({}, MTN)
    t.h = {}
    t.name = count
    t.f = 50
    t.kind = "w"
    t.kind = count
    t.h = flag and "w" or "v"
    t.d = flag and "w" or "v"
    return t
end
show("t1", make(true, 1, nil, 3))
show("t2", make(false))
print(table.concat(LOG, " "))

--== FULL_CJ_R5_112667
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local LOG = {}
local MTN = {__newindex = function(s, k, v)
    LOG[#LOG + 1] = "new." .. tostring(k)
    rawset(s, k, v)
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
show("t2", make(false))
print(table.concat(LOG, " "))

--== FULL_CJ_R5_126284
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local LOG = {}
local MTN = {__newindex = function(s, k, v)
    LOG[#LOG + 1] = "new." .. tostring(k)
    rawset(s, k, v)
end}
local flag = true
local t = {on = 1, [1] = 1}
t[1] = flag
t.c = count
t.kind = {}
t.e = flag
show("t", t)
print(table.concat(LOG, " "))

--== FULL_CJ_R5_141791
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local LOG = {}
local MTN = {__newindex = function(s, k, v)
    LOG[#LOG + 1] = "new." .. tostring(k)
    rawset(s, k, v)
end}
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {id = 1, [1] = 1}
        t[1] = flag and "w" or "v"
        t[2] = 62
        t.x = 39
        t.b = count
        t[4] = {}
        t.on = flag
        t.pos = {}
        show("t", t)
    end, ...)
    print(ok)
end
run(true, 1, nil, 3)
run(false)
print(table.concat(LOG, " "))

--== FULL_CX_R5_3361
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return v
end
local function make(flag, ...)
    local t = {[key(5)] = false, [true] = a, [key(5)] = if flag then nil else 9, [key('id')] = select("#", ...), off = count, kind = if flag then 5 else {id = 5}}
    table.insert(t, a)
    t[#t + 1] = tick(nil)
    return t
end
show("t1", make(true, 1, nil, 3))
show("t2", make(false))

--== FULL_CX_R5_4000
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return v
end
local function make(flag, ...)
    local t = {name = a, #log, if flag then nil else 2, [key('kind')] = #log, [key('d')] = select("#", ...), select("#", ...), function() return 1 end, [key(6)] = tostring(5), if flag then 4 else {id = 4}}
    return t
end
show("t1", make(true, 1, nil, 3))
show("t2", make(false))

--== FULL_CX_R5_5845
local count = 0
local log = {}
local cfg = {n = 1}
local a = tonumber("3")
local function tick(v)
    count += 1
    return v
end
local function key(k)
    count += 1
    return k
end
local function tail(...)
    return ...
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
local b = tostring("b")
local function K(v)
    return 7
end
local function run(flag, ...)
    local ok = pcall(function(...)
        local t = {if flag then nil else 1, "s6", [key('hp')] = select("#", ...), c = false, if flag then nil else 3, [true] = if flag then 3 else {id = 3}, [true] = nil, [7] = nil, on = K(a), table.unpack({1, nil, 3}, 1, 3)}
        t[7] = flag and 4 or nil
        t[#t + 1] = if flag then 9 else {id = 9}
        show("t", t)
    end, ...)
    print(ok)
end
run(true, 1, nil, 3)
run(false)
