"""style_r1.py BUILD STYLE_TESTS [--configs O,g;O,g] [--show NAME] -- readability assertions on decompiled text.
Behaviour is checked as well (harness_r3.check, normal mode), so every style case is also a behaviour test.
Directives (comment lines anywhere in a case, plain substrings, matched against the normal-mode output):
  --@ present: TEXT        output must contain TEXT
  --@ absent: TEXT         output must not contain TEXT
  --@ modes: normal roblox  leading comments only; --@ opts: as in harness_r3
  --@ configs: O2g0 O1g2   only check these configs (default: all 9)
Directive lines are stripped from the expected-text side only; the program itself is compiled unchanged.
--show NAME prints the decompiled output of that case for every checked config."""
import sys, re, harness_r3 as H
args = sys.argv[1:]
cfg_override = None
show = None
if "--configs" in args:
    i = args.index("--configs"); cfg_override = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]; del args[i:i + 2]
if "--show" in args:
    i = args.index("--show"); show = args[i + 1]; del args[i:i + 2]
build, path = args[0], args[1]
d = H.Decompiler(build)
tally = {}
print(f"# style_r1 build={build} tests={path}", flush=True)
for name, src in H.load_cases(path):
    allowed, opts = H.case_directives(src)
    if "normal" not in allowed:
        tally["skipped"] = tally.get("skipped", 0) + 1
        continue
    present = re.findall(r"^\s*--@ present: (.*?)\s*$", src, flags=re.M)
    absent = re.findall(r"^\s*--@ absent: (.*?)\s*$", src, flags=re.M)
    m = re.search(r"^\s*--@ configs: (.*?)\s*$", src, flags=re.M)
    cfgs = cfg_override or ([tuple(int(x) for x in re.findall(r"\d", c)) for c in m.group(1).split()] if m else H.CONFIGS)
    for O, g in cfgs:
        st, det, text = H.check(d, src, O, g, opts=opts)
        if show and show in name:
            print(f"----- {name} O{O}g{g} ({st})\n{text}")
        problems = []
        if st != "pass":
            problems.append(f"behaviour {st}: {det[:160]}")
        text = text or ""
        problems += [f"missing {p!r}" for p in present if p not in text]
        problems += [f"unwanted {a!r}" for a in absent if a in text]
        key = "pass" if not problems else ("behaviour" if st != "pass" else "style")
        tally[key] = tally.get(key, 0) + 1
        for pr in problems:
            print(f"FAIL {name} O{O}g{g} {pr}", flush=True)
print(f"SUMMARY {dict(sorted(tally.items()))}", flush=True)
print("# COMPLETE", flush=True)
