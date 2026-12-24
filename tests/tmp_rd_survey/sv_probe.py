"""One-off CI probe to dump normal-mode decompiler output for SV01-SV19."""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import harness_r3 as H

DEFAULT_CFGS = [(0, 2), (1, 2), (2, 2)]

def main():
    build = sys.argv[1]
    path = sys.argv[2]
    d = H.Decompiler(build)
    print(f"# sv_probe build={build} tests={path}", flush=True)
    for name, src in H.load_cases(path):
        allowed, opts = H.case_directives(src)
        present = re.findall(r"^\s*--@ present: (.*?)\s*$", src, flags=re.M)
        absent = re.findall(r"^\s*--@ absent: (.*?)\s*$", src, flags=re.M)
        m = re.search(r"^\s*--@ configs: (.*?)\s*$", src, flags=re.M)
        declared = [tuple(int(x) for x in re.findall(r"\d", c)) for c in m.group(1).split()] if m else list(H.CONFIGS)
        cfgs = []
        for c in DEFAULT_CFGS + declared:
            if c not in cfgs:
                cfgs.append(c)
        print(f"\n=== CASE {name} (declared={[f'O{o}g{g}' for o, g in declared]}) ===", flush=True)
        for O, g in cfgs:
            st, det, text = H.check(d, src, O, g, opts=opts)
            text = text or ""
            problems = []
            if st != "pass":
                problems.append(f"behaviour {st}: {det[:160]}")
            problems += [f"missing {p!r}" for p in present if p not in text]
            problems += [f"unwanted {a!r}" for a in absent if a in text]
            tag = "PASS" if not problems else ("BEHAVIOUR" if st != "pass" else "STYLE")
            mark = " [declared]" if (O, g) in declared else " [extra]"
            print(f"--- {name} O{O}g{g}{mark}: {tag} " + ("; ".join(problems) if problems else "ok"), flush=True)
            print(text.rstrip("\n"), flush=True)
            print(f"--- END {name} O{O}g{g} ---", flush=True)
    print("# SV_PROBE COMPLETE", flush=True)

if __name__ == "__main__":
    main()
