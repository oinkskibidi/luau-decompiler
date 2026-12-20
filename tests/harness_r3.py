"""harness_r3.py -- NEW REPLACEMENT test harness (2026 session, NOT the original adversarial.py).
Reconstructed after sandbox reset from the conversation (r1 source + r2/r3 edits).

Behaviour oracle: the ORIGINAL bytecode compiled at (O, g) is executed in a fresh pluau VM; the decompiled
source is compiled at the SAME (O, g) and executed in another fresh VM. Traces (print output, return values,
error message with location stripped) must match exactly.

Modes:  normal   -> options {header=false, vectorCtor='vector.create'}
        forced   -> same + forceDispatch=true
        roblox   -> bytecode opcodes re-encoded (op*227 mod 256) + 24 trailing bytes; output must equal the
                    plain decompilation (apart from the trailing-bytes note line) AND run correctly.
                    (pluau compiles bytecode v6 only.)

Per-case comment directives (optional):
  --@ modes: normal roblox
  --@ opts: vectorCtor="self.create", deinline=false

Usage:  python harness_r3.py BUILD.luau TESTFILE.luau [mode ...] [--filter S] [--configs O,g;O,g] [--shard K/N]
"""
import sys, os, re, time, pluau

CONFIGS = [(O, g) for O in (0, 1, 2) for g in (0, 1, 2)]
STEP_LIMIT_S = 5.0
VERSIONS = {"harness": "r3.1", "python": sys.version.split()[0], "pluau": "0.1.2"}

PRELUDE = r"""
local __log = {}
local function __fmt(v)
    local t = type(v)
    if t == "number" then
        if v ~= v then return "nan" end
        if v == math.floor(v) and math.abs(v) < 2^53 then return string.format("%d", v) end
        return string.format("%.17g", v)
    elseif t == "string" or t == "boolean" or t == "nil" then return tostring(v)
    elseif t == "vector" then return string.format("vec(%g,%g,%g)", v.x, v.y, v.z) end
    return "<" .. t .. ">"
end
local function __print(...)
    local n = select("#", ...)
    local parts = {}
    for i = 1, n do parts[i] = __fmt((select(i, ...))) end
    __log[#__log + 1] = table.concat(parts, "\t")
end
return function(chunk)
    local env = setmetatable({ print = __print }, { __index = _G })
    setfenv(chunk, env)
    local res = table.pack(pcall(chunk))
    local out = table.concat(__log, "\n")
    if res[1] then
        local r = {}
        for i = 2, res.n do r[#r + 1] = __fmt(res[i]) end
        return out .. "\n=> RET " .. (res.n - 1) .. ": " .. table.concat(r, ", ")
    end
    local msg = tostring(res[2])
    msg = string.gsub(msg, "^[^\n]-:%d+: ", "")
    return out .. "\n=> ERROR: " .. msg
end
"""


def compile_src(src, O, g):
    """bytes of bytecode; on compile error b'\\x00' + message (Luau convention)."""
    try:
        return bytes(pluau.Compiler(O, g, 0, 0).compile(src))
    except Exception as e:
        return b"\x00" + str(e).encode()


def _new_vm():
    L = pluau.Lua()
    # r3.1: the step limit is PROCESS CPU time, not wall-clock time: a test process paused by the battery controller
    # (SIGSTOP) or slowed by machine load must not turn a terminating program into a false TIMEOUT (a false
    # 'badtest' skip for the original program, a false failure for the decompiled one). Infinite loops burn CPU,
    # so they still time out after STEP_LIMIT_S seconds of CPU.
    # Reading CPU time is a slow syscall and the interrupt fires very often, so the cheap wall clock is the fast check:
    # CPU time used can never exceed wall time elapsed, so CPU time is only read once the wall-clock deadline passes,
    # and the wall deadline is then moved forward by the CPU budget still left (exact CPU limit, same cost as before).
    deadline = [time.monotonic() + STEP_LIMIT_S]
    cpu_deadline = time.process_time() + STEP_LIMIT_S

    # r2: raising from the interrupt crashes pluau 0.1.2 (SIGILL); yield the thread instead
    def intr(*_):
        if time.monotonic() > deadline[0]:
            left = cpu_deadline - time.process_time()
            if left <= 0:
                return pluau.VmState.Yield
            deadline[0] = time.monotonic() + left
        return pluau.VmState.Continue
    L.set_interrupt(intr)
    return L


