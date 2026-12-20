"""harness_ck.py harness BUILD FILE [ARGS..] [--modules DIR]
Run harness_r3 with a fresh module environment for each original and recompiled chunk.

DIR (default: FILE without .luau + ".modules") holds NAME.luau files; `require("NAME")` in a test program runs that
module once per program run (cached; a nil result is cached as true) and returns its result. A module is the PROGRAM's
own code that the decompiler never sees (it decompiles only the main chunk): it runs in its own environment (globals
through _G), shares the library tables with the main chunk (`math.floor = f` replaces the builtin for everyone), and
`getfenv(2)` at its top level is the requiring chunk's environment (as for a C `require`), so `getfenv(2).math = t`
rebinds `math` for the requiring chunk only. Modules are compiled once at O1 g1 (they are not decompiled; their level
does not matter). The real `require` of this host raises "require is not supported in this context".
DIR/_init.luau, if present, is another script of the program that runs before the test program (its globals
go to _G explicitly): a function value from another chunk that the program calls without naming `require`.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import harness_r3 as H

ANCHOR = "    local env = setmetatable({ print = __print }, { __index = _G })\n"
REQUIRE = """    if modules then
        local cache = {}
        local function require(name)
            local m = cache[name]
            if m == nil then
                local f = modules[name]
                if f == nil then
                    error("module not found: " .. tostring(name), 2)
                end
                setfenv(f, setmetatable({}, { __index = _G }))
                m = f()
                if m == nil then
                    m = true
                end
                cache[name] = m
            end
            return m
        end
        setfenv(require, env) -- level 2 seen from a module's top level: its environment is the requiring chunk's
        env.require = require
        -- _init.luau (if present): ANOTHER script of the program, run first (its globals go to _G explicitly), e.g. a
        -- hook the program calls without naming `require`
        local init = modules._init
        if init then
            setfenv(init, setmetatable({}, { __index = _G }))
            init()
        end
    end
"""
assert H.PRELUDE.count(ANCHOR) == 1 and H.PRELUDE.count("return function(chunk)\n") == 1
PRELUDE_CK = H.PRELUDE.replace(ANCHOR, ANCHOR + REQUIRE).replace("return function(chunk)\n",
                                                                  "return function(chunk, modules)\n")
MODULES = {}  # name -> bytecode


def run_bytecode_ck(bc):
    """harness_r3.run_bytecode + the modules of MODULES for `require`"""
    if bc[:1] == b"\x00":
        return False, "COMPILE ERROR: " + bc[1:].decode(errors="replace")
    L = H._new_vm()
    try:
        runner = L.load_chunk(PRELUDE_CK, name="=prelude")()[0]
        chunk = L.load_chunk(bc, name="=t", is_binary_chunk=True)
        mods = L.create_table()
        for name, mbc in MODULES.items():
            mods.set(name, L.load_chunk(mbc, name="=" + name, is_binary_chunk=True))
        th = L.create_thread(runner)
        res = th.resume(chunk, mods)
        if str(th.status).endswith("Resumable") or not res:
            return False, "TIMEOUT"
        r = res[0]
        return True, (r.as_bytes().decode(errors="replace") if hasattr(r, "as_bytes") else str(r))
    except Exception as e:
        return False, "HARNESS: " + str(e)[:300]


def load_modules(moddir):
    MODULES.clear()
    for path in sorted(Path(moddir).glob("*.luau")):
        bc = H.compile_src(path.read_text(), 1, 1)
        if bc[:1] == b"\x00":
            sys.exit(f"module {path.name}: compile error {bc[1:].decode(errors='replace')}")
        MODULES[path.stem] = bc
    if not MODULES:
        sys.exit(f"no fixture modules in {moddir}")


def main():
    args = sys.argv[1:]
    if len(args) < 3 or args.pop(0) != "harness":
        sys.exit(__doc__)
    moddir = Path(args[1]).with_suffix(".modules")
    if "--modules" in args:
        i = args.index("--modules")
        moddir = Path(args[i + 1])
        del args[i:i + 2]
    load_modules(moddir)
    if Path(args[1]).name == "regress_modules.luau":
        # Missing fixtures could otherwise produce identical errors on both sides.
        required = {"_init", "ck_env", "ck_env_tostring", "ck_env_tostring2", "ck_floor2", "ck_floor100",
                    "ck_plain", "clg_bitstr", "clg_bump", "clg_ceilcount", "clg_envcount", "clg_lazy", "clg_mixed"}
        missing = required - MODULES.keys()
        if missing:
            sys.exit("missing fixtures: " + ", ".join(sorted(missing)))
    print(f"# harness_ck modules={moddir} ({', '.join(sorted(MODULES))})", flush=True)
    H.run_bytecode = run_bytecode_ck
    sys.argv = ["harness_r3.py"] + args
    H.main()


if __name__ == "__main__":
    main()
