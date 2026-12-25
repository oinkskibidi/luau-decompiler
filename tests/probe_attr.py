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
    f = L.load_chunk("""local bc, mode, ctor, deinline = ...
local o = {vectorCtor = ctor, deinline = deinline}
if mode == 1 then o.forceDispatch = true elseif mode == 2 then o.strict = true end
local ok, r = pcall(DEC.decompile, bc, o)
r = tostring(r)
if ok then r = string.gsub(r, "^%-%- Decompiled in [%d%.]+ ms\\n", "", 1) end
r = string.gsub(r, "dec:%d+:", "dec:N:")
local i = DEC.lastInfo or {}
return ok, r, tostring(DEC.lastErrorCount), tostring(i.detection), tostring(i.trailingBytes), tostring(i.opcodeKey)""")
    keep.append((L, f))
    def run(bc, mode, opts):
        return tuple(x.as_bytes().decode(errors="replace") if hasattr(x, "as_bytes") else x for x in f(L.create_string(bc), mode, *opts))
    return run
ref, new = mk(ref_b), mk(new_b)
n = diff = 0
import re as _re, difflib as _dl, collections as _co
_cls = _co.Counter()
_MOVE = r"(?:\(__rt\.move or table\.move\)|__rt\.move|table\.move)"
_SEL = r"(?:\(__rt\.select or select\)|__rt\.select|select)"
def _helper_norm(s):
    s = _re.sub(r"\(function\(t, i, \.\.\.\) local n = (" + _SEL + r")\(\"#\", \.\.\.\); (" + _MOVE + r")\(t, 1, i \+ n - 1, 1, t\); " + _MOVE + r"\(\{\.\.\.\}, 1, n, i, t\) end\)",
                lambda m: "(function(t, i, ...) " + m.group(2) + "({...}, 1, " + m.group(1) + "(\"#\", ...), i, t) end)", s)
    return s
def _grow_norm(s):
    return _re.sub(r"\(function\(s, f, e, i, t\) (" + _MOVE + r")\(t, 1, i \+ e - f, 1, t\); " + _MOVE + r"\(s, f, e, i, t\) end\)", lambda m: m.group(1), s)
def _lead_norm(s):
    s = _re.sub(r"\{(?:nil, )+(?=\[)", "{", s)
    s = _re.sub(r"(\{\n)(?:[ \t]*nil,\n)+(?=[ \t]*\[)", r"\1", s)
    return s
_shown = _co.Counter()
def cmp(tag, bc, modes, opts):
    global n, diff
    for m in modes:
        n += 1
        a, b = ref(bc, m, opts), new(bc, m, opts)
        if a != b:
            diff += 1
            ra, rb = str(a[1]), str(b[1])
            same_meta = a[0] == b[0] and a[2:] == b[2:]
            ha = _helper_norm(rb)
            g_ref, g_new = ra.count("function(s, f, e, i, t)"), rb.count("function(s, f, e, i, t)")
            def _nils(x):
                return len(_re.findall(r"(?m)^[ \t]*nil,$", x)) + len(_re.findall(r"[{,] ?nil(?=,)", x))
            if same_meta and ha == ra:
                c = "helper-text"
            elif g_new > g_ref:
                c = "growth-replay"
            elif _nils(ha) > _nils(ra) and "(function(s, f, e" not in rb:
                c = "array-pad"
            elif sorted(ha.splitlines()) == sorted(ra.splitlines()) or (same_meta and len(ha) == len(ra)):
                c = "rename-only"
            else:
                c = "other"
            _cls[c] += 1
            name = tag.split("/")[0]
            print("ATTR", c, tag, "mode", m, f"in={h16(bc)}", flush=True)
            key = (c, name)
            if (_shown[key] < 1 and c != "helper-text") or c in ("other", "rename-only"):
                _shown[key] += 1
                d = list(_dl.unified_diff(ra.splitlines(), rb.splitlines(), "ref", "new", n=1, lineterm=""))
                print("HUNK", c, tag, "mode", m, "meta", same_meta, repr(a[0]), repr(b[0]), a[2:], b[2:])
                for line in d[:60]:
                    print("  |", line[:220])
                print("ENDHUNK", flush=True)
programs = list(H.load_cases(path)) + [(f"fuzz{s}", F.gen(s)) for s in range(nf)]
if nf2:
    import fuzz_r2 as F2
    programs += [(f"fuzz2_{s}", F2.gen(s)) for s in range(nf2)]
if nf3:
    import fuzz_r3b as F3
    programs += [(f"fuzz3_{s}", F3.gen(s)) for s in range(nf3)]
programs = [x for n_, x in enumerate(programs) if n_ % shard_n == shard_k]
rng = random.Random(7)
for name, src in programs:
    allowed, opts = H.case_directives(src)
    # Strict is a plain-output check; encoded forced output requires both modes.
    modes = [m for m, kind in enumerate(("normal", "forced", "normal")) if kind in allowed]
    for O, g in (CASE_CONFIGS if not name.startswith("fuzz") else [(0, 0), (2, 2)]):
        bc = H.compile_src(src, O, g)
        if bc[:1] == b"\x00": continue
        cmp(f"{name}/O{O}g{g}/plain", bc, modes, opts)
        if "roblox" in allowed:
            cmp(f"{name}/O{O}g{g}/roblox", H.roblox_encode(bc, offs(bc)), modes, opts)
    if nm and "normal" in allowed and not name.startswith("fuzz"):
        bc = H.compile_src(src, 1, 1)
        if bc[:1] == b"\x00": continue
        for _ in range(nm):
            cmp(f"{name}/trunc", bc[:rng.randrange(1, len(bc))], (0,), opts)
            b = bytearray(bc)
            for _ in range(rng.randint(1, 4)): b[rng.randrange(1, len(b))] = rng.randrange(256)
            cmp(f"{name}/corrupt", bytes(b), (0,), opts)
print(f"compared {n} results, {diff} differ"); print("CLASSES", dict(_cls)); print("# COMPLETE", flush=True)
