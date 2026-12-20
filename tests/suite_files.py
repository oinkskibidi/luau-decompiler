"""Assemble the ordinary suite from a single live or frozen tests directory."""
from pathlib import Path
import re
import sys


def regress_parts(root):
    return [root / "regress.luau", *sorted((root / "regress.d").glob("*.luau"))]


def suite_parts(root):
    paths = [root / "hand_r1.luau", root / "hand_r2.luau", *regress_parts(root)]
    seen = {}
    for path in paths:
        text = path.read_text()
        for match in re.finditer(r"^--== (.+)$", text, re.M):
            name = match[1].strip()
            if name in seen:
                raise ValueError(f"Duplicate suite case {name!r} in {seen[name]} and {path}")
            seen[name] = path
        yield path, text


def suite_text(root, *, regress_only=False):
    chunks = []
    for index, (_, text) in enumerate(suite_parts(root)):
        if regress_only and index < 2:
            continue
        if chunks and not chunks[-1].endswith("\n"):
            chunks.append("\n")
        chunks.append(text)
    return "".join(chunks)


if __name__ == "__main__":
    sys.stdout.write(suite_text(Path(__file__).resolve().parent))
