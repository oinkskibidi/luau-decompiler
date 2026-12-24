"""Shared input selection for robust_r2 and the gate's independent coverage counts."""
from itertools import islice

import harness_r3 as H

FULL, EDGE = 4096, 2048
BIG = 49102  # Largest compiled variant at 821fbe2: R054d_guard_nesting_budget_across_nested_loops O2g2.
MAX_INTERIOR_COST = sum(range(EDGE, BIG - EDGE, 7))
DEFAULT_NFLIP = 300


def compiled_chunks(cases):
    for name, src in cases:
        allowed, opts = H.case_directives(src)
        for O, g in ((0, 0), (2, 2), (1, 1)):
            bc = H.compile_src(src, O, g)
            if bc[:1] != b"\x00":
                yield name, O, g, opts, bc, allowed


def truncation_ranges(vlen):
    if vlen <= FULL:
        return 1, (range(1, vlen),)
    stride = 7
    interior = range(EDGE, vlen - EDGE, stride)
    if vlen > BIG:
        # Sum each candidate range in constant time, without walking the prefixes.
        while len(interior) * (interior[0] + interior[-1]) // 2 > MAX_INTERIOR_COST:
            stride += 2
            interior = range(EDGE, vlen - EDGE, stride)
    return stride, (range(1, EDGE), interior, range(vlen - EDGE, vlen))


def lane_flips(rng, flip_input, nflip, lane, lanes):
    def mutations():
        for _ in range(nflip // 10):
            b = bytearray(flip_input)
            for _ in range(rng.randint(1, 4)):
                b[rng.randrange(1, len(b))] = rng.randrange(256)
            yield b

    # Exhaust the full stream, including skipped mutations after the last selected one.
    return islice(mutations(), lane, None, lanes)


def expected_inputs(cases, lanes):
    """Count inputs from source alone. Encoding changes opcodes, not the variant length."""
    chunks = truncations = 0
    striped = [0] * lanes
    for _, _, _, _, bc, allowed in compiled_chunks(cases):
        chunks += 1
        _, ranges = truncation_ranges(len(bc))
        points = sum(map(len, ranges))
        variants = int(bool(allowed & {"normal", "forced"})) + int("roblox" in allowed)
        truncations += variants * points
        for k in range(lanes):
            striped[k] += variants * len(range(k, points, lanes))
    flips = DEFAULT_NFLIP // 10
    return (chunks, truncations, chunks * flips), [
        (chunks, striped[k], chunks * len(range(k, flips, lanes))) for k in range(lanes)
    ]
