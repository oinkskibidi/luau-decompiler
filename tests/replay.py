"""equiv_r2.py REF_BUILD NEW_BUILD TESTFILE [--fuzz N] [--malformed N] -- optimization oracle (2026 session).
An optimization must not change ANY observable result. For every case x 9 configs (and fuzz seeds 0..N-1 at
O0g0/O2g2) compare REF vs NEW: header output (timing line removed), forced output, strict mode, ok flag,
lastErrorCount, lastInfo.detection/trailingBytes/opcodeKey; plain AND Roblox-encoded(+24 bytes).
--malformed N: N truncations + N corruptions per case at O1g1. Decompiler-internal error line numbers
("dec:NNNN:") are normalized because edits shift them.
--fuzz2 N / --fuzz3 N: also fuzz_r2 / fuzz_r3b seeds 0..N-1 (bigger programs, O0g0/O2g2).
--shard K/N: only programs with index % N == K (run N shards in parallel; sum the counts).
--configs O,g;O,g: compare only these optimization/debug configs for the test cases (default all 9).
Output for tools/compose_check.py: a first line "# equiv_r2 ref_sha256=.. new_sha256=.. test_sha256=.. ref=.. new=..
test=.. args=.." (which builds and test file this run compared), and every DIFF line ends with
" @@ in=<sha256(input bytecode)[:16]> ref=<sha256(repr(REF result))[:16]> new=<sha256(repr(NEW result))[:16]>" (the
exact input and full outputs; the printed reprs are cut at 160 characters)."""
import sys, random, hashlib, pluau, harness_r3 as H, fuzz_r1 as F
args = sys.argv[1:]
nf = int(args[args.index("--fuzz") + 1]) if "--fuzz" in args else 0
nm = int(args[args.index("--malformed") + 1]) if "--malformed" in args else 0
nf2 = int(args[args.index("--fuzz2") + 1]) if "--fuzz2" in args else 0
nf3 = int(args[args.index("--fuzz3") + 1]) if "--fuzz3" in args else 0
shard_k, shard_n = map(int, args[args.index("--shard") + 1].split("/")) if "--shard" in args else (0, 1)
# --configs O,g;O,g: compare only these configs for the test cases (default: all 9). tier_r1's quick tier uses 3.
CASE_CONFIGS = ([tuple(map(int, c.split(","))) for c in args[args.index("--configs") + 1].split(";")]
                if "--configs" in args else H.CONFIGS)
ref_b, new_b, path = args[0], args[1], args[2]
def h16(data):
    return hashlib.sha256(data if isinstance(data, bytes) else data.encode("utf-8", "backslashreplace")).hexdigest()[:16]
print(f"# equiv_r2 ref_sha256={h16(open(ref_b, 'rb').read())} new_sha256={h16(open(new_b, 'rb').read())} "
      f"test_sha256={h16(open(path, 'rb').read())} ref={ref_b} new={new_b} test={path} args={' '.join(args[3:]) or '-'}", flush=True)
_k, offs = H.code_offsets(open(ref_b).read())
keep = []
def mk(build):
    L = pluau.Lua(); L.globals().set("DEC", L.load_chunk(open(build).read(), name="=dec")()[0])
    f = L.load_chunk("""local bc, mode = ...
local o = {}
if mode == 1 then o.forceDispatch = true elseif mode == 2 then o.strict = true end
local ok, r = pcall(DEC.decompile, bc, o)
r = tostring(r)
if ok then r = string.gsub(r, "^%-%- Decompiled in [%d%.]+ ms\\n", "", 1) end
r = string.gsub(r, "dec:%d+:", "dec:N:")
local i = DEC.lastInfo or {}
return ok, r, tostring(DEC.lastErrorCount), tostring(i.detection), tostring(i.trailingBytes), tostring(i.opcodeKey)""")
    keep.append((L, f))
    def run(bc, mode):
        return tuple(x.as_bytes().decode(errors="replace") if hasattr(x, "as_bytes") else x for x in f(L.create_string(bc), mode))
    return run
ref, new = mk(ref_b), mk(new_b)
from collections import Counter
from pathlib import Path
import difflib
main = mk("main.luau")
src = Path(new_b).read_text()
assert src.count("if mayCall and not chunk.csDispatchAll") == 1
Path("power.luau").write_text(src.replace("if mayCall and not chunk.csDispatchAll", "if false and not chunk.csDispatchAll"))
power = mk("power.luau")
targets = Counter(Path("replay-keys.txt").read_text().splitlines())
inputs = {(s.split()[0], s.split()[1], s.split()[2]) for s in targets}
tags = {s[0] for s in inputs}
counts = Counter()
n = diff = 0
def cmp(tag, bc, modes=(0, 1, 2)):
    global n, diff
    if tag not in tags: return
    for m in modes:
        if (tag, str(m), "in="+h16(bc)) not in inputs: continue
        n += 1
        a, b = ref(bc, m), new(bc, m)
        c, d = main(bc, m), power(bc, m)
        key = f"{tag} {m} in={h16(bc)} ref={h16(repr(a))} new={h16(repr(b))}"
        assert targets[key] > 0, key
        targets[key] -= 1
        category = "+".join(label for label, x, y in (("main",a,c),("power",c,d),("saved-read",d,b)) if x != y)
        assert category and a[0] == b[0] and a[2:] == b[2:], key
        counts[category, "mutated" if tag.endswith("/corrupt") else "valid"] += 1
        print(category, tag, m, " | ".join(x[:100] for x in difflib.unified_diff(a[1].splitlines(),b[1].splitlines(),n=0) if x[:1] in ("+","-"))[:350])
        if not tag.endswith("/corrupt"):
            ok, orig = H.run_bytecode(raw)
            result = H.run_program(b[1], O, g)[:2]
            if not ok or result != (True, orig):
                print("TRACE", key, category, ok, repr(orig)[-120:], repr(result)[-120:], "main identical", c == b)
                assert c == b, key
        continue
        if a != b:
            diff += 1; print("DIFF", tag, "mode", m, repr(a)[:160], "|", repr(b)[:160], "@@",
                             f"in={h16(bc)} ref={h16(repr(a))} new={h16(repr(b))}", flush=True)
programs = list(H.load_cases(path)) + [(f"fuzz{s}", F.gen(s)) for s in range(nf)]
if nf2:
    import fuzz_r2 as F2
    programs += [(f"fuzz2_{s}", F2.gen(s)) for s in range(nf2)]
if nf3:
    import fuzz_r3b as F3
    programs += [(f"fuzz3_{s}", F3.gen(s)) for s in range(nf3)]
rngs = [random.Random(7) for _ in range(8)]
for index, (name, src) in enumerate(programs):
    rng = rngs[index % 8]
    for O, g in (CASE_CONFIGS if not name.startswith("fuzz") else [(0, 0), (2, 2)]):
        bc = H.compile_src(src, O, g)
        if bc[:1] == b"\x00": continue
        raw = bc
        cmp(f"{name}/O{O}g{g}/plain", bc)
        cmp(f"{name}/O{O}g{g}/roblox", H.roblox_encode(bc, offs(bc)))
    if nm and not name.startswith("fuzz"):
        bc = H.compile_src(src, 1, 1)
        if bc[:1] == b"\x00": continue
        for _ in range(nm):
            cmp(f"{name}/trunc", bc[:rng.randrange(1, len(bc))], (0,))
            b = bytearray(bc)
            for _ in range(rng.randint(1, 4)): b[rng.randrange(1, len(b))] = rng.randrange(256)
            cmp(f"{name}/corrupt", bytes(b), (0,))
print(n,counts)
assert not +targets
