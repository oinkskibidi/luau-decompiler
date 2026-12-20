"""run_tests.py -- the bundler's own test suite (bundle/tests/): small multi-module programs that pin the semantics of
split.py / bundle.py. Every fixture is built with the tools of the parent directory, in every wrap format
(function, do, nested; --wraps LIST selects some, e.g. for older tools without `nested`):
  reject      bundle.py must refuse (exit 2, `cross-write` / `late-write` / reserved name) -- or split.py must refuse
              (`cannot hoist`) for section fixtures
  equivalent  the build succeeds, the program's output (harness_r3.run_program: prints + return values + error) equals
              the unsplit program's at all 9 O/g configs, and check.py's bindings verifier passes (every access
              resolves to the same declaration, const imports provably immutable, exports never closure-written)
  equivalent_or_reject  either of the two
`const=[...]` additionally requires those names to be const imports (re-declared literal) in the map, and
`copy=[...]` requires them to be copy imports (formats with imports only: function, do). Fixture groups: R1 (writes in every form and position; rev_modsplit
R1 + extensions), R2 (hoisting identity; rev_modsplit R2 + variants), const (positive controls + builtin safety),
R7 (rev_modsplit R7: a separately loaded environment chunk -- `env=` -- changes a builtin while the modules initialise;
the program's return value must not change; + the bindings verifier must reject an old-style builtin const import),
R8 (rev_modsplit R8: unbundle.strip must return the exact original (or edited) module concatenation even when original
code looks like a generated nested prefix; 6 cases x every wrap format), misc. usage (from the repository root):
  python bundle/tests/run_tests.py [--work DIR] [--filter S] [--verbose] [--tools DIR] [--wraps function,do,nested]
  --tools DIR: take split.py / bundle.py from DIR (e.g. an older version, to show the fixtures catch its bugs); the
  bindings verifier always comes from this suite's own check.py
Prints one line per fixture and `SUMMARY bundler tests pass N/M failures=[...]`; exit 1 on any failure."""
import contextlib, hashlib, io, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path
from unittest.mock import patch

HERE = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path.insert(0, TOOLS)
import check  # noqa: E402  (puts the tests/ directory holding harness_r3 on sys.path)
import harness_r3 as H  # noqa: E402

HEADER = "local Decompiler = {}\n"
FOOTER = "return Decompiler\n"
READ = ('function Decompiler.read() local v = shared if rawequal(type(v), "function") then return v(6, 3) end '
        'return v end\n')
SECTIONS = [
    "Opcodes", "Instruction classification", "Expression nodes", "Lifter",
    "Evaluation-order verification", "Boolean / conditional expression simplification",
    "Value regions", "v16: de-inlining", "Blocks + per-block lifting", "Structuring",
    "Naming", "Function printing context", "Printer", "Driver", "Fallback for control flow",
]

FIXTURES = []


def mods(name, group, modules, expect, const=(), copy=(), env=None, footer=None):
    """env: Luau source run first in the same VM (a separately loaded environment chunk: its globals / callbacks are
    invisible to the bundler's analysis); footer: replaces `return Decompiler` (the program's return values compared)"""
    FIXTURES.append({"name": name, "group": group, "kind": "modules", "modules": modules, "expect": expect,
                     "const": list(const), "copy": list(copy), "env": env, "footer": footer})


def sections(name, group, bodies, expect, header=None):
    FIXTURES.append({"name": name, "group": group, "kind": "sections", "bodies": bodies, "expect": expect,
                     "header": header})


# ---- R1: every write form x every position (rev_modsplit R1 + extended R1) ----
FORMS = {
    "assign": ("10", "shared = 11"),
    "add": ("10", "shared += 1"),
    "sub": ("12", "shared -= 1"),
    "mul": ("5.5", "shared *= 2"),
    "div": ("22", "shared /= 2"),
    "idiv": ("23", "shared //= 2"),
    "mod": ("25", "shared %= 14"),
    "pow": ("2", "shared ^= 3"),
    "concat": ('"a"', 'shared ..= "b"'),
    "multi": ("10", "Decompiler.q, shared = 1, 11"),
    "multi_swap": ("10", "shared, Decompiler.q = 11, shared"),
    "funcstmt_builtin": ("type", "function shared(...) return 'patched' end"),
    "funcstmt_num": ("10", "function shared() return 'patched' end"),
    "assign_builtin": ("type", "shared = function() return 'patched' end"),
    "assign_path": ("bit32.band", "shared = function() return 'patched' end"),
    "funcstmt_path": ("bit32.bor", "function shared(...) return 'patched' end"),
    "assign_string": ("'x'", "shared = 'y'"),
    "assign_neg": ("-1", "shared = 1"),
    "assign_bool": ("false", "shared = true"),
    "assign_nil": ("nil", "shared = 5"),
}
for form, (init, write) in FORMS.items():
    mods(f"r1_{form}_top", "R1", [("first", f"local shared = {init}\n{write}\n"),
                                  ("second", READ + "print(Decompiler.read())\n")], "equivalent", copy=["shared"])
    mods(f"r1_{form}_closure", "R1", [("first", f"local shared = {init}\nfunction Decompiler.bump() {write} end\n"),
                                      ("second", READ + "Decompiler.bump()\nprint(Decompiler.read())\n")], "reject")
    mods(f"r1_{form}_nested", "R1", [
        ("first", f"local shared = {init}\nfunction Decompiler.bump() local function inner() {write} end inner() end\n"),
        ("second", READ + "Decompiler.bump()\nprint(Decompiler.read())\n")], "reject")
    mods(f"r1_{form}_nested2", "R1", [
        ("first", f"local shared = {init}\nfunction Decompiler.bump() return function() return function() {write} end "
                  "end end\n"),
        ("second", READ + "Decompiler.bump()()()\nprint(Decompiler.read())\n")], "reject")
    mods(f"r1_{form}_during_load", "R1", [
        ("first", f"local shared = {init}\nlocal function bump() {write} end\nbump()\n"),
        ("second", READ + "print(Decompiler.read())\n")], "equivalent_or_reject")
    mods(f"r1_{form}_cross_top", "R1", [("first", f"local shared = {init}\n"),
                                        ("second", f"{write}\n" + READ + "print(Decompiler.read())\n")], "reject")
    mods(f"r1_{form}_cross_closure", "R1", [
        ("first", f"local shared = {init}\n"),
        ("second", f"function Decompiler.bump() {write} end\n" + READ + "Decompiler.bump()\nprint(Decompiler.read())\n")],
        "reject")
