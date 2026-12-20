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
| `fuzz_r3a2` | 102800–117199 | `a27700f47b1f` | [50616977442](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50616977442) | Pending | Pending | Pending |

The first two `fuzz_r3b` batches counted 3,212 and 2,408 normal-mode
state-machine fallbacks, respectively. These are aggregate diagnostics, not per-seed failure keys.
The `fuzz_r3a2` batch reported 525 fallbacks in `large-short-circuit` and
258 in `long-mixture`; all passed the behavioral checks.
