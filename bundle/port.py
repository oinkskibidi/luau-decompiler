"""port.py -- translate a single-file diff (against BASE.luau, e.g. v17) into a per-module diff for src/.

usage: python bundle/port.py FIX.diff --base BASE.luau [--out OUT.diff] [--work DIR]
  1. applies FIX.diff to a copy of BASE (patch; fails loudly on rejected hunks),
  2. splits BASE and the patched file with split.py (same anchors, same hoisting),
  3. writes `diff -ru` of the two module trees with paths src/<module>.luau (apply in PROJECT with `patch -p1`).
No line arithmetic: the cut is recomputed on the patched file, so hunks that move a section border or add a forward
declaration (a new hoisted name) come out right; a hunk that removes or renames a section header changes the cut and
is reported by split.py.
"""
import os, shutil, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))


def run(cmd, **kw):
    r = subprocess.run(cmd, capture_output=True, text=True, **kw)
    if r.returncode not in (0, 1) or (r.returncode == 1 and cmd[0] != "diff"):
        raise SystemExit(f"{' '.join(cmd)} failed:\n{r.stdout}\n{r.stderr}")
    return r


def main():
    args = sys.argv[1:]
    base = out = work = None
    if "--base" in args:
        i = args.index("--base"); base = args[i + 1]; del args[i:i + 2]
    if "--out" in args:
        i = args.index("--out"); out = args[i + 1]; del args[i:i + 2]
    if "--work" in args:
        i = args.index("--work"); work = args[i + 1]; del args[i:i + 2]
    if len(args) != 1 or not base:
        raise SystemExit(__doc__)
    fix = os.path.abspath(args[0])
    name = os.path.splitext(os.path.basename(fix))[0]
    work = os.path.abspath(work or os.path.join(HERE, "out", f"port_{name}"))
    shutil.rmtree(work, ignore_errors=True)
    os.makedirs(work)
    shutil.copyfile(base, os.path.join(work, "base.luau"))
    run(["patch", "-s", "-o", "patched.luau", "base.luau", fix], cwd=work)
    for which in ("base", "patched"):
        run([sys.executable, os.path.join(HERE, "split.py"), os.path.join(work, which + ".luau"),
             "--src", os.path.join(work, which, "src"), "--label", f"port_{name}_{which}",
             "--map", os.path.join(work, which + ".linemap.tsv")])
    d = run(["diff", "-ru", "-x", "modules.txt", "base/src", "patched/src"], cwd=work).stdout
    mt = [open(os.path.join(work, w, "src", "modules.txt")).read() for w in ("base", "patched")]
    if [[l for l in t.splitlines() if not l.startswith("#")] for t in mt][0] != \
            [[l for l in t.splitlines() if not l.startswith("#")] for t in mt][1]:
        d += run(["diff", "-u", "base/src/modules.txt", "patched/src/modules.txt"], cwd=work).stdout
    d = d.replace("--- base/src/", "--- a/src/").replace("+++ patched/src/", "+++ b/src/")
    out = out or os.path.join(work, f"{name}.src.diff")
    with open(out, "w") as f:
        f.write(d)
    files = sorted({l.split()[1][2:] for l in d.splitlines() if l.startswith("+++ ")})
    print(f"# per-module diff {out}: {len(files)} module file(s): {', '.join(files)}; "
          f"{sum(1 for l in d.splitlines() if l.startswith('@@'))} hunks")


if __name__ == "__main__":
    main()
