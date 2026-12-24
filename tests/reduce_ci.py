"""Reduce one suite case or generator seed, preserving an explicit failure kind."""
import argparse
from functools import lru_cache
import importlib
from itertools import zip_longest
from pathlib import Path
import re

import harness_r3 as H
from hunt_r1 import CROSS_CONFIGS, CROSS_MODES, GENERATORS, cross_runner

ADDRESS = re.compile(r"0x[0-9a-fA-F]+")


def repo_file(value):
    path = Path(value)
    root = Path(__file__).resolve().parents[1]
    if path.is_absolute() or not (root / path).resolve().is_relative_to(root) or not (root / path).is_file():
        raise argparse.ArgumentTypeError("expected an existing repository-relative file")
    return root / path


def optional_seed(value):
    if not value:
        return None
    if not value.isascii() or not value.isdecimal():
        raise argparse.ArgumentTypeError("expected a nonnegative decimal seed")
    return int(value)


def source_for(case_file, case_name, generator, seed):
    if case_file and case_name and not generator and seed is None:
        cases = [src for name, src in H.load_cases(case_file) if name == case_name]
        if len(cases) != 1:
            raise ValueError(f"Expected exactly one case named {case_name!r}, found {len(cases)}")
        return cases[0]
    if generator in GENERATORS and seed is not None and not case_file and not case_name:
        return importlib.import_module(generator).gen(seed)
    raise ValueError("Provide either case_file and case_name, or generator and seed")


def trace_difference(expected, got):
    pairs = zip_longest(ADDRESS.sub("<address>", expected).split("\n"),
                        ADDRESS.sub("<address>", got).split("\n"))
    return next(((a, b) for a, b in pairs if a != b), None)


def oracle(build, config, mode, kind):
    first_difference = None

    def mismatch(endpoints, got):
        nonlocal first_difference
        differences = tuple(trace_difference(expected, got) for expected in endpoints)
        if None in differences:
            return "address_only"
        if first_difference is None:
            first_difference = differences
        elif differences != first_difference:
            return "different_mismatch"
        return "mismatch"

    if "->" in config:
        config = config.upper().replace("G", "g")
        if config not in CROSS_CONFIGS or mode not in CROSS_MODES or kind in ("fbcount", "roblox_diff"):
            raise ValueError("Unsupported cross config, mode or failure kind")
        results = cross_runner(build, [mode], [config])

        def cross_status(src):
            _, _, result, endpoints, got = next(results(src))
            if result == kind == "mismatch":
                return mismatch(endpoints, got)
            return result

        return cross_status

    o, g = int(config[1]), int(config[3])
    dec = H.Decompiler(build, ", forceDispatch=true" if mode == "forced" else "")
    if mode == "roblox":
        keep, offsets = H.code_offsets(build.read_text())
        plain = H.Decompiler(build)

    def status(src):
        bc = H.compile_src(src, o, g)
        if bc[:1] == b"\0":
            return "badtest"
        encoded = H.roblox_encode(bc, offsets(bc)) if mode == "roblox" else bc
        if kind == "fbcount":
            ok, text, _ = dec.decompile(encoded)
            return "fbcount" if ok and "state machine" in text else "no fallback"
        result, _, text = H.check(dec, src, o, g, bc=bc, decomp_input=encoded)
        if result == "mismatch" and kind == "mismatch":
            # H.check only reports the last 200 characters of each trace.
            ok, expected = H.run_bytecode(bc)
            ok2, got = H.run_bytecode(H.compile_src(text, o, g))
            if not ok or not ok2:
                return "rerun_failed"
            return mismatch((expected,), got)
        if mode == "roblox" and result == "pass":
            note = "-- note: 24 trailing bytes after the chunk were ignored\n"
            if plain.decompile(bc)[1] != text.removeprefix(note):
                return "roblox_diff"
        return result

    return status


def reduce_case(source, status, kind):
    actual = status(source)
    if actual != kind:
        raise ValueError(f"Failure did not reproduce: expected {kind}, got {actual}")

    @lru_cache(maxsize=256)
    def preserves(candidate):
        return status(candidate) == kind

    lines = source.splitlines(keepends=True)
    # Try deleting large contiguous chunks before shrinking to individual lines.
    granularity = 2
    while lines:
        width = (len(lines) + granularity - 1) // granularity
        for start in range(0, len(lines), width):
            candidate = lines[:start] + lines[start + width:]
            if preserves("".join(candidate)):
                lines = candidate
                granularity = max(2, granularity - 1)
                break
        else:
            if width == 1:
                break
            granularity = min(len(lines), granularity * 2)
    reduced = "".join(lines)
    if status(reduced) != kind:
        raise ValueError("Reduced case did not reproduce on final verification")
    return reduced


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", type=repo_file, required=True)
    parser.add_argument("--case-file", type=lambda value: repo_file(value) if value else None)
    parser.add_argument("--case-name", default="")
    parser.add_argument("--generator", choices=("", *GENERATORS), default="")
    parser.add_argument("--seed", type=optional_seed)
    configs = [f"o{o}g{g}" for o, g in H.CONFIGS] + [key.lower() for key in CROSS_CONFIGS]
    parser.add_argument("--config", type=str.lower, choices=configs, required=True)
    parser.add_argument("--mode", choices=("normal", "forced", "roblox"), required=True)
    parser.add_argument("--kind", choices=("mismatch", "decomp_error", "recompile", "timeout",
                                           "harness", "roblox_diff", "fbcount"), required=True)
    args = parser.parse_args()
    if args.kind == "roblox_diff" and args.mode != "roblox":
        parser.error("roblox_diff requires roblox mode")
    try:
        src = source_for(args.case_file, args.case_name, args.generator, args.seed)
        status = oracle(args.build, args.config, args.mode, args.kind)
    except ValueError as error:
        parser.error(str(error))
    reduced = reduce_case(src, status, args.kind)
    Path("reduced.luau").write_text(reduced)
    print(f"{args.kind} {args.config} {args.mode}: {len(src.splitlines())} → {len(reduced.splitlines())} lines")


if __name__ == "__main__":
    main()
