"""robust_r2.py BUILD TESTFILE [nflip] [--shard K/N] [--lane K/N] [--list-points [--raw-offsets]] -- malformed-input checks. --shard K/N checks only the cases
whose index i has i % N == K (0 <= K < N), so N processes can run the whole check in parallel. r2 of robust_r1.py: identical checks, but for
chunks longer than FULL bytes the truncations are sampled (both EDGE regions and every 7th interior position).
Above BIG, use the smallest odd stride >= 7 that keeps the sum of interior prefix lengths at or below BIG's.
Odd strides are coprime with the 4-byte instruction size, so every offset within instructions is still hit.
The large generated regression cases (R054*, R058) made the exhaustive version quadratic in practice.
--list-points only lists case, config, encoding, bytes, stride, count and SHA-256 of comma-separated offsets (TSV).
--raw-offsets appends those offsets. --lane stripes each variant's truncations and each chunk's mutations by ordinal.
 1. every (sampled) strict truncation of every compiled case (plain and Roblox-encoded) must raise a clean error
 2. random byte corruption: decompile must return or raise a string error; never hang / crash the VM
 3. auto-detect ambiguity: count chunks whose plain AND 227-decoding both look valid
"""
import argparse, hashlib, sys, random, time, pluau, harness_r3 as H
from itertools import chain, islice
from robust_inputs import BIG, DEFAULT_NFLIP, compiled_chunks, lane_flips, truncation_ranges


def partition(value):
    k, n = map(int, value.split("/"))
    if not 0 <= k < n:
        raise argparse.ArgumentTypeError("expected K/N with 0 <= K < N")
    return k, n


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("build")
parser.add_argument("path")
parser.add_argument("nflip", nargs="?", type=int, default=DEFAULT_NFLIP)
parser.add_argument("--shard", type=partition, default=(0, 1))
parser.add_argument("--lane", type=partition, default=(0, 1))
parser.add_argument("--list-points", action="store_true")
parser.add_argument("--raw-offsets", action="store_true")
args = parser.parse_intermixed_args()
if args.raw_offsets and not args.list_points:
    parser.error("--raw-offsets requires --list-points")
shard_k, shard_n = args.shard
lane, lanes = args.lane
src_dec = open(args.build).read()
L = pluau.Lua(); L.globals().set("DEC", L.load_chunk(src_dec, name="=dec")()[0])
f = L.load_chunk("""local bc, key, forced, ctor, deinline = ...
local o = {header=false, vectorCtor=ctor, deinline=deinline}
if forced then o.forceDispatch = true end
if key == 1 then o.opcodeKey = false elseif key == 2 then o.opcodeKey = 227 end
local ok, r = pcall(DEC.decompile, bc, o)
return ok, type(r), tostring(r)""")
amb = L.load_chunk("""local bc = ...
local a, pa = pcall(DEC.parseChunk, bc, {})
local b, pb = pcall(DEC.parseChunk, bc, {opcodeKey = 227})
local function bad(c) local n = 0 for id = 0, #c.protos do for _, i in c.protos[id].code do if i.unsupported then n += 1 end end end return n end
return a and bad(pa) == 0 and b and bad(pb) == 0""")
_k, offs = H.code_offsets(src_dec)
def dec(bc, opts, forced=False):
    ok, ty, r = f(L.create_string(bc), 0, forced, *opts)
    return ok, ty, (r.as_bytes().decode(errors="replace") if hasattr(r, "as_bytes") else str(r))
cases = H.load_cases(args.path)[shard_k::shard_n]
trunc_acc = trunc_n = flips = flip_err = flip_ok = badtype = 0; ambig = 0; total = 0
if not args.list_points:
    rng = random.Random(1234)
t0 = time.time()
for name, O, g, opts, bc, allowed in compiled_chunks(cases):
    total += 1
    variants = []
    force_plain = "normal" not in allowed and "forced" in allowed
    if "normal" in allowed or force_plain:
        variants.append((bc, force_plain))
    if "roblox" in allowed:
        enc = H.roblox_encode(bc, offs(bc))[:-24]
        if lane == 0 and not args.list_points and amb(L.create_string(enc))[0]:
            ambig += 1; print("AMBIGUOUS", name, O, g, flush=True)
        variants.append((enc, False))
    for variant, forced in variants:
        vlen = len(variant)
        stride, ranges = truncation_ranges(vlen)
        points = islice(chain.from_iterable(ranges), lane, None, lanes)
        encoding = "plain" if variant is bc else "roblox"
        if args.list_points:
            offsets = list(points)
            raw = ",".join(map(str, offsets))
            digest = hashlib.sha256(raw.encode()).hexdigest()
            print(name, f"O{O}g{g}", encoding, vlen, stride, len(offsets), digest,
                  *([raw] if args.raw_offsets else []), sep="\t")
            continue
        if lane == 0 and vlen > BIG:
            print("TRUNC SAMPLE", name, f"O{O}g{g}", encoding, f"bytes={vlen} stride={stride}", flush=True)
        for n in points:
            trunc_n += 1
            ok, ty, r = dec(variant[:n], opts, forced)
            if ok: trunc_acc += 1; print("TRUNC ACCEPTED", name, f"O{O}g{g}", n, "/", len(variant), flush=True)
            elif ty != "string": badtype += 1; print("NONSTRING ERROR", name, n, r[:100], flush=True)
    if args.list_points:
        continue
    flip_input, flip_forced = variants[0]
    for b in lane_flips(rng, flip_input, args.nflip, lane, lanes):
        flips += 1
        ok, ty, r = dec(bytes(b), opts, flip_forced)
        if ok: flip_ok += 1
        elif ty != "string": badtype += 1; print("NONSTRING ERROR flip", name, r[:100], flush=True)
        else: flip_err += 1
if args.list_points:
    sys.exit(0)
print(f"chunks={total} truncations={trunc_n} accepted_truncations={trunc_acc} ambiguous_autodetect={ambig}")
print(f"corruptions={flips} decompiled={flip_ok} clean_errors={flip_err} nonstring_errors={badtype}  {time.time()-t0:.0f}s")
print("# COMPLETE", flush=True)
