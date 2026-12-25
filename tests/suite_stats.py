"""Print live suite sizes and the disposition of the original ledger imports."""
import csv
from pathlib import Path
import re

from suite_files import suite_parts


def suite_sources(root):
    yield from suite_parts(root)
    for name in ("style.luau", "style_forced.luau", "modules/regress_modules.luau",
                 "regress_r19n2.luau", "open_bugs.luau", "style_pending_decision.luau",
                 "held_guards.luau"):
        yield root / name, (root / name).read_text()


def ledger_counts(rows):
    gated = pending = 0
    for row in rows:
        if row["merge"] or row["k_step"] or row["producer_task"] in ("fuzz_r3b", "fuzz_r5", "promo_open_bugs"):
            continue
        if row["file"] == "tests/open_bugs.luau":
            pending += 1
        else:
            gated += 1
    return gated, pending


if __name__ == "__main__":
    root = Path(__file__).resolve().parent
    for path, text in suite_sources(root):
        count = len(re.findall(r"^--== (.+)$", text, re.M))
        print(f"{count:5,}  {path.relative_to(root)}")
    with (root.parent / "docs/SUITE_PROVENANCE.tsv").open(newline="") as source:
        gated, pending = ledger_counts(csv.DictReader(source, delimiter="\t"))
    print(f"Original ledger: {gated} gated, {pending} in open_bugs.luau")
