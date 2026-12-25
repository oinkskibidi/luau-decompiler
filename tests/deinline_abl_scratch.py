"""Scratch only (not for merge): deinline_methods n=512, uninstrumented ablations of the candidate.

Each ablation removes one cost center by one anchored text replacement. The saving it shows is an upper bound for an
exact cut of that cost center, valid only where its output is identical to the candidate's (printed per config).
ownfast skips the owner lookup for lines inside a leaf function's own range; that is exact only for a function whose
range no non-ancestor range overlaps (true for every method of this family), so an exact cut adds that precheck.
cand_all_same applies every output-identical ablation except nocov (the whole BQ4.1 pass) together.
"""
import hashlib
import sys
from pathlib import Path
from statistics import median

sys.path.insert(0, str(Path(__file__).resolve().parent))
from deinline_prof_scratch import (CONFIGS, COPIES, N, PLAIN, compile_src, deinline_methods, interleave, load, patch,
                                   plain, runner, us_per_method)

REPS = 15
COV = "\tif next(chunk.inlineCallers) and not chunk.inlineCoverageComplete() then\n"
IMPORTS = ("\tlocal tableHints = false\n\tfor _, p in chunk.protos do\n\t\tfor _, ins in p.code do\n"
           "\t\t\tif ins.op == OP.GETIMPORT then\n\t\t\t\ttableHints = true\n\t\t\t\tbreak\n\t\t\tend\n\t\tend\n"
           "\t\tif tableHints then\n\t\t\tbreak\n\t\tend\n\tend\n")
FIXF = "\t\tvar.fixfWritten = true -- not a constant local for Luau any more\n\t\tif not var.fixfTree then\n"
OWNERS = "\t\t\t\t\tfor _, owner in ownersOf(line) do\n"
ABLATIONS = {
    "nocov": [(COV, "\tif false then\n")],
    "ownfast": [(OWNERS, "\t\t\t\t\tfor _, owner in (if next(p.p) == nil and line >= p.linedefined and line <= sourceEnd(p)"
                         " then EMPTY_LIST else ownersOf(line)) do\n")],
    "noholds": [("function bqHoldsInline(chunk, F, sourceEnd)\n\tlocal holds = F.bqHoldsInline\n",
                 "function bqHoldsInline(chunk, F, sourceEnd)\n\tlocal holds = false\n")],
    "noreadfirst": [("(unsure[w] and readFirst(w))", "(unsure[w] and false)")],
    "noref": [("function FuncCtx:noteRef(name)\n\tlocal c = self\n", "function FuncCtx:noteRef(name)\n\tlocal c = nil\n")],
    "nohoist": [("function Printer:noteHoistable(fctx, out, vars, values)\n\tif fctx.dispatch then\n",
                 "function Printer:noteHoistable(fctx, out, vars, values)\n\tif true then\n")],
    "nofixf": [(FIXF, FIXF.replace("if not var.fixfTree then", "if true then"))],
    "noimports": [(IMPORTS, "\tlocal tableHints = false\n")],
    "noglobtree": [("\t\t\t\telseif i.tree then\n\t\t\t\t\twalk(i.tree)\n", "\t\t\t\telseif false then\n\t\t\t\t\twalk(i.tree)\n")],
}


def output_hash(r, bc):
    load(r, bc)
    res = list(r.output(r.bc, 0))
    out = res[0].as_bytes()
    return hashlib.sha256(out).hexdigest(), len(out), res[1] if len(res) > 1 else None


