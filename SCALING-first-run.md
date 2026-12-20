# Scaling: first full run of the growth-rate gate

Run [50585483507](https://github.com/oinkskibidi/luau-decompiler/actions/runs/50585483507), 2026-12-20, from the scaling-gate PR #92 (not merged yet). It covers 58 series: 29 input families at O1g2 and O2g0.

Each family doubles the input size; the gate fits the growth exponent **p** to the CPU time at the three largest sizes.
- p = 1 means linear growth; p = 2 means quadratic.
- Each cell shows stable `v16j` → `v17_wip` (main `87386f4`, before #93).

The gate flags a family when v17 grows faster than stable. A family where both builds are superlinear is a long-standing issue, not a new regression, and is tracked separately.

## DU (#48, fixed by #88): depth 32,768

| Config | Paired CPU ratio v17/stable, before #88 → after | p before → after |
|---|---|---|
| O1g2 | 28.00 → 1.23 | 2.05 → 1.08 |
| O2g0 | 45.78 → 1.21 | 2.39 → 1.11 |

## CPU growth exponent per family

| Family | O1g2 stable → v17 | O2g0 stable → v17 | Note |
|---|---|---|---|
| array | 1.093 → 1.092 | 1.106 → 1.103 | |
| cb | 1.858 → 1.760 | 1.872 → 1.805 | #11; fix #91 signed off (8–9× faster at 2,000 updates) |
| closures | 1.623 → 1.125 | 1.733 → **1.835** | **#98**: new relative regression at O2g0 (2.3× stable CPU at n=1024) |
| concat | 1.193 → 1.165 | 1.206 → 1.167 | |
| constants | 1.065 → 1.053 | 1.115 → 1.125 | |
| db | 1.979 → 1.982 | 1.977 → 1.978 | #29 (both builds) |
| de | 2.067 → 2.004 | 2.053 → 2.022 | #32 (both builds) |
| dn | 1.057 → 1.037 | 0.979 → 1.104 | |
| dq | 0.701 → 0.797 | 0.742 → 0.774 | |
| ds | 1.132 → 1.160 | 1.101 → 1.114 | |
| du | 1.087 → 1.079 | 1.078 → 1.112 | at the gate's sizes; see the DU table above for depth 32,768 |
| dv | 1.851 → 1.857 | 1.863 → 1.834 | #49 (both builds) |
| elseif | 1.770 → 1.780 | 1.631 → 1.676 | #96 (both builds) |
| expression | 1.154 → **1.309** | 1.145 → **1.308** | **#101**: new relative regression; output-bytes exponent 1.02 → 1.41 |
| functions | 1.116 → 1.147 | 1.123 → 1.124 | |
| guards | 1.930 → 1.915 | 1.941 → 1.919 | #100 (both builds) |
| hash | 1.041 → 1.031 | 1.056 → 1.033 | |
| inline0 | 1.392 → 1.263 | 1.307 → 1.151 | #64 now passes on all five seeds |
| inline1 | 1.466 → 1.202 | 1.254 → 1.081 | |
| inline2 | 1.395 → 1.181 | 1.251 → 1.056 | |
| inline3 | 1.504 → 1.193 | 1.255 → 1.129 | |
| inline4 | 1.328 → 1.237 | 1.314 → 1.217 | |
| line | 0.913 → 0.931 | 0.933 → 0.935 | capped at 200 (Luau register limit) |
| locals | 1.909 → 1.236 | 1.142 → 1.142 | |
| logic | 2.427 → 2.418 | 2.409 → 2.409 | #99 (both builds) |
| mixed | 1.597 → 1.593 | 1.606 → 1.605 | #97 (both builds) |
| nested_functions | 1.155 → 1.165 | 1.167 → 1.234 | #95: output bytes grow at 1.73 in both builds |
| nested_if | 1.838 → 1.634 | 1.700 → 1.687 | #102 (both builds) |
| straight | 1.097 → 1.095 | 1.107 → 1.128 | |

Bold marks a family where v17 grows clearly faster than stable. Both are assigned: #101 (nested calls) and #98 (closures at O2g0).
