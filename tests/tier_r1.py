"""tier_r1.py BUILD TIER [--ref REF] [--jobs N] [--tag TAG] [--seed S] -- tiered test runner for a fast
edit -> test -> fix loop (the full gate is slow; run a cheap tier while iterating and escalate only when it passes).

TIER (name or number):
  0 smoke  regress.luau, normal+forced, 2 configs (O2g2,O0g0)                                  ~5-10 s  (after every edit)
  1 quick  full suite all.luau normal+forced+roblox (9 configs) + fuzz_r1 x60 normal           ~40-60 s (while iterating)
           with --ref: equiv over 3 configs (O0g0,O1g1,O2g2) + fuzz 60
  2 merge  suite x3 + style + stress + fuzz_r1 x200 x3 + fuzz_r2 x150 x3 + fbcount + 1 robust   ~2-4 min (before a merge)
           shard; with --ref REF also equiv_r2 REF BUILD (6 shards, must be 0 differ)
  3 gate   hand off to gate_r1.py BUILD TAG (everything: seeds, big fuzz, 6 robust shards, style, stress, speed)

--ref REF  : REF is the build this one must stay output-identical to (an optimization). Adds an equivalence part to
             tiers 1 and 2. For a bug fix (output is meant to change) omit --ref.
--frozen DIR: use a snapshot of the suite (DIR/hand_r1, hand_r2, regress, style.luau) instead of the live files
--seed S   : base seed for the fuzz parts (default: derived from the clock, so repeated runs see new programs).
Exit code 0 only if every part passed. --jobs N is the MAXIMUM number of parts at once; the actual number follows
a system resource check (resources_r1.py) repeated during the run. Raw logs: tier_<tag>/<part>.txt ; one-line-per-part summary to stdout."""
import sys, os, re, time, subprocess, hashlib, random, concurrent.futures as cf

args = sys.argv[1:]
def opt(name, default=None):
    if name in args:
        i = args.index(name); v = args[i + 1]; del args[i:i + 2]; return v
    return default
TIER_NAMES = {"0": 0, "smoke": 0, "1": 1, "quick": 1, "2": 2, "merge": 2, "3": 3, "gate": 3}
ref = opt("--ref")
tag = opt("--tag")
frozen = opt("--frozen")  # DIR with a snapshot of hand_r1/hand_r2/regress/style.luau (agents on an older base)
seed = int(opt("--seed", str(5000 + int(time.time()) % 90000)))
jobs = opt("--jobs")
build = os.path.abspath(args[0])
tier = TIER_NAMES[args[1]]
here = os.path.dirname(os.path.abspath(__file__))
os.chdir(here)
py = sys.executable
if ref:
    ref = os.path.abspath(ref)
tag = tag or (os.path.basename(build).replace("LuauDecompiler_", "").replace(".luau", "") + f"_t{tier}")

# all.luau is rebuilt from its parts so a just-edited regress.luau is always included
# atomic (temp file + os.replace): several agents may run tier/gate concurrently and read all.luau meanwhile
# --frozen DIR: use DIR's snapshot of the suite instead (DIR/all.luau is built from DIR's parts) -- for an agent whose
# build is on an older base that predates newly added regression tests
SRC = os.path.abspath(frozen) if frozen else here
SUITE, REGRESS, STYLE = (os.path.join(SRC, f) for f in ("all.luau", "regress.luau", "style.luau"))
_tmp = os.path.join(SRC, f"all.luau.tmp{os.getpid()}")
with open(_tmp, "w") as out:
    for f in ("hand_r1.luau", "hand_r2.luau", "regress.luau"):
        out.write(open(os.path.join(SRC, f)).read())
os.replace(_tmp, SUITE)

if tier == 3:
    os.execv(py, [py, "gate_r1.py", build, tag] + (["--speed", ref] if ref else []))

# -- parts: (name, argv, kind). kind drives how the output is judged. --------------------------------------------
parts = []
def suite(nr_shards, forced_shards):
    # the suite is the biggest correctness part, so it is spread over the cores. normal and roblox run in the SAME
    # process (harness_r3 r3.1 then compares roblox output with the normal-mode text instead of decompiling the plain
    # bytecode a second time: identical check, ~30% less work for the pair); forced runs in its own processes
    for k in range(nr_shards):
        parts.append((f"suite_nr_{k}", [py, "harness_r3.py", build, SUITE, "normal", "roblox", "--shard", f"{k}/{nr_shards}"], "harness"))
    for k in range(forced_shards):
        parts.append((f"suite_forced_{k}", [py, "harness_r3.py", build, SUITE, "forced", "--shard", f"{k}/{forced_shards}"], "harness"))
def equiv(shards, extra):
    if not ref:
        return
    for k in range(shards):
        parts.append((f"equiv_{k}", [py, "equiv_r2.py", ref, build, SUITE, *extra, "--shard", f"{k}/{shards}"], "equiv"))

if tier == 0:
    parts.append(("regress", [py, "harness_r3.py", build, REGRESS, "normal", "forced",
                              "--configs", "2,2;0,0"], "harness"))
elif tier == 1:
    suite(3, 2)
    parts.append(("fuzz1", [py, "fuzz_r1.py", build, str(seed), "60", "normal"], "fuzz"))
    equiv(6, ["--fuzz", "60", "--configs", "0,0;1,1;2,2"])
