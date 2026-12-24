# v17 WIP differential test batches

Seed ranges are inclusive. Each batch runs all nine compiler configurations in
`normal`, `forced` and `roblox` modes. New keys exclude `badtest` and
`tests/known/v17_wip.txt` entries. Counts are keys, not distinct bugs.
For earlier `fuzz_r4` coverage, see [the initial test runs](HUNTS_R4.md).

| Generator | Seeds | Build SHA-256 prefix | Actions run | Checks passed | New keys | Issues filed |
|---|---|---|---|---:|---:|---|
| `fuzz_r1` | 100000–107999 | `39edde0a642a` | [50579101726](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50579101726) | 216,000 | 0 | None |
| `fuzz_r2` | 100000–103599 | `5dcf52c46672` | [50584420768](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50584420768) | 97,065 | 0 | None |
| `fuzz_r3b` | 100000–103999 | `de09d6b2bc6f` | [50585742464](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50585742464) | 107,973 | 0 | None |
| `fuzz_r3a2` | 100000–102799 | `b4ec9725ab8f` | [50598193467](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50598193467) | 75,600 | 0 | None |
| `fuzz_r4` | 100000–115999 | `b4ec9725ab8f` | [50599144606](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50599144606) | 432,000 | 0 | None |
| `fuzz_r2` | 103600–116399 | `e93a58e40a6b` | [50604263560](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50604263560) | 345,330 | 0 | None |
| `fuzz_r3b` | 104000–106799 | `e93a58e40a6b` | [50613815382](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50613815382) | 75,600 | 0 | None |
| `fuzz_r3a2` | 102800–117199 | `a27700f47b1f` | [50616977442](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50616977442) | 388,800 | 0 | None |
| `fuzz_r4` | 116000–155999 | `9ffef76cc6de` | [50630146278](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50630146278) | 1,080,000 | 0 | None |
| `fuzz_r2` | 116400–129199 | `fd611a7512a0` | [50646373794](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50646373794) | 345,249 | 0 | None |
| `fuzz_r4` | 530000–544399 | `14e62d0590c7` | [50652591855](https://github.com/oinksmodels/luau-decompiler/actions/runs/50652591855) | 388,800 | 0 | None |
| `fuzz_r3a2` | 117200–128399 | `1304493bad6f` | [50660514312](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50660514312) | 302,400 | 0 | None |
| `fuzz_r6` | 0–1999 | `09f9625e9c76` | [50666830265](https://github.com/oinksmodels/luau-decompiler/actions/runs/50666830265) | 54,000 | 0 | None |
| `fuzz_r6` | 0–1999 | `f064e536afa0` | [50668435444](https://github.com/oinksmodels/luau-decompiler/actions/runs/50668435444) | 54,000 | 0 | None |
| `fuzz_r7` | 0–1999 | `f15a56f95156` | [50690316910](https://github.com/oinksmodels/luau-decompiler/actions/runs/50690316910) | 54,000 | 0 | None |

The second `fuzz_r6` run reused the seed range after extending all five
families, including literal boundaries and delayed iterator captures.

The third `fuzz_r2` batch counted 3 normal-mode state-machine fallbacks.
The first two `fuzz_r3b` batches counted 3,212 and 2,408, respectively.
These are aggregate diagnostics, not per-seed failure keys.
The first two `fuzz_r3a2` batches reported 525 and 2,700 fallbacks in
`large-short-circuit` and 258 and 1,425 in `long-mixture`, respectively.
All passed the behavioral checks.