def run_bytecode(bc):
    """-> (ok, trace). ok False means the harness itself could not run it (load failure / timeout)."""
    if bc[:1] == b"\x00":
        return False, "COMPILE ERROR: " + bc[1:].decode(errors="replace")
    L = _new_vm()
    try:
        runner = L.load_chunk(PRELUDE, name="=prelude")()[0]
        chunk = L.load_chunk(bc, name="=t", is_binary_chunk=True)
        th = L.create_thread(runner)
        res = th.resume(chunk)
        if str(th.status).endswith("Resumable") or not res:
            return False, "TIMEOUT"
        r = res[0]
        return True, (r.as_bytes().decode(errors="replace") if hasattr(r, "as_bytes") else str(r))
    except Exception as e:
        return False, "HARNESS: " + str(e)[:300]


def run_program(src, O=1, g=1):
    bc = compile_src(src, O, g)
    ok, tr = run_bytecode(bc)
    return ok, tr, bc


CASE_MODES = frozenset(("normal", "forced", "roblox"))
_DIRECTIVE = re.compile(r"^[ \t]*--@[ \t]*(modes|opts)[ \t]*:[ \t]*(.*)$", re.M)
_OPTION = re.compile(r'vectorCtor[ \t]*=[ \t]*"([A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*)"|deinline[ \t]*=[ \t]*(true|false)', re.ASCII)


def case_directives(src):
    """Return allowed modes and typed arguments, never source to evaluate."""
    modes, opts = CASE_MODES, ()
    seen = set()
    for line in src.splitlines():
        if not line.strip():
            continue
        if not line.lstrip().startswith("--") or re.match(r"^\s*--\[=*\[", line):
            break
        directive = _DIRECTIVE.fullmatch(line)
        if not directive:
            continue
        key, value = directive.groups()
        if key in seen:
            raise ValueError(f"duplicate --@ {key} directive")
        seen.add(key)
        if key == "modes":
            modes = frozenset(value.split())
            if not modes or not modes <= CASE_MODES:
                raise ValueError(f"invalid --@ modes: {value!r}")
        else:
            fields = {}
            for field in value.split(","):
                match = _OPTION.fullmatch(field.strip())
                if not match:
                    raise ValueError(f"invalid --@ opts field: {field!r}")
                ctor, flag = match.groups()
                name = "vectorCtor" if ctor else "deinline"
                if name in fields:
                    raise ValueError(f"duplicate option: {name}")
                fields[name] = ctor if ctor else flag == "true"
            opts = (fields.get("vectorCtor"), fields.get("deinline"))
    return modes, opts


class Decompiler:
    def __init__(self, build, extra=""):
        self.L = pluau.Lua()
        self.L.globals().set("DEC", self.L.load_chunk(open(build).read(), name="=dec")()[0])
        self.f = self.L.load_chunk(
            "local bc, ctor, deinline = ... local o = {header=false, vectorCtor='vector.create'%s}"
            " if ctor ~= nil then o.vectorCtor = ctor end if deinline ~= nil then o.deinline = deinline end"
            " local ok, r = pcall(DEC.decompile, bc, o)"
            " return ok, tostring(r), DEC.lastErrorCount or -1" % extra)

    def decompile(self, bc, *opts):
        ok, r, n = self.f(self.L.create_string(bc), *opts)
        r = r.as_bytes().decode(errors="replace") if hasattr(r, "as_bytes") else str(r)
        return ok, r, n


def code_offsets(build_src):
    """Lua function bc -> 0-based byte offsets of opcode bytes (non-AUX words)."""
    probe = build_src.replace("\t\tlocal sizecode = r:varint()\n", "\t\tlocal sizecode = r:varint()\n\t\tp.codeStart = r.p\n", 1)
    assert probe != build_src, "probe anchor not found in build"
    L = pluau.Lua()
    L.globals().set("PROBE", L.load_chunk(probe, name="=probe")()[0])
    f = L.load_chunk("""local bc = ... local c = PROBE.parseChunk(bc, {opcodeKey = false})
local out = {}
for id = 0, #c.protos do
    local p = c.protos[id]
    local aux = {}
    for _, i in p.code do if i.size == 2 then aux[i.pc + 1] = true end end
    for pc = 0, p.sizecode - 1 do if not aux[pc] then table.insert(out, p.codeStart + pc * 4) end end
end
return table.concat(out, ',')""")

    def offs(bc):
        s = f(L.create_string(bc))[0]
        s = s.as_bytes().decode() if hasattr(s, "as_bytes") else str(s)
        return [int(x) - 1 for x in s.split(",")] if s else []
    return L, offs


def roblox_encode(bc, offs):
    enc = bytearray(bc)
    for k in offs:
        enc[k] = (enc[k] * 227) & 0xFF
    return bytes(enc) + bytes(range(24))


def load_cases(path, filt=None):
    with open(path) as f:
        return parse_cases(f.read(), filt)


