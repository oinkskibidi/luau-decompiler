--== CF_SA2_loop_bound_self_assign
-- #207 probe: `n = n` keeps the loop bound a run-time value, so Luau -O2 neither unrolls the loop nor folds math.floor.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run()
    local n = 2
    n = n
    for i = 1, n do
        print(i, math.floor(i / 2))
    end
end
run()

--== CF_SA2_written_local_function
-- #207 probe: `f = f` marks f written, so Luau -O2 does not inline it and math.floor stays a run-time call.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function f(x)
    return math.floor(x / 2)
end
f = f
print(f(1), f(3))

--== CF_SA2_constant_local
-- #207 probe: `c = c` keeps c a run-time value; unwritten, Luau -O2 folds math.floor(c / 2).
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run()
    local c = 3
    c = c
    print(math.floor(c / 2))
end
run()

--== CF_SA2_constant_table_field
-- #207 probe: `T = T` keeps T written, so Luau does not resolve T.f to the constructor's function at compile time.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local T = {f = function(x) return math.floor(x / 2) end}
T = T
print(T.f(5))

--== CF_SA2_captured_counter
-- #207 probe: a self-assigned local captured by two closures made in a loop.
local function run()
    local k = 0
    k = k
    local fs = {}
    for i = 1, 3 do
        fs[i] = function()
            return k
        end
    end
    print(rawequal(fs[1], fs[2]), fs[1](), fs[3]())
end
run()

--== CF_SA_top_shared_closure
-- `k = k` makes k written for Luau: closures capture it by reference and are never shared (O1+).
local k = {1}
k = k
local function make()
    return function()
        return k
    end
end
local a, b = make(), make()
print(rawequal(a, b), a() == b(), a()[1])

--== CF_SA_nested_function_upvalue
-- A written function-valued upvalue at function depth 1 blocks closure sharing.
local function run()
    local f = function()
        return 1
    end
    f = f
    local function make()
        return function()
            return f
        end
    end
    local a, b = make(), make()
    print(rawequal(a, b), a()(), b()())
end
run()

--== CF_SA_constant_local_upvalue
-- An unwritten constant local folds away (no upvalue, shared closure); a written one stays an upvalue.
local K = 7
K = K
local fs = {}
for i = 1, 3 do
    fs[i] = function()
        return K
    end
end
print(rawequal(fs[1], fs[2]), rawequal(fs[2], fs[3]), fs[1]())

--== CF_SA_param_self_assign
-- A written parameter captured by a closure made twice.
local function outer(p)
    p = p
    local function make()
        return function()
            return p
        end
    end
    local a, b = make(), make()
    return rawequal(a, b), a() == b()
end
print(outer({}))
print(outer(5))

--== CF_SA_written_later_control
-- Control: a real later write, closures are never shared either way.
local k = {1}
local function make()
    return function()
        return k
    end
end
local a, b = make(), make()
k = {2}
print(rawequal(a, b), a() == b(), a()[1])

--== CF_BV_175_folding_env2_1004179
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

--== CF_BV_175_nested_unary_and_later_write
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

--== CF_BV_176_loop_bound_self_assign
-- PR #176 NIT F2: an unrolled numeric for-loop variable (v.fixfLoop, no
-- fixfTree) inside arithmetic (math.floor(i / 2)) was left ungrouped when the
-- loop bound survived folding because of a redundant self-assignment.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end, abs = function(...) return "abs?" .. tostring((...)) end}, {__index = base.math})
local function run()
	local n = 2
	n = n
	for i = 1, n do
		print(i, math.abs(i), math.floor(i / 2))
	end
end
run()

--== CF_BV_176_loop_bound_inlined_call
-- PR #176 NIT F2: same shape when the loop bound comes from an O2-inlined call.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end, abs = function(...) return "abs?" .. tostring((...)) end}, {__index = base.math})
local function id(x)
	return x
end
local function run()
	local n = id(2)
	for i = 1, n do
		print(i, math.abs(i), math.floor(i / 2))
	end
end
run()

--== CF_BV_176_loop_var_copied_arith
-- PR #176 NIT F2: a local derived from the unrolled loop variable (v2 = i + 0)
-- relies on pureNumTree recursing into i's fixfLoop leaf.
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end, abs = function(...) return "abs?" .. tostring((...)) end}, {__index = base.math})
local function run()
	local n = 3
	n = n
	for i = 1, n do
		local c = i + 0
		c = c
		print(i, math.abs(i), math.floor(i / 2), math.floor(c / 2))
	end
end
run()

--== CF_SA3_frame_written_local_function
-- `f = f` (no MOVE at O1/O2) keeps f written, so Luau -O2 does not inline it and debug.info sees f's frame.
local function f()
    return debug.info(1, "n")
end
f = f
print(f())

--== CF_SA3_frame_written_local_function_arg
local function g(x)
    return x + 1, debug.info(1, "n")
end
g = g
print(g(4))

--== CF_SA3_paren_self_assign
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run()
    local c = 5
    c = (c)
    print(math.floor(c / 2))
end
run()

--== CF_SA3_typed_self_assign
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run()
    local c = 5
    c = c :: number
    print(math.floor(c / 2))
end
run()

--== CF_SA3_conditional_self_assign
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run(flag)
    local c = 5
    if flag then
        c = c
    end
    print(math.floor(c / 2))
end
run(false)
run(true)

--== CF_SA3_multi_self_assign
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run()
    local c, d = 5, 7
    c, d = c, d
    print(math.floor(c / 2), math.floor(d / 2))
end
run()

--== CF_SA3_upvalue_self_assign
local base = _G[string.reverse("vnefteg")](1)
base.math = setmetatable({floor = function(...) return "floor?" .. tostring((...)) end}, {__index = base.math})
local function run()
    local c = 5
    local function touch()
        c = c
    end
    touch()
    print(math.floor(c / 2))
end
run()

--== CF_SA3_shared_closure_no_write
-- Control: an unwritten captured local; closures made in a loop are shared at O1+.
local function run()
    local k = {}
    local fs = {}
    for i = 1, 2 do
        fs[i] = function()
            return k
        end
    end
    print(rawequal(fs[1], fs[2]))
end
run()
