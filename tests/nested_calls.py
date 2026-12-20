from pathlib import Path
import difflib
import hashlib
from scale_r3 import FAMILIES, Runner, series, verdict
from harness_r3 import compile_src, run_program

paths = ["builds/LuauDecompiler_v16j_verified.luau", "before.luau", "builds/LuauDecompiler_v17_wip.luau"]
runners = []
for path in paths:
    source = Path(path).read_bytes()
    print(path, hashlib.sha256(source).hexdigest())
    runners.append(Runner(source))

for opt, debug in [(1, 2), (2, 0)]:
    points = series("expression", opt, debug, runners, False)["points"]
    for point in points:
        print(point["n"], [(round(b["cpu"] * 1000, 4), b["bytes"]) for b in point["builds"]])
    for i in [1, 2]:
        print(paths[i], verdict(points, i, FAMILIES["expression"]))
    src = FAMILIES["expression"].source(96)
    outputs = []
    for label, runner in zip(["stable", "before", "after"], runners):
        text = runner.run(compile_src(src, opt, debug))[1].decode()
        Path(f"{label}-O{opt}g{debug}.txt.luau").write_text(text)
        outputs.append(text.splitlines(True))
    print("".join(difflib.unified_diff(outputs[0], outputs[1], "stable", "before")))
    print("".join(difflib.unified_diff(outputs[1], outputs[2], "before", "after")))

setup = """
local n = 0
local env = getfenv()
local select = select
setmetatable(env, {__index=function(_, name)
    n += 1
    local pos = n
    if name == "x" then return pos end
    return function(...)
        print(name, pos, ...)
        return pos, nil, select("#", ...)
    end
end})
"""
for opt in [0, 1, 2]:
    for n in [39, 40, 41, 48, 96, 192, 239]:
        for head in ["f(", "f(x, " if n <= 96 else "g("]:
            src = "return " + head*n + "x" + ")"*n
            bc = compile_src(src, opt, 2)
            assert bc[0], (n, bc)
            text = runners[-1].run(bc)[1].decode()
            assert compile_src(text, opt, 2)[0], (opt, n, text)
            if head == "f(":
                assert text.strip() == src, (opt, n, text)
            ok, trace, _ = run_program(setup + src, opt, 2)
            ok2, actual, _ = run_program(setup + text, opt, 2)
            assert ok and ok2 and "=> RET 3:" in trace and trace == actual, (opt, n, trace[-200:], actual[-200:])
    print("Matched lookup order, multret and recompilation", opt)
