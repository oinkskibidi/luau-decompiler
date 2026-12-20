"""reduce_fb.py BUILD SRC O g -- shrink a program while its decompilation still uses the state machine and it still runs."""
import sys, re, harness_r3 as H
build, path, O, g = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
d = H.Decompiler(build)
def bad(lines):
    s = "\n".join(lines) + "\n"; bc = H.compile_src(s, O, g)
    if bc[:1] == b"\x00": return False
    ok, tr = H.run_bytecode(bc)
    return ok and "ERROR:" not in tr and "state machine" in d.decompile(bc)[1]
allines = open(path).read().splitlines()
KEEP = int(sys.argv[5]) if len(sys.argv) > 5 else 0
hdr, lines = allines[:KEEP], allines[KEEP:]
_bad = bad
def bad(ls): return _bad(hdr + ls)
assert bad(lines)
ind = lambda l: len(l) - len(l.lstrip("\t"))
OPEN = re.compile(r"^\s*(if|for|while|repeat|do|local function|function)\b")
def bend(L, i):
    k = ind(L[i])
    for j in range(i + 1, len(L)):
        if ind(L[j]) == k and re.match(r"^\s*(end|until)\b", L[j]): return j
        if ind(L[j]) < k: return None
ch = True
while ch:
    ch = False; i = 0
    while i < len(lines):
        if OPEN.search(lines[i]):
            j = bend(lines, i)
            if j is not None:
                c = lines[:i] + lines[j + 1:]
                if bad(c): lines = c; ch = True; continue
                body = [l for l in lines[i + 1:j] if not re.match(r"^\s*(elseif|else)\b", l)]
                c = lines[:i] + [l[1:] if l.startswith("\t") else l for l in body] + lines[j + 1:]
                if bad(c): lines = c; ch = True; continue
        i += 1
    i = 0
    while i < len(lines):
        c = lines[:i] + lines[i + 1:]
        if bad(c): lines = c; ch = True
        else: i += 1
print("\n".join(hdr + lines))
