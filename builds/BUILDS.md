# Build history

Each file is a standalone Luau module. Status here refers to the exact bytes below.

| Build | Status | SHA-256 |
| --- | --- | --- |
| [LuauDecompiler_v16j_verified.luau](LuauDecompiler_v16j_verified.luau) | **STABLE** | `9f81ae725d84d196fd302d01f187f8ab13675ec63fc59cd3fa4a8dc8bb78296b` |
| [LuauDecompiler_v17_wip.luau](LuauDecompiler_v17_wip.luau) | **Development**, generated from [src/](../src/) by `python build.py` | `39edde0a642ae5dcc93df325a861f1648e6d153797962c31f22ccaaf3b5b3392` |
| [LuauDecompiler_v16k55.luau](LuauDecompiler_v16k55.luau) | Immutable reference for the module split | `071df2f4433404b696b8d8ceaaf0b0b6118e5f782a7d4a4adba0122aaa014bf6` |
| [LuauDecompiler_v16k_wip.luau](LuauDecompiler_v16k_wip.luau) | Previous development build | `ab49921aa7336cde9d42d9a3afac5fb5df2d7f4eca2f215c940c37bcdeba86ad` |
| [LuauDecompiler_v15d_verified.luau](LuauDecompiler_v15d_verified.luau) | Previous stable; speed reference | `8b13a475279f6e5b49aa5abe34b9a8a1ebfe7c0c0ff3d5f5b34c59103cc3d817` |

## Promotion checklist

- Full strict correctness gate passes without exceptions.
- Relative speed gate against current stable, on the speed corpus.
- [Scaling gate](../docs/TESTING.md#scaling) against current stable.

Correctness is the hard requirement. Speed and scaling are weighed against what a build fixes,
because the priority order is behaviour, then readability, then speed:

- **Speed.** A build that fixes real behaviour or readability bugs may be promoted even if it is
  somewhat slower than stable on the speed corpus. Any slowdown is stated in its build entry with an
  open performance issue to win it back. A slowdown with nothing to show for it is a regression to
  fix before promotion.
- **Hard limits, whatever the build fixes:** nothing unreasonably slower is promoted. On the speed
  corpus, the build may be at most 5% slower than stable (q ≤ 1.05). On any scaling family at its
  largest size, it may be at most 1.5× stable's CPU time. Beyond that, the slowdown must be fixed first.
- **Scaling.** Constant-factor differences on a scaling family are judged like speed. Worse
  *growth* than stable (for example linear becoming quadratic) blocks promotion, unless the family
  is an unusual input shape, the gap is small at realistic sizes, and an open issue tracks it. Such
  a build entry lists each exception.
- The lead orchestrator makes and records these calls in the build entry. A known wrong-value bug
  doesn't count as fixed just because the gate passes, so the open behaviour bugs are reviewed
  before every promotion.

## v16j · Full gate PASS, 2026-11-02

Gate `v16j3` used the [247-case snapshot](../tests/frozen/v16j3_suite).
The suite passed 2,223/2,223 checks in **each** of normal, forced and roblox.
All 38 historical seeds passed, as did all four fuzz ranges:

| Generator | Seeds (inclusive) | Checks |
| --- | --- | ---: |
| fuzz_r1 | 12000–12599 | 16,200 |
| fuzz_r2 | 4000–4399 | 10,800 |
| fuzz_r3b | 1000–1149 | 4,050 |
| fuzz_r3a2 | 2000–2199 | 5,400 |

No truncations were accepted in 1,008,928 trials; 22,230 corruptions caused no crashes.
Style passed 196/196 and stress 370/370. State-machine fallback: zero on the suite,
0.37% of fuzz_r1 decompilations. Newer regressions cover bugs discovered **after**
this gate, so v16j is expected to fail parts of the live suite. To reproduce from the repository root:

```sh
python tests/gate_r1.py builds/LuauDecompiler_v16j_verified.luau v16j3 \
  --frozen tests/frozen/v16j3_suite --fuzz1 12000:600 --fuzz2 4000:400 \
  --fuzz3b 1000:150 --fuzz3a2 2000:200 --fb
```

## v16k · Installed 2026-11-04

v16j plus fixes merged since that gate (regressions R069 onward and style
cases S014 onward). Superseded by the modular v17 development build.
