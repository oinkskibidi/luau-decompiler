--== RV_BUP_A_anchor_in_refused
-- P rollback: preserve evaluation order in the R21/R22 cases.
-- R22 (rev_fix_p): BU2 x P refusal path. Main: fix_62127 BUV8 (O0-direction BU refusal); `big` is refused in forced mode (register budget) and holds `local q = {}` + `q.k = x1` (O0: empty NEWTABLE -> keyed store = BU2 anchor). Check with tasks/fix_62127/resume/work/crosso.py BUILD FILE normal forced: BU2 builds k26_bu2 b43fe0d9 / chain_d k49+ forced O0->O1/O2 mismatch 6 (normal 27/27); + suggest_5 27/27.
local bt = {a = 1, b = 2, c = 3, d = 4, [1] = 1}
bt.a = 0
local br = {}
for k in pairs(bt) do br[#br + 1] = tostring(k) end
print(table.concat(br, ","))
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {sum = function(self, ...)
	return select("#", ...) + (self.base or 0)
end}
M.__index = M
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	local q = {}
	q.k = x1
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				acc += q.k
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))

--== RV_BUP_B_no_anchor
-- R22 control: same program with `q` built as `{k = x1}` (no anchor): BU2 builds pass crosso normal and forced.
local bt = {a = 1, b = 2, c = 3, d = 4, [1] = 1}
bt.a = 0
local br = {}
for k in pairs(bt) do br[#br + 1] = tostring(k) end
print(table.concat(br, ","))
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {sum = function(self, ...)
	return select("#", ...) + (self.base or 0)
end}
M.__index = M
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	local q = {k = x1}
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				acc += q.k
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))

--== RV_BUP_C_anchor_no_bu
-- R22 control: anchor in the refused `big`, no BU snippet: passes everywhere (no BU refusal to turn off).
local function g(n)
	return n // 7
end
local function cnt(...)
	local s = 0
	for i = 1, select("#", ...) do
		local v = select(i, ...)
		s += type(v) == "number" and v or #tostring(v)
	end
	return select("#", ...), s
end
local M = {sum = function(self, ...)
	return select("#", ...) + (self.base or 0)
end}
M.__index = M
local data = {}
for i = 1, 60 do
	data[i] = i % 7
end
local function gen(s, c)
	if c < 3 then
		c += 1
		return c, table.unpack(s, 1, 35)
	end
