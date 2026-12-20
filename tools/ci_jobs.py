"""Read-only Actions capacity snapshot for this repository; other repos may use slots."""
from collections import Counter
import json
import os
import subprocess


def slot_limit():
    value = os.environ.get("CI_SLOTS", "20")
    if not value.isdecimal() or int(value) < 1:
        raise SystemExit("CI_SLOTS must be a positive integer")
    return int(value)


def pages(endpoint):
    data = subprocess.check_output(["gh", "api", "--paginate", "--slurp", endpoint], text=True)
    return json.loads(data)


def job_counts():
    counts = Counter()
    runs = set()
    for status in ("in_progress", "queued"):
        for page in pages(f"repos/{{owner}}/{{repo}}/actions/runs?status={status}&per_page=100"):
            runs.update(run["id"] for run in page["workflow_runs"])
    for run in runs:
        for page in pages(f"repos/{{owner}}/{{repo}}/actions/runs/{run}/jobs?per_page=100"):
            counts.update(job["status"] for job in page["jobs"])
    return counts


def main():
    slots = slot_limit()
    counts = job_counts()
    active = counts["in_progress"]
    print(f"in_progress={active} queued={counts['queued']} free={max(0, slots - active)}/{slots} "
          "(this repository only; subtract other repositories' usage)")


if __name__ == "__main__":
    main()
