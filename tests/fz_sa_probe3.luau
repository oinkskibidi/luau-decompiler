--== CF_SA4_dead_branch_write_inlining
-- A write under a constant-false condition leaves no bytecode at O1/O2 but keeps `half` written, so Luau -O2 does not inline it.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local DEBUG = false
local function half(x)
    return math.floor(x / 2)
end
if DEBUG then
    half = print
end
print(half(1), half(3))

--== CF_SA4_dead_branch_write_frame
local DEBUG = false
local function who()
    return debug.info(1, "n")
end
if DEBUG then
    who = print
end
print(who())

--== CF_SA4_dead_branch_write_frame_depth
local DEBUG = false
local function depth()
    local d = 0
    while debug.info(d + 1, "f") do
        d += 1
    end
    return d
end
local function probe(x)
    return x + depth()
end
if DEBUG then
    probe = print
end
print(probe(1))

--== CF_SA4_if_false_write_inlining
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function half(x)
    return math.floor(x / 2)
end
if false then
    half = nil
end
print(half(5))

--== CF_SA4_dead_branch_write_constant
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local DEBUG = false
local function run()
    local c = 3
    if DEBUG then
        c = 4
    end
    print(math.floor(c / 2))
end
run()

--== CF_SA4_dead_branch_write_loop_bound
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local DEBUG = false
local function run()
    local n = 2
    if DEBUG then
        n = 5
    end
    for i = 1, n do
        print(i, math.floor(i / 2))
    end
end
run()

--== CF_SA4_dead_branch_write_closure_sharing
local DEBUG = false
local function run()
    local k = {}
    if DEBUG then
        k = nil
    end
    local fs = {}
    for i = 1, 2 do
        fs[i] = function()
            return k
        end
    end
    print(rawequal(fs[1], fs[2]))
end
run()

--== CF_SA4_dead_branch_write_table_field
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local DEBUG = false
local T = {f = function(x) return math.floor(x / 2) end}
if DEBUG then
    T = nil
end
print(T.f(5))

--== CF_SA4_unwritten_inlining_control
-- Control: unwritten helper; O2 inlines it in the source too, so folding is expected at O2.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function half(x)
    return math.floor(x / 2)
end
print(half(1), half(3))
