"""Rank paired pass and exclusive function changes at the nested_captures cap."""
import argparse
from difflib import SequenceMatcher
from pathlib import Path
import re
from statistics import median

from cpugate_r1 import Runner
from harness_r3 import compile_src
from scale_r3 import FAMILIES


WRAPPER = """
local __T, __C, __child, __sp = {}, {}, {}, 0
local function __W(n, f)
    return function(...)
        __sp += 1
        local my = __sp
        __child[my] = 0
        local t = os.clock()
        local r = table.pack(pcall(f, ...))
        local elapsed = os.clock() - t
        __sp = my - 1
        if __sp > 0 then __child[__sp] += elapsed end
        __T[n] = (__T[n] or 0) + elapsed - __child[my]
        __C[n] = (__C[n] or 0) + 1
        if not r[1] then error(r[2], 0) end
        return table.unpack(r, 2, r.n)
    end
end
Decompiler.__T, Decompiler.__C = __T, __C
"""


def instrument(source):
    # Bundled definitions can share a line with cached locals or a do/end
    # block. Also match public methods and simplify inside an indented block.
    header = "local Decompiler = {}"
    if header not in source:
        raise ValueError("missing Decompiler declaration")
    definition = re.compile(
        r"^(\t(?=function Printer:|simplify = function)|)"
        r"(?:local \w+(?:, \w+)* )?(?:do --\[\[[^\n]*?\]\] )?"
        r"(?:(?:local )?function ([\w.:]+)|([\w.]+) = function)\("
        r".*?^\1end\b", re.M | re.S)

    def wrap(match):
        name = (match[2] or match[3]).replace(":", ".")
        return f"{match[0]}\n{name} = __W('{name}', {name})\n"

    return definition.sub(wrap, source).replace(header, header + WRAPPER, 1)


MEASURE = """
local chunks, wrapped = ...
local times
if wrapped then
    times = DEC.__T
    table.clear(times)
    table.clear(DEC.__C)
else
    times = DEC._profile(true)
end
collectgarbage("collect")
local start = os.clock()
local source, detail = DEC.decompile(chunks[1], {header = false})
local total = os.clock() - start
if not wrapped then
    DEC._profile(false)
    local rest = total
    for _, v in times do rest -= v end
    times["print+rest"] = rest
end
if type(source) ~= "string" or #source == 0 or DEC.lastErrorCount ~= 0 then
    error("nested_captures decompile failed: " .. tostring(detail or DEC.lastErrorCount))
end
local rows = {}
for name, value in times do
    table.insert(rows, name .. " " .. value .. " " .. (wrapped and DEC.__C[name] or 0))
end
return table.concat(rows, "\\n"), source
"""


def measure(runner, wrapped, expected):
    result, output = runner.measure(runner.chunks, wrapped)
    output = output.as_bytes()
    if expected is not None and output != expected:
        raise ValueError("nested_captures output differs from this build's unwrapped warmup")
    text = result.as_bytes().decode() if hasattr(result, "as_bytes") else str(result)
    rows = {name: (float(t), int(c)) for name, t, c in map(str.split, text.splitlines())}
    if wrapped and rows.get("Decompiler.decompile", (0, 0))[1] != 1:
        raise ValueError("incomplete decompile instrumentation")
    return rows, output


def profile(sources, bc, reps, wrapped, expected):
    runners = []
    outputs = []
    for i, source in enumerate(sources):
        runner = Runner((instrument(source) if wrapped else source).encode(), [bc])
        runner.measure = runner.vm.load_chunk(MEASURE)
        _, output = measure(runner, wrapped, expected[i] if expected is not None else None)
        outputs.append(output)
        runners.append(runner)
    if outputs[0] != outputs[1]:
        raise ValueError("stable and A/A copy outputs differ")
    samples = [[] for _ in runners]
    for k in range(reps):
        order = list(range(len(runners)))
        offset = k % len(order)
        order = order[offset:] + order[:offset]
        for i in reversed(order) if k % 2 else order:
            samples[i].append(measure(runners[i], wrapped, outputs[i])[0])

    print("Exclusive functions (instrumented; ranking only)" if wrapped else "Passes (unwrapped)")
    names = {name for series in samples for row in series for name in row}
    totals = [tuple(sum(t for t, _ in row.values()) for row in group) for group in zip(*samples)]
    print(f"median candidate/base-mean={median(2*c/(a+b) for a,b,c in totals):.4f} "
          f"copy/base={median(b/a for a,b,c in totals):.4f} output bytes={list(map(len, outputs))} "
          f"stable==main: {outputs[0] == outputs[2]}")
    print("Change as % of base total; copy-base noise; median calls base -> candidate")
    ranked = []
    for name in names:
        changes, noise = [], []
        for a, b, c in zip(*samples):
            total = sum(t for t, _ in a.values()) + sum(t for t, _ in b.values())
            if total <= 0:
                raise ValueError("cannot scale profile: non-positive combined base time")
            scale = 200 / total
            x, y, z = (r.get(name, (0, 0))[0] for r in (a, b, c))
            changes.append((z - (x + y) / 2) * scale)
            noise.append((y - x) * scale)
        calls = [median(r.get(name, (0, 0))[1] for r in series) for series in samples]
        ranked.append((median(changes), name, median(noise), calls))
    for change, name, noise, calls in sorted(ranked, reverse=True):
        counts = f" {calls[0]:8g} -> {calls[2]:8g}" if wrapped else ""
        print(f"{name:36} {change:+8.3f}% {noise:+8.3f}%{counts}")
    return outputs


def profile_nested_captures(sources, reps, opt, debug):
    family = FAMILIES["nested_captures"]
    n = family.cap
    bc = compile_src(family.source(n), opt, debug)
    if not bc or not bc[0]:
        raise ValueError(f"Compilation failed: {bc[1:160]!r}")
    print(f"nested_captures O{opt}g{debug} n={n} bytecode={len(bc)}", flush=True)
    expected = profile(sources, bc, reps, False, None)
    profile(sources, bc, reps, True, expected)
    if expected[0] != expected[2]:
        stable, main = (expected[i].splitlines(keepends=True) for i in (0, 2))
        changes = [op for op in SequenceMatcher(None, stable, main, autojunk=False).get_opcodes()
                   if op[0] != "equal"]
        print(f"Stable -> main: -{sum(b-a for _,a,b,_,_ in changes)} +{sum(d-c for _,_,_,c,d in changes)} lines")
        for _, a, b, c, d in changes[:20]:
            for sign, lines, start, end in (("-", stable, a, b), ("+", main, c, d)):
                for i in range(start, min(end, start + 10)):
                    print(f"{sign}{i+1}: {lines[i].decode(errors='replace').rstrip()}")
                if end - start > 10:
                    print(f"... {end - start - 10} more lines")
        if len(changes) > 20:
            print(f"... {len(changes) - 20} more changes")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("candidate", type=Path)
    parser.add_argument("--reps", type=int, default=5)
    args = parser.parse_args()
    if args.reps < 1:
        parser.error("reps must be positive")
    print(f"base={args.base} candidate={args.candidate} reps={args.reps}", flush=True)
    base = args.base.read_text()
    sources = [base, base, args.candidate.read_text()]
    for opt, debug in ((1, 2), (2, 0)):
        profile_nested_captures(sources, args.reps, opt, debug)


if __name__ == "__main__":
    main()