elif tier == 2:
    suite(4, 3)
    parts.append(("style", [py, "style_r1.py", build, STYLE], "harness"))
    parts.append(("stress", [py, "stress_r1.py", build, "--modes", "normal,roblox"], "harness"))
    for a in range(seed, seed + 200, 100):
        parts.append((f"fuzz1_{a}", [py, "fuzz_r1.py", build, str(a), "100", "normal", "forced", "roblox"], "fuzz"))
    for a in range(seed, seed + 150, 75):
        parts.append((f"fuzz2_{a}", [py, "fuzz_r2.py", build, str(a), "75", "normal", "forced", "roblox"], "fuzz"))
    parts.append(("fbcount", [py, "fbcount_r2.py", build, "0", "0", "--tests", SUITE], "fbcount"))
    parts.append(("robust", [py, "memwatch_r1.py", "2500", py, "robust_r2.py", build, SUITE, "--shard", "0/6"], "robust"))
    equiv(6, ["--fuzz", "300", "--malformed", "30", "--fuzz2", "100"])

# heaviest parts first (longest-processing-time-first): equiv, then roblox / forced / normal suite shards, then the rest
WEIGHT = lambda name: (0 if name.startswith("equiv") else 1 if name.startswith("suite_nr") else 2 if "forced" in name
                       else 3 if name.startswith("suite") else 4)
parts.sort(key=lambda p: WEIGHT(p[0]))
# --jobs is the MAXIMUM: how many parts run at once follows a system resource check (resources_r1: free cores,
# free memory, battery temperature, paused tests / quiet window), repeated every few seconds during the run
default_jobs = {0: 2, 1: 9, 2: 9}[tier]
jobs = int(jobs) if jobs else default_jobs

# -- judging ------------------------------------------------------------------------------------------------------
# harness / fuzz / style / stress: the SUMMARY tally is authoritative. A process can print several SUMMARY lines
# (one per mode), so they are SUMMED. 'badtest' (the original program itself fails, e.g. a non-terminating generated
# program) is not a decompiler failure. A crash leaves no '# COMPLETE' -> failure.
def judge(kind, out):
    complete = "# COMPLETE" in out
    if kind in ("harness", "fuzz"):
        tally = {}
        for m in re.finditer(r"SUMMARY[^\n{]*(\{[^\n]*?\})", out):
            for k, v in re.findall(r"'([a-z_]+)':\s*(\d+)", m.group(1)):
                tally[k] = tally.get(k, 0) + int(v)
        bad = {k: v for k, v in tally.items() if k not in ("pass", "badtest")}
        ok = complete and not bad and bool(tally)
        extra = ""
        fb = re.findall(r"fallbacks=(\d+)", out)
        if fb:
            extra = f" fallbacks={sum(int(x) for x in fb)}"
        s = (f"pass={tally.get('pass', '?')}" + (f" badtest={tally['badtest']}" if tally.get("badtest") else "")
             + (f" BAD={bad}" if bad else "") + extra)
        return ok, s
    if kind == "equiv":
        m = re.search(r"compared (\d+) results, (\d+) differ", out)
        if not m:
            return False, "no result line"
        n, d = int(m.group(1)), int(m.group(2))
        return (complete and d == 0), f"{n} compared, {d} differ"
    if kind == "fbcount":
        # "N decompilations use the state machine (total)": over all.luau this must be 0 (readability regression)
        m = re.search(r"(\d+) decompilations use the state machine \(total\)", out)
        if not m:
            return False, "no total line"
        val = int(m.group(1))
        return (complete and val == 0), f"fallbacks={val}"
    if kind == "robust":
        # robust_r2: a truncated chunk must never be accepted, autodetect never ambiguous, every error a clean string;
        # memwatch must report exit 0 (not killed for exceeding the memory limit)
        def num(key):
            m = re.search(key + r"=(\d+)", out)
            return int(m.group(1)) if m else None
        acc, amb, nst, tr = num("accepted_truncations"), num("ambiguous_autodetect"), num("nonstring_errors"), num("truncations")
        mw = re.search(r"MEMWATCH: peak RSS (\d+) MB.*exit (-?\d+)", out)
        mexit = int(mw.group(2)) if mw else 0
        ok = complete and acc == 0 and amb == 0 and nst == 0 and mexit == 0
        detail = f"trunc={tr} acc={acc} amb={amb} nonstr={nst}" + (f" rss={mw.group(1)}MB" if mw else "")
        return ok, detail
    return complete, ("ok" if complete else "incomplete")

def run(part):
    name, cmd, kind = part
    t0 = time.time()
    p = subprocess.run(cmd, capture_output=True, text=True, errors="replace")
    out = "\n".join(l for l in (p.stdout + p.stderr).splitlines() if l.strip() != "Lua VM is being closed")
    os.makedirs(logdir := f"tier_{tag}", exist_ok=True)
    open(os.path.join(logdir, name + ".txt"), "w").write(out + "\n")
    ok, summ = judge(kind, out)
    dt = time.time() - t0
    print(f"  [{'PASS' if ok else 'FAIL'}] {name:<14} {summ:<28} {dt:5.1f}s", flush=True)
    return name, ok, summ, dt

t0 = time.time()
print(f"# tier {tier} ({['smoke','quick','merge'][tier]}) build={os.path.basename(build)} "
      f"sha={hashlib.sha256(open(build,'rb').read()).hexdigest()[:12]}" + (f" ref={os.path.basename(ref)}" if ref else "")
      + f" seed={seed} max_jobs={jobs} parts={len(parts)}", flush=True)
import resources_r1
results = resources_r1.run_adaptive(parts, run, max_jobs=jobs, log=lambda m: print("# " + m, flush=True))
print(f"# peak parallel parts: {resources_r1.run_adaptive.peak}", flush=True)
npass = sum(1 for _, ok, _, _ in results if ok)
verdict = "PASS" if npass == len(results) else "FAIL"
print(f"VERDICT: {verdict} ({npass}/{len(results)})  {time.time()-t0:.1f}s  log=tier_{tag}/", flush=True)
sys.exit(0 if verdict == "PASS" else 1)
