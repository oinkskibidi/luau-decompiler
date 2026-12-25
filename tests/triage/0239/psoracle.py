"""Per-site oracle: for each '-- @site LABEL VERDICT OLD=>NEW', replace OLD with NEW (disables inlining at that
site via the vararg NOINL wrapper) and compare O2 traces. refuse => must differ; restore => must be identical.
Usage: python tests/triage/0239/psoracle.py tests/triage/0239/persite.luau [filter]"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import harness_r3 as H

bad = 0
for name, src in H.parse_cases(Path(sys.argv[1]).read_text(), sys.argv[2] if len(sys.argv) > 2 else None):
    sites = re.findall(r"^-- @site (\S+) (refuse|restore) (.+?)=>(.+)$", src, re.M)
    ok, base, _ = H.run_program(src, 2, 1)
    ok1, o1, _ = H.run_program(src, 1, 1)
    if not ok or not ok1:
        raise RuntimeError((name, base, o1))
    res = []
    for label, verdict, old, new in sites:
        n = src.count(old) - sum(l.count(old) for l in src.splitlines() if l.startswith("-- @site"))
        if n < 1:
            res.append(f"{label}:NOTFOUND"); bad += 1; continue
        lines = src.splitlines(keepends=True)
        var = "".join(l if l.startswith("-- @site") else l.replace(old, new) for l in lines)
        okv, tv, _ = H.run_program(var, 2, 1)
        differs = tv != base
        good = okv and differs == (verdict == "refuse")
        bad += not good
        res.append(f"{label}:{verdict}:{'differs' if differs else 'same'}{'' if good else '!!'}(x{n})")
    print(f"{name:40s} O1{'!=' if o1 != base else '=='}O2  " + "  ".join(res), flush=True)
print("BAD", bad)
