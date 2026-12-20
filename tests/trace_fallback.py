"""One-off Actions probe: keep only the final failed retry of dispatched prototypes."""
import re
import sys
from pathlib import Path

import harness_r3 as H

build = Path(sys.argv[1]).read_text()
for line_no, line in enumerate(Path("src/structurer.luau").read_text().splitlines(), 1):
    if "self:unstructured(out," not in line:
        continue
    anchor = "\n" + line + "\n"
    assert build.count(anchor) == 1, line
    detail = ' .. " ft=" .. tostring(ft)' if "conditional jump to" in line else ""
    build = build.replace(anchor, "\n" + line.replace('out, "', f'out, "L{line_no} e=" .. tostring(e){detail} .. " ') + "\n")

def insert(anchor, code):
    global build
    assert build.count(anchor) == 1, anchor
    build = build.replace(anchor, anchor + "\n" + code)

insert("function Structurer:unstructured(out, msg, pc)", """
    self.why = (self.why or "") .. " | " .. msg .. " at " .. tostring(pc)
""")
build = build.replace("if size <= 40 and self.dupBudget >= size then",
                      'self.why = (self.why or "") .. " copy=" .. size .. "/" .. self.dupBudget\n'
                      'if size <= 40 and self.dupBudget >= size then')
build = build.replace("if retry.errors == 0 then",
                      'p.traceWhy = retry.why or "capture after continue"\nif retry.errors == 0 then')
insert("p.structErrors = st.errors", 'p.firstWhy = st.why or "capture after continue"')
insert("local structErrors = 0", 'Decompiler.traceWhy = ""')
build = build.replace("if not pr.usedDispatch then", """
        if pr.usedDispatch then
            Decompiler.traceWhy ..= " proto=" .. id .. " first:" .. tostring(pr.firstWhy) .. " last:" .. tostring(pr.traceWhy)
        end
        if not pr.usedDispatch then""")
path = Path(".trace-build.luau")
path.write_text(build)
d = H.Decompiler(path)
trace = d.L.load_chunk("return DEC.traceWhy")
cases = dict(H.load_cases("tests/all.luau"))
for name, opt, debug in re.findall(r"^ +tests:(.+)/O(\d)g(\d)$", Path(sys.argv[2]).read_text(), re.M):
    src = cases[name]
    ok, text, _ = d.decompile(H.compile_src(src, int(opt), int(debug)), *H.case_directives(src)[1])
    assert ok and "state machine" in text, (name, text[:100])
    result = trace()[0]
    print(name, f"O{opt}g{debug}", result.as_bytes().decode() if hasattr(result, "as_bytes") else str(result), flush=True)
