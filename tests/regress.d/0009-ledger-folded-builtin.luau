--== BV_HF04_inlined_constant_folds_replaced_builtin_value_LEDGER
-- CANDIDATE NEW ROOT (fix_r4a_cdeh hard campaign, 2026-11-03): O2-inlined call results printed as literal constants
-- let the RECOMPILER's O2 builtin folding remove a builtin call that the original performed through its environment.
-- Program: gives itself an environment with its own `type` / `math.abs` through a computed setfenv name (no
-- "getfenv"/"setfenv" string, so Luau's compiler keeps assuming builtins for both the original and the output).
-- Original at O2: `d = f(2)` is inlined (LOADN 2) but the SOURCE argument is a call, so `type(d)` stays FASTCALL1 +
-- GETIMPORT + CALL; the env is unsafe after setfenv, so GETIMPORT finds the program's `type`.
-- Expected 'custom-2\tabs?-3'; decompiled at O2: `print(type(2), math.abs(-3))` -> folded -> 'number\t3'.
-- Fails O2g0-O2g2 in normal, forced and roblox on v16j 9f81ae72, k12 4709b18e, k13 c180fff2, k20 v3 a6eb4c32 and
-- 92a904fa alike (O0 / O1: pass). Root cause: the lifter substitutes the constant register (inlined call result) into
-- the builtin call's argument; nothing keeps a builtin call whose bytecode arguments are constants NON-foldable,
-- although the original compiler's own non-folding proves the source arguments were not compile-time constants.
-- Fix direction: when a FASTCALL builtin's argument registers hold constants, print them so the recompiler cannot
-- fold either (e.g. restore the inlined call, or a non-constant binding), or decide a documented limitation
-- (CONTRACT: no standard-library trust against the program's own writes).
local base = _G[string.reverse("vnefteg")](1)
local mine = setmetatable({
	type = function(v)
		return "custom-" .. tostring(v)
	end,
	math = setmetatable({abs = function(v)
		return "abs?" .. v
	end}, {__index = base.math}),
}, {__index = base})
_G[string.reverse("vneftes")](1, mine)
local function f(x)
	return x
end
local d = f(2)
print(type(d), math.abs(f(-3)))
