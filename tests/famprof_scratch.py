"""Scratch only: paired stable-vs-candidate profile of single scaling chunks (absolute ms per decompile)."""
import sys
from pathlib import Path
from statistics import median

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cpugate_r1 import Runner
from harness_r3 import compile_src
from prof_r3 import instrument, MEASURE


def returns(n):
    return "local x = ...\n" + "".join(f"if x == {i} then return {i} end\n" for i in range(n)) + "return -1"


def elseif_locals(n):
    arms = [f"x == {i} then local y = f(x) r = y + y" for i in range(n)]
    return "local x, f = ...\nlocal r = 0\nif " + "\nelseif ".join(arms) + "\nend\nreturn r"


CASES = [("returns", returns, 1024), ("elseif_locals", elseif_locals, 512), ("elseif_locals", elseif_locals, 64)]


def rows(runner, wrapped):
    result = runner.measure(runner.chunks, wrapped)[0]
    text = result.as_bytes().decode() if hasattr(result, "as_bytes") else str(result)
    out = {}
    for line in text.splitlines():
        name, t, c = line.split()
        out[name] = (float(t), int(c))
    return out


def run_case(sources, bc, copies, reps, wrapped):
    runners = []
    for s in sources:
        r = Runner((instrument(s) if wrapped else s).encode(), [bc] * copies)
        r.measure = r.vm.load_chunk(MEASURE)
        rows(r, wrapped)
        runners.append(r)
    samples = [[] for _ in runners]
    for k in range(reps):
        order = list(range(len(runners)))
        off = k % len(order)
        order = order[off:] + order[:off]
        for i in (reversed(order) if k % 2 else order):
            samples[i].append(rows(runners[i], wrapped))
    names = {n for s in samples for r in s for n in r}
    out = []
    for name in names:
        per = [[r.get(name, (0, 0))[0] * 1000 / copies for r in s] for s in samples]
        change = median(z - (x + y) / 2 for x, y, z in zip(*per))
        noise = median(y - x for x, y, z in zip(*per))
        calls = [median(r.get(name, (0, 0))[1] for r in s) / copies for s in samples]
        out.append((change, name, median(per[0]), median(per[2]), noise, calls))
    totals = [[sum(t for t, _ in r.values()) * 1000 / copies for r in s] for s in samples]
    total = (median(totals[0]), median(totals[2]), median(z / ((x + y) / 2) for x, y, z in zip(*totals)))
    return sorted(out, reverse=True), total


def main():
    base, cand = sys.argv[1:3]
    sources = [Path(base).read_text()]
    sources += [sources[0], Path(cand).read_text()]
    for name, gen, n in CASES:
        for o, g in ((1, 2), (2, 0)):
            bc = compile_src(gen(n), o, g)
            copies = max(1, 4096 // n)
            for wrapped, reps in ((False, 15), (True, 9)):
                table, (tb, tc, q) = run_case(sources, bc, copies, reps, wrapped)
                kind = "functions (exclusive, instrumented)" if wrapped else "passes"
                print(f"=== {name} n={n} O{o}g{g} bc={len(bc)} {kind}: base {tb:.2f} ms cand {tc:.2f} ms q {q:.4f}"
                      f" (per arm {(tc - tb) * 1000 / n:+.2f} us)", flush=True)
                print(f"{'name':36} {'base ms':>9} {'cand ms':>9} {'chg ms':>8} {'us/arm':>8} {'noise':>7}  calls b -> c")
                for change, fn, b, c, noise, calls in table[: (40 if wrapped else 12)]:
                    print(f"{fn:36} {b:9.3f} {c:9.3f} {change:+8.3f} {change * 1000 / n:+8.2f} {noise:+7.3f}"
                          f"  {calls[0]:9.1f} -> {calls[2]:9.1f}")
                if wrapped:
                    print("  ... most negative:")
                    for change, fn, b, c, noise, calls in table[-8:]:
                        print(f"{fn:36} {b:9.3f} {c:9.3f} {change:+8.3f} {change * 1000 / n:+8.2f} {noise:+7.3f}"
                              f"  {calls[0]:9.1f} -> {calls[2]:9.1f}")


if __name__ == "__main__":
    main()