# rev_modsplit's R1 fixtures, verbatim (work/check_tooling.py)
for name, first, second, action, expect in [
    ("cross_write", "local shared = 10\n", "shared = 11\nfunction Decompiler.read() return shared end\n",
     "print(Decompiler.read())\n", "reject"),
    ("cross_compound", "local shared = 10\n", "shared += 1\nfunction Decompiler.read() return shared end\n",
     "print(Decompiler.read())\n", "reject"),
    ("late_write", "local shared = 10\nfunction Decompiler.bump() shared = shared + 1 end\n",
     "function Decompiler.read() return shared end\n", "Decompiler.bump()\nprint(Decompiler.read())\n", "reject"),
    ("late_compound", "local shared = 10\nfunction Decompiler.bump() shared += 1 end\n",
     "function Decompiler.read() return shared end\n", "Decompiler.bump()\nprint(Decompiler.read())\n", "reject"),
    ("initial_compound", "local shared = 10\nshared += 1\n", "function Decompiler.read() return shared end\n",
     "print(Decompiler.read())\n", "equivalent_or_reject"),
    ("late_string_compound", 'local shared = "a"\nfunction Decompiler.bump() shared ..= "b" end\n',
     "function Decompiler.read() return shared end\n", "Decompiler.bump()\nprint(Decompiler.read())\n", "reject"),
    ("shared_table", "local shared = {value = 10}\n",
     "shared.value += 1\nfunction Decompiler.read() return shared.value end\n", "print(Decompiler.read())\n",
     "equivalent"),
    ("constant", "local shared = 10\n", "function Decompiler.read() return shared end\n", "print(Decompiler.read())\n",
     "equivalent"),
]:
    mods(f"rev_{name}", "R1", [("first", first), ("second", second + action)], expect)
# extended R1 (rev_modsplit 16e9f1ab3d): a function statement replacing a builtin alias
mods("rev_function_write_top", "R1", [("first", "local shared = type\nfunction shared(...) return 'patched' end\n"),
                                      ("second", "function Decompiler.read() return shared(1) end\n"
                                                 "print(Decompiler.read())\n")], "equivalent", copy=["shared"])
mods("rev_function_write_closure", "R1", [
    ("first", "local shared = type\nfunction Decompiler.patch() function shared(...) return 'patched' end end\n"),
    ("second", "function Decompiler.read() return shared(1) end\nDecompiler.patch()\nprint(Decompiler.read())\n")],
    "reject")
mods("r1_local_function_redeclare", "R1", [
    ("first", "local shared = 10\nfunction Decompiler.old() return shared end\nlocal function shared() return 'new' end\n"),
    ("second", READ + "print(Decompiler.read(), Decompiler.old())\n")], "equivalent")
mods("r1_for_loop_shadow", "R1", [
    ("first", "local shared = 10\nfor shared = 1, 3 do Decompiler.last = shared end\n"),
    ("second", READ + "print(Decompiler.read(), Decompiler.last)\n")], "equivalent", const=["shared"])
mods("r1_param_shadow", "R1", [
    ("first", "local shared = 10\nfunction Decompiler.f(shared) shared += 1 return shared end\n"),
    ("second", READ + "print(Decompiler.read(), Decompiler.f(1))\n")], "equivalent", const=["shared"])
mods("r1_inner_local_shadow", "R1", [
    ("first", "local shared = 10\nfunction Decompiler.f() local shared = 1 shared += 1 return shared end\n"),
    ("second", READ + "print(Decompiler.read(), Decompiler.f())\n")], "equivalent", const=["shared"])
mods("r1_do_block_shadow", "R1", [
    ("first", "local shared = 10\ndo local shared = 1 shared += 1 Decompiler.d = shared end\n"),
    ("second", READ + "print(Decompiler.read(), Decompiler.d)\n")], "equivalent", const=["shared"])
