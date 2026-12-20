# Build history

Each file is a standalone Luau module. Status here refers to the exact bytes below.

| Build | Status | SHA-256 |
| --- | --- | --- |
| [LuauDecompiler_v16j_verified.luau](LuauDecompiler_v16j_verified.luau) | **STABLE** | `9f81ae725d84d196fd302d01f187f8ab13675ec63fc59cd3fa4a8dc8bb78296b` |
| [LuauDecompiler_v16k_wip.luau](LuauDecompiler_v16k_wip.luau) | **WORK IN PROGRESS** | `ab49921aa7336cde9d42d9a3afac5fb5df2d7f4eca2f215c940c37bcdeba86ad` |
| [LuauDecompiler_v15d_verified.luau](LuauDecompiler_v15d_verified.luau) | Previous stable; speed reference | `8b13a475279f6e5b49aa5abe34b9a8a1ebfe7c0c0ff3d5f5b34c59103cc3d817` |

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
cases S014 onward). It has not passed a full gate yet; the first CI runs will
establish its baseline.
