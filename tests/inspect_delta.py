import difflib
import harness_r3 as H
import fuzz_r3b as F

cases = H.load_cases("tests/all.luau")
cases = [("RD11_short_circuit_" + str(i), src) for i, src in enumerate(("""
local function observe(x)
	print("rhs", x)
	return x
end
local function run(a, x, outer)
	local result = if outer then a and observe(x) or -100 else -1
	print(result)
end
for _, x in {42, false, 0} do
	run(true, x, true)
	run(false, x, true)
	run(true, x, false)
end
""", """
local n = tonumber("2")
local acc = 0
local function observe(x) print("rhs", x) return x end
local function bump() acc += 1 return acc end
local function run(a, x)
	local result = if a then x and observe(x) or -100 else bump()
	print(result)
end
print(pcall(run, true, n))
print(pcall(run, true, false))
print(pcall(run, false, n))
""", """
local function choose(x)
	print("choose", x)
	if x > 5 then return x - 2 end
	if x < 1 then return -x end
	return x + 1
end
for _, x in { -1, 2, 4, 8 } do
	if x < 0 or choose(x) == 3 then
		print("yes", x)
		print("extra", x + 1)
		print("extra", x + 2)
		print("extra", x + 3)
		print("extra", x + 4)
		print("extra", x + 5)
		print("extra", x + 6)
		print("extra", x + 7)
		print("extra", x + 8)
	else
		print("no")
	end
end
""", """
local function choose(x)
	if x > 5 then return x - 2 end
	if x < 1 then return -x end
	return x + 1
end
for _, x in { -1, 2, 4, 8 } do
	print(x < 4 and -x or choose(x))
end
"""))]
template = """
local n = tonumber("2")
local acc = 0
local function observe(x) print("rhs", x) return x end
local function add(a, b) b = 5 return a + b end
local function bump(v) acc += v return acc end
local function run(x)
    local result = if math.round(n / 3) ~= x then
        math.abs(n) < 6 and observe(add(7, -3)) or -100
        else bump(-1)
    return result
end
print(pcall(run, 2))
print(pcall(run, 1))
"""
for i, text in enumerate([template, template.replace("math.round(n / 3) ~= x", "x ~= 1"),
                         template.replace("math.abs(n) < 6", "x > 0"),
                         template.replace("add(7, -3)", "x"),
                         template.replace("add(7, -3)", "x").replace("math.round(n / 3) ~= x", "x ~= 1").replace("math.abs(n) < 6", "x > 0")]):
    cases.append((f"RD11_short_circuit_BQ{i}",text))
multi = """
local function choose(x, y)
    if x > y then return x - y end
    if x < 1 then return -x end
    return -math.abs(y + x)
end
local function check(x, y)
    if x < 0 or (x // 2) ~= choose(x, if x == 1 then y else 5) then
        print("yes", x)
        print("extra", x + 1)
        print("extra", x + 2)
        print("extra", x + 3)
        print("extra", x + 4)
        print("extra", x + 5)
        print("extra", x + 6)
        print("extra", x + 7)
        print("extra", x + 8)
    elseif x == 2 then
        print("two")
    else
        print("no")
    end
end
for _, x in {-1, 0, 1, 4, 10} do print(pcall(check, x, 3)) end
"""
cases.append(("RD11_short_circuit_multi",multi))
for forced in (False, True):
    extra = ", forceDispatch=true" if forced else ""
    ref = H.Decompiler("builds/LuauDecompiler_v17_wip.luau", extra)
    new = H.Decompiler("candidate.luau", extra)
    for name, src in cases:
        if not name.startswith(("R077_P01", "R092_BQ_NORMAL_AUTOMATIC", "R092_NFB_r3b_8019", "R092_NFB_r3b_8022",
                                "R093_NBS_r3b_8019", "R093_NBS_r3b_8022", "seed", "RD11_short_circuit_")):
            continue
        bc = H.compile_src(src, 2, 2)
        a = ref.decompile(bc)[1]
        b = new.decompile(bc)[1]
        status, detail, _ = H.check(new, src, 2, 2, bc=bc)
        print("CASE", name, forced, status, detail[:80], a.count("state machine"), b.count("state machine"), a != b)
        if a != b:
            delta = [line[:150] for line in difflib.unified_diff(a.splitlines(), b.splitlines(), n=0) if line.startswith(("+","-"))]
            print("LINES", len(delta), *delta[2:12], sep="\n")
