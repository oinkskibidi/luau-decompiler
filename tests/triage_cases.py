"""Non-gating ledger triage. Usage: triage_cases.py BUILD TESTS K/N."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

import harness_r3 as H
from cross_power import attempt_counter, bq239_calls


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


def inspect_sites(build, directory):
    # Scratch CI only. Log the matcher and first real gap without changing either oracle build.
    src = Path(build).read_text()
    anchor = "\t-- v16k deinline2 BQ4.1: every possible inline region"
    assert src.count(anchor) == 1
    extra = ' .. " channel=" .. tostring(bqFrameChannel(chunk))' if "local function bqFrameChannel(" in src else ""
    src = src.replace(anchor, """
	if not outerSkip.noInline then
		local function label(id)
			return chunk.protos[id].debugname or tostring(id)
		end
		local hits = {}
		for id, sites in chunk.inlineUsers do
			for _, site in sites do
				table.insert(hits, label(site.caller) .. ">" .. label(id))
			end
		end
		chunk.inlineCoverageComplete()
		local gap = chunk.inlineGap
		Decompiler.report = table.concat(hits, ",") .. " gap=" .. (if gap then
			label(gap.caller) .. ">" .. label(gap.owner) .. ":" .. gap.line else "-")""" + extra + """
	end
""" + anchor)
    path = Path(directory) / "sites.luau"
    path.write_text(src)
    dec = H.Decompiler(str(path))
    read = dec.L.load_chunk("local s = DEC.report DEC.report = nil return s or '?'")

    def inspect(bc, text):
        ok, copy, _ = dec.decompile(bc)
        assert ok and copy == text
        value = read()[0]
        return value.as_bytes().decode() if hasattr(value, "as_bytes") else str(value)
    return inspect


def cross_levels(build, cases, directory):
    keep, offsets = H.code_offsets(Path(build).read_text())
    plain = H.Decompiler(build)
    forced = H.Decompiler(build, ", forceDispatch=true")
    inspect = inspect_sites(build, directory) if Path(build).name in (
        "probe_nocover.luau", "step_a.luau", "main_953e026.luau", "pr225_7f01924.luau"
    ) else None
    counted = attempt_counter(build)
    for name, src in cases:
        allowed, opts = H.case_directives(src)
        originals = {cfg: H.run_program(src, *cfg) for cfg in H.CONFIGS}
        traces = {}
        for (o, g), (ok, trace, _) in originals.items():
            traces.setdefault(trace, []).append(f"{o}{g}")
        print("ORIGINAL", name, [(cs, t) for t, cs in traces.items()])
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
                if name.startswith("BQ239_") and o == 2 and g and mode != "forced":
                    for callee, wanted, actual in bq239_calls(name, text):
                        print("CALLS", name, mode, g, callee, wanted, actual, "OK" if actual == wanted else "MISS")
                    if mode == "normal":
                        if name.startswith("BQ239_S"):
                            ok, again, errors, attempts = counted(data)
                            assert ok and not errors and again == text, (name, g)
                            print("ATTEMPTS", name, g, attempts)
                        if inspect:
                            print("SITES", name, g, inspect(bc, text))
                        print("TEXT", name, g, repr(text))
                for (target, debug), (valid, alternate, _) in originals.items():
                    if (target, debug) == (o, g) or not valid or (debug != g and not name.startswith("BQ239_")):
                        continue
                    status, got = cross_check(text, target, debug, expected, alternate)
                    if status != "pass":
                        reason = "mismatch" if status == "mismatch" else "execution/compile error"
                        print(f"FAIL [{mode}] {name} O{o}g{g}->O{target}g{debug} {reason}: "
                              f"{expected[:100]!r} or {alternate[:100]!r}, got {got[:100]!r}")


def main(build, path, shard):
    k, n = map(int, shard.split("/"))
    cases = H.load_cases(path)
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
                if name.startswith(("BQ239_", "BT_", "CF_", "CG_", "CH_", "CI_", "CJ_", "CO_",
                                    "CQ_", "CR_", "CS_", "DG_", "DH_", "DR_", "DT_", "R19_")):
                    cross.append((name, src))
        subprocess.run([sys.executable, "-u", Path(H.__file__), build, suite,
                        "normal", "forced", "roblox"], check=True)
    if cross:
        print(f"# Cross-level cases: {len(cross)} (all debug levels for BQ239)")
        with tempfile.TemporaryDirectory() as directory:
            cross_levels(build, cross, directory)
    print("# TRIAGE COMPLETE")


if __name__ == "__main__":
    main(sys.argv[1], Path(sys.argv[2]), sys.argv[3])
