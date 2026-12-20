"""style_dispatch.py BUILD STYLE_TESTS [--configs O,g;O,g] [--show NAME] -- style_r1.py's readability assertions, but
on the FORCED-mode (state machine / dispatch, `forceDispatch = true`) output, which style_r1.py does not check.
Behaviour is checked as well (harness_r3.check in forced mode), so every case is also a forced behaviour test.
Directives (comment lines anywhere in a case, matched against the forced-mode output):
  --@ present: TEXT          output must contain TEXT (plain substring)
  --@ absent: TEXT           output must not contain TEXT (plain substring)
  --@ present_re: REGEX      output must match REGEX (Python re.search)
  --@ absent_re: REGEX       output must not match REGEX
  --@ count: N TEXT          output contains TEXT exactly N times
  --@ modes: forced         leading comments only; --@ opts: as in harness_r3
  --@ configs: O2g0 O1g2     only check these configs (default: all 9)
Run from the repository root or tests/."""
import sys, re
import harness_r3 as H

args = sys.argv[1:]
cfg_override = None
show = None
if "--configs" in args:
    i = args.index("--configs"); cfg_override = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]; del args[i:i + 2]
if "--show" in args:
    i = args.index("--show"); show = args[i + 1]; del args[i:i + 2]
build, path = args[0], args[1]
d = H.Decompiler(build, ", forceDispatch=true")
tally = {}
print(f"# style_dispatch (forced mode) build={build} tests={path}", flush=True)
for name, src in H.load_cases(path):
    allowed, opts = H.case_directives(src)
    if "forced" not in allowed:
        tally["skipped"] = tally.get("skipped", 0) + 1
        continue
    present = re.findall(r"^\s*--@ present: (.*?)\s*$", src, flags=re.M)
    absent = re.findall(r"^\s*--@ absent: (.*?)\s*$", src, flags=re.M)
    present_re = re.findall(r"^\s*--@ present_re: (.*?)\s*$", src, flags=re.M)
    absent_re = re.findall(r"^\s*--@ absent_re: (.*?)\s*$", src, flags=re.M)
    counts = [(int(c), t) for c, t in re.findall(r"^\s*--@ count: (\d+) (.*?)\s*$", src, flags=re.M)]
    m = re.search(r"^\s*--@ configs: (.*?)\s*$", src, flags=re.M)
    cfgs = cfg_override or ([tuple(int(x) for x in re.findall(r"\d", c)) for c in m.group(1).split()] if m else H.CONFIGS)
    for O, g in cfgs:
        st, det, text = H.check(d, src, O, g, opts=opts)
        if show and show in name:
            print(f"----- {name} O{O}g{g} forced ({st})\n{text}")
        problems = []
        if st != "pass":
            problems.append(f"behaviour {st}: {det[:160]}")
        text = text or ""
        problems += [f"missing {p!r}" for p in present if p not in text]
        problems += [f"unwanted {a!r}" for a in absent if a in text]
        problems += [f"missing /{p}/" for p in present_re if not re.search(p, text)]
        problems += [f"unwanted /{a}/ ({re.search(a, text).group(0)!r})" for a in absent_re if re.search(a, text)]
        problems += [f"count {t!r} = {text.count(t)}, want {c}" for c, t in counts if text.count(t) != c]
        key = "pass" if not problems else ("behaviour" if st != "pass" else "style")
        tally[key] = tally.get(key, 0) + 1
        for pr in problems:
            print(f"FAIL {name} O{O}g{g} {pr}", flush=True)
print(f"SUMMARY {dict(sorted(tally.items()))}", flush=True)
print("# COMPLETE", flush=True)
