"""reduce_r3.py BUILD SRC O g MODE GEN -- reduce a behaviour failure (like reduce_r2) but keep the fuzz_r2 prelude
(first N header lines) intact and only delete body lines. GEN = number of header lines to keep."""
import sys, re, harness_r3 as H
build, path, O, g, mode, keep = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5], int(sys.argv[6])
d = H.Decompiler(build, ", forceDispatch=true" if mode == "forced" else "")
src = open(path).read().splitlines()
hdr, body = src[:keep], src[keep:]
want = H.check(d, "\n".join(src) + "\n", O, g)[0]
assert want not in ("pass", "badtest"), want
cache = {}
def fails(lines):
    s = "\n".join(hdr + lines) + "\n"
    if s in cache: return cache[s]
    bc = H.compile_src(s, O, g); r = False
    if bc[:1] != b"\x00":
        ok, tr = H.run_bytecode(bc)
        if ok and "ERROR:" not in tr: r = H.check(d, s, O, g, bc=bc)[0] == want
    cache[s] = r; return r
ind = lambda l: len(l) - len(l.lstrip("\t"))
OPEN = re.compile(r"^\s*(if|for|while|repeat|do|local function|function)\b|=\s*function\b.*[^d]$")
def bend(L, i):
    k = ind(L[i])
    for j in range(i + 1, len(L)):
        if ind(L[j]) == k and re.match(r"^\s*(end|until)\b", L[j]): return j
        if ind(L[j]) < k: return None
lines = body; ch = True
while ch:
    ch = False; i = 0
    while i < len(lines):
        if OPEN.search(lines[i]):
            j = bend(lines, i)
            if j is not None:
                c = lines[:i] + lines[j + 1:]
                if fails(c): lines = c; ch = True; continue
                bb = [l for l in lines[i + 1:j] if not re.match(r"^\s*(elseif|else)\b", l)]
                c = lines[:i] + [l[1:] if l.startswith("\t") else l for l in bb] + lines[j + 1:]
                if fails(c): lines = c; ch = True; continue
        i += 1
    i = 0
    while i < len(lines):
        c = lines[:i] + lines[i + 1:]
        if fails(c): lines = c; ch = True
        else: i += 1
print("\n".join(hdr + lines))
print(f"-- reduced body to {len(lines)} lines, status={want} O{O}g{g} {mode}", file=sys.stderr)