def parse_cases(text, filt=None):
    parts = re.split(r"^--== (.+)$", text, flags=re.M)
    out = []
    for k in range(1, len(parts), 2):
        name = parts[k].strip()
        if filt and filt not in name:
            continue
        out.append((name, parts[k + 1]))
    return out


def check(d, src, O, g, bc=None, decomp_input=None, opts=()):
    """-> (status, detail, decompiled). status: pass | badtest | decomp_error | recompile | mismatch | timeout"""
    bc = bc or compile_src(src, O, g)
    ok, exp = run_bytecode(bc)
    if not ok:
        return "badtest", exp, None
    okd, text, nerr = d.decompile(decomp_input or bc, *opts)
    if not okd:
        return "decomp_error", text[:300], None
    bc2 = compile_src(text, O, g)
    if bc2[:1] == b"\x00":
        return "recompile", bc2[1:].decode(errors="replace")[:300], text
    ok2, got = run_bytecode(bc2)
    if not ok2:
        return ("timeout" if "TIMEOUT" in got else "harness"), got[:300], text
    if got != exp:
        return "mismatch", f"expected {exp[-200:]!r} got {got[-200:]!r}", text
    return "pass", "", text


def main():
    args = sys.argv[1:]
    filt = None
    cfgs = CONFIGS
    if "--filter" in args:
        i = args.index("--filter"); filt = args[i + 1]; del args[i:i + 2]
    if "--configs" in args:
        i = args.index("--configs")
        cfgs = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]
        del args[i:i + 2]
    shard_k, shard_n = 0, 1
    if "--shard" in args:  # only cases with index % N == K (run N processes in parallel; tier_r1)
        i = args.index("--shard"); shard_k, shard_n = map(int, args[i + 1].split("/")); del args[i:i + 2]
    build, path = args[0], args[1]
    modes = args[2:] or ["normal"]
    build_src = open(build).read()
    cases = [c for n, c in enumerate(load_cases(path, filt)) if n % shard_n == shard_k]
    t0 = time.time()
    print(f"# harness_r3 build={os.path.basename(build)} tests={os.path.basename(path)} cases={len(cases)} "
          f"configs={len(cfgs)} modes={modes} versions={VERSIONS}", flush=True)
    # r3.1: when "normal" runs before "roblox" in the same process, roblox mode compares against the normal-mode text
    # instead of decompiling the same plain bytecode a second time (identical comparison, one decompile less)
    plain_texts = {} if ("normal" in modes and "roblox" in modes and modes.index("normal") < modes.index("roblox")) else None
    for mode in modes:
        d = Decompiler(build, ", forceDispatch=true" if mode == "forced" else "")
        dplain = Decompiler(build) if mode == "roblox" else None
        if mode == "roblox":
            _keep, offs = code_offsets(build_src)
        tally = {}
        for name, src in cases:
            allowed, opts = case_directives(src)
            if mode not in allowed:
                tally["skipped"] = tally.get("skipped", 0) + 1
                continue
            for O, g in cfgs:
                bc = compile_src(src, O, g)
                if bc[:1] == b"\x00":
                    st, det = "badtest", "compile error: " + bc[1:].decode()[:150]
                elif mode == "roblox":
                    enc = roblox_encode(bc, offs(bc))
                    st, det, text = check(d, src, O, g, bc=bc, decomp_input=enc, opts=opts)
                    if st == "pass":
                        plain = plain_texts.get((name, O, g, opts)) if plain_texts is not None else None
                        if plain is None:
                            _, plain, _ = dplain.decompile(bc, *opts)
                        # r3: v11+ always prints a note line for the 24 appended bytes; it must be exactly that line
                        note = "-- note: 24 trailing bytes after the chunk were ignored\n"
                        if text.startswith(note):
                            text = text[len(note):]
                        if plain != text:
                            st, det = "roblox_diff", "encoded output differs from plain"
                else:
                    st, det, text = check(d, src, O, g, bc=bc, opts=opts)
                    if plain_texts is not None and mode == "normal" and text is not None:
                        plain_texts[(name, O, g, opts)] = text
                tally[st] = tally.get(st, 0) + 1
                if st != "pass":
                    print(f"FAIL [{mode}] {name} O{O}g{g} {st}: {det[:240]}", flush=True)
        total = sum(tally.values()) - tally.get("skipped", 0)
        print(f"SUMMARY [{mode}] pass {tally.get('pass', 0)}/{total} {dict(sorted(tally.items()))}", flush=True)
    print(f"# elapsed {time.time() - t0:.1f}s")
    print("# COMPLETE (absence of this line = harness crashed / was killed)", flush=True)


if __name__ == "__main__":
    main()
