"""robust_r2.py BUILD TESTFILE [nflip] [--shard K/N] [--list-points] -- malformed-input checks. --shard K/N checks only the cases
whose index i has i % N == K (0 <= K < N), so N processes can run the whole check in parallel. r2 of robust_r1.py: identical checks, but for
chunks longer than FULL bytes the truncations are sampled (both EDGE regions and every 7th interior position).
Above BIG, use the smallest odd stride >= 7 that keeps the sum of interior prefix lengths at or below BIG's.
Odd strides are coprime with the 4-byte instruction size, so every offset within instructions is still hit.
The large generated regression cases (R054*, R058) made the exhaustive version quadratic in practice.
--list-points only lists case, config, encoding, bytes, stride, count and SHA-256 of comma-separated offsets (TSV).
 1. every (sampled) strict truncation of every compiled case (plain and Roblox-encoded) must raise a clean error
 2. random byte corruption: decompile must return or raise a string error; never hang / crash the VM
 3. auto-detect ambiguity: count chunks whose plain AND 227-decoding both look valid
"""
import hashlib, sys, random, time, pluau, harness_r3 as H
from itertools import chain
argv = sys.argv[1:]
list_points = "--list-points" in argv
if list_points:
    argv.remove("--list-points")
shard_k, shard_n = 0, 1
if "--shard" in argv:
    i = argv.index("--shard"); shard_k, shard_n = map(int, argv[i + 1].split("/")); del argv[i:i + 2]
build, path = argv[0], argv[1]
nflip = int(argv[2]) if len(argv) > 2 else 300
src_dec = open(build).read()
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
cases = [c for i, c in enumerate(H.load_cases(path)) if i % shard_n == shard_k]
FULL, EDGE = 4096, 2048
BIG = 49102  # Largest compiled variant at 821fbe2: R054d_guard_nesting_budget_across_nested_loops O2g2.
MAX_INTERIOR_COST = sum(range(EDGE, BIG - EDGE, 7))


def truncation_points(vlen):
    if vlen <= FULL:
        return 1, range(1, vlen)
    stride = 7
    interior = range(EDGE, vlen - EDGE, stride)
    if vlen > BIG:
        # Sum each candidate range in constant time, without walking the prefixes.
        while len(interior) * (interior[0] + interior[-1]) // 2 > MAX_INTERIOR_COST:
            stride += 2
            interior = range(EDGE, vlen - EDGE, stride)
    return stride, chain(range(1, EDGE), interior, range(vlen - EDGE, vlen))


trunc_acc = trunc_n = flips = flip_err = flip_ok = badtype = 0; ambig = 0; total = 0
if not list_points:
    rng = random.Random(1234)
t0 = time.time()
for name, src in cases:
    allowed, opts = H.case_directives(src)
    force_plain = "normal" not in allowed and "forced" in allowed
    for O, g in ((0, 0), (2, 2), (1, 1)):
        bc = H.compile_src(src, O, g)
        if bc[:1] == b"\x00": continue
        total += 1
        variants = []
        if "normal" in allowed or force_plain:
            variants.append((bc, force_plain))
        if "roblox" in allowed:
            enc = H.roblox_encode(bc, offs(bc))[:-24]
            if not list_points and amb(L.create_string(enc))[0]: ambig += 1; print("AMBIGUOUS", name, O, g, flush=True)
            variants.append((enc, False))
        for variant, forced in variants:
            vlen = len(variant)
            stride, points = truncation_points(vlen)
            encoding = "plain" if variant is bc else "roblox"
            if list_points:
                offsets = list(points)
                digest = hashlib.sha256(",".join(map(str, offsets)).encode()).hexdigest()
                print(name, f"O{O}g{g}", encoding, vlen, stride, len(offsets), digest, sep="\t")
                continue
            if vlen > BIG:
                print("TRUNC SAMPLE", name, f"O{O}g{g}", encoding, f"bytes={vlen} stride={stride}", flush=True)
            for n in points:
                trunc_n += 1
                ok, ty, r = dec(variant[:n], opts, forced)
                if ok: trunc_acc += 1; print("TRUNC ACCEPTED", name, f"O{O}g{g}", n, "/", len(variant), flush=True)
                elif ty != "string": badtype += 1; print("NONSTRING ERROR", name, n, r[:100], flush=True)
        if list_points:
            continue
        flip_input, flip_forced = variants[0]
        for _ in range(nflip // 10):
            b = bytearray(flip_input)
            for _ in range(rng.randint(1, 4)):
                b[rng.randrange(1, len(b))] = rng.randrange(256)
            flips += 1
            ok, ty, r = dec(bytes(b), opts, flip_forced)
            if ok: flip_ok += 1
            elif ty != "string": badtype += 1; print("NONSTRING ERROR flip", name, r[:100], flush=True)
            else: flip_err += 1
if list_points:
    sys.exit(0)
print(f"chunks={total} truncations={trunc_n} accepted_truncations={trunc_acc} ambiguous_autodetect={ambig}")
print(f"corruptions={flips} decompiled={flip_ok} clean_errors={flip_err} nonstring_errors={badtype}  {time.time()-t0:.0f}s")
print("# COMPLETE", flush=True)
