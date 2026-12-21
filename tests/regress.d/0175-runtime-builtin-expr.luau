--== BV_175_folding_env2_1004179
-- Issue #175: residual of #9/#31 after #133. O2 drops the redundant `c = c`
-- self-assignment, leaving `math.floor(c / 2)` as a FASTCALL whose argument is
-- arithmetic over an unwritten constant local. Printer:runtimeBuiltin must
-- group `(math.floor)` so recompiling at O2 does not fold it.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end, max = function(...) return "max?" .. tostring((...)) end}, {__index = base.math})
local function f(x)
end
local function u()
    return -8
end
local K = -9
local function make(x)
    return function()
        local c = -4
        c = c
        local function getc()
            return c
        end
        print(bit32.band(K, 7), math.sqrt(u() * u()), math.floor(c / 2), string.byte("A"), string.byte("A"), math.max(2 ^ 2 - 7, 1))
        for i = -2, 2 do
        end
    end
end
local g2 = make(2)()

--== BV_175_nested_unary_and_later_write
-- Issue #175 guard: an arithmetic argument referencing a local written later
-- must not force grouping, while an unwritten numeric expression with unary
-- minus must keep the runtime lookup.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run(x)
    local c = -6
    c = c
    local d = 4
    print(math.floor(-c / 2), math.floor(d / 2))
    d = x
    return d
end
print(run(10))
