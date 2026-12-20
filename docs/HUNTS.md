# v17 WIP generator hunts

Ranges are inclusive. Each hunt runs all nine compiler configurations in
`normal`, `forced` and `roblox` modes. New keys exclude `badtest` and
`tests/known/v17_wip.txt` entries. Counts are keys, not distinct bugs.

| Generator | Seeds | Build SHA-256 prefix | Actions run | Checks passed | New keys | Issues filed |
|---|---|---|---|---:|---:|---|
| `fuzz_r1` | 100000–107999 | `39edde0a642a` | [50579101726](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50579101726) | 216,000 | 0 | None |