end
local Iter = setmetatable({}, {__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 2 then
			return i, i * 3
		end
	end
end})
local big
big = function(a, b)
	local x0, x1, x2, x3, x4, x5, x6, x7, x8, x9 = a + 0, a + 1, a + 2, tonumber("2"), a + 4, tonumber("5"), a + 6, a + 7, a + 8, a + 9
	local x10, x11, x12, x13, x14, x15, x16, x17, x18, x19 = a + 10, a + 11, a + 12, a + 13, a + 14, a + 15, a + 16, a + 17, a + 18, a + 19
	local x20, x21, x22, x23, x24, x25, x26, x27, x28, x29 = a + 20, a + 21, a + 22, a + 23, a + 24, a + 25, a + 26, a + 27, a + 28, a + 29
	local x30, x31, x32, x33, x34 = a + 30, a + 31, a + 32, a + 33, a + 34
	local obj = setmetatable({base = x1}, M)
	local acc = 0
	local q = {}
	q.k = x1
	for oi, ov in ipairs({4, 5}) do
		for ii, iv in Iter do
			for k, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, w34, w35 in gen, data, 0 do
				acc += x12 - (x6 - (x4 - (x20 - (x6 - (x8 - (x23 - (x23 - (x20 - (x31 - (x32 - (x11 - (x10 - (x0 - (x19 - (x1 - (x11 - (x25 - (x18 - (x12 - (x0 - (x4 - (x22 - (x0 - (x1 - (x16 - (x9 - (x24 - (x8 - (x33 - (x29 - (x20 - (x18 - (x0 - (x32 - (x25 - (x12 - (x0 - (x2 - (x23 - (x29 - (x23 - (x25 - (x19 - (x1 - (x26 - (x0 - (x31 - (x22 - (x0 - (x19 - (x26 - (x7 - (x0 - (x7 - (x9 - (x8 - (x13 - (x11 - (x27 - (x18 - (x25 - (x17 - (x34 - (x26 - (x10 - (x19 - (x6 - (x20 - (x12 - (x22 - (x25 - (x4 - (x13 - (x14 - (x32 - (x31 - (x27 - (x33 - (x0 - (x17 - (x32 - (x30))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
				obj.f0, obj.f1, obj.f2, obj.f3, obj.f4, obj.f5, obj.f6, obj.f7, obj.f8, obj.f9, obj.f10, obj.f11, obj.f12, obj.f13, obj.f14, obj.f15, obj.f16, obj.f17, obj.f18, obj.f19, obj.f20, obj.f21, obj.f22, obj.f23, obj.f24, obj.f25, obj.f26, obj.f27, obj.f28, obj.f29, obj.f30, obj.f31, obj.f32, obj.f33, obj.f34, obj.f35, obj.f36, obj.f37, obj.f38, obj.f39, obj.f40, obj.f41, obj.f42, obj.f43, obj.f44, obj.f45, obj.f46, obj.f47, obj.f48, obj.f49, obj.f50, obj.f51, obj.f52, obj.f53, obj.f54, obj.f55, obj.f56, obj.f57, obj.f58, obj.f59 = g(x23), g(x34), x26, g(x17), x29, g(x33), g(x7), x8, x28, x0, x19, g(x8), x7, g(x9), x20, x18, x34, g(x14), g(x8), x30, g(x31), x19, g(x8), g(x27), g(x28), x27, g(x16), g(x34), x8, x27, x14, g(x34), g(x6), g(x27), x20, g(x26), g(x28), g(x9), g(x24), g(x19), g(x20), g(x23), x24, x15, g(x30), x12, x17, x26, g(x34), g(x22), x30, x0, g(x30), g(x26), g(x8), x18, g(x30), g(x0), g(x21), g(x21)
				acc += obj.f0 + obj.f59
				acc += select(2, cnt(#tostring(x1), #tostring(x23), -x2, x0 * x29, x19 * x23, #tostring(x33), #tostring(x9), -x33, x34 * x22, -x24, #tostring(x17), -x0, x15 .. "", x34 * x12, x2 .. ""))
				acc += #(tostring(g(x2)) .. x18 .. tostring(g(x16)) .. x29 .. tostring(g(x24)) .. tostring(g(x7)) .. "s" .. "s" .. x30 .. "s" .. x31 .. x22 .. "s" .. "s" .. tostring(g(x0)) .. tostring(g(x0)) .. x12 .. "s" .. x23 .. x18 .. x16 .. x9 .. x34 .. "s" .. x17 .. "s" .. tostring(g(x17)) .. tostring(g(x21)) .. "s" .. x21 .. "s" .. tostring(g(x13)) .. "s" .. x7 .. "s" .. x34 .. tostring(g(x23)) .. "s" .. tostring(g(x1)) .. "s" .. x31 .. x9 .. tostring(g(x20)) .. tostring(g(x15)) .. tostring(g(x32)) .. tostring(g(x15)) .. x19 .. tostring(g(x11)) .. "s" .. tostring(g(x10)) .. tostring(g(x22)) .. x4 .. tostring(g(x9)) .. "s" .. "s" .. tostring(g(x20)) .. x15 .. "s" .. "s" .. tostring(g(x31)) .. "s" .. "s" .. x33 .. tostring(g(x22)) .. x30 .. "s" .. tostring(g(x14)) .. "s" .. tostring(g(x0)) .. x25 .. x24 .. tostring(g(x29)) .. x32 .. "s" .. x23 .. "s" .. x22 .. x14 .. x34 .. "s" .. x18 .. tostring(g(x18)) .. tostring(g(x6)) .. tostring(g(x27)) .. x15 .. "s" .. tostring(g(x18)) .. x14 .. tostring(g(x32)) .. x6 .. tostring(g(x21)) .. tostring(g(x4)) .. "s" .. "s" .. tostring(g(x21)) .. tostring(g(x20)) .. tostring(g(x19)) .. x30 .. tostring(g(x10)) .. "s" .. x24 .. "s" .. x0 .. x14 .. tostring(g(x20)) .. x28 .. x7 .. x9 .. tostring(g(x33)) .. "s" .. tostring(g(x16)) .. tostring(g(x11)) .. "s" .. "s" .. x29 .. tostring(g(x21)))
				acc += (if x21 > x0 then (if x4 > x20 then (if x20 > x15 then (if x20 > x15 then (if x4 > x17 then (if x0 > x34 then (if x4 > x19 then (if x11 > x26 then (if x4 > x15 then (if x19 > x32 then (if x1 > x22 then (if x10 > x0 then (if x0 > x16 then (if x4 > x8 then (if x7 > x7 then (if x1 > x21 then (if x10 > x16 then (if x16 > x1 then (if x7 > x20 then (if x26 > x10 then (if x17 > x30 then (if x15 > x2 then (if x20 > x6 then (if x33 > x16 then (if x30 > x34 then (if x28 > x29 then (if x13 > x26 then (if x0 > x29 then (if x10 > x17 then (if x0 > x2 then (if x27 > x6 then (if x27 > x24 then (if x11 > x29 then (if x25 > x9 then (if x28 > x12 then (if x8 > x24 then (if x32 > x24 then (if x13 > x30 then (if x31 > x21 then (if x11 > x6 then x26 else g(x31)) else g(x1)) else g(x10)) else g(x6)) else g(x29)) else g(x1)) else g(x13)) else g(x4)) else g(x14)) else g(x0)) else g(x4)) else g(x0)) else g(x11)) else g(x0)) else g(x12)) else g(x0)) else g(x27)) else g(x0)) else g(x7)) else g(x18)) else g(x16)) else g(x11)) else g(x14)) else g(x4)) else g(x29)) else g(x17)) else g(x33)) else g(x34)) else g(x4)) else g(x23)) else g(x6)) else g(x26)) else g(x29)) else g(x1)) else g(x26)) else g(x24)) else g(x12)) else g(x0)) else g(x18)) else g(x0))
				acc += w1 + w35
				acc += q.k
				if k == 9 or (if x3 ~= k then k else x5) > g(20) then
					print("then", k)
				elseif k == 2 then
					print("elseif", k)
				end
				print("after", k, acc)
			end
		end
	end
	return acc, x0, x34
end
print(pcall(big, 0, 1))
