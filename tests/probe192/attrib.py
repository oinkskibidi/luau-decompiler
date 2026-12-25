"""Measurement probe (not for merge): mechanical attribution of the step A equiv differences.

Usage: attrib.py K N (shard). For every differing result in tests/probe192/diffs.tsv (tag, mode), from the step A
equiv run against #225, checks:
  gap     #225's BQ4.1 coverage refusal fired on some attempt, step A's never did,
  free    step A's bqFrameChannel(chunk) is false,
  endpt   #225's text equals its own deinline=false text (the noInline endpoint),
  ceil    step A's text equals the ceiling build's (a32a6fa: #225 with the refusal off), with > 0 restored sites.
Instrumented outputs are also compared with the uninstrumented builds.
"""
import sys
from pathlib import Path
sys.path.insert(0, "tests")
import pluau
import harness_r3 as H
import fuzz_r1 as F
import fuzz_r2 as F2
import fuzz_r3b as F3
from suite_files import suite_text

k, n = int(sys.argv[1]), int(sys.argv[2])
BASE_A = "\tif next(chunk.inlineCallers) and not chunk.inlineCoverageComplete() then\n"
STEP_A = "\tif next(chunk.inlineCallers) and bqFrameChannel(chunk) and not chunk.inlineCoverageComplete() then\n"
REFUSE = "\t\touterSkip.noInline, outerSkip.inlineGap = true, chunk.inlineGap\n"
PRINT = "\tlocal printer = Printer.new(chunk, options)\n"
COUNT = ("\tdo local s = 0 for _, l in chunk.inlineCallers do s += #l end Decompiler.diagSites = s end\n")


def instrument(text, anchor, channel):
    head = ("\tif next(chunk.inlineCallers) then Decompiler.diagChannel = tostring(bqFrameChannel(chunk)) end\n"
            if channel else "")
    out = text.replace(anchor + REFUSE, head + anchor + REFUSE + "\t\tDecompiler.diagGap = true\n", 1)
    out = out.replace(PRINT, COUNT + PRINT, 1)
    assert out.count("Decompiler.diagGap = true") == 1 and out.count("Decompiler.diagSites = s") == 1
    return out


class Dec:
    def __init__(self, text):
        self.L = pluau.Lua()
        self.L.globals().set("DEC", self.L.load_chunk(text, name="=dec")()[0])
        self.f = self.L.load_chunk("""local bc, mode, deinline, ctor = ...
DEC.diagGap, DEC.diagChannel, DEC.diagSites = false, "none", -1
local o = {vectorCtor = ctor, deinline = deinline}
if mode == 1 then o.forceDispatch = true elseif mode == 2 then o.strict = true end
local ok, r = pcall(DEC.decompile, bc, o)
r = tostring(r)
if ok then r = string.gsub(r, "^%-%- Decompiled in [%d%.]+ ms\\n", "", 1) end
return ok, r, tostring(DEC.diagGap), tostring(DEC.diagChannel), tostring(DEC.diagSites)""")

    def __call__(self, bc, mode, opts, deinline=None):
        ctor, case_deinline = (list(opts) + [None, None])[:2]
        res = self.f(self.L.create_string(bc), mode, case_deinline if deinline is None else deinline, ctor)
        return tuple(x.as_bytes().decode(errors="replace") if hasattr(x, "as_bytes") else x for x in res)


base_t = Path(".scratch/base.luau").read_text()
step_t = Path("builds/LuauDecompiler_v17_wip.luau").read_text()
ceil_t = Path(".scratch/ceil.luau").read_text()
base_i, step_i = Dec(instrument(base_t, BASE_A, False)), Dec(instrument(step_t, STEP_A, True))
base_u, step_u, ceil_u = Dec(base_t), Dec(step_t), Dec(ceil_t)
offs = H.code_offsets(base_t)[1]
programs = dict(H.parse_cases(suite_text(Path("tests"))))
rows = [line.rstrip("\n").split("\t") for line in open("tests/probe192/diffs.tsv")]
counts = {}
for idx, (tag, mode) in enumerate(rows):
    if idx % n != k:
        continue
    name, cfg, enc = tag.split("/")
    if name.startswith("fuzz2_"):
        src = F2.gen(int(name[6:]))
    elif name.startswith("fuzz3_"):
        src = F3.gen(int(name[6:]))
    elif name.startswith("fuzz"):
        src = F.gen(int(name[4:]))
    else:
        src = programs[name]
    _, opts = H.case_directives(src)
    bc = H.compile_src(src, int(cfg[1]), int(cfg[3]))
    if enc == "roblox":
        bc = H.roblox_encode(bc, offs(bc))
    m = int(mode)
    b, s = base_i(bc, m, opts), step_i(bc, m, opts)
    bu, su, cu = base_u(bc, m, opts), step_u(bc, m, opts), ceil_u(bc, m, opts)
    bd = base_u(bc, m, opts, False)
    fails = []
    if b[:2] != bu[:2] or s[:2] != su[:2]:
        fails.append("instrumented")
    if not (b[2] == "true" and s[2] == "false"):
        fails.append(f"gap(base={b[2]},stepA={s[2]})")
    if s[3] != "false":
        fails.append(f"channel={s[3]}")
    if bu[:2] != bd[:2]:
        fails.append("base!=deinline_false")
    if su[:2] != cu[:2]:
        fails.append("stepA!=ceiling")
    if not s[4].isdigit() or int(s[4]) <= 0:
        fails.append(f"sites={s[4]}")
    if bu[:2] == su[:2]:
        fails.append("no_diff")
    cls = "E4" if not fails else "RESIDUE"
    counts[cls] = counts.get(cls, 0) + 1
    print(f"{cls}\t{tag}\t{mode}\tsites={s[4]}\t{','.join(fails) or '-'}", flush=True)
print(f"# DONE shard {k}/{n} {counts}")
