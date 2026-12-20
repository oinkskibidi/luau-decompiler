"""Read-only Actions capacity snapshot for this repository; other repos may use slots."""
from collections import Counter
import json
import subprocess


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
    counts = job_counts()
    active = counts["in_progress"]
    print(f"in_progress={active} queued={counts['queued']} free={max(0, 20 - active)}/20 "
          "(this repository only; subtract other repositories' usage)")


if __name__ == "__main__":
    main()
