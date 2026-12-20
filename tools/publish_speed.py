"""Write a completed speed comparison into the results worktree."""
from datetime import datetime, timezone
import json
import os
from pathlib import Path
import shutil


HEADER = """# Speed results

| Run (UTC) | Base (sha256) | Candidate (sha256) | A/A copy/base | Candidate q [95% CI] | Verdict | CPU |
|---|---|---|---|---|---|---|
"""


def ratio(build):
    low, high = build["ci95"]
    return f"{build['median']:.4f} [{low:.4f}, {high:.4f}]"


def main():
    root = Path(".scratch/results")
    report = json.loads(Path("speed.json").read_text())
    sources = {}
    for line in Path("builds.tsv").read_text().splitlines():
        path, spec, commit = line.split("\t")
        sources[path] = (spec, commit)

    def label(build):
        spec, commit = sources[build["path"]]
        return f"`{spec}` @ `{commit}` (sha256 `{build['sha256'][:12]}`)"

    base, *candidates = report["builds"]
    aa = ratio(candidates.pop(0)) if report["aa"] else "disabled"
    run = os.environ["GITHUB_RUN_ID"]
    url = f"{os.environ['GITHUB_SERVER_URL']}/{os.environ['GITHUB_REPOSITORY']}/actions/runs/{run}"
    stamp = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M")
    raw = f"runs/{run}.txt"
    cells = [
        f"[{run}]({url}) {stamp} ({report['rounds']} rounds, [raw]({raw}))",
        label(base),
        "<br>".join(map(label, candidates)),
        aa,
        "<br>".join(map(ratio, candidates)),
        "<br>".join(build["interpretation"] for build in candidates),
        report["environment"]["cpu_model"],
    ]
    row = "| " + " | ".join(cell.replace("|", r"\|") for cell in cells) + " |\n"
    index = root / "SPEED.md"
    text = index.read_text() if index.exists() else HEADER
    # A rerun has the same run ID and raw output path.
    lines = [line for line in text.splitlines() if not line.startswith(f"| [{run}](")]
    index.write_text("\n".join(lines) + "\n" + row)
    (root / "runs").mkdir(exist_ok=True)
    shutil.copyfile("speed.txt", root / raw)


if __name__ == "__main__":
    main()
