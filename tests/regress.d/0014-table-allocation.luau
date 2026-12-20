--== CFS_COND_conditional_later_store
-- CG1b2: preserve table allocation sizes so length on sparse tables agrees after recompilation.
local function K(x) return x end
local function mk(c)
	local t = {}
	t.a = K(1)
	if c then
		t.b = K(2)
	end
	t.c = K(3)
	return t
end
local u = mk(false)
print(u.a, u.b, u.c)
local n = 0
for k, v in u do
	n += 1
end
print(n)

--== CFS_READ_before_store
local function K(x) return x end
local function mk()
	local t = {}
	t.a = K(1)
	local s = t.b
	t.b = K(2)
	return t, s
end
local u, s = mk()
print(s, u.a, u.b)

--== CFS_META_newindex_index_observe_each_store
local LOG = {}
local function K(x) return x end
local mt = {
	__newindex = function(t, k, v)
		table.insert(LOG, "new " .. tostring(k))
		rawset(t, k, v)
	end,
	__index = function(t, k)
		table.insert(LOG, "idx " .. tostring(k))
		return nil
	end,
}
local function mk()
	local t = {}
	t.a = K(1)
	setmetatable(t, mt)
	local _ = t.b
	t.b = K(2)
	local _ = t.c
	t.c = K(3)
	t.a = K(4)
	return t
end
local u = mk()
print(table.concat(LOG, ","), u.a, u.b, u.c)

--== CFS_NIL_runtime_nil_value_pairs_order
local function K(x) return x end
local function mk(v)
	local t = {}
	t.k1 = K(v)
	t.k2 = K(2)
	t.k3 = K(3)
	t.k4 = K(4)
	t.k5 = K(5)
	t.k6 = K(6)
	t.k7 = K(7)
	t.k8 = K(8)
	return t
end
local function mk2(v)
	local t = {}
	t.alpha = K(v)
	t.beta = K(v)
	t.gamma = K(3)
	t.delta = K(4)
	t.eps = K(5)
	t.zeta = K(6)
	t.eta = K(7)
	return t
end
local function mk3(v)
	local t = {}
	t.x = K(1)
	t.y = K(v)
	t.z = K(3)
	t.w = K(4)
	t.y = K(5)
	return t
end
for _, f in {mk, mk2, mk3} do
	for _, v in {nil, 1} do
		local u = f(v)
		local ks = {}
		for k, x in u do
			table.insert(ks, tostring(k) .. "=" .. tostring(x))
		end
		print(table.concat(ks, " "))
	end
end

--== CFS_ERR_store_errors_part_way
local function K(x) return x end
local function mk(f)
	local t = {}
	t.a = K(1)
	t.b = f()
	t.c = K(3)
	return t
end
print(pcall(mk, function() error("boom", 0) end))
local u = mk(function() return 2 end)
local ks = {}
for k, x in u do
	table.insert(ks, tostring(k) .. "=" .. tostring(x))
end
print(table.concat(ks, " "))

--== CGH_BRANCH_ONLY_LATER_STORE
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(c, n)
	local m = setmetatable({}, MTN)
	m.y = n
	m.g = n + 1
	if c then
		m.c = 65
		m.vel = n * 2
	else
		m.on = false
	end
	L(tostring(m.vel))
	m.tag = "t"
	return m
end
for _, c in {true, false} do
	print(keys(f(c, 3)))
end
print(table.concat(LOG, " "))

--== CGH_REASSIGNED_LOCAL_SYNTHETIC
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(v)
	local m = setmetatable({}, MTN)
	m.first = v
	local keep = m
	m = setmetatable({}, MTN)
	m.a = 1
	m.b = 2
	m.c = v
	m.d = 4
	m.e = 5
	return keep, m
end
local k, m = f("x")
print(keys(k))
print(keys(m))
print(table.concat(LOG, " "))

--== CGH_ARRAY_HINTS
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(c)
	local t = {}
	t.n = 0
	if c then
		t[1] = "a"
		t[2] = "b"
		t[3] = "c"
	end
	t.tag = c
	return t
end
for _, c in {true, false} do
	local t = f(c)
	print(#t, keys(t))
end

--== CGH_NIL_VALUES_ORDER
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTN = {__newindex = function(s, k, v) L("new." .. tostring(k)) rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local function f(a, b, c)
	local m = setmetatable({}, MTN)
	L(tostring(m.q))
	m.pos = a
	m.off = b
	if c then
		m.x = nil
		m.kind = c
	end
	m.zz = a
	return m
end
print(keys(f(1, nil, 3)))
print(keys(f(nil, 2, nil)))
print(keys(f(nil, nil, "k")))
print(table.concat(LOG, " "))

--== CGH_STORE_ERRORS_PART_WAY
local LOG = {}
local function L(s) LOG[#LOG + 1] = s end
local MTE = {__newindex = function(s, k, v) L("new." .. tostring(k)) if k == "boom" then error("boom!", 0) end rawset(s, k, v) end}
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. tostring(v) end return table.concat(o, ",") end
local saved
local function f(c)
	local m = setmetatable({}, MTE)
	saved = m
	L(tostring(c))
	m.a = 1
	if c then
		m.boom = 2
	end
	m.b = 3
	return m
end
print(pcall(f, true))
print(keys(saved))
print(pcall(function() return keys(f(false)) end))
print(table.concat(LOG, " "))

--== CGH_PLAIN_EMPTY_READ_FIRST
local function keys(t) local o = {} for k, v in pairs(t) do o[#o + 1] = tostring(k) .. "=" .. (type(v) == "table" and "table" or tostring(v)) end return table.concat(o, ",") end
local function f(a)
	local t = {}
	local seen = t.y
	t.zz = a
	t.e = "s"
	t.on = 86
	t.hp = {a}
	t.name = tostring(seen)
	return t
end
print(keys(f(1)))
print(keys(f("w")))

--== CG_BOUNDARY_P190
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a190)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190))

--== CG_BOUNDARY_P191
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190, a191)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a191)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191))

--== CG_BOUNDARY_P192
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190, a191, a192)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a192)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192))

--== CG_BOUNDARY_P193
local MT = {__newindex = function(s, k, v) rawset(s, k, v) end}
local function f(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50, a51, a52, a53, a54, a55, a56, a57, a58, a59, a60, a61, a62, a63, a64, a65, a66, a67, a68, a69, a70, a71, a72, a73, a74, a75, a76, a77, a78, a79, a80, a81, a82, a83, a84, a85, a86, a87, a88, a89, a90, a91, a92, a93, a94, a95, a96, a97, a98, a99, a100, a101, a102, a103, a104, a105, a106, a107, a108, a109, a110, a111, a112, a113, a114, a115, a116, a117, a118, a119, a120, a121, a122, a123, a124, a125, a126, a127, a128, a129, a130, a131, a132, a133, a134, a135, a136, a137, a138, a139, a140, a141, a142, a143, a144, a145, a146, a147, a148, a149, a150, a151, a152, a153, a154, a155, a156, a157, a158, a159, a160, a161, a162, a163, a164, a165, a166, a167, a168, a169, a170, a171, a172, a173, a174, a175, a176, a177, a178, a179, a180, a181, a182, a183, a184, a185, a186, a187, a188, a189, a190, a191, a192, a193)
	local m = setmetatable({}, MT)
	m.c = a1
	m.on = a2
	m.name = 27
	local r = {}
	for k in pairs(m) do r[#r + 1] = tostring(k) end
	return table.concat(r, ",") .. ":" .. tostring(a193)
end
print(f(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193))
