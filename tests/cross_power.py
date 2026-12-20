"""Cross-optimization regressions: the whole trace must match one original endpoint."""
from collections import Counter
from pathlib import Path
import sys

from harness_r3 import CONFIGS, Decompiler, code_offsets, load_cases, roblox_encode, run_program


def compare(build):
    cases = [(name, src) for name, src in load_cases("tests/regress.luau")
             if name.startswith(("R_CR_", "R_CS_", "R_CQ_"))]
    assert cases
    keep, offsets = code_offsets(Path(build).read_text())
    plain = Decompiler(build)
    forced = Decompiler(build, ", forceDispatch=true")
    failures = Counter()
    for name, src in cases:
        originals = {cfg: run_program(src, *cfg) for cfg in CONFIGS}
        assert all(ok for ok, _, _ in originals.values()), name
        for source, (_, expected, bc) in originals.items():
            for mode, dec, data in (("normal", plain, bc), ("forced", forced, bc),
                                    ("roblox", plain, roblox_encode(bc, offsets(bc)))):
                ok, text, errors = dec.decompile(data)
                assert ok and not errors, (name, mode, source, text)
                for target, (_, alternate, _) in originals.items():
                    ok, got, _ = run_program(text, *target)
                    if not ok or got not in (expected, alternate):
                        key = name, mode
                        if not failures[key]:
                            print(key, source, "->", target, "expected", repr(expected),
                                  "or", repr(alternate), "got", repr(got))
                        failures[key] += 1
    print(build, len(cases) * 3 * len(CONFIGS)**2, "comparisons; mismatches:", dict(failures))
    return failures


if __name__ == "__main__":
    sys.exit(bool(compare(sys.argv[1])))
