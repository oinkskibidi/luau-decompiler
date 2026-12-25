"""Scratch only: uninstrumented cost of single v17 features on scaling chunks (ablated copies of the candidate)."""
import sys
from pathlib import Path
from statistics import median

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cpugate_r1 import Runner
from harness_r3 import compile_src


def returns(n):
    return "local x = ...\n" + "".join(f"if x == {i} then return {i} end\n" for i in range(n)) + "return -1"


def elseif_locals(n):
    arms = [f"x == {i} then local y = f(x) r = y + y" for i in range(n)]
    return "local x, f = ...\nlocal r = 0\nif " + "\nelseif ".join(arms) + "\nend\nreturn r"


CASES = [("returns", returns, 1024, 2, 0), ("returns", returns, 1024, 1, 2),
         ("elseif_locals", elseif_locals, 512, 2, 0), ("elseif_locals", elseif_locals, 512, 1, 2)]

# name -> [(old, new, count)]: each old string must occur exactly count times in the candidate bundle
ABLATIONS = {
    "no_noteHoistable": [("function Printer:noteHoistable(fctx, out, vars, values)\n\tif fctx.dispatch then",
                          "function Printer:noteHoistable(fctx, out, vars, values)\n\tif true then", 1)],
    "no_noteRef": [("function FuncCtx:noteRef(name)\n\tlocal c = self\n", "function FuncCtx:noteRef(name)\n\tlocal c = nil\n", 1)],
    "no_foldcheck": [("if checkFold and not (foldChain and foldChain.empty) then", "if false then", 1)],
    "no_rng": [("local rng = s.s and s.m and { s.s, s.m } or nil", "local rng = nil", 1),
               ("rng = e2.s and e2.m and { e2.s, e2.m } or nil", "rng = nil", 1)],
    "no_seedCtors": [("\tself:seedConstructors(stmts, fctx.p)\n\tif not noScope then", "\tif not noScope then", 1)],
    "no_captureHoists": [("\tlocal hoist = Printer.captureHoists(s, fctx)\n", "\tlocal hoist = s.hoist\n", 1),
                         ("for _, h in Printer.captureHoists(st, fctx) or EMPTY_LIST do",
                          "for _, h in st.hoist or EMPTY_LIST do", 1)],
    "no_wrapplan": [("\tself:wrapScopes(node, fctx, sc, list0, seqAt, active)\n", "", 1),
                    ("\t\tself:placeWraps(node)\n", "", 1)],
    "no_printedLocals": [("{ vars = {}, names = {}, localRootBefore = previous, printedLocals = {} }",
                          "{ vars = {}, names = {}, localRootBefore = previous }", 1),
                         ("\ttable.insert(var.scope.printedLocals, var)\n", "", 1),
                         ("\tfor _, v in s.printedLocals do\n", "\tfor _, v in EMPTY_LIST do\n", 1)],
    "no_fixfLibWrite": [("\tfor _, target in targets do\n\t\tself:fixfLibWrite(target)\n\tend\n", "", 1)],
    "no_fixfInit": [("\tfunction Printer:fixfInit(v, fctx)\n\t\tif not v then", "\tfunction Printer:fixfInit(v, fctx)\n\t\tif true then", 1)],
    "presize_node": [("local node = { out = out, indent = fctx.indent, lineAt = lineAt, kids = {}, N = #stmts }",
                      "local node = { out = out, indent = fctx.indent, lineAt = lineAt, kids = {}, N = #stmts, range = nil, at = nil,"
                      " cur = nil, peak = nil, hpeak = nil, cpeak = nil, dpeak = nil, opts = nil, optsB = nil, optsC = nil, optsD = nil }", 1)],
    "presize_scope": [("{ vars = {}, names = {}, localRootBefore = previous, printedLocals = {} }",
                       "{ vars = {}, names = {}, localRootBefore = previous, printedLocals = {}, list = nil }", 1)],
}
ABLATIONS["all_print"] = [r for k in ("no_noteHoistable", "no_noteRef", "no_foldcheck", "no_rng", "no_seedCtors",
                                       "no_captureHoists", "no_wrapplan", "no_printedLocals", "no_fixfLibWrite",
                                       "no_fixfInit") for r in ABLATIONS[k]]


def run_case(sources, bc, copies, reps):
    runners, failed = [], set()
    for idx, s in enumerate(sources):
        r = Runner(s.encode(), [bc] * copies)
        try:
            r.run()
        except Exception as exc:
            print(f"variant {idx} failed: {str(exc)[:200]}")
            failed.add(idx)
        runners.append(r)
    samples = [[] for _ in runners]
    for k in range(reps):
        order = [i for i in range(len(runners)) if i not in failed]
        off = k % len(order)
        order = order[off:] + order[:off]
        for i in (reversed(order) if k % 2 else order):
            samples[i].append(runners[i].run() * 1000 / copies)
    for i in failed:
        samples[i] = [float("nan")] * reps
    return samples


def main():
    stable, cand = (Path(a).read_text() for a in sys.argv[1:3])
    names, sources = ["stable", "cand", "cand_copy"], [stable, cand, cand]
    for name, reps in ABLATIONS.items():
        src = cand
        for old, new, count in reps:
            found = src.count(old)
            if found != count:
                raise SystemExit(f"{name}: expected {count} of {old!r}, found {found}")
            src = src.replace(old, new)
        names.append(name)
        sources.append(src)
    for fam, gen, n, o, g in CASES:
        bc = compile_src(gen(n), o, g)
        copies = max(1, 4096 // n)
        samples = run_case(sources, bc, copies, 21)
        c = samples[1]
        base = median(c)
        print(f"=== {fam} n={n} O{o}g{g}: cand {base:.3f} ms/chunk, stable {median(samples[0]):.3f}"
              f" (q {median(x / y for x, y in zip(c, samples[0])):.4f})", flush=True)
        print(f"{'variant':20} {'ms':>8} {'vs cand us/arm':>15} {'q vs cand':>10}")
        for name, s in zip(names, samples):
            d = median(y - x for x, y in zip(c, s)) * 1000 / n
            q = median(y / x for x, y in zip(c, s))
            print(f"{name:20} {median(s):8.3f} {d:+15.3f} {q:10.4f}")


if __name__ == "__main__":
    main()
