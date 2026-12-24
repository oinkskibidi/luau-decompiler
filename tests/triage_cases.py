"""Non-gating ledger triage. Usage: triage_cases.py BUILD TESTS K/N."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

import harness_r3 as H


def exclusion(path, name, src):
    if "modules" in path.parts or re.search(r"(?m)^[^-\n]*\brequire\s*[(\"']", src):
        return "module fixture"
    if re.search(r"(?m)^\s*--@\s*(present|absent|present_re|absent_re|count|regex):", src):
        return "readability"
    if path.name != "open_bugs.luau":
        return None
    if name.startswith(("RD", "DA_", "DF_", "DM_")):
        return "readability"
    if name.startswith(("CB_", "DN_", "DS_", "DV_")):
        return "scaling"


def cross_check(text, target, g, expected, alternate):
    """As in cross_power, accept either complete original trace, never a mix."""
    ran, got, bc = H.run_program(text, target, g)
    if not ran:
        if bc[:1] == b"\0":
            return "recompile", got
        return ("timeout" if got == "TIMEOUT" else "harness"), got
    return ("pass" if got in (expected, alternate) else "mismatch"), got


def cross_levels(build, cases):
    keep, offsets = H.code_offsets(Path(build).read_text())
    plain = H.Decompiler(build)
    forced = H.Decompiler(build, ", forceDispatch=true")
    comparisons = 0
    for name, src in cases:
        allowed, opts = H.case_directives(src)
        originals = {cfg: H.run_program(src, *cfg) for cfg in H.CONFIGS}
        for (o, g), (ok, expected, bc) in originals.items():
            if not ok:  # Already reported by harness_r3 as badtest.
                continue
            for mode in sorted(allowed):
                data = H.roblox_encode(bc, offsets(bc)) if mode == "roblox" else bc
                dec = forced if mode == "forced" else plain
                success, text, _ = dec.decompile(data, *opts)
                if not success:
                    print(f"FAIL [{mode}] {name} O{o}g{g} decomp_error: {text[:120]}")
                    continue
                for target in range(3):
                    valid, alternate, _ = originals[target, g]
                    if target == o or not valid:
                        continue
                    status, got = cross_check(text, target, g, expected, alternate)
                    comparisons += 1
                    if status != "pass":
                        reason = "mismatch" if status == "mismatch" else "execution/compile error"
                        print(f"FAIL [{mode}] {name} O{o}g{g}->O{target}g{g} {reason}: "
                              f"{expected[:100]!r} or {alternate[:100]!r}, got {got[:100]!r}")
    print("Cross-level comparisons", comparisons)


def inline_probe(build, cases):
    from cross_power import attempt_counter
    counted = attempt_counter(build)
    for name, src in cases:
        if not name.startswith(("BQ239_", "BQ192_", "R092_XO0", "R092_BQ_NORMAL")):
            continue
        for g in (1, 2):
            ok, text, errors, attempts = counted(H.compile_src(src, 2, g))
            assert ok and not errors, (name, g, text)
            names = re.findall(r"\blocal function (\w+)\(", text)
            calls = {fn: len(re.findall(rf"\b{fn}\(", text)) - 1 for fn in names}
            print("ATTEMPTS", name, g, attempts, calls)
            if name.startswith("BQ239_") and g == 2:
                print(text)


def main(build, path, shard):
    k, n = map(int, shard.split("/"))
    cases = H.load_cases(path)
    confinement = path.name == "0239-inline-confinement.luau"
    if confinement:
        cases += H.load_cases("tests/regress.d/0192-bq41-line-attribution.luau")
        cases += [case for case in H.load_cases("tests/regress.luau")
                  if case[0].startswith(("R092_BQ_", "R092_CF", "R093_BQ_", "R092_XO", "R092_TWN",
                                         "R092_NCOST", "R092_FRM", "R092_R5C_HELD1", "R041_", "R065a_", "R065b_"))]
        for other in ("0035-inline-extent", "0035-ledger-folded-heads", "0041-nested-closure-copies"):
            cases += H.load_cases(f"tests/regress.d/{other}.luau")
        inline_probe(build, cases[k::n])
    if not cases or not 0 <= k < n <= 4:
        raise SystemExit("Expected sectioned tests and a zero-based shard K/N (N <= 4)")
    cross = []
    with tempfile.TemporaryDirectory() as directory:
        suite = Path(directory) / path.name
        with suite.open("w") as out:
            for name, src in cases[k::n]:
                reason = exclusion(path, name, src)
                if reason:
                    print(f"not-applicable {name}: {reason}")
                    continue
                print(f"CASE {name}")
                out.write(f"--== {name}\n{src}\n")
                if confinement or name.startswith(("BT_", "CF_", "CG_", "CH_", "CI_", "CJ_", "CO_",
                                    "CQ_", "CR_", "CS_", "DG_", "DH_", "DR_", "DT_", "R19_")):
                    cross.append((name, src))
        subprocess.run([sys.executable, "-u", Path(H.__file__), build, suite,
                        "normal", "forced", "roblox"], check=True)
    if cross:
        print(f"# Cross-level cases: {len(cross)} (debug level held constant)")
        cross_levels(build, cross)
    print("# TRIAGE COMPLETE")


if __name__ == "__main__":
    main(sys.argv[1], Path(sys.argv[2]), sys.argv[3])
