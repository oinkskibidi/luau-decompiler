"""Plan contiguous fuzz ranges and collect completed shard logs without judging bugs."""
import argparse
import json
from pathlib import Path
import re

from failure_keys import differential_key, read_known


GENERATORS = ("fuzz_r1", "fuzz_r2", "fuzz_r3b", "fuzz_r3a2", "fuzz_r4", "fuzz_r5", "fuzz_r6", "fuzz_r7")


def partition(spec, shards):
    if not re.fullmatch(r"\d+:[1-9]\d*", spec) or not 1 <= shards <= 8:
        raise ValueError("expected START:COUNT with positive count and 1–8 shards")
    start, count = map(int, spec.split(":"))
    shards = min(count, shards)
    return [{"id": k, "start": start + count * k // shards,
             "count": count * (k + 1) // shards - count * k // shards} for k in range(shards)]


def collect(directory, generator, groups, known):
    findings = set()
    errors = []
    for group in groups:
        path = directory / f"hunt-{group['id']}.txt"
        if not path.is_file():
            errors.append(f"Missing {path.name}")
            continue
        lines = path.read_text(errors="replace").splitlines()
        if lines.count("# COMPLETE") != 1:
            errors.append(f"Incomplete {path.name}")
        for line in lines:
            if not line.startswith("FAIL "):
                continue
            key = differential_key(generator, line)
            if not key:
                errors.append(f"Unknown failure format in {path.name}")
            elif not key.endswith(" badtest") and key not in known:
                findings.add(key)
    return sorted(findings), errors


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("plan", "collect"))
    parser.add_argument("--generator", choices=GENERATORS, required=True)
    parser.add_argument("--seeds", required=True)
    parser.add_argument("--shards", type=int, required=True)
    parser.add_argument("--modes", required=True)
    parser.add_argument("--known", default="")
    args = parser.parse_args()
    if not re.fullmatch(r"(normal|forced|roblox)(,(normal|forced|roblox))*", args.modes):
        parser.error("expected comma-separated modes: normal,forced,roblox")
    groups = partition(args.seeds, args.shards)
    known = read_known(Path(args.known) if args.known else None)
    if args.action == "plan":
        print(json.dumps(groups))
        return
    keys, errors = collect(Path("logs"), args.generator, groups, known)
    Path("failures.txt").write_text("".join(key + "\n" for key in keys))
    print(f"### {len(keys)} new failure keys: {args.generator} {args.seeds}")
    print("```text")
    for key in keys[:500]:
        print(key)
    print("```")
    if len(keys) > 500:
        print("Showing the first 500 keys. Download failures.txt for the complete list.")
    if errors:
        print("\n".join(errors))
        raise SystemExit(1)


if __name__ == "__main__":
    main()
