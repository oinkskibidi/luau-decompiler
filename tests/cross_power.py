"""Cross-optimization regressions: the whole trace must match one original endpoint."""
from collections import Counter
from pathlib import Path
import re
import sys

from harness_r3 import CONFIGS, Decompiler, code_offsets, load_cases, roblox_encode, run_program

# #192: restored calls a false BQ4.1 gap used to discard (case -> (call text, count at O2g1/g2, normal and roblox)).
BQ192_CALLS = {
    "BQ192_ISSUE_MIRROR_METHOD": ("mirror(", 2), "BQ192_ISSUE_MIRROR_LOCAL": ("mirror(", 2),
    "BQ192_ISSUE_PREDICATE": ("mirror(", 1), "BQ192_ASSIGNED_FIELD_FUNCTION": ("scale(", 2),
    "BQ192_CONNECT_CALLBACK": ("double(", 2), "BQ192_TABLE_OF_CLOSURES": ("triple(", 2),
    "BQ192_IIFE": ("bump(", 2), "BQ192_CLOSING_LINE_CONSUMER": ("shift(", 2),
    "BQ192_PLAIN_PREDICATE_TAIL": ("weight(", 2), "BQ192_COMPARISON_TAIL": ("weight(", 2),
    "BQ192_REVERSED_COMPARISON": ("weight(", 2),
}

# #239: behaviour alone cannot distinguish selective restoration from refusing the whole chunk.
# Counts exclude the definition. R20 retains one real call beyond the compiler's inline depth.
BQ239_CALLS = {
    **{f"R{i:02d}": {"f": 0} for i in range(1, 20)},
    "R20": {"f": 1},
    **{f"S{i:02d}": {"keep": 0} for i in range(1, 7)},
    "N01": {"inner": 0}, "N02": {"inner": 0}, "N03": {"child": 0},
    "N04": {"child": 0}, "N05": {"child": 0}, "N06": {"child": 0}, "N07": {"parent": 0},
    "A01": {"bool": 2}, "A02": {"flip": 2, "weight": 1}, "A03": {"bool": 2},
    "A04": {"missing": 2}, "A05": {"flip": 2}, "A06": {"bool": 2, "seen": 0},
    "A07": {"flip": 2}, "A08": {"flip": 2, "bool": 2},
    "E01": {"observed": 0, "bool": 2}, "E02": {"observed": 0, "bool": 2},
    "E03": {"observed": 0, "bool": 2}, "E04": {"weight": 1, "bool": 2},
    "C02": {"f": 0}, "C03": {"f": 0}, "C04": {"f": 0},
    **{f"X{i:02d}": {"F": 0} for i in range(1, 31) if i not in (7, 25)},
    "X33": {"F": 1}, "X34": {"F": 1}, "X35": {"F": 0}, "X36": {"F": 0},
    "X37": {"F": 0}, "X38": {"F": 1}, "X39": {"F": 0, "G": 2}, "X40": {"F": 0, "G": 2},
}


def bq239_calls(name, text):
    for callee, expected in BQ239_CALLS[name.split("_")[1]].items():
        assert f"local function {callee}(" in text, (name, callee, text)
        count = len(re.findall(rf"\b{callee}\(", text)) - 1
        yield callee, expected, count


def attempt_counter(build):
    """A decompiler that counts decompileOnce calls per decompile (test-only build text probe)."""
    src = Path(build).read_text()
    anchor = "local function decompileOnce(bytecode, options, outerSkip, clock0, ctorSkip, forceRefusals)\n"
    probe = src.replace(anchor, anchor + "\tDecompiler.attempts = (Decompiler.attempts or 0) + 1\n", 1)
    assert probe != src, "decompileOnce anchor not found in build"
    probe_path = Path(".scratch") / "cross_power_attempts.luau"
    probe_path.parent.mkdir(exist_ok=True)
    probe_path.write_text(probe)
    dec = Decompiler(str(probe_path))
    reset = dec.L.load_chunk("DEC.attempts = 0")
    count = dec.L.load_chunk("return DEC.attempts")

    def decompile(bc):
        reset()
        ok, text, errors = dec.decompile(bc)
        return ok, text, errors, int(count()[0])
    return decompile


def compare(build):
    cases = (load_cases("tests/regress.d/0021-power-saved-reads.luau")
             + load_cases("tests/regress.d/0152-cr-cross-level-power.luau"))
    assert cases
    cases.extend(load_cases("tests/regress.d/0008-cross-level-table-sizing.luau"))
    tables = load_cases("tests/regress.d/0034-dg-unsized-tables.luau")
    cases.extend(case for case in tables if case[0].startswith(("DG_CG1C_MV_", "DG_R19_")))
    cases.extend(load_cases("tests/regress.d/0068-cross-level-constructor.luau"))
    cases.extend(load_cases("tests/regress.d/0069-stripped-table-order.luau"))
    cases.extend(load_cases("tests/regress.d/0126-buffered-table-stores.luau"))
    cases.extend(load_cases("tests/regress.d/0194-saved-receivers.luau"))
    cases.extend(load_cases("tests/regress.d/0193-unsized-grouping.luau"))
    cases.extend(load_cases("tests/regress.d/0192-bq41-line-attribution.luau"))
    cases.extend(load_cases("tests/regress.d/0239-bq41-confinement.luau"))
    fastcalls = load_cases("tests/regress.d/0005-fastcall-captured-argument.luau")
    cases.extend(case for case in fastcalls if case[0] != "AO_S384_LOCAL_LIMIT")
    keep, offsets = code_offsets(Path(build).read_text())
    plain = Decompiler(build)
    forced = Decompiler(build, ", forceDispatch=true")
    counted = attempt_counter(build)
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
                if name in BQ192_CALLS and source[0] == 2 and source[1] > 0 and mode != "forced":
                    call, count = BQ192_CALLS[name]
                    assert text.count(call) == count + 1, (name, mode, source, text)  # + the definition
                    if mode == "normal":
                        _, again, _, attempts = counted(data)
                        assert again == text and attempts == 1, (name, source, attempts)
                if name.startswith("BQ192_NEG_") and source[0] == 2 and source[1] > 0 and mode == "normal":
                    attempts = counted(data)[3]
                    print("BQ192 attempts", name, source, attempts, flush=True)
                    assert attempts in (1, 2), (name, source, attempts)
                if name.startswith("BQ239_") and source[0] == 2 and source[1] > 0 and mode != "forced":
                    for callee, wanted, actual in bq239_calls(name, text):
                        assert actual == wanted, (name, mode, source, callee, wanted, actual, text)
                if name == "DG_BUFFERED_OTHER_RECEIVER" and source[0] == 2 and mode != "forced":
                    assert " = {}" in text, (name, mode, source, text)
                # Either trace alone would also allow pinning the empty local to O0.
                if name == "R19_VARIABLE_KEY_OPEN_LIST" and source in ((0, 0), (0, 1)) and mode != "forced":
                    assert " = {}" in text, (name, mode, source, text)
                for target, (_, alternate, _) in originals.items():
                    # Forced O0 register stores do not follow target prediction (#14).
                    if (mode == "forced" and source[0] == 0 and target[0] != 0
                            and name in ("DG_R19_UNKNOWN_MIX", "R19_SINGLE_ARRAY_KEY")):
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
