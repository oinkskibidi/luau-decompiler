"""Measurement probe (not for merge): cross-level traces of O2 output, ceiling build vs #225 build.

Usage: cross.py K N. Every input except module fixtures: decompile its O2g1/O2g2 bytecode (normal, roblox) with both
builds, run each text at O0/O1/O2 with the same g, and accept only one complete original trace (cross_power rule).
Prints a row per (input, config, mode, build) that fails, and whether the two builds' texts differ.
"""
import subprocess, sys
from pathlib import Path
sys.path.insert(0, "tests")
import harness_r3 as H
from coverage_r1 import corpora
from triage_cases import cross_check

k, n = int(sys.argv[1]), int(sys.argv[2])
builds = {"ceiling": "builds/LuauDecompiler_v17_wip.luau", "base": ".scratch/base.luau"}
decs = {b: H.Decompiler(p) for b, p in builds.items()}
offs = {b: H.code_offsets(Path(p).read_text())[1] for b, p in builds.items()}
idx = rows = diff = 0
for corpus, name, src, modes, opts in corpora(100):
    if corpus == "modules":
        continue
    idx += 1
    if idx % n != k:
        continue
    originals = {cfg: H.run_program(src, *cfg) for cfg in H.CONFIGS}
    for g in (1, 2):
        ok, expected, bc = originals[2, g]
        if not ok:
            continue
        for mode in ("normal", "roblox"):
            if mode not in modes:
                continue
            texts = {}
            for b in builds:
                data = H.roblox_encode(bc, offs[b](bc)) if mode == "roblox" else bc
                good, text, _ = decs[b].decompile(data, *opts)
                texts[b] = text if good else None
            same = texts["ceiling"] == texts["base"]
            diff += not same
            for b, text in texts.items():
                if text is None or (same and b == "ceiling"):
                    continue
                for target in (0, 1, 2):
                    valid, alternate, _ = originals[target, g]
                    if not valid:
                        continue
                    status, got = cross_check(text, target, g, expected, alternate)
                    if status != "pass":
                        rows += 1
                        print(f"FAIL\t{b}\t{corpus}\t{name}\tO2g{g}->O{target}g{g}\t{mode}\t{status}\tsame={same}\t{got[-160:]!r}", flush=True)
print(f"# DONE shard {k}/{n} inputs={idx} texts_differ={diff} fail_rows={rows}")
