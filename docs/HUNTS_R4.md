# Differential test runs: fuzz_r4

Each range is `start:count`. Runs use `builds/LuauDecompiler_v17_wip.luau`,
`tests/known/v17_wip.txt`, all nine compiler configurations and the normal,
forced and roblox modes. Counts below come from the individual shard summaries.

| Run | Revision | Seeds | Shards | Result |
| --- | --- | --- | --- | --- |
| [50579209676](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50579209676) | `f576888` | `400000:120` | 3 | 3,240/3,240 passed; no bad tests or normal-mode fallbacks. |
