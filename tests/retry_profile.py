import sys
import re
from collections import Counter, defaultdict
from pathlib import Path
from statistics import median
from cpugate_r1 import Runner, make_corpus, suite_parts, harness_r3, cpu_model


def instrument(path):
    src = Path(path).read_text()
    stable = "v16j_verified" in path
    flags = iter(["outerlocal"] if stable else [
        "needRt", "ctorTemp", "reuseTables", "tightWrap", "outerlocal", "ctorStore", "inlineSite"])
    src = re.sub(r"self.retry(?:Outer|Ctor) = true",
                 lambda m: m[0] + '; self.why = (self.why or "") .. "+' + next(flags) + '"', src)
    start = src.index("local function decompileOnce(")
    end = src.index("function Decompiler.decompile(", start)
    body = src[start:end]
    reasons = ['printer.why'] if stable else [
        '"coverage/noInline" .. (chunk.inlineGap and (":caller=" .. chunk.inlineGap.caller .. ":pc=" .. chunk.inlineGap.pc .. ":line=" .. chunk.inlineGap.line .. ":owner=" .. chunk.inlineGap.owner) or ":missing")',
        '"forceRefusals"', 'printer.why', '"btTargetOnly"', '"buOff"', '"noRt"']
    exits = list(re.finditer(r'^\t\treturn nil$', body, re.M))
    assert len(exits) == len(reasons), (path, len(exits))
    for m, reason in reversed(list(zip(exits, reasons))):
        body = body[:m.end()] + ", " + reason + body[m.end():]
    src = src[:start] + body + src[end:]
    call = re.compile(r'^(\t+)(?:local )?source = (decompileOnce\(bytecode, options, outerSkip, clock0(?:, ctorSkip)?\))$', re.M)
    def log(m):
        return m[1] + ('local source; ' if stable else '') + '''local start = os.clock()
        local why
        source, why = ''' + m[2] + '''
        local elapsed = os.clock() - start
        Decompiler.calls += 1
        if not source then
            assert(why)
            local t = Decompiler.discarded
            t[#t+1] = {Decompiler.idx, _, why, elapsed}
        end'''
    src, count = call.subn(log, src)
    assert count == 1
    return src.encode()


MEASURE = """
local chunks = ...
DEC.discarded, DEC.calls = {}, 0
collectgarbage("collect")
local start = os.clock()
for i = 1, #chunks do
    DEC.idx = i
    local out = DEC.decompile(chunks[i], {header=false})
    assert(type(out) == "string")
end
local total = os.clock() - start
local lines = {total .. " " .. DEC.calls}
for _, row in DEC.discarded do
    table.insert(lines, table.concat(row, " "))
end
return table.concat(lines, "\\n")
"""


def run(runner):
    data = runner.measure(runner.chunks)[0].as_bytes().decode().splitlines()
    total, count = data[0].split()
    rows = {}
    for line in data[1:]:
        idx, attempt, reason, t = line.split()
        rows[int(idx), int(attempt), reason] = 100 * float(t) / float(total)
    assert len(rows) + len(labels) == int(count)
    return rows


root = Path("tests/frozen/v16j3_suite")
chunks, digest = make_corpus(root, 40)
labels = ["scale32 O2g0", "scale32 O1g2"]
for file, text in suite_parts(root):
    for name, source in harness_r3.parse_cases(text):
        for o, g in ((2, 2), (0, 0)):
            if harness_r3.compile_src(source, o, g)[:1] != b"\x00":
                labels.append(f"{file.name}:{name} O{o}g{g}")
labels.extend(f"fuzz_r1:{i} O2g0" for i in range(40))
assert len(labels) == len(chunks)
print(cpu_model(), len(chunks), digest, flush=True)
paths = [sys.argv[1], sys.argv[1], sys.argv[2]]
runners = [Runner(instrument(p), chunks) for p in paths]
for runner in runners:
    runner.measure = runner.vm.load_chunk(MEASURE)
    run(runner)
samples = [[], [], []]
for k in range(18):
    order = [(k+i) % 3 for i in range(3)]
    for i in reversed(order) if k % 2 else order:
        samples[i].append(run(runners[i]))
for path, series in zip(paths, samples):
    assert all(row.keys() == series[0].keys() for row in series)
    shares = [sum(row.values()) for row in series]
    attempts = Counter(idx for idx, _, _ in series[0])
    print(path, "calls", len(chunks)+len(series[0]), "retrying", len(attempts),
          "discarded % median/min/max", median(shares), min(shares), max(shares))
    by_reason = defaultdict(list)
    for key in sorted(series[0]):
        idx, attempt, reason = key
        print(idx, labels[idx-1], f"attempt {attempt}/{attempts[idx]+1}", reason,
              "%.5f%%" % median(row[key] for row in series))
        by_reason[reason.partition(":")[0]].append(key)
    for reason, keys in by_reason.items():
        print(reason, len(keys), "median %", median(sum(row[key] for key in keys) for row in series))
