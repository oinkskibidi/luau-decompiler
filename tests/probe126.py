from collections import Counter
from itertools import product
from pathlib import Path
import re
import sys

from harness_r3 import CONFIGS, Decompiler, code_offsets, roblox_encode, run_program

build = sys.argv[1]
keep, offsets = code_offsets(Path(build).read_text())
plain = Decompiler(build)
forced = Decompiler(build, ", forceDispatch=true")
counts = Counter()
examples = set()
stores = [
    ("x.c=1 x.on=2 x.name=3", ""),
    ("x.c=1 x.on=2", "t.name=3"),
    ("x.c=1 x.on=2 x.name=3 x[2]=4 x[1]=5", ""),
    ("x[1]=5", ""),
]
for n, (decl, kind, lead, (writes, tail)) in enumerate(product(
        ["local t = {}", "local t = ({})", "local z,t = 0,{}"],
        ["parameter", "inline", "capture"],
        ["id=missing", "id=tonumber('3')", "id=#t", "id=missing, [1]=1"],
        stores)):
    definition = f"local function put(x) {writes} return 7 end"
    call = "put(t)"
    if kind == "inline":
        definition = ""
        call = f"(function(x) {writes} return 7 end)(t)"
    elif kind == "capture":
        definition = f"local function put() {writes.replace('x', 't')} return 7 end"
        call = "put()"
    prefix = "t.c=1 t.on=2 t.name=3 t[2]=4" if writes == "x[1]=5" else ""
    src = f"""{decl}
{definition}
{prefix}
local u = {{{lead}, tag={call}, [2]=9}}
{tail}
print(u.tag,#t)
for k,v in t do print(k,v) end"""
    counts["programs"] += 1
    originals = {cfg: run_program(src, *cfg) for cfg in CONFIGS}
    assert all(ok for ok, _, _ in originals.values()), src
    for source, (_, expected, bc) in originals.items():
        for mode, dec, data in (("normal", plain, bc), ("forced", forced, bc),
                               ("roblox", plain, roblox_encode(bc, offsets(bc)))):
            ok, text, errors = dec.decompile(data)
            assert ok and not errors, (src, source, mode, text)
            match = re.search(r"\(function\(\)\s+(\w+)(?:\.c|\.on|\.name|\[1\])\s*=", text)
            bare = bool(match and re.search(r"local " + match[1] + r" = \{\}", text))
            if match:
                counts["IIFE", kind, bare, source[0], mode] += 1
            for target, (_, alternate, _) in originals.items():
                ok, got, _ = run_program(text, *target)
                counts["comparisons"] += 1
                failed = not ok or got not in (expected, alternate)
                if failed:
                    counts["failed", mode, kind, bare] += 1
                key = failed, kind, bool(match), bare
                if (failed or match or (source == (2, 0) and mode == "normal")) and key not in examples:
                    examples.add(key)
                    print(n, key, source, mode, target, src, "OUTPUT", text, expected, alternate, got, sep="\n", flush=True)
print(counts)
