#!/usr/bin/env python3
"""build.py -- build the single-file decompiler from the module tree in src/ (see src/README.md).

usage: python3 build.py [--out builds/NAME.luau] [--check UNSPLIT.luau] [--wrap function|nested]
                                                                         (map: <out without .luau>.map.json)
  default --out: builds/LuauDecompiler_v17_wip.luau
  --wrap: module wrapper format (bundle/bundle.py; default nested)
  --check UNSPLIT: also run the quick gates against an unsplit single-file build (bindings + globals, 9-config load,
                   codegen); the bundler's own test suite is bundle/tests/run_tests.py
The heavy gates (decompiled-output identity, CPU) are bundle/check.py outputs / cpu.
"""
import os, subprocess, sys

ROOT = os.path.dirname(os.path.abspath(__file__))
PY = sys.executable


def main():
    args = sys.argv[1:]
    out = check = None
    wrap = "nested"
    if "--wrap" in args:
        i = args.index("--wrap"); wrap = args[i + 1]; del args[i:i + 2]
    if "--out" in args:
        i = args.index("--out"); out = args[i + 1]; del args[i:i + 2]
    if "--check" in args:
        i = args.index("--check"); check = args[i + 1]; del args[i:i + 2]
    if args:
        raise SystemExit(__doc__)
    if out is None:
        out = os.path.join(ROOT, "builds", "LuauDecompiler_v17_wip.luau")
    rc = subprocess.call([PY, os.path.join(ROOT, "bundle", "bundle.py"), "--src", os.path.join(ROOT, "src"), "--out", out,
                          "--report", os.path.splitext(out)[0] + ".map.json", "--wrap", wrap])
    if rc or not check:
        sys.exit(rc)
    for what in ("bindings", "load", "codegen"):  # bindings includes the globals check
        rc |= subprocess.call([PY, os.path.join(ROOT, "bundle", "check.py"), check, out, what])
    sys.exit(rc)


if __name__ == "__main__":
    main()
