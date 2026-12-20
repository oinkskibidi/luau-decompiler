# Where v17 lost speed: k16 → k55 bisection

v17_wip is output-identical to k55 and measured **6.7% slower than stable v16j** (run 50574038179). This page tracks which step of the k16→k55 development chain caused it.

- Method: `speed.yml`, 45 interleaved rounds on the 536-chunk corpus.
- Each row compares that snapshot to the same anchor, `v16k_wip` (`ab49921a`), not to the row before.
- **q** = candidate time / √(base × copy). Above 1.0 is slower.
- All snapshots matched their delivery SHA-256 pins.

## Chain (run [50581843948](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50581843948), A/A 0.9995 [0.9955, 1.0023], valid)

| Build | Median q vs v16k_wip | 95% bootstrap CI | Step vs previous row |
|---|---|---|---|
| k20 | 1.0044 | 1.0008–1.0057 | +0.4% |
| k24 | 1.0069 | 1.0048–1.0105 | +0.2% |
| k28 | 1.0086 | 1.0059–1.0137 | +0.2% |
| k32 | 1.0226 | 1.0210–1.0279 | +1.4% |
| **k36** | **1.1171** | 1.1136–1.1214 | **+9.2%** (largest) |
| k40 | 1.1197 | 1.1171–1.1221 | +0.2% |
| **k44** | **1.1710** | 1.1686–1.1731 | **+4.6%** (second) |
| k48 | 1.1700 | 1.1647–1.1722 | −0.1% |
| k52 | 1.1760 | 1.1707–1.1805 | +0.5% |
| k55 | 1.1771 | 1.1748–1.1806 | +0.1% |

## Narrowing the largest step

| Run | Base | Candidate | A/A | q [95% CI] | Finding |
|---|---|---|---|---|---|
| [50584254072](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50584254072) | k34 | k35 | 1.0023 [0.9995, 1.0057] | **1.1247** [1.1108, 1.1358] | k35 introduced the backward `harmlessAt` scan, which calls `writesOf` inside `decompileOnce` |

## Narrowing the second step (k40 → k44)

Run [50585767870](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50585767870), each row vs k40, 45 rounds, A/A valid.

| Build | q vs k40 [95% CI] |
|---|---|
| k41 | 0.9996 |
| k42 | 0.9981 |
| k43 | 1.0074 |
| **k44** | **1.0449** [1.0433, 1.0492] |

The cost is k44's fix-f change, which matches the profile (`Printer.expr`, `fixfInit`, `fixfResolve`). An optimization is in progress.

## Fixes

- **#93**: indexes register writes for long `harmlessAt` scans.
  - Speed: q **0.9333** [0.9261, 0.9402] vs v17 ([run 50581826050](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50581826050)), about 6.7% faster.
  - Equivalence: 70,980 decompilations, 0 diffs ([run 50584263849](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50584263849)).
- **Next target:** k44's fix-f step (+4.5% vs k40), in progress.
- **Merged:** #93 merged to main as `fcd05c3` (2026-12-20 05:34 UTC).

## Main vs stable after #93

Run [50586651318](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50586651318): 45 rounds, Xeon Platinum 8573C, A/A 1.0009 [0.9995, 1.0032], valid.

| Build | q vs stable v16j [95% CI] |
|---|---|
| v17 before #93 (`d3b1258`) | 1.0766 [1.0743, 1.0804], 7.7% slower |
| **v17 after #93 (`fcd05c3`)** | **1.0135** [1.0097, 1.0148], 1.35% slower |

#93 closed about 80% of the gap. The k44 fix-f work targets most of the remaining 1.35%.

## Gap closed (2026-12-20 10:45 UTC)

Run [50614074114](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50614074114): 45 rounds, A/A 0.9972 [0.9943, 1.0013], valid.

| Build | q vs stable v16j [95% CI] |
|---|---|
| **v17 at `d28d029`** | **0.9962** [0.9953, 0.9990], **0.38% faster than stable** |

What closed it, all output-identical except the targeted fixes:
- #93: harmlessAt register-write index.
- #91: bounded def-use work, CB.
- #109: value-region suffix reuse, DV.
- #103: scope wrapping, DE.
- #110: mixed constructor fields.

v17 is no longer slower than stable on the corpus.

Re-check after the next merges (run [50617333636](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50617333636), 45 rounds, A/A 0.9986 [0.9950, 1.0009]); all q values are vs stable v16j, measured in one process:

| main | q vs v16j |
|---|---|
| `d28d029` | 0.9895 |
| + #83 DY | 0.9916 |
| + #112 nested calls | 0.9927 |
| + #80 DJ (`103fb37`) | 0.9927 [0.9913, 0.9952] |

Correctness fixes landing on top keep v17 faster than stable. Promotion still requires a full strict gate with no known-failure exceptions (81 fallback keys remain, #58/#86) and the scaling gate.

## Hardware check and k63 (2026-12-20 14:20 UTC)

A 90-round rerun of the post-#111 measurement (run [50633434618](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50633434618), Intel Xeon 6975P-C, A/A 0.9991 [0.9963, 1.0011], valid):

| main | q vs stable v16j [95% CI] |
|---|---|
| `1f2116c` (+ #111) | 1.0019 [0.9994, 1.0054] |
| `c7cbfd4` (+ #85) | 1.0025 [1.0009, 1.0038] |

The same `c7cbfd4` build measured 0.9934 on an AMD EPYC 7763 runner ([50619161552](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50619161552)). So before k63, v17 was at parity with stable, within about ±0.5% depending on the runner CPU, rather than clearly faster. #111 did not move the median.

k63 (#124, merged as `788b1c8`) removes the redundant per-chunk purity table, its write scan and the harmlessAt index:

| Build | q [95% CI] | Run |
|---|---|---|
| `d9854ae` (k63) vs `1f2116c` | **0.9630** [0.9614, 0.9656], A/A 0.9992 [0.9974, 1.0022] | [50630614725](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50630614725) |

That is about 3.7% faster than the previous main.

## main after k63/DG/DK vs stable

Run [50648467509](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50648467509): 60 interleaved rounds, Intel Xeon 6975P-C, A/A 1.0012 [0.9985, 1.0018], valid.

| main | q vs stable v16j [95% CI] |
|---|---|
| `1f2116c` (before k63) | 1.0046 [1.0018, 1.0074] |
| **`10ef113` (after k63/DG/DK)** | **0.9682** [0.9661, 0.9703] |

On the same 536 chunks, `10ef113` took 3.18% less CPU time than stable.