mods("r1_write_in_dead_branch", "R1", [
    ("first", "local shared = 10\nif Decompiler.never then shared = 11 end\n"),
    ("second", READ + "print(Decompiler.read())\n")], "equivalent", copy=["shared"])
mods("r1_closure_never_called", "R1", [
    ("first", "local shared = 10\nlocal function never() shared = 11 end\n"),
    ("second", READ + "print(Decompiler.read())\n")], "reject")

# ---- const: positive controls and builtin safety ----
mods("const_literal", "const", [("first", "local LIMIT = 200\n"),
                                ("second", "function Decompiler.read() return LIMIT + 1 end\nprint(Decompiler.read())\n")],
     "equivalent", const=["LIMIT"])
mods("const_negative", "const", [("first", "local N = -1\n"),
                                 ("second", "function Decompiler.read() return N end\nprint(Decompiler.read())\n")],
     "equivalent", const=["N"])
mods("const_string", "const", [("first", "local S = 'ab'\n"),
                               ("second", "function Decompiler.read() return S .. 'c' end\nprint(Decompiler.read())\n")],
     "equivalent", const=["S"])
mods("const_hex", "const", [("first", "local Hx = 0x10\n"),
                            ("second", "function Decompiler.read() return Hx end\nprint(Decompiler.read())\n")],
     "equivalent", const=["Hx"])
mods("const_builtin_path", "const", [("first", "local band = bit32.band\n"),
                                     ("second", "function Decompiler.read() return band(6, 3) end\n"
                                                "print(Decompiler.read())\n")], "equivalent", copy=["band"])
mods("const_builtin_global", "const", [("first", "local t = type\n"),
                                       ("second", "function Decompiler.read() return t(1) end\n"
                                                  "print(Decompiler.read())\n")], "equivalent", copy=["t"])
mods("const_builtin_self_named", "const", [("first", "local type = type\n"),
                                           ("second", "function Decompiler.read() return type(1) end\n"
                                                      "print(Decompiler.read())\n")], "equivalent", copy=["type"])
mods("builtin_root_global_write", "const", [
    ("first", "local band = bit32.band\n"),
    ("second", "bit32 = {band = function() return 'patched' end}\n"),
    ("third", "function Decompiler.read() return band(6, 3) end\nprint(Decompiler.read())\n")],
    "equivalent", copy=["band"])
mods("builtin_root_field_write", "const", [
    ("first", "local band = bit32.band\n"),
    ("second", "local saved = bit32.bor\n"),
    ("third", "bit32.band = function() return 'patched' end\nfunction Decompiler.read() return band(6, 3) end\n"
              "print(Decompiler.read())\nbit32.band = nil\n")],
    "equivalent", copy=["band"])
mods("builtin_root_alias_write", "const", [
    ("first", "local band = bit32.band\n"),
    ("second", "local b = bit32\nb.band = function() return 'patched' end\n"),
    ("third", "function Decompiler.read() return band(6, 3) end\nprint(Decompiler.read())\n")],
    "equivalent", copy=["band"])
mods("builtin_root_passed", "const", [
    ("first", "local band = bit32.band\n"),
    ("second", "rawset(bit32, 'band', function() return 'patched' end)\n"),
    ("third", "function Decompiler.read() return band(6, 3) end\nprint(Decompiler.read())\n")],
    "equivalent", copy=["band"])
mods("builtin_getmetatable_present", "const", [
    ("first", "local fmt = string.format\n"),
    ("second", "getmetatable('').__index.format = function() return 'patched' end\n"),
    ("third", "function Decompiler.read() return fmt('%d', 5) end\nprint(Decompiler.read())\n")],
    "equivalent", copy=["fmt"])
mods("builtin_root_local_shadow", "const", [
    ("first", "local band = bit32.band\n"),
    ("second", "local bit32 = {band = function() return 'patched' end}\nfunction Decompiler.b() return bit32 end\n"),
    ("third", "function Decompiler.read() return band(6, 3) end\nprint(Decompiler.read(), Decompiler.b() ~= nil)\n")],
    "equivalent", copy=["band"])

mods("builtin_root_readonly_alias", "const", [  # k61 printer's FIXF_EVALLIB pattern: read-only use of the library
    ("first", "local band = bit32.band\n"),
    ("second", "for _, lib in {'math', 'bit32'} do local tbl = (lib == 'math' and math) or (lib == 'bit32' and bit32) "
               "or nil if tbl and type(tbl['band']) == 'function' then Decompiler.f = tbl['band'] end end\n"),
    ("third", "function Decompiler.read() return band(6, 3), Decompiler.f(6, 3) end\nprint(Decompiler.read())\n")],
    "equivalent", copy=["band"])
mods("builtin_root_loop_alias_write", "const", [
    ("first", "local band = bit32.band\n"),
    ("second", "local b for i = 1, 2 do if i == 2 then b.band = function() return 'patched' end end b = bit32 end\n"),
    ("third", "function Decompiler.read() return band(6, 3) end\nprint(Decompiler.read())\nbit32.band = nil\n")],
    "equivalent", copy=["band"])

