# Decompiler modules

`builds/LuauDecompiler_v16k55.luau` is the immutable single-file reference.
The source for `builds/LuauDecompiler_v17_wip.luau` is `src/`. Install
`requirements.txt` and run these commands from the repository root:

```sh
python build.py
python bundle/tests/run_tests.py
git diff -- src builds/LuauDecompiler_v17_wip.luau
```

Commit source and regenerated build together. Never edit the bundle by
hand. The adjacent generated `.map.json` is ignored; regenerate it to see
line ranges, wrapper prefixes, earlier bindings used and compiler budgets.

## Layout and scope

`src/modules.txt` sets execution order. The `header` and `footer` are
chunks in the outer scope: the former declares `Decompiler` and shared
locals, the latter returns `Decompiler`. The 15 modules between them are:

| Modules in order | Responsibility |
| --- | --- |
| `bytecode`, `analysis`, `expr` | Decode bytecode, classify instructions and construct expressions |
| `lifter`, `evalorder`, `boolsimp` | Lift instructions, verify evaluation order and simplify conditions |
| `valueregions`, `deinline`, `blocks`, `structurer` | Recover values, temporaries, blocks and structured flow |
| `naming`, `funcctx`, `printer` | Choose names, track function context and print source |
| `driver`, `dispatch` | Coordinate decompilation and provide fallback control flow |

These are source fragments, not `require` targets. `do (function(...) `
opens a wrapper on each module's first line **inside the preceding wrapper**.
All wrappers close on the footer's first line. The bundle line number is
the module start plus the within-module line number minus one. Keep the
section heading comments for the splitter; never interleave a chunk with
the wrapped modules.

* Earlier module locals are lexical upvalues, not copies. No import/export
  tables are emitted. This preserves compiler visibility for O2 inlining,
  constant folding and builtin fast calls. A later declaration is not
  visible earlier: an unbound reference there is global. `__E` is reserved.
* Do not assign a local declared by another module (**cross-write**), or
  let a closure at any depth write a module local used by a later module
  (**late-write**). The bundler rejects both. Mutating a table field does
  not reassign its binding.
* Put shared mutable state and forward declarations on the shared-local
  line in `header.luau` before trailing comments. Keep initialization at
  its original execution point, without a shadowing `local`. The initial
  split hoists `ASSIGNS_LOCAL`, `CLOSURE_WRITTEN`, `CUR_BLOCK`, `DI_CHUNK`,
  `ENV_DYNAMIC`, `MENTIONS_REG`, `REF_CAPTURED`, `REJOIN_CTORS`,
  `encodedHashSize`, `parseAuto` and `simplify`. The splitter verifies
  declaration identity, refusing ambiguous shadowing or global capture.
* Each module has its own function budget. `build.py` reports peak live
  locals, registers and upvalues at O0g2, warning **above** 180/200,
  230/255 and 180/200 respectively. A wrapper can capture names needed by
  any descendant. Header and footer share the main chunk's budget.
  `--wrap function` (sibling wrappers with copies) and `--wrap do` (one
  shared budget) are test alternatives only. Do not ship either.

## Port a single-file patch

Use the exact **unsplit** base that produced the diff. The tool patches
a copy, splits both sides again, and emits paths relative to this repo.
Use a fresh disposable `--work` directory; the tool replaces its contents.

```sh
mkdir -p .scratch
python bundle/port.py fix.diff --base builds/LuauDecompiler_v16k55.luau \
  --work .scratch/port --out .scratch/modules.diff
git apply --check .scratch/modules.diff
git apply .scratch/modules.diff
python build.py
```

Review overlapping changes rather than overwriting newer modules. For a
legacy edited **bundle** instead, use `python bundle/unbundle.py EDITED.luau
--map ORIGINAL.map.json --src .scratch/recovered` and review the recovered
fragments. The reverse tool identifies wrappers by compiler ancestry and a
common closing line, not by the first matching text. `bundle/drift_check.py
diff fix.diff --base BASE.luau` lists affected modules and functions.

## Reproducing the migration

`python bundle/split.py builds/LuauDecompiler_v16k55.luau --label v16k55
--src .scratch/raw` reproduces the raw split, before the separate callback
cache change. Do not rerun the splitter over live `src/`. `check.py` takes
the reference path, bundle path and a check: `globals`, `global-names`, `bindings`, `load`,
`codegen` or `outputs`. `bindings` needs the map. See
[testing](TESTING.md#modular-build-and-identity-checks-root) for the switch proof.

### Callback sharing

Luau can share callbacks that capture immutable chunk locals. Moving those
locals inside wrappers can change `DUPCLOSURE` to `NEWCLOSURE`. The separate
`closure_fix.py` patch lazily stores ten callbacks in module locals without
moving lines. It checks each captured binding is an unwritten chunk local
in the patched flat build. Do not turn a cached callback into one capturing
per-call state. The cache preserves reuse, **not literal opcode identity**:
the first call can still execute `NEWCLOSURE`.

```sh
ref=builds/LuauDecompiler_v16k55.luau
new=builds/LuauDecompiler_v17_wip.luau
python bundle/check.py "$ref" "$new" codegen --closure-fix
```

This migration-only check prints direct deltas, reconstructs the proven
patch and nested split from the reference, requires the exact resulting
bytes, then compares codegen with the patched flat file. Plain `codegen`
against unpatched K55 rejects the cache instructions by design. The
comparison excludes the main chunk, normalizes upvalue indices and reports
capture-kind differences separately. At both g0 and g1:

| Reference vs cached bundle | O0 identical | O1 identical | O2 identical |
| --- | ---: | ---: | ---: |
| K55 | 505/513 | 505/513 | 497/513 |
| K55 with the cache patch only | 514/514 | 508/514 | 507/514 |

The eight edited functions are `fmtString`, `lateCopyHazard`, `diKey2Of`,
`deinline`, `buildBlocks`, `rejoinCtors`, `moveDispatchCtors` and
`dispatchBody`. The extra functions are 15 wrappers and the `fmtString`
cache initializer. At O2, `fmtConst`, `interp`, `expr` and the anonymous
function at line 17579 no longer inline `fmtString`; `walk`, `fixExpr` and
`fixStmt` call the cached helpers rather than inlining them. `liftBlock`
forwards a variable result count from `findOrderViolations` instead of a
statically inferred single result. With the same caches on both sides,
the remaining differences are first-use closure creation in the anonymous
initializer, `lateCopyHazard`, `diKey2Of`, `deinline`, `moveDispatchCtors`,
`dispatchBody` and, at O2, `fmtString`. None of these comparisons measures CPU.
