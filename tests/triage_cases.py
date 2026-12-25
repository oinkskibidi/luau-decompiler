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
            if name.startswith("BQ239_ANONYMOUS_"):
                # g1 can put the anonymous function directly in debug.info.
                assert attempts == 1 and re.search(r"\bfunction\(", text), (name, g, text)
                if name.endswith("_NAMED"):
                    assert calls.get("flip") == 1, (name, g, text)
                else:
                    assert not calls.get("second"), (name, g, text)
            if name.startswith("BQ239_") and g == 2:
                print(text)


def planner_controls(build):
    """Inject two cold decisions in the same matched chunk, before any printing."""
    src = dict(H.load_cases("tests/regress.d/0192-bq41-line-attribution.luau"))["BQ192_ISSUE_MIRROR_METHOD"]
    original = Path(build).read_text()
    plain = H.Decompiler(build)
    for name, anchor, change in (
        ("failure", "p.locvarsBefore = { list = locals }", 'error("prepass failure after rewrite")'),
        ("frame", "local function bqPrepare(chunk)", 'for _, f in chunk.protos do if f.debugname == "mirror" then f.keepCallFrame = true end end'),
    ):
        assert original.count(anchor) == 1
        text = original.replace(anchor, anchor + "\n\t" + change)
        entry = "local function decompileOnce(bytecode, options, outerSkip, clock0, ctorSkip, forceRefusals)"
        path = Path(f".scratch/control_{name}.luau")
        path.write_text(text.replace(entry, entry + "\n\tDecompiler.attempts += 1"))
        dec = H.Decompiler(str(path))
        for g in (1, 2):
            bc = H.compile_src(src, 2, g)
            dec.L.load_chunk("DEC.attempts = 0")()
            got, expected = dec.decompile(bc), plain.decompile(bc, None, False)
            attempts = dec.L.load_chunk("return DEC.attempts")()[0]
            assert got[0] and got == expected and got != plain.decompile(bc), (name, g, got)
            assert attempts == (2 if name == "failure" else 1), (name, g, attempts)
            print("CONTROL", name, g, attempts, "matches deinline=false")


def retry_reasons(build, k, n):
    """Scratch measurement: record actual discard sites, not differences in skip state."""
    import fuzz_r1
    import fuzz_r3b
    import fuzz_r5

    cases = [(module.__name__, seed, module.gen(seed))
             for module, seeds in ((fuzz_r1, [1, 75, 88, 108, 135, 187, 221, 299]),
                                   (fuzz_r3b, [31, 39, 68, 72, 73, 76, 82, 84, 94, 100, 147, 173]),
                                   (fuzz_r5, [16, 1000064, 1000096]))
             for seed in seeds]
    cases += [("suite", "D7", src) for name, src in H.load_cases("tests/regress.luau")
              if name.startswith("R100_R4A_D7_user_names")]
    assert len(cases) == 24
    text = Path(build).read_text()
    start = text.index("local function decompileOnce(")
    head, tail = text[:start], text[start:]
    probe = 'table.insert(Decompiler.probe, '
    tail = tail.replace("local chunk = parseAuto(bytecode, options)",
                        probe + '"ENTRY")\n\tlocal chunk = parseAuto(bytecode, options)', 1)
    for tag, anchor in (
        ("coverage", "outerSkip.noInline, outerSkip.inlineGap = true, chunk.inlineGap"),
        ("forced", "if forceRefusals and #forceRefusals.pending > 0 then"),
        ("outer", "if printer.retryOuter then"),
        ("ctor", "if printer.retryOuter or printer.retryCtor then"),
        ("undo", "if undo then"),
        ("guard", "if again then"),
        ("bt", "outerSkip.btTargetOnly = true"),
        ("bu", "outerSkip.buOff = true"),
        ("noRt", "outerSkip.noRt = true"),
    ):
        assert tail.count(anchor) == 1, anchor
        marker = probe + f'"{tag}")'
        if tag == "ctor":
            marker = "if printer.retryCtor then " + marker + " end"
        tail = tail.replace(anchor, anchor + "\n\t\t" + marker)
    text = head + tail
    text = text.replace("function Printer:refuseInlineSites(sites)",
                        "function Printer:refuseInlineSites(sites, reason)")
    lines = text.splitlines()
    for i, line in enumerate(lines):
        if "self:refuseInlineSites(" in line:
            extra = ' .. ":" .. tostring(header) .. ":" .. tostring(p.usedDispatch)' if "p.id" in line and "inlineUsers" in line else ""
            lines[i] = line.rstrip()[:-1] + f', "line{i+1}"{extra})'
    text = "\n".join(lines)
    for anchor, info in (
        ("self.chunk.outerSkip.needRt = true", '"rt:" .. tostring(name)'),
        ("skip[e.caller][e.callpc] = true", '"scope:" .. e.caller .. "/" .. e.callpc'),
        ("skip[site.caller][site.pc] = true", '"site:" .. reason .. ":" .. site.caller .. "/" .. site.pc .. ">" .. site.callee .. ":" .. tostring(self.chunk.protos[site.callee].debugname)'),
    ):
        assert text.count(anchor) == 1, anchor
        text = text.replace(anchor, anchor + "\n\t\t" + probe + info + ")")
    path = Path(".scratch/retry_reasons.luau")
    path.parent.mkdir(exist_ok=True)
    path.write_text(text)
    dec, plain = H.Decompiler(str(path)), H.Decompiler(build)
    clear = dec.L.load_chunk("DEC.probe = {}")
    result = dec.L.load_chunk('return table.concat(DEC.probe, ",")')

    def events():
        value = result()[0]
        return value.as_bytes().decode() if hasattr(value, "as_bytes") else str(value)

    for corpus, name, source in cases[k::n]:
        for g in [1, 2]:
            bc = H.compile_src(source, 2, g)
            clear()
            actual = dec.decompile(bc)
            assert actual[0] and actual == plain.decompile(bc), (name, g, actual[1][:180])
            log = events()
            clear()
            control = dec.decompile(bc, None, False)
            assert control[0], (name, g, control[1][:180])
            print("REASONS", corpus, name, g, log, "off:", events())
            if ((corpus == "fuzz_r3b" and name in (68, 73, 76, 82, 84))
                    or (corpus == "fuzz_r5" and name != 16) or corpus == "suite"):
                assert log == "ENTRY", (corpus, name, g, log)
                ok, trace, _ = H.run_program(source, 2, g)
                assert ok
                for target in range(3):
                    valid, alternate, _ = H.run_program(source, target, g)
                    assert valid and cross_check(actual[1], target, g, trace, alternate)[0] == "pass", (corpus, name, g, target)


def main(build, path, shard):
    k, n = map(int, shard.split("/"))
    cases = H.load_cases(path)
    confinement = path.name == "0239-inline-confinement.luau"
    if confinement:
        retry_reasons(build, k, n)
        if k == 0:
            planner_controls(build)
        elif k == 1:
            subprocess.run([sys.executable, "-u", Path(H.__file__).with_name("cross_power.py"), build], check=True)
        cases += H.load_cases("tests/regress.d/0192-bq41-line-attribution.luau")
        cases += [case for case in H.load_cases("tests/regress.luau")
                  if case[0].startswith(("R092_BQ_", "R092_CF", "R093_BQ_", "R092_XO", "R092_TWN",
                                         "R092_NCOST", "R092_FRM", "R092_R5C_HELD1", "R041_", "R065"))]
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