# ---- R7: separately loaded environment code changes a builtin while the modules initialise (rev_modsplit R7) ----
R7_ENV = {
    "global_callback": 'local env = getfenv()\nenv.mutate = function() env.type = function() return "changed" end end\n',
    "library_callback": ('local env = getfenv()\nenv.bit32 = table.clone(bit32)\n'
                         'env.mutate = function() env.bit32.band = function() return 99 end end\n'),
    "global_getter": ('local env = getfenv()\nenv.probe = setmetatable({}, {__index = function()\n'
                      '    env.type = function() return "changed" end\n    return 0\nend})\n'),
    "global_control": 'local env = getfenv()\nenv.mutate = function() env.unrelated = 1 end\n',
    "library_control": ('local env = getfenv()\nenv.bit32 = table.clone(bit32)\n'
                        'env.mutate = function() env.unrelated = 1 end\n'),
}
for _name, _init, _effect, _call in (("global_callback", "type", "mutate()", "saved(7)"),
                                     ("library_callback", "bit32.band", "mutate()", "saved(5, 3)"),
                                     ("global_getter", "type", "local touched = probe.value", "saved(7)"),
                                     ("global_control", "type", "mutate()", "saved(7)"),
                                     ("library_control", "bit32.band", "mutate()", "saved(5, 3)")):
    mods(f"r7_{_name}", "R7", [("first", f"local saved = {_init}\n{_effect}\n"),
                               ("second", f"Decompiler.result = {_call}\n")],
         "equivalent", copy=["saved"], env=R7_ENV[_name], footer="return Decompiler.result\n")

# ---- misc binding shapes ----
mods("import_before_own_decl", "misc", [
    ("first", "local shared = 1\n"),
    ("second", "function Decompiler.a() return shared end\nlocal shared = 5\nfunction Decompiler.b() return shared end\n"
               "print(Decompiler.a(), Decompiler.b())\n")], "equivalent")
mods("do_block_not_exported", "misc", [
    ("first", "do local shared = 1 Decompiler.x = shared end\n"),
    ("second", "function Decompiler.read() return shared end\nprint(Decompiler.read(), Decompiler.x)\n")], "equivalent")
mods("later_module_shadows", "misc", [
    ("first", "local shared = {v = 1}\n"),
    ("second", "local shared = {v = 2}\n"),
    ("third", "function Decompiler.read() return shared.v end\nprint(Decompiler.read())\n")], "equivalent")
mods("redeclared_in_same_module", "misc", [
    ("first", "local shared = {v = 1}\nfunction Decompiler.old() return shared.v end\nlocal shared = {v = 2}\n"),
    ("second", "function Decompiler.read() return shared.v end\nprint(Decompiler.read(), Decompiler.old())\n")],
    "equivalent")
mods("chain_three_modules", "misc", [
    ("first", "local A = {n = 1}\n"),
    ("second", "local B = {n = A.n + 1}\n"),
    ("third", "function Decompiler.read() return A.n + B.n end\nprint(Decompiler.read())\n")], "equivalent")
mods("reserved_E", "misc", [("first", "local __E = 1\n"), ("second", "print(1)\n")], "reject")
mods("vararg_top_level", "misc", [("first", "local n = select('#', ...)\n"),
                                  ("second", "function Decompiler.read() return n end\nprint(Decompiler.read())\n")],
     "equivalent")
mods("error_line_numbers", "misc", [("first", "local function boom() error('x') end\nDecompiler.boom = boom\n"),
                                    ("second", "local ok, e = pcall(Decompiler.boom)\nprint(ok, e)\n")], "equivalent")

# ---- R2: hoisting must keep every binding (rev_modsplit R2 + variants), full 15-section files ----
sections("rev_shared_state", "R2", {0: "local shared = 10\nfunction Decompiler.bump() shared = shared + 1 end\n",
                                    1: "function Decompiler.read() return shared end\n",
                                    13: "Decompiler.bump()\nprint(Decompiler.read())\n"}, "equivalent")
