# Differential test runs: fuzz_r4

Each range is `start:count`. Runs use `builds/LuauDecompiler_v17_wip.luau`,
`tests/known/v17_wip.txt`, all nine compiler configurations and the normal,
forced and roblox modes. Counts below come from the individual shard summaries.

| Run | Revision | Seeds | Shards | Result |
| --- | --- | --- | --- | --- |
| [50579209676](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50579209676) | `f576888` | `400000:120` | 3 | 3,240/3,240 passed; no bad tests or normal-mode fallbacks. |
| [50585466514](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50585466514) | `b613acd` | `510000:270` | 3 | 7,146/7,290 passed; 144 recompile failures at the 200-local limit in normal and roblox. No bad tests or normal-mode fallbacks. [Reduction](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50585929148) for seed 510011. |
| [50590061798](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50590061798) | `7563dee` | `520000:180` | 2 | 4,752/4,860 passed. Nested exits and numeric cases each passed 540/540; near-limit locals passed 432/540. Six seeds reproduced [#94](https://github.com/oinkskibidi/luau-decompiler/issues/94) in normal and roblox across all configs. No bad tests or normal-mode fallbacks. |
