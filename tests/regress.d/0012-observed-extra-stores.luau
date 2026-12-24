--== CC_READ2_BT_OBSERVED_DECL_EXTRA
-- An extra write in __newindex exposes changes to the predicted hash size
-- through iteration order, including when the table register is reused.
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_EXTRA
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_EXTRA
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, "e", 99) rawset(t, k, v)
end}
local function run(flag, ...)
    local t = {}
    setmetatable(t, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_DECL_PASS
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k, v)
end}
local function run(flag, ...)
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_DECL_REDIRECT
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k .. "!", v)
end}
local function run(flag, ...)
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_PASS
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k, v)
end}
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_REUSED_REDIRECT
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k .. "!", v)
end}
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = setmetatable({}, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_PASS
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k, v)
end}
local function run(flag, ...)
    local t = {}
    setmetatable(t, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)

--== CC_READ2_BT_OBSERVED_SEP_REDIRECT
local calls = 0
local MT = {__newindex = function(t, k, v)
    calls += 1
    collectgarbage("collect")
    rawset(t, k .. "!", v)
end}
local function run(flag, ...)
    local t = {}
    setmetatable(t, MT)
    t.h = 1
    t.id = 2
    t.pos = 3
    local rows = {}
    for k, v in pairs(t) do rows[#rows + 1] = k .. "=" .. tostring(v) end
    print(calls, #t, table.concat(rows, ","))
end
run(true, 1, nil, 3)
