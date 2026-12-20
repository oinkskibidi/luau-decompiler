"""reduce_r2.py BUILD SRCFILE O g [mode] -- NEW reducer (2026 session): line-chunk deletion + whole-block
deletion + block unwrapping (keep body, drop header/footer), iterated to a fixpoint. Prints reduced source.
Reconstructed after sandbox reset from the conversation."""
import sys, re, harness_r3 as H
build, path, O, g = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
mode = sys.argv[5] if len(sys.argv) > 5 else "normal"
d = H.Decompiler(build, ", forceDispatch=true" if mode == "forced" else "")
src = open(path).read()
want = H.check(d, src, O, g)[0]
assert want not in ("pass", "badtest"), want
cache = {}
def fails(lines):
    s = "\n".join(lines) + "\n"
    if s in cache: return cache[s]
    bc = H.compile_src(s, O, g)
    r = False
    if bc[:1] != b"\x00":
        ok, tr = H.run_bytecode(bc)
        if ok and "ERROR:" not in tr:
            r = H.check(d, s, O, g, bc=bc)[0] == want
    cache[s] = r
    return r
ind = lambda l: len(l) - len(l.lstrip("\t"))
OPEN = re.compile(r"^\s*(if|for|while|repeat|do|local function|function)\b|=\s*function\b.*[^d]$")
def block_end(lines, i):
    k = ind(lines[i])
    for j in range(i + 1, len(lines)):
        if ind(lines[j]) == k and re.match(r"^\s*(end|until)\b", lines[j]): return j
        if ind(lines[j]) < k: return None
    return None
lines = src.splitlines()
changed = True
while changed:
    changed = False
    i = 0
    while i < len(lines):
        if OPEN.search(lines[i]):
            j = block_end(lines, i)
            if j is not None:
                cand = lines[:i] + lines[j + 1:]
                if fails(cand): lines = cand; changed = True; continue
                body = [l for l in lines[i + 1:j] if not re.match(r"^\s*(elseif|else)\b", l)]
                cand = lines[:i] + [l[1:] if l.startswith("\t") else l for l in body] + lines[j + 1:]
                if fails(cand): lines = cand; changed = True; continue
        i += 1
    i = 0
    while i < len(lines):
        cand = lines[:i] + lines[i + 1:]
        if fails(cand): lines = cand; changed = True
        else: i += 1
print("\n".join(lines))
print(f"-- reduced to {len(lines)} lines, status={want} O{O}g{g} {mode}", file=sys.stderr)
