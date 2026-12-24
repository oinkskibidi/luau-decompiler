"""Cross-optimization regressions: the whole trace must match one original endpoint."""
from collections import Counter
from pathlib import Path
import re
import sys

from harness_r3 import CONFIGS, Decompiler, code_offsets, load_cases, roblox_encode, run_program


def compare(build):
    cases = (load_cases("tests/regress.d/0021-power-saved-reads.luau")
             + load_cases("tests/regress.d/0152-cr-cross-level-power.luau"))
    assert cases
    cases.extend(load_cases("tests/regress.d/0008-cross-level-table-sizing.luau"))
    cases.extend(load_cases("tests/regress.d/0014-mixed-endpoint-array-field.luau"))
    tables = load_cases("tests/regress.d/0034-dg-unsized-tables.luau")
    cases.extend(case for case in tables if case[0].startswith(("DG_CG1C_MV_", "DG_R19_")))
    cases.extend(load_cases("tests/regress.d/0068-cross-level-constructor.luau"))
    cases.extend(load_cases("tests/regress.d/0069-stripped-table-order.luau"))
    cases.extend(load_cases("tests/regress.d/0126-buffered-table-stores.luau"))
    cases.extend(load_cases("tests/regress.d/0194-saved-receivers.luau"))
    cases.extend(load_cases("tests/regress.d/0193-unsized-grouping.luau"))
    fastcalls = load_cases("tests/regress.d/0005-fastcall-captured-argument.luau")
    cases.extend(case for case in fastcalls if case[0] != "AO_S384_LOCAL_LIMIT")
    keep, offsets = code_offsets(Path(build).read_text())
    plain = Decompiler(build)
    forced = Decompiler(build, ", forceDispatch=true")
    failures = Counter()
    comparisons = 0
    for name, src in cases:
        before = failures.total()
        originals = {cfg: run_program(src, *cfg) for cfg in CONFIGS}
        assert all(ok for ok, _, _ in originals.values()), name
        if name.startswith("AO_S384_"):
            assert all("=> RET " in trace for _, trace, _ in originals.values()), name
            if name.endswith("_WRITER"):
                assert originals[0, 0][1] != originals[2, 0][1], name
        for source, (_, expected, bc) in originals.items():
            for mode, dec, data in (("normal", plain, bc), ("forced", forced, bc),
                                    ("roblox", plain, roblox_encode(bc, offsets(bc)))):
                ok, text, errors = dec.decompile(data)
                assert ok and not errors, (name, mode, source, text)
                if name.startswith("AO_S384_") and source[0] == 2 and mode != "forced":
                    inline = re.search(r"math\.max\(\w+, \(\w+\(4\)\)\)", text)
                    assert bool(inline) == (not name.endswith("_WRITER")), (name, mode, source, text)
                if name == "DG_BUFFERED_OTHER_RECEIVER" and source[0] == 2 and mode != "forced":
                    assert " = {}" in text, (name, mode, source, text)
                # Either trace alone would also allow pinning the empty local to O0.
                if name == "R19_VARIABLE_KEY_OPEN_LIST" and source in ((0, 0), (0, 1)) and mode != "forced":
                    assert " = {}" in text, (name, mode, source, text)
                for target, (_, alternate, _) in originals.items():
                    # The computed key folds only at O1+, unlike forced O0 register stores (#14).
                    if name == "DG_R19_UNKNOWN_MIX" and mode == "forced" and source[0] == 0 and target[0] != 0:
                        continue
                    comparisons += 1
                    ok, got, _ = run_program(text, *target)
                    if not ok or got not in (expected, alternate):
                        key = name, mode
                        if not failures[key]:
                            print(key, source, "->", target, "expected", repr(expected),
                                  "or", repr(alternate), "got", repr(got))
                        failures[key] += 1
        print(name, "mismatches:", failures.total() - before, flush=True)
    print(build, comparisons, "comparisons; mismatches:", dict(failures))
    return failures


if __name__ == "__main__":
    sys.exit(bool(compare(sys.argv[1])))