sections("rev_earlier_module_global", "R2", {
    0: "function Decompiler.before() return shared end\n",
    1: "local shared = 10\nfunction Decompiler.bump() shared = shared + 1 end\n",
    2: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.before(), Decompiler.read())\n"}, "reject")
sections("rev_same_module_global", "R2", {
    0: "function Decompiler.before() return shared end\nlocal shared = 10\n"
       "function Decompiler.bump() shared = shared + 1 end\n",
    1: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.before(), Decompiler.read())\n"}, "reject")
sections("rev_same_module_shadow", "R2", {
    0: "local shared = 4\nfunction Decompiler.before() return shared end\nlocal shared = 10\n"
       "function Decompiler.bump() shared = shared + 1 end\n",
    1: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.before(), Decompiler.read())\n"}, "reject")
sections("r2_same_module_global_nested", "R2", {
    0: "function Decompiler.before() return function() return shared end end\nlocal shared = 10\n"
       "function Decompiler.bump() shared += 1 end\n",
    1: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.before()(), Decompiler.read())\n"}, "reject")
sections("r2_global_in_initializer", "R2", {
    0: "local shared = shared or 10\nfunction Decompiler.bump() shared += 1 end\n",
    1: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.read())\n"}, "reject")
sections("r2_earlier_module_declares", "R2", {
    0: "local shared = 4\nfunction Decompiler.before() return shared end\n",
    1: "local shared = 10\nfunction Decompiler.bump() shared += 1 end\n",
    2: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.before(), Decompiler.read())\n"}, "reject")
sections("r2_later_module_redeclares", "R2", {
    0: "local shared = 10\nfunction Decompiler.bump() shared += 1 end\n",
    1: "function Decompiler.read() return shared end\n",
    2: "local shared = 'other'\nfunction Decompiler.read2() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.read(), Decompiler.read2())\n"}, "equivalent")
sections("r2_do_block_same_name_before", "R2", {
    0: "do local shared = 4 function Decompiler.before() return shared end end\nlocal shared = 10\n"
       "function Decompiler.bump() shared += 1 end\n",
    1: "function Decompiler.read() return shared end\n",
    13: "Decompiler.bump()\nprint(Decompiler.before(), Decompiler.read())\n"}, "equivalent")
sections("r2_forward_declaration", "R2", {
    0: "local fwd -- defined later\nfunction Decompiler.call(x) return fwd(x) end\n",
    3: "fwd = function(x) return x * 2 end\n",
    13: "print(Decompiler.call(21))\n"}, "equivalent")
sections("r2_forward_declaration_nil", "R2", {
    0: "local fwd = nil\nfunction Decompiler.call(x) return fwd(x) end\n",
    3: "function fwd(x) return x + 1 end\n",
    13: "print(Decompiler.call(41))\n"}, "equivalent")
sections("r2_two_names_one_line", "R2", {
    0: "local A, B -- both defined later\nfunction Decompiler.call(x) return A(x) + B(x) end\n",
    4: "A = function(x) return x end\nB = function(x) return 2 * x end\n",
    13: "print(Decompiler.call(3))\n"}, "equivalent")
sections("r2_one_hoisted_one_kept", "R2", {
    0: "local A, K -- A defined later, K local\nK = 7\nfunction Decompiler.call(x) return A(x) + K end\n",
    4: "A = function(x) return x end\n",
    13: "print(Decompiler.call(3))\n"}, "equivalent")
sections("r2_several_names_with_values", "R2", {
    0: "local A, B = 1, 2\nfunction Decompiler.bump() A += 1 B += 1 end\n",
    1: "function Decompiler.read() return A + B end\n",
    13: "Decompiler.bump()\nprint(Decompiler.read())\n"}, "reject")
sections("r2_multiline_declaration", "R2", {
    0: "local shared = {\n  v = 1,\n}\nfunction Decompiler.bump() shared = {v = shared.v + 1} end\n",
    1: "function Decompiler.read() return shared.v end\n",
    13: "Decompiler.bump()\nprint(Decompiler.read())\n"}, "reject")
sections("r2_local_function_reassigned", "R2", {
    0: "local function shared() return 1 end\nfunction Decompiler.patch() shared = function() return 2 end end\n",
    1: "function Decompiler.read() return shared() end\n",
    13: "Decompiler.patch()\nprint(Decompiler.read())\n"}, "reject")
sections("r2_cross_write_forward", "R2", {
    0: "local state = 0\nfunction Decompiler.get() return state end\n",
    5: "function Decompiler.set(v) state = v end\n",
    13: "Decompiler.set(9)\nprint(Decompiler.get())\n"}, "equivalent")

# ---- R4: the header line carrying the shared declarations (rev_modsplit R4 + variants) ----
R4_BODIES = {0: "local shared = 10\nfunction Decompiler.bump() shared += 1 end\n",
             1: "function Decompiler.read() return shared end\n",
             13: "Decompiler.bump()\nprint(rawget(getfenv(), 'shared'), Decompiler.read())\n"}
sections("r4_header_trailing_comment", "R4", R4_BODIES, "equivalent",
         header="local Decompiler = {} -- harmless original comment\n")
sections("r4_header_trailing_block_comment", "R4", R4_BODIES, "equivalent",
         header="local Decompiler = {} --[[ a note ]]\n")
sections("r4_header_doc_block_above", "R4", R4_BODIES, "equivalent",
         header="--[[ doc\nlocal Decompiler = {} -- not this one (inside the comment)\n]]\nlocal Decompiler = {}\n")
sections("r4_header_code_after", "R4", R4_BODIES, "reject",
         header="local Decompiler = {} local Other = 1\n")
sections("r4_header_semicolon_after", "R4", R4_BODIES, "reject",
         header="local Decompiler = {};\n")

mods_header_swallowed = [("first", "shared = 10\nfunction Decompiler.bump() shared += 1 end\n"),
                         ("second", "function Decompiler.read() return shared end\nDecompiler.bump()\n"
                                    "print(rawget(getfenv(), 'shared'), Decompiler.read())\n")]
FIXTURES.append({"name": "r4_bundle_refuses_commented_shared", "group": "R4", "kind": "modules",
                 "modules": mods_header_swallowed, "expect": "reject", "const": [], "copy": [],
                 "header": "local Decompiler = {} -- c --[[shared: names several modules assign; see src/README.md]] "
                           "local shared\n"})


def run_tool(args):
    r = subprocess.run([sys.executable] + args, capture_output=True, text=True, timeout=120)
    return r.returncode, "\n".join(l for l in (r.stdout + r.stderr).splitlines() if "Lua VM is being closed" not in l)


def run_env(env, src, O, g):
    """(ok, observable) of src (compiled at O, g) loaded after the environment chunk env (O0 g2) in ONE VM: the
    observable is the repr of src's return values (rev_modsplit R7's harness shape)"""
    import pluau
    e, c = H.compile_src(env, 0, 2), H.compile_src(src, O, g)
    if e[:1] == b"\0" or c[:1] == b"\0":
        return False, "compile error"
    vm = pluau.Lua()
    try:
        vm.load_chunk(e, name="=environment", is_binary_chunk=True)()
        res = vm.load_chunk(c, name="=target", is_binary_chunk=True)()
        # by value: a Luau string is compared by its bytes (its Python repr names a pointer)
        return True, repr(tuple(("str", bytes(v.as_bytes())) if hasattr(v, "as_bytes") else (type(v).__name__, v)
                                for v in res))
    except Exception as ex:  # noqa: BLE001
        return False, f"error {ex}"


def compare(original, bundle_path, env=None):
    out = open(bundle_path).read()
    diffs = []
    for O, g in H.CONFIGS:
        if env is None:
            ok_a, tr_a, _ = H.run_program(original, O, g)
            ok_b, tr_b, _ = H.run_program(out, O, g)
        else:
            ok_a, tr_a = run_env(env, original, O, g)
            ok_b, tr_b = run_env(env, out, O, g)
        if not (ok_a and ok_b and tr_a == tr_b):
            diffs.append(f"O{O}g{g}: unsplit {tr_a!r} bundle {tr_b!r}")
    return diffs


def verifier_rejects_builtin_const_import(work, tools=TOOLS):
    """R7, verifier side: the function-wrapped bundle of r7_library_callback, rewritten the way the pre-R7 bundler
    built it (the importer re-reads `bit32.band` instead of copying the captured value), must FAIL check.py bindings
    (it changes the result: 1 -> 99 at O0/O1)"""
    fx = next(f for f in FIXTURES if f["name"] == "r7_library_callback")
    d = os.path.join(work, "r7_verifier")
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(os.path.join(d, "src"))
    parts = [("header", "chunk", HEADER)] + [(n, "module", t) for n, t in fx["modules"]] + [("footer", "chunk", fx["footer"])]
    for n, k, t in parts:
        open(os.path.join(d, "src", n + ".luau"), "w").write(t)
    open(os.path.join(d, "src", "modules.txt"), "w").write("".join(f"{n} {k}\n" for n, k, _ in parts))
    orig = os.path.join(d, "original.luau")
    open(orig, "w").write("".join(t for _, _, t in parts))
    good, bad = os.path.join(d, "bundle.luau"), os.path.join(d, "old_style.luau")
    rc, txt = run_tool([os.path.join(tools, "bundle.py"), "--src", os.path.join(d, "src"), "--out", good, "--report",
                        os.path.join(d, "bundle.map.json"), "--wrap", "function", "--quiet"])
    if rc:
        return False, f"bundle.py failed rc={rc}: {txt[-200:]}"
    mp = json.load(open(os.path.join(d, "bundle.map.json")))
    text = open(good).read()
    if "local saved = __E.saved " not in text:
        return False, "the bundle does not copy-import `saved` (expected since R7)"
    edited = text.replace("local saved = __E.saved ", "local saved = bit32.band ", 1).encode()
    Path(bad).write_bytes(edited)
    mp["sha256"] = hashlib.sha256(edited).hexdigest()
    for r in mp["modules"]:
        r["imports"] = [x + " (= bit32.band)" if x.startswith("saved<") else x for x in r.get("imports", [])]
    with open(os.path.join(d, "old_style.map.json"), "w") as f:
        json.dump(mp, f)
    diffs = compare(open(orig).read(), bad, fx["env"])
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        ok = check.check_bindings(orig, bad)
    r7 = "R7" in buf.getvalue()
    return (not ok and r7 and bool(diffs)), (f"old-style bundle: {len(diffs)}/9 configs change the result; bindings "
                                            f"{'PASS (WRONG)' if ok else 'FAIL'}{' with the R7 problem' if r7 else ''}")


def run_fixture(fx, work, verbose, tools=TOOLS, wraps=("function", "do", "nested")):
    d = os.path.join(work, fx["name"])
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d)
    src = os.path.join(d, "src")
    if fx["kind"] == "modules":
        os.makedirs(src)
        parts = [("header", "chunk", fx.get("header") or HEADER)] + [(n, "module", t) for n, t in fx["modules"]] + \
                [("footer", "chunk", fx.get("footer") or FOOTER)]
        for n, k, t in parts:
            open(os.path.join(src, n + ".luau"), "w").write(t)
        open(os.path.join(src, "modules.txt"), "w").write("".join(f"{n} {k}\n" for n, k, _ in parts))
        original = "".join(t for _, _, t in parts)
        open(os.path.join(d, "original.luau"), "w").write(original)
    else:
        original = (fx.get("header") or HEADER) + "".join("-" * 40 + "\n-- " + t + "\n" + fx["bodies"].get(i, "")
                                    for i, t in enumerate(SECTIONS)) + FOOTER
        single = os.path.join(d, "original.luau")
        open(single, "w").write(original)
        rc, txt = run_tool([os.path.join(tools, "split.py"), single, "--src", src, "--label", fx["name"],
                            "--map", os.path.join(d, "linemap.tsv")])
        if rc:
            last = txt.strip().splitlines()[-1] if txt.strip() else ""
            refused = "cannot hoist" in txt or "cannot split" in txt
            return refused and fx["expect"] in ("reject", "equivalent_or_reject"), f"split refused: {last[:200]}"
    orig_path = os.path.join(d, "original.luau")
    results = []
    for wrap in wraps:
        out = os.path.join(d, f"bundle_{wrap}.luau")
        rc, txt = run_tool([os.path.join(tools, "bundle.py"), "--src", src, "--out", out, "--report",
                            os.path.join(d, f"bundle_{wrap}.map.json"), "--wrap", wrap, "--quiet"])
        if rc:
            refused = rc == 2 and any(k in txt for k in ("cross-write", "late-write", "reserves", "shared name"))
            good = refused and fx["expect"] in ("reject", "equivalent_or_reject")
            first = txt.strip().splitlines()[0] if txt.strip() else ""
            results.append((good, f"{wrap}: refused rc={rc} {first[:170]}"))
            continue
        if fx["expect"] == "reject":
            results.append((False, f"{wrap}: built, but a refusal was expected"))
            continue
        diffs = compare(original, out, fx.get("env"))
        mp = json.load(open(os.path.join(d, f"bundle_{wrap}.map.json")))
        imps = {x.split("<")[0]: ("(=" in x) for r in mp["modules"] for x in r.get("imports", [])}
        bad_kind = [] if wrap == "nested" else [n for n in fx.get("const", []) if not imps.get(n)] + \
            [n for n in fx.get("copy", []) if n not in imps or imps[n]]  # nested: no imports (lexical access)
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            bind_ok = check.check_bindings(orig_path, out)
        good = not diffs and not bad_kind and bind_ok
        msg = f"{wrap}: 9-config output {'identical' if not diffs else 'DIFFERS ' + diffs[0]}; bindings " \
              f"{'PASS' if bind_ok else 'FAIL'}" + (f"; import kind wrong for {bad_kind}" if bad_kind else "")
        if not bind_ok and verbose:
            msg += "\n      " + buf.getvalue().strip().replace("\n", "\n      ")
        results.append((good, msg))
    return all(g for g, _ in results), " | ".join(m for _, m in results)


R8_HARMLESS = "do (function(...) local ignored = 1 end)(...) end\n"  # original code that looks like a nested prefix
R8_CASES = [  # (name, header, first module text, edited after bundling?) -- rev_modsplit R8 + a first-line variant
    ("body_prefix", HEADER, "local value = 10\n" + R8_HARMLESS, False),
    ("header_prefix", HEADER + R8_HARMLESS, "local value = 10\n", False),
    ("indented_control", HEADER, "local value = 10\n    " + R8_HARMLESS, False),
    ("first_line_prefix", HEADER, R8_HARMLESS + "local value = 10\n", False),
    ("body_prefix_edited", HEADER, "local value = 10\n" + R8_HARMLESS, True),
    ("shifted_control", HEADER, "local value = 10\n    " + R8_HARMLESS, True),
]


def unbundle_roundtrip(work, tools=TOOLS, wraps=("function", "do", "nested")):
    """R8 (rev_modsplit): bundle -> [edit: a line inserted into a module body after bundling] -> unbundle.strip must give
    back exactly the original (edited) concatenation of the modules, also when original code looks like a generated
    prefix. -> [(name, ok, message)]"""
    import importlib.util
    spec = importlib.util.spec_from_file_location("unbundle_under_test", os.path.join(tools, "unbundle.py"))
    ub = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(ub)
    out = []
    for name, header, first, edited in R8_CASES:
        msgs, good = [], True
        for wrap in wraps:
            d = os.path.join(work, f"r8_{name}_{wrap}")
            shutil.rmtree(d, ignore_errors=True)
            os.makedirs(os.path.join(d, "src"))
            parts = [("header", "chunk", header), ("first", "module", first),
                     ("second", "module", "function Decompiler.read() return value end\n"),
                     ("footer", "chunk", "print(Decompiler.read())\nreturn Decompiler\n")]
            for n, k, t in parts:
                open(os.path.join(d, "src", n + ".luau"), "w").write(t)
            open(os.path.join(d, "src", "modules.txt"), "w").write("".join(f"{n} {k}\n" for n, k, _ in parts))
            original = "".join(t for _, _, t in parts)
            b = os.path.join(d, "bundle.luau")
            rc, txt = run_tool([os.path.join(tools, "bundle.py"), "--src", os.path.join(d, "src"), "--out", b, "--report",
                                os.path.join(d, "bundle.map.json"), "--wrap", wrap, "--quiet"])
            if rc:
                good = False
                msgs.append(f"{wrap}: bundle.py rc={rc} {txt[-120:]}")
                continue
            bundled = open(b).read()
            if edited:
                old = "local value = 10\n"
                original = original.replace(old, old + "local added_after_bundling = 2\n", 1)
                bundled = bundled.replace(old, old + "local added_after_bundling = 2\n", 1)
            try:
                flat = ub.strip(bundled, json.load(open(os.path.join(d, "bundle.map.json"))))
            except SystemExit as e:
                flat = f"<refused: {e}>"
            ok = flat == original
            good &= ok
            msgs.append(f"{wrap}: {'exact' if ok else 'WRONG ' + repr(flat[:90])}")
        out.append((f"r8_{name}", good, " | ".join(msgs)))
    return out


def review_controls():
    import bundle
    import luaubc as L

    with tempfile.TemporaryDirectory() as root, patch.object(check, "HERE", root):
        source = Path(root) / "sample.luau"
        source.write_bytes(b"return 1\r\n")
        mapping = {"sha256": hashlib.sha256(source.read_bytes()).hexdigest()}
        fallback = Path(root) / "out" / "sample.map.json"
        fallback.parent.mkdir()
        fallback.write_text(json.dumps(mapping))
        matched = check.find_map(str(source)) == mapping
        source.write_bytes(b"return 1\n")
        rejected = check.find_map(str(source)) is None
    yield "fallback_map", matched and rejected, f"matched={matched} stale rejected={rejected}"

    base = check.global_names("return source\n")
    moved = check.global_names("\nreturn source, source\n")
    changed = check.global_names("source = typo\n")
    yield "global_names", moved == base and changed - base == {("source", "w"), ("typo", "r")}, str(changed)

    def example(first, second, wrap):
        parts = [("header", "chunk", "local Decompiler = {} local shared\n"),
                 ("first", "module", first), ("second", "module", second), ("footer", "chunk", FOOTER)]
        modules = [dict(name=n, kind=k, text=t) for n, k, t in parts]
        assert not bundle.analyze(modules)
        text, rows = bundle.emit(modules, wrap)
        return "".join(t for _, _, t in parts), text, rows

    _, text, rows = example("local x, y, z = 1, 2, 3\nDecompiler.x = x + y + z\n",
                            "local w = 4\nDecompiler.w = w\n", "do")
    peaks = bundle.module_peaks(text, rows, wrap="do")
    counts = [(peaks[m]["peak_locals"], peaks[m]["with_shared"]) for m in ("first", "second")]
    yield "r3_scopes", counts == [(3, 6), (1, 4)] and peaks["(bundle main chunk)"]["peak_locals"] == 6, str(counts)

    rsd, flagged = check.copy_dispersion([1] * 46 + [1.1] * 2, sample=True)
    yield "r5_robust_dispersion", rsd == 0 and flagged, f"sample {rsd}% flagged={flagged}"

    flat, nested, _ = example("local function plus(x) return x + 1 end\n",
                              "function Decompiler.use(x) return plus(x) end\n", "nested")
    def caller(source):
        chunk = L.Chunk(L.compile(source, 2, 1))
        return check.norm_code(next(p for p in chunk.protos if p.debugname == "use"))[0]
    code = caller(nested)
    yield "r6_cross_module_inlining", code == caller(flat) and not any(op[0] == "CALL" for op in code), str(code)


def main():
    args = sys.argv[1:]
    work = filt = None
    verbose = "--verbose" in args
    if verbose:
        args.remove("--verbose")
    if "--work" in args:
        i = args.index("--work"); work = args[i + 1]; del args[i:i + 2]
    if "--filter" in args:
        i = args.index("--filter"); filt = args[i + 1]; del args[i:i + 2]
    tools = TOOLS
    wraps = ("function", "do", "nested")
    if "--wraps" in args:
        i = args.index("--wraps"); wraps = tuple(args[i + 1].split(",")); del args[i:i + 2]
    if "--tools" in args:
        i = args.index("--tools"); tools = os.path.abspath(args[i + 1]); del args[i:i + 2]
    tmp = None
    if work is None:
        tmp = work = tempfile.mkdtemp(prefix="bundler_tests_")
    os.makedirs(work, exist_ok=True)
    failures = []
    n = 0
    for name, ok, msg in review_controls():
        if filt and filt not in name:
            continue
        n += 1
        print(f"{'PASS' if ok else 'FAIL'} {name}: {msg}")
        if not ok:
            failures.append(name)
    for fx in FIXTURES:
        if filt and filt not in fx["name"]:
            continue
        n += 1
        ok, msg = run_fixture(fx, work, verbose, tools, wraps)
        print(f"{'PASS' if ok else 'FAIL'} [{fx['group']}] {fx['name']} (expect {fx['expect']}): {msg}", flush=True)
        if not ok:
            failures.append(fx["name"])
    for name, ok, msg in unbundle_roundtrip(work, tools, wraps):
        if filt and filt not in name:
            continue
        n += 1
        print(f"{'PASS' if ok else 'FAIL'} [R8] {name} (expect the exact original back from unbundle.strip): {msg}",
              flush=True)
        if not ok:
            failures.append(name)
    if not filt or filt in "r7_verifier":
        n += 1
        ok, msg = verifier_rejects_builtin_const_import(work, tools)
        print(f"{'PASS' if ok else 'FAIL'} [R7] r7_verifier (expect bindings FAIL on an old-style bundle): {msg}",
              flush=True)
        if not ok:
            failures.append("r7_verifier")
    print(f"SUMMARY bundler tests pass {n - len(failures)}/{n} failures={failures}", flush=True)
    if tmp:
        shutil.rmtree(tmp, ignore_errors=True)
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
