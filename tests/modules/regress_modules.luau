--== CK01_constructor_tail_after_require
-- CK (fix_f): a `require`d module (the program's own code; the decompiler sees only this chunk) replaces math.floor
-- with a two-result function; `(math.floor(x))` keeps one result. Root: RD15 (fix_wx) Printer:libraryIsTrusted ->
-- resolveSingleResults prints a trusted single-result builtin call at a list tail without the parentheses.
-- Expected `1 2 nil` at every O; k43' (k22+, v16j, k1) prints `{math.floor(..)}` at O1g0-g2: `2 2 extra` (all modes).
-- O2 compiles a builtin call with its fixed result count and O0 keeps the parentheses: both pass.
-- Run: work/ck/harness_ck.py harness BUILD regress_ck.luau normal forced roblox (modules: regress_ck.modules/).
require("ck_floor2")
local T = {2.5, 7.5}
local t = {(math.floor(T[1]))}
print(#t, t[1], t[2])

--== CK02_argument_tail_after_require
-- CK: the same at an argument-list tail: expected `7`, k43' O1g0-g2 `7 extra`.
require("ck_floor2")
local T = {2.5, 7.5}
print((math.floor(T[2])))

--== CK03_return_tail_after_require
-- CK: the same at a return-list tail: expected `3`, k43' O1g0-g2 `3 extra`.
require("ck_floor2")
local T = {3.5}
local function f(x)
	return (math.floor(x))
end
print(f(T[1]))

--== CK04_env_rebind_after_require
-- CK: the module rebinds `math` in the requiring chunk's environment (getfenv(2)): expected `1 2 nil`, k43' O1 `2 2 env`.
require("ck_env")
local T = {2.5}
local t = {(math.floor(T[1]))}
print(#t, t[1], t[2])

--== CK05_global_tostring_rebind_after_require
-- CK: a standard global (RD15's root "_G": tostring) rebound by the module for the requiring chunk only.
require("ck_env_tostring2")
local T = {7}
local t = {(tostring(T[1]))}
print(#t, t[1], t[2])

--== CK06_other_chunk_hook_without_require
-- CK without `require` in this chunk: a function value from another chunk (the program's _init script) replaces
-- math.floor. A trust rule keyed on a visible `require` (option A) misses it: expected `1 2 nil`.
ReplaceFloor()
local T = {2.5}
local t = {(math.floor(T[1]))}
print(#t, t[1], t[2])

--== CK07_control_untouched_builtin
-- CK control: the module leaves the builtins alone (passes everywhere).
local m = require("ck_plain")
local T = {2.5, 7.5}
local t = {(math.floor(T[1]))}
print(#t, t[1], m.answer, (math.floor(T[2])))

--== CL01_member_read_before_require
-- CL (fix_f): a builtin read BEFORE `require` (whose module replaces math.floor in the shared library table) is
-- printed after it. Root: v16i summarize -- an imported global / standard library member read is pure unless the
-- chunk names getfenv / setfenv (narrowed by fix-r4a Z / AM: Decompiler.GLOBAL_PURE), so the lifter moves the pending
-- read past the call. Expected `2`; every build (v16j, k1, WIP k16, k23, k43') prints `math.floor(..)` after the
-- require at O1g0-g1: `2 extra` (all modes). Run: work/ck/harness_ck.py harness BUILD regress_cl.luau normal forced roblox.
local f = math.floor
require("ck_floor2")
local T = {2.5}
print(f(T[1]))

--== CL02_member_read_before_require_env
-- CL: the module rebinds `math` in the requiring chunk's environment (getfenv(2)): expected `2`, O1g0-g1 `2 env`.
local f = math.floor
require("ck_env")
local T = {2.5}
print(f(T[1]))

--== CL03_member_read_before_require_value
-- CL: the replacement changes the (single) result: wrong at O2 as well -- expected `2`, O1/O2 g0-g1 `102`.
local f = math.floor
require("ck_floor100")
local T = {2.5}
print(f(T[1]))

--== CL04_global_read_before_require
-- CL: a standard global (tostring) read before the module rebinds it: expected `7`, O1/O2 g0-g1 `<number>`.
local p = tostring
require("ck_env_tostring")
local T = {7}
print(p(T[1]))

--== CL05_other_chunk_hook_without_require
-- CL without `require` in this chunk: the read happens before a call of another chunk's function (the program's _init
-- script) that rebinds `math` for its caller (getfenv(2)). A rule keyed on a visible `require` (option A) misses it:
-- expected `2`, k43' O1/O2 g0-g1 `1002`.
local f = math.floor
RebindMath()
local T = {2.5}
print(f(T[1]))

--== CL06_control_read_after_require
-- CL control: the read happens after the require (passes everywhere).
require("ck_floor100")
local T = {2.5}
print(math.floor(T[1]))

--== CLG01_member_getters_concatenated_in_reverse
-- CL-g (fix_f; rev_fix_f R12): a standard library member's read can run code -- the program's own module removed
-- bit32.band / bit32.bor and gave bit32 an __index getter that returns the name and the read's position. The source
-- reads band, then bor, and concatenates them in the other order. 198ca552 and k43' print
-- `print(bit32.bor .. "/" .. bit32.band)` at O1/O2 g0-g1: expected `bor#2/band#1`, got `bor#1/band#2` (all modes).
-- Root: summarize marks the imported read `mem` but not `side`, and the lifter lets two mem-only reads commute
-- (findOrderViolation orders a reversed pair only when one has seqSide). Run: out_ck/harness_ck.py harness|crossopt
-- BUILD FILE normal forced roblox (modules: regress_clg.modules/).
require("clg_bitstr")
local a = bit32.band
local b = bit32.bor
print(b .. "/" .. a)

--== CLG02_global_getter_changes_captured_local
-- CL-g: the environment's getter for `tonumber` calls the program's own global function Bump, which changes the
-- captured local n. The source copies n (0) BEFORE reading tonumber; printing the copy at its use reads n after the
-- getter ran: expected `<function>  0`, 198ca552 / k43' `<function>  1` at O1/O2 g0-g1 (all modes): a captured
-- local's read is mem-only too, so it commuted with the mem-only standard read.
require("clg_bump")
local n = 0
function Bump()
	n += 1
end
local before = n
local conv = tonumber
print(conv, before)

--== CLG03_upvalue_read_and_global_getter_in_return
-- CL-g: the same inside a nested function -- an upvalue read and a standard global read returned in source order:
-- expected `function  0`, 198ca552 / k43' `function  1` (`return tonumber, n`).
require("clg_bump")
local n = 0
function Bump()
	n += 1
end
local function probe()
	local before = n
	local conv = tonumber
	return conv, before
end
local f, v = probe()
print(type(f), v)

--== CLG04_member_and_global_getters_one_counter
-- CL-g: a standard member read (bit32.bor) and a standard global read (typeof) whose getters share one counter:
-- expected `typeof#2  bor#1`, 198ca552 / k43' `typeof#1  bor#2`.
require("clg_mixed")
local q = bit32.bor
local p = typeof
print(p, q)

--== CLG05_library_field_compound_reads_global_once
-- CL-g guard (read2's RD6 x CL-g): `string.hits += d` reads the global `string` ONCE (one GETIMPORT feeds the field read
-- and the store); the environment getter counts the lookups: expected `5  4`. CL-g makes that read `side`; RD6 still
-- folds it into the compound target (one node), and the printer prints `+=` for that shared node: an intermediate
-- build that printed `string.hits = string.hits + d` (two lookups) gave `5  6`.
require("clg_envcount")
string.hits = 0
local function bump(d)
	string.hits += d
end
bump(2)
bump(3)
print(string.hits, EnvCount())

--== CLG06_library_field_update_reads_global_twice
-- CL-g control: `string.extra = string.extra + 1` reads the global `string` twice (target object and the imported
-- path); the environment getter counts the lookups: expected `11  4` (passes on k43', 198ca552 and CL-g: printed
-- in the plain form, never `+=`).
require("clg_envcount")
string.extra = 10
string.extra = string.extra + 1
print(string.extra, EnvCount())

--== CLG07_dead_member_read_still_runs_getter
-- CL-g control: a standard member read whose value is never used still runs (the getter counts it): expected `1  2`
-- (passes on k43', 198ca552 and CL-g).
require("clg_ceilcount")
local unused = math.ceil
local T = {1.5}
print(CeilReads(), math.ceil(T[1]))

--== CLG08_control_no_getter
-- CL-g control: no module; two standard reads used in reverse order (passes everywhere; shows the printed form).
local a = math.max
local b = math.min
local T = {1, 2}
print(b(T[1], T[2]), a(T[1], T[2]))

--== CLG09_lazy_global_compound_update_reads_once
-- CL-g guard (RD6 x non-standard globals): `Counter.n += d` reads the lazily loaded global once per update (one
-- GETIMPORT feeds the field read and the store): expected `7  3`. Its read was already `side` before CL-g, so RD6
-- refused it and the CK/CL build prints `local v1 = Counter` + `v1.n += arg1`; with CL-g's RD6 / compound hunks it
-- prints `Counter.n += arg1` -- one lookup either way (both pass).
require("clg_lazy")
local function add(d)
	Counter.n += d
end
add(2)
add(5)
print(Counter.n, LazyCount())

