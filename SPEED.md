# Speed results

Every speed comparison of luau-decompiler builds is published here: newest at the bottom, raw output in [`runs/`](runs/).
This branch only stores results; the code is on [`main`](https://github.com/oinkskibidi/luau-decompiler/tree/main).

Also here: [BISECTION.md](BISECTION.md), which tracks where v17 lost speed vs stable (k16→k55 chain).
Scaling (growth-rate) results: [SCALING-first-run.md](SCALING-first-run.md).

## How to read it

Speed is **relative only**. Each run times the base build, an identical **A/A copy** of the base, and each candidate,
interleaved in one process on one 4-vCPU GitHub runner (`tests/cpugate_r1.py`, 45 rounds unless noted). The corpus
is the same every time: 536 chunks, sha256 `a5063022…` (frozen v16j3 suite plus 40 fuzz programs).

- **q** = candidate time / √(base × copy). Below 1.0 is faster, above 1.0 is slower. Brackets are the 95% bootstrap CI.
- The A/A row checks the measurement itself; it is valid when its CI includes 1.0.
- Budget: a correctness fix may cost up to q 1.010. A performance change must improve.
  Different runs use different CPU models, so compare q values, never absolute times.

## Results

| Run (UTC) | Base (sha256) | Candidate (sha256) | A/A copy/base | Candidate q [95% CI] | Verdict | CPU |
|---|---|---|---|---|---|---|
| [50574038179](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50574038179) 2026-12-20 03:09 | v16j stable `9f81ae72` | v15d stable-old `8b13a475` | 0.9995 [0.9974, 1.0018] | 1.0408 [1.0354, 1.0447] | 4.1% slower than v16j | Xeon 6975P-C |
| ″ | ″ | v16k_wip `ab49921a` | ″ | 0.9063 [0.9050, 0.9076] | 9.4% faster than v16j | ″ |
| ″ | ″ | k55 `071df2f4` | ″ | 1.0675 [1.0656, 1.0698] | 6.8% slower than v16j | ″ |
| ″ | ″ | v17_wip (module split) `39edde0a` | ″ | 1.0673 [1.0658, 1.0691] | 6.7% slower than v16j | ″ |
| [50574042341](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50574042341) 03:09 | k55 `071df2f4` | v17_wip (module split) `39edde0a` | 1.0017 [0.9925, 1.0075] | 0.9967 [0.9917, 1.0032] | neutral: split costs nothing | EPYC 9V45 |
| [50574975305](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50574975305) 03:19 | v17_wip `39edde0a` | DP fix #72 `5dcf52c4` | 1.0028 [0.9962, 1.0044] | 1.0002 [0.9978, 1.0038] | neutral | EPYC 9V74 |
| [50574981306](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50574981306) 03:19 | v17_wip `39edde0a` | DW fix #67 `a3a4f976` | 0.9996 [0.9986, 1.0007] | 1.0003 [0.9979, 1.0011] | neutral | Xeon Platinum 8573C |
| [50575034822](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50575034822) 03:20 | v17_wip `39edde0a` | DG fix, first version (~744 lines) `a0b556c8` | 0.9991 [0.9954, 1.0017] | 1.0041 [1.0012, 1.0054] | +0.4%, within budget (superseded) | EPYC 7763 |
| [50577928973](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50577928973) 03:53 | v17_wip `39edde0a` | DG fix #75, narrowed (~50 lines) `f84c0762` | 0.9983 [0.9953, 1.0000] | 0.9987 [0.9969, 1.0004] | neutral | Xeon 6975P-C |
| [50579260796](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50579260796) 04:09 | v17_wip `39edde0a` | DU perf fix (#48) `5186eaf8` | 0.9963 [0.9946, 1.0013] | 1.0014 [0.9969, 1.0027] | neutral on corpus; 6.9–47.6× faster on deep nesting ([scaling](runs/50579260796_scaling.txt)) | Xeon 6975P-C |
| [50579261903](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50579261903) 04:09 | v17_wip `39edde0a` | CB perf fix (#11) `f82cc102` | 0.9997 [0.9983, 1.0012] | 1.0049 [1.0037, 1.0073] | +0.5% on corpus (within budget); 1.7–7.7× faster on long update chains ([scaling](runs/50579261903_scaling.txt)) | EPYC 7763 |
| [50581601937](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50581601937) 2026-12-20 04:37 (5 rounds, [raw](runs/50581601937.txt)) | `main:builds/LuauDecompiler_v16j_verified.luau` @ `b60027c3e5c07f88d6ee7711054664fdaa2ccebb` (sha256 `9f81ae725d84`) | `builds/LuauDecompiler_v16j_verified.luau` @ `17b332250a218835db8b1fd3e7ee1fda549990cc` (sha256 `9f81ae725d84`) | 1.0055 [0.9896, 1.0183] | 1.0003 [0.9952, 1.0070] | no measurable regression | INTEL(R) XEON(R) PLATINUM 8573C |
| [50583079024](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50583079024) 2026-12-20 04:55 (5 rounds, [raw](runs/50583079024.txt)) | `main:builds/LuauDecompiler_v16j_verified.luau` @ `d3b12583e86336da9b455bb34211f915e4538f16` (sha256 `9f81ae725d84`) | `builds/LuauDecompiler_v16j_verified.luau` @ `fe6541e7fe846ac0b2aca0b30822ec12e964a2c3` (sha256 `9f81ae725d84`) | 1.0016 [0.9983, 1.0155] | 0.9996 [0.9983, 1.0083] | no measurable regression | AMD EPYC 9V74 80-Core Processor |
| [50583080710](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50583080710) 2026-12-20 05:00 (45 rounds, [raw](runs/50583080710.txt)) | `d3b12583e86336da9b455bb34211f915e4538f16:builds/LuauDecompiler_v17_wip.luau` @ `d3b12583e86336da9b455bb34211f915e4538f16` (sha256 `5dcf52c46672`) | `714b00a2ce32b28d906f627eb221a22a3a6f663c:builds/LuauDecompiler_v17_wip.luau` @ `714b00a2ce32b28d906f627eb221a22a3a6f663c` (sha256 `879cd980abad`) | 0.9969 [0.9940, 1.0012] | 0.9970 [0.9938, 1.0005] | no measurable regression | Intel(R) Xeon(R) 6975P-C |
| [50583082410](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50583082410) 2026-12-20 05:01 (45 rounds, [raw](runs/50583082410.txt)) | `03eaf66782f71a1789ea1e8a6be0ccb6c8145deb:builds/LuauDecompiler_v17_wip.luau` @ `03eaf66782f71a1789ea1e8a6be0ccb6c8145deb` (sha256 `5dcf52c46672`) | `46ace9b9c8fca8dda7b8763f2631390b9631fdce:builds/LuauDecompiler_v17_wip.luau` @ `46ace9b9c8fca8dda7b8763f2631390b9631fdce` (sha256 `4ce20d828fda`) | 0.9963 [0.9872, 1.0016] | 0.9961 [0.9890, 1.0015] | no measurable regression | AMD EPYC 9V74 80-Core Processor |
| [50584451109](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50584451109) 2026-12-20 05:17 (45 rounds, [raw](runs/50584451109.txt)) | `d3b12583e86336da9b455bb34211f915e4538f16:builds/LuauDecompiler_v17_wip.luau` @ `d3b12583e86336da9b455bb34211f915e4538f16` (sha256 `5dcf52c46672`) | `builds/LuauDecompiler_v17_wip.luau` @ `92a823b506314e995dc2a931d96f74b13659390f` (sha256 `59dfce4164c5`) | 0.9998 [0.9981, 1.0055] | 1.0063 [1.0024, 1.0083] | measurable regression | AMD EPYC 9V74 80-Core Processor |
| [50586012079](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50586012079) 2026-12-20 05:36 (45 rounds, [raw](runs/50586012079.txt)) | `modsplit:builds/LuauDecompiler_v17_wip.luau` @ `de5f9b74170968fa46343c24c9fe3364781cfa87` (sha256 `39edde0a642a`) | `builds/LuauDecompiler_v17_wip.luau` @ `c568ac645e3f20f66fefeb81db827dcf7fbaa27e` (sha256 `be0a34e21118`) | 1.0022 [1.0009, 1.0054] | 0.9980 [0.9957, 0.9996] | no measurable regression | AMD EPYC 9V74 80-Core Processor |
| [50585767870](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50585767870) 2026-12-20 05:43 (45 rounds, [raw](runs/50585767870.txt)) | `builds/k40.luau` @ `e416fe562014dd6d1bf1f6a5f87173708a05316e` (sha256 `2ea7c75a55d0`) | `builds/k41.luau` @ `e416fe562014dd6d1bf1f6a5f87173708a05316e` (sha256 `796d7fb65099`)<br>`builds/k42.luau` @ `e416fe562014dd6d1bf1f6a5f87173708a05316e` (sha256 `b488efc8bad0`)<br>`builds/k43.luau` @ `e416fe562014dd6d1bf1f6a5f87173708a05316e` (sha256 `0e9bb1791921`)<br>`builds/k44.luau` @ `e416fe562014dd6d1bf1f6a5f87173708a05316e` (sha256 `502149c72a42`) | 0.9981 [0.9948, 1.0014] | 0.9996 [0.9966, 1.0028]<br>0.9981 [0.9957, 1.0018]<br>1.0074 [1.0050, 1.0094]<br>1.0449 [1.0433, 1.0492] | no measurable regression<br>no measurable regression<br>measurable regression<br>measurable regression | AMD EPYC 9V74 80-Core Processor |
| [50586651318](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50586651318) 2026-12-20 05:48 (45 rounds, [raw](runs/50586651318.txt)) | `builds/LuauDecompiler_v16j_verified.luau` @ `fcd05c32681cbbe568c8485d8d6a17665055221f` (sha256 `9f81ae725d84`) | `fcd05c32681cbbe568c8485d8d6a17665055221f:builds/LuauDecompiler_v17_wip.luau` @ `fcd05c32681cbbe568c8485d8d6a17665055221f` (sha256 `095bf1b89fa9`)<br>`d3b12583e86336da9b455bb34211f915e4538f16:builds/LuauDecompiler_v17_wip.luau` @ `d3b12583e86336da9b455bb34211f915e4538f16` (sha256 `5dcf52c46672`) | 1.0009 [0.9995, 1.0032] | 1.0135 [1.0097, 1.0148]<br>1.0766 [1.0743, 1.0804] | measurable regression<br>measurable regression | INTEL(R) XEON(R) PLATINUM 8573C |
