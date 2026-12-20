# Luau decompiler

A single Luau file that turns Luau bytecode back into readable source. The goal
is behaviourally identical code, not a byte-for-byte reconstruction of the
original text. Use the module with the Luau CLI, through Python's `pluau`, or
as a Roblox ModuleScript. It supports bytecode versions 3–6, types versions
1–3 and automatic detection of client-encoded opcodes (`op * 227 mod 256`).

Start with [v16j stable](builds/LuauDecompiler_v16j_verified.luau). It passed
the November 2, 2026 gate on its frozen suite, not the newer live regressions.
[v16k](builds/LuauDecompiler_v16k_wip.luau) includes subsequent fixes and is
still being tested. [v15d](builds/LuauDecompiler_v15d_verified.luau) is the
previous stable build and historical speed reference. See [build hashes and scope of
verification](builds/BUILDS.md).

## Use a build

In a Luau script next to `builds/`, supply the raw bytecode as a binary string:

```luau
local Decompiler = require("./builds/LuauDecompiler_v16j_verified")
-- In Roblox, require the ModuleScript instance instead.
local source = Decompiler.decompile(bytecode, {
    opcodeKey = nil, -- auto; 227 for client opcodes, false for plain
    strict = false, -- true rejects trailing bytes and ambiguous auto-detection
    disassemble = false, -- true returns an instruction listing instead
    header = true, -- include the comment header
    vectorCtor = "Vector3.new", -- use "vector.create" for the CLI
})
local info = Decompiler.lastInfo
print(info.ms, info.trailingBytes, info.opcodeKey, info.detection)
local listing = Decompiler.disassemble(bytecode)
```

`lastInfo` also includes `warnings`; detection is `explicit`, `plain`,
`roblox` or `ambiguous`. Debug level 2 preserves local and upvalue names.
Without that information the decompiler infers names from context.

For the Python tools, use Python 3.12 and run from the repository root:

```sh
python -m pip install -r requirements.txt
build=builds/LuauDecompiler_v16j_verified.luau
python tests/decompile_r1.py "$build" input.luac output.luau --opts 'header = false'
python tools/decompile_batch.py "$build" inputs/ -o out/ --ext .luac,.bin -j 2
```

The single-file tool reports detection, fallbacks and compilation status.
The batch tool mirrors input paths in `out/` and writes `.lua` files,
`.error.txt` diagnostics and `_summary.csv`. Pass only trusted Luau expressions
to `--opts`. A successful syntax check alone does not prove equivalence.

## Development

1. **Behaviour first.** Preserve evaluation order, side effects, multiple
   returns, closure lifetimes, metamethod order and table allocation effects.
2. **Readability second.** Aim for the likely original source, including
   unusual idioms. Prefer structured control flow over a `_pc` state machine.
3. **Speed third.** Measure on an otherwise idle machine after correctness.

The differential oracle runs the original bytecode and recompiles the recovered
source with the **same** optimization and debug settings in fresh VMs. It
compares traces across nine configurations (O0–2 × g0–2), in normal, forced
dispatch and Roblox encoding modes. The gate also runs generated programs,
historical seeds, malformed-input checks, style assertions, structural stress
tests and a state-machine fallback count.

```sh
cd tests
build=../builds/LuauDecompiler_v16k_wip.luau
python tier_r1.py "$build" smoke --jobs 2
python gate_r1.py "$build" local --jobs 2  # full local gate, considerably slower
```

Pull requests and pushes to `main` run a reduced gate. Use **Actions →
Correctness gate** for a full run and **Speed comparison** for isolated timing.
Speed results are **relative only**. A single process interleaves the base,
an independent A/A copy and candidates on one VM, recording the CPU model
and frozen corpus hash. Use 45 rounds against the v16j anchor for decisions.
After a successful PR gate, a 15-round informational screen compares changed
v16k builds against the PR base. Never compare absolute timings across jobs.
See the [testing guide](docs/TESTING.md) for options and regression examples.

Every bug gets a reduced permanent case in `tests/regress.luau`. Never edit
`*_verified.luau` files. Promote a new build only after the full gate passes.

[MIT license](LICENSE)
