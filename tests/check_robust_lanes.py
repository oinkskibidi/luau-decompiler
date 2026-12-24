"""Compare raw lane offsets to each original --list-points digest without decompiling."""
import hashlib
from pathlib import Path
import subprocess
import sys


def check_shard(build, suite, shard, lanes=8):
    cmd = [sys.executable, Path(__file__).with_name("robust_r2.py"), build, suite, "--shard", shard, "--list-points"]

    def rows(*args):
        out = subprocess.check_output([*cmd, *args], text=True)
        return [line.split("\t") for line in out.splitlines() if line != "Lua VM is being closed"]

    original = rows()
    stripes = [rows("--lane", f"{i}/{lanes}", "--raw-offsets") for i in range(lanes)]
    total = 0
    for baseline, *parts in zip(original, *stripes, strict=True):
        label = f"{shard} {' '.join(baseline[:5])}"
        offsets = []
        for i, row in enumerate(parts):
            if len(row) != 8 or row[:5] != baseline[:5]:
                raise ValueError(f"{label}: different variant in lane {i}")
            raw = row[7]
            points = list(map(int, raw.split(","))) if raw else []
            if len(points) != int(row[5]) or hashlib.sha256(raw.encode()).hexdigest() != row[6]:
                raise ValueError(f"{label}: inconsistent offsets in lane {i}")
            offsets.append(points)
        union = sorted(point for stripe in offsets for point in stripe)
        digest = hashlib.sha256(",".join(map(str, union)).encode()).hexdigest()
        if len(union) != int(baseline[5]) or digest != baseline[6]:
            raise ValueError(f"{label}: sorted lane union differs from original count or SHA-256")
        for i, stripe in enumerate(offsets):
            if stripe != union[i::lanes]:
                raise ValueError(f"{label}: incorrect stripe in lane {i}")
        total += len(union)
    if not total:
        raise ValueError(f"{shard}: no offsets compared")
    print(f"PASS shard={shard} lanes={lanes} variants={len(original)} truncations={total} "
          "sorted union matches every original SHA-256", flush=True)
    return len(original), total


if __name__ == "__main__":
    for k in range(24):
        check_shard(sys.argv[1], sys.argv[2], f"{k}/24")
