--== READ2_BT_NUMERIC_2_SPLIT_0_GC0
-- BT: folding split numeric stores into a literal can change table length when the array has holes.
local LOG = {}
local function V(n)
    LOG[#LOG + 1] = tostring(n)
    if n == 3 then return nil, 99 end
    return n, 99
end
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = {x = V(11), h = function(u) return "h" .. tostring(u) end, [1] = V(1), [2] = V(2), off = V(12), kind = V(13), b = V(14)}
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = tostring(k) end
    print(#t, t[1], t[2], t[3], t.h(8), table.concat(keys, ","))
end
run(true, 1, nil, 3)
print(table.concat(LOG, ","))

--== READ2_BT_NUMERIC_3_SPLIT_0_GC1
local LOG = {}
local function V(n)
    LOG[#LOG + 1] = tostring(n)
    collectgarbage("collect")
    if n == 3 then return nil, 99 end
    return n, 99
end
local function run(flag, ...)
    local old = {d = "s", pos = (if flag then select("#", ...) else {x = nil})}
    local t = {x = V(11), h = function(u) return "h" .. tostring(u) end, [1] = V(1), [2] = V(2), [3] = V(3), off = V(12), kind = V(13), b = V(14)}
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = tostring(k) end
    print(#t, t[1], t[2], t[3], t.h(8), table.concat(keys, ","))
end
run(true, 1, nil, 3)
print(table.concat(LOG, ","))

--== R26S_R063H_SUPERSET
-- R26 superset twin (rev_read2): O0g0 twin of R063h: `["k"]` as a statement (LOADK + SETTABLE at O0, like the item)
local function f(x)
	local t = {[1] = 7, [2] = nil, [3] = 3}
	t["k"] = x
	print(#t, t[1], t[2], t[3], t.k)
	t[5] = 5
	print(#t)
	local ks = {}
	for k in next, t do ks[#ks + 1] = tostring(k) end
	return table.concat(ks, ",")
end
print(f("v"))
