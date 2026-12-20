"""Shared known-file and differential failure formats for gate and hunt."""
import re


def read_known(path):
    known = {}
    if path is not None:
        for lineno, line in enumerate(path.read_text().splitlines(), 1):
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            key, _, ref = line.strip().partition(" #")
            key = " ".join(key.split())
            if not key or not ref.strip():
                raise ValueError(f"{path}:{lineno}: expected KEY # BUG_REFERENCE")
            known[key] = ref.strip()
    return known


def differential_key(family, line):
    match = re.match(r"FAIL (\[\w+\]) (.+?) (O\dg\d) (\w+):", line)
    if not match:
        return None
    mode, case, config, status = match.groups()
    if family not in ("suite", "modules"):
        case = case.removeprefix("seed=")
    return f"{family} {mode} {case} {config} {status}"