def main():
    base_path, cand_path = sys.argv[1:3]
    base, cand = Path(base_path).read_text(), Path(cand_path).read_text()
    for label, path in (("base", base_path), ("candidate", cand_path)):
        print(f"{label} {path} sha256 {hashlib.sha256(Path(path).read_bytes()).hexdigest()}")
    print(f"deinline_methods n={N} copies={COPIES} reps={REPS} (uninstrumented ablations)", flush=True)

    variants = [("base", base, []), ("base_copy", base, []), ("cand", cand, [])]
    for name, edits in ABLATIONS.items():
        src = patch(cand, edits, name)
        if src is not None:
            variants.append(("cand_" + name, src, edits))
    items = {name: runner(src, PLAIN) for name, src, _ in variants}
    bcs = {}
    for o, g in CONFIGS:
        bc = compile_src(deinline_methods(N), o, g)
        if not bc or not bc[0]:
            raise SystemExit(f"compile failed: {bc[1:200]!r}")
        bcs[(o, g)] = bc

    same = {name: True for name, _, _ in variants}
    print("\n=== output per config (sha256 / bytes / errors) and identity with cand")
    for (o, g), bc in bcs.items():
        ref = output_hash(items["cand"], bc)
        for name, _, _ in variants:
            h = output_hash(items[name], bc)
            same[name] = same[name] and h[0] == ref[0]
            print(f"O{o}g{g} {name:18} {h[0][:16]} {h[1]:7} errors {h[2]} {'same as cand' if h[0] == ref[0] else 'DIFF'}")

    keep = [(n, e) for n, _, e in variants[3:] if same[n] and n != "cand_nocov"]
    if len(keep) >= 2:
        src = patch(cand, [x for _, e in keep for x in e], "all_same")
        if src is not None:
            name = "cand_all_same"
            variants.append((name, src, []))
            items[name] = runner(src, PLAIN)
            print(f"{name} = " + " + ".join(n[5:] for n, _ in keep))
            for (o, g), bc in bcs.items():
                h = output_hash(items[name], bc)
                same[name] = same.get(name, True) and h[0] == output_hash(items["cand"], bc)[0]
                print(f"O{o}g{g} {name:18} {h[0][:16]} {h[1]:7} errors {h[2]}"
                      f" {'same as cand' if same[name] else 'DIFF'}")

    for (o, g), bc in bcs.items():
        print(f"\n######## O{o}g{g} bytecode {len(bc)} bytes sha256 {hashlib.sha256(bc).hexdigest()[:16]}", flush=True)
        order = [n for n, _, _ in variants]
        plain_items = [(items[n], 0) for n in order]
        for r, _ in plain_items:
            load(r, bc)
            plain(r, 0)
        samples = dict(zip(order, interleave(plain_items, REPS, plain)))
        ref = [(a["TOTAL"] + b["TOTAL"]) / 2 for a, b in zip(samples["base"], samples["base_copy"])]
        cand_s = samples["cand"]
        phases = sorted({p for s in samples.values() for x in s for p in x if p != "TOTAL"})
        print(f"{'variant':18} {'ms':>8} {'q vs base':>9} {'us/m vs base':>12} {'saving us/m':>11}  output   "
              + " ".join(f"{p[:10]:>10}" for p in phases))
        for n in order:
            s = samples[n]
            tot = [x["TOTAL"] for x in s]
            save = median(us_per_method(c["TOTAL"] - x["TOTAL"]) for x, c in zip(s, cand_s))
            ph = [median(us_per_method(c.get(p, 0) - x.get(p, 0)) for x, c in zip(s, cand_s)) for p in phases]
            print(f"{n:18} {median(tot) * 1000 / COPIES:8.2f} {median(t / b for t, b in zip(tot, ref)):9.4f}"
                  f" {median(us_per_method(t - b) for t, b in zip(tot, ref)):+12.2f} {save:+11.2f}  "
                  f"{'same' if same[n] else 'DIFF':5}    " + " ".join(f"{v:+10.2f}" for v in ph))
        print(f"noise (base_copy - base): "
              f"{median(us_per_method(b['TOTAL'] - a['TOTAL']) for a, b in zip(samples['base'], samples['base_copy'])):+.2f}"
              " us/method; saving = cand - variant, paired per round; phase columns are savings per phase", flush=True)


if __name__ == "__main__":
    main()
