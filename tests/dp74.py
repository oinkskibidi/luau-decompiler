"""Branch-only hosted diagnostic for mixed declarations."""
from pathlib import Path
from hashlib import sha256
import re
import harness_r3 as H
from reduce_ci import reduce_case
from fuzz_r3b import gen

out = Path("probes")
out.mkdir()
build = Path("builds/LuauDecompiler_v17_wip.luau")
src = build.read_text()
anchor = '\t\tself:line(out, fctx, "local " .. table.concat(names, ", "))\n\tend\n\tlocal ts = {}'
assert src.count(anchor) == 1
instrumented = src.replace(anchor, '''		local nested, new = 0, 0
		for _, tg in targets do
			if nestedNew[tg] then nested += 1
			elseif tg.t == "reg" and fresh[tg.r] then new += 1 end
		end
		local mark = ""
		if nested > 0 then
			local count = 0
			for _, sc in fctx.scopes do count += #(sc.list or {}) end
			mark = (" --[[DP:%d:%d:%d:%d]]"):format(nested, new, count - #names, s.pc or -1)
		end
		self:line(out, fctx, "local " .. table.concat(names, ", ") .. mark)
	end
	local ts = {}''')
Path("trace.luau").write_text(instrumented)
trace, plain, forced = H.Decompiler("trace.luau"), H.Decompiler(build), H.Decompiler(build, ", forceDispatch=true")
keep, offsets = H.code_offsets(src)
marker = re.compile(r" --\[\[DP:(\d+):(\d+):(\d+):(-?\d+)\]\]")
peak = plain.L.load_chunk("""
local c = DEC.parseChunk(..., {opcodeKey=false})
local maxLive = 0
for _, p in c.protos do
    local delta = {}
    for _, v in p.locvars or {} do
        delta[v.startpc] = (delta[v.startpc] or 0) + 1
        delta[v.endpc] = (delta[v.endpc] or 0) - 1
    end
    local live = 0
    for i=0,p.sizecode do live += delta[i] or 0 maxLive = math.max(maxLive, live) end
end
return maxLive
""")


def live(source):
    bc = H.compile_src(source, 0, 2)
    return peak(plain.L.create_string(bc))[0] if bc[:1] != b"\0" else -1


def marks(source, O=2, g=0):
    bc = H.compile_src(source, O, g)
    if bc[:1] == b"\0":
        return [], ""
    ok, text, errors = trace.decompile(bc)
    if not ok or errors:
        return [], text
    return [tuple(map(int, m)) for m in marker.findall(text) if int(m[1])], text


def status(source):
    m, text = marks(source)
    if not m or not any(n == 1 and new == 1 for n, new, _, _ in m):
        return "miss"
    if not all(H.compile_src(source, o, g)[:1] != b"\0" for o, g in H.CONFIGS):
        return "bad"
    ok, result, _ = H.run_program(source, 2, 0)
    if not ok or "=> ERROR:" in result:
        return "bad"
    return "mixed"


def matrix(label, source):
    (out / f"{label}.luau").write_text(source)
    hits, failures = {}, []
    for o, g in H.CONFIGS:
        bc = H.compile_src(source, o, g)
        assert bc[:1] != b"\0", (label, o, g, bc[1:160])
        ok, marked, errors = trace.decompile(bc)
        if marker.search(marked):
            hits[f"O{o}g{g}"] = marker.findall(marked)
            (out / f"{label}-O{o}g{g}.txt").write_text(marked)
        for mode, dec, data in [("normal", plain, bc), ("forced", forced, bc),
                                ("roblox", plain, H.roblox_encode(bc, offsets(bc)))]:
            result, detail, text = H.check(dec, source, o, g, bc=bc, decomp_input=data)
            if mode == "normal":
                assert ok and marker.sub("", marked) == text, (label, o, g, errors)
                normal = text
            if mode == "roblox" and text is not None:
                assert text.removeprefix("-- note: 24 trailing bytes after the chunk were ignored\n") == normal
            if result != "pass":
                failures.append((mode, o, g, result, detail))
    print(label, "peak", live(source), "markers", hits, "passes", 27 - len(failures), "failures", failures[:3])
    return hits, failures


def pad(body, count):
    head = "".join(f"local hold{i} = {{{i}}}\nprint(hold{i}[1])\n" for i in range(count))
    tail = "".join(f"print(hold{i}[1])\n" for i in range(count))
    return head + body + "\n" + tail


seed = gen(161).rstrip("\n") + "\n\n"
print("seed digest", sha256(seed.encode()).hexdigest())
assert sha256(seed.encode()).hexdigest() == "bb6f8418875dd73a1cc2a07aae7e0f53630195f194b869e143409473c3326b87"
print("seed", marks(seed)[0], "lines", len(seed.splitlines()))
reduced = Path("tests/dp74-reduced.luau").read_text()
print("reduced", reduced)
matrix("reduced", reduced)
def probe(body, dead=1, count=195):
    old = "\n".join(f"local d{i} = q .. '!' print(d{i})" for i in range(dead))
    return "local function f(p,q,take)\n" + pad(
        f"do\n{old}\nend\nif take then\n{body}\nend\nprint(p,q)", count
    ) + "end\nf(3,5,true)\nf(7,9,false)\n"

def variants():
    for left in ["q, p", "p, q", "p+1, q+1", "q, q", "q, nil"]:
        for rhs in ["p,q,t", "p,q,u", "p,q,t+u", "p,t,u", "u,p,t", "p,q/(-2),t", "p,u/(-2),t", "q,p,t+u"]:
            for targets in ["t,u,p", "u,t,p", "p,u,t", "p,t,u"]:
                yield f"local t,u = {left}\n{targets} = {rhs}\nprint(t,u,t,u)"
    for init in ["q", "q / -2", "math.abs(q)", "p+1"]:
        for value in ["q", "q / -2", "math.abs(q)", "p+1"]:
            yield f"local t = {init}\nlocal u = {value}\np = t\nprint(u,u)"
            yield f"local t = {init}\nlocal u = {value}\nq = p\np = t\nprint(u,u)"
            yield f"local t = {init}\nlocal u = {value}\nu,p = p,t\nprint(u,u)"
            yield f"local t = {init}\nlocal u = {value}\nt,p = p,u\nprint(t,t)"

for count in (195,194):
    found = 0
    for dead in (1,2):
        for body in variants():
            short = probe(body, dead, 0)
            for o in (0,1,2):
                if not marks(short, o)[0]:
                    continue
                full = probe(body, dead, count)
                if marks(full, o)[0]:
                    print("hit", body, dead, count)
                    matrix(f"direct-{count}-{found}", full)
                    found += 1
                    break
            if found >= 3:
                break
        if found >= 3:
            break
    print("direct hits", count, found)

for kind in ("params", "locals", "const"):
    for i in range(179, 80, -1):
        names = [f"a{j}" for j in range(i)]
        if kind == "params":
            candidate = "local function f(" + ",".join(names) + ")\n" + reduced + "\n"
        else:
            decl = "".join(f"local {a} = " + ("1\n" if kind=="const" else "{}\n") for a in names)
            candidate = "local function f()\n" + decl + reduced + "\n"
        candidate += "\n".join(f"print({a})" for a in names) + "\nend\nf()\n"
        if marks(candidate)[0] and live(candidate) > 0:
            matrix(f"{kind}-{i}", candidate)
            break
    else:
        print("no hit", kind)
