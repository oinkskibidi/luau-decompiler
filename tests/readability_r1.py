"""readability_r1.py BUILD [BUILD ...] [--gen fuzz_r2] [--seeds S0:N] [--configs O,g;O,g] [--json OUT]
Readability symptoms of normal-mode decompiler output over generated programs, per build (adapted from the
gen_astra readability survey). Counts textual symptoms, not semantic redundancy: some are required for evaluation
order, captures or missing debug information, so compare BUILDS, not absolute numbers.
Per metric: programs affected (program x config) and total occurrences.
  state_machine          functions printed as the `__pc` state machine
  self_assignment        `x = x` / `local x = x`
  nil_padding            `_ = nil` / `_1 = nil` padding items or statements
  single_use_copy        `local a = b` where `a` occurs only twice in the output (declaration + one use)
  double_negation        `not not`
  invented_vN            `vN` names that the source does not use (names lost / not inferred)
  argN_params            `argN` parameter names (no debug names, nothing inferred)
  continue_surplus       more `continue` than the source has
  lines                  total output lines (smaller is not always better; reported for context)
"""
import sys, re, json, collections, importlib, time
import harness_r3 as H

WORD = re.compile(r"\b[A-Za-z_]\w*\b")
SELF = re.compile(r"^\s*(?:local\s+)?([A-Za-z_]\w*) = \1\s*$")
COPY = re.compile(r"^\s*local ([A-Za-z_]\w*) = ([A-Za-z_]\w*)\s*$")
NOTE = "emitted as a state machine"


def measure(src, text):
    lines = text.splitlines()
    words = collections.Counter(WORD.findall(text))
    srcw = set(WORD.findall(src))
    m = {}
    m["state_machine"] = sum(1 for l in lines if NOTE in l)
    m["self_assignment"] = sum(1 for l in lines if SELF.match(l))
    m["nil_padding"] = sum(len(re.findall(r"(?:^|[{,]\s*)_\d*\s*=\s*nil\b", l)) for l in lines)
    m["single_use_copy"] = sum(1 for l in lines if (c := COPY.match(l)) and words[c[1]] == 2)
    m["double_negation"] = sum(len(re.findall(r"\bnot\s+not\b", l)) for l in lines)
    m["invented_vN"] = sum(1 for w in words if re.fullmatch(r"v\d+", w) and w not in srcw)
    m["argN_params"] = sum(1 for w in words if re.fullmatch(r"arg\d+", w) and w not in srcw)
    m["continue_surplus"] = max(0, len(re.findall(r"\bcontinue\b", text)) - len(re.findall(r"\bcontinue\b", src)))
    m["lines"] = len(lines)
    return m


def main():
    args = sys.argv[1:]
    def opt(name, default):
        if name in args:
            i = args.index(name); v = args[i + 1]; del args[i:i + 2]; return v
        return default
    gen = opt("--gen", "fuzz_r2")
    s0, n = map(int, opt("--seeds", "0:200").split(":"))
    cfgs = [tuple(map(int, c.split(","))) for c in opt("--configs", "1,1;2,2").split(";")]
    out_json = opt("--json", None)
    G = importlib.import_module(gen)
    builds = args
    decs = [H.Decompiler(b) for b in builds]
    progs = [(s, G.gen(s)) for s in range(s0, s0 + n)]
    t0 = time.time()
    res = {}
    for b, d in zip(builds, decs):
        tot, aff = collections.Counter(), collections.Counter()
        errors = 0
        for seed, src in progs:
            for O, g in cfgs:
                bc = H.compile_src(src, O, g)
                if bc[:1] == b"\x00":
                    continue
                ok, text, _ = d.decompile(bc)
                if not ok:
                    errors += 1
                    continue
                for k, v in measure(src, text).items():
                    tot[k] += v
                    aff[k] += v > 0
        res[b] = {"total": dict(tot), "programs": dict(aff), "decompile_errors": errors}
    keys = list(measure("", "").keys())
    print(f"# readability_r1 gen={gen} seeds={s0}..{s0 + n - 1} configs={cfgs} programs={n} elapsed={time.time() - t0:.0f}s")
    w = max(len(b.split("/")[-1]) for b in builds)
    print(f"{'metric':18s} " + " ".join(f"{b.split('/')[-1][:w]:>{w}s}" for b in builds) + "   (total occurrences / affected program-configs)")
    for k in keys:
        cells = [f"{res[b]['total'].get(k, 0)}/{res[b]['programs'].get(k, 0)}" for b in builds]
        print(f"{k:18s} " + " ".join(f"{c:>{w}s}" for c in cells))
    print(f"{'decompile_errors':18s} " + " ".join(f"{res[b]['decompile_errors']:>{w}d}" for b in builds))
    if out_json:
        open(out_json, "w").write(json.dumps({"gen": gen, "seeds": [s0, n], "configs": cfgs, "results": res}, indent=1))
    print("# COMPLETE")


if __name__ == "__main__":
    main()
