--!nocheck
--[[
	LuauDecompiler
	Decompiles Luau bytecode (version 3..6, types version 1..3) back to Luau source.

	Usage:
		local Decompiler = require(path.to.LuauDecompiler)
		local source = Decompiler.decompile(bytecodeString, {
			opcodeKey = nil,      -- Roblox client-encoded opcodes: set to 227 (opcode = raw * 227 mod 256); nil = auto,
			                      -- false = force plain
			strict = false,       -- true -> error on trailing bytes after the chunk and on ambiguous opcode auto-detection
			disassemble = false,  -- true -> return a disassembly listing instead of source
			header = true,        -- emit a comment header
			vectorCtor = "Vector3.new", -- how vector constants are printed
		})
		local info = Decompiler.lastInfo -- { ms, trailingBytes, opcodeKey, detection = "explicit"|"plain"|"roblox"|
		                                  --   "ambiguous", warnings }

	* With debug level 2 (-g2) local and upvalue names are recovered exactly. With debug level 0/1 names are
	  inferred heuristically (GetService / require / FindFirstChild / Instance.new / indexing / loop shapes ...).
]]

local Decompiler = {}

----------------------------------------------------------------------------------------------------
-- Opcodes
----------------------------------------------------------------------------------------------------
local OPNAMES = {
	[0] = "NOP", "BREAK", "LOADNIL", "LOADB", "LOADN", "LOADK", "MOVE", "GETGLOBAL", "SETGLOBAL",
	"GETUPVAL", "SETUPVAL", "CLOSEUPVALS", "GETIMPORT", "GETTABLE", "SETTABLE", "GETTABLEKS", "SETTABLEKS",
	"GETTABLEN", "SETTABLEN", "NEWCLOSURE", "NAMECALL", "CALL", "RETURN", "JUMP", "JUMPBACK", "JUMPIF",
	"JUMPIFNOT", "JUMPIFEQ", "JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT", "ADD", "SUB",
	"MUL", "DIV", "MOD", "POW", "ADDK", "SUBK", "MULK", "DIVK", "MODK", "POWK", "AND", "OR", "ANDK", "ORK",
	"CONCAT", "NOT", "MINUS", "LENGTH", "NEWTABLE", "DUPTABLE", "SETLIST", "FORNPREP", "FORNLOOP", "FORGLOOP",
	"FORGPREP_INEXT", "FASTCALL3", "FORGPREP_NEXT", "NATIVECALL", "GETVARARGS", "DUPCLOSURE", "PREPVARARGS",
	"LOADKX", "JUMPX", "FASTCALL", "COVERAGE", "CAPTURE", "SUBRK", "DIVRK", "FASTCALL1", "FASTCALL2",
	"FASTCALL2K", "FORGPREP", "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN", "JUMPXEQKS", "IDIV", "IDIVK",
	-- newer opcodes (bytecode versions 7+)
	"GETUDATAKS", "SETUDATAKS", "NAMECALLUDATA", "NEWCLASSMEMBER", "CALLFB", "CMPPROTO", "FASTPCALL", "NEWCLASS",
	"CONSTRUCT", "FINCONSTRUCT", "GETPRIVATEFIELD", "SETPRIVATEFIELD",
}
local OP = {}
for i = 0, #OPNAMES do
	OP[OPNAMES[i]] = i
end
Decompiler.OP = OP
Decompiler.OPNAMES = OPNAMES

local HAS_AUX = {}
for _, n in { "GETGLOBAL", "SETGLOBAL", "GETIMPORT", "GETTABLEKS", "SETTABLEKS", "NAMECALL", "JUMPIFEQ",
	"JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT", "NEWTABLE", "SETLIST", "FORGLOOP",
	"LOADKX", "FASTCALL2", "FASTCALL2K", "FASTCALL3", "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN", "JUMPXEQKS",
	"GETUDATAKS", "SETUDATAKS", "NAMECALLUDATA", "NEWCLASSMEMBER", "CALLFB", "CMPPROTO", "NEWCLASS", "CONSTRUCT",
	"GETPRIVATEFIELD", "SETPRIVATEFIELD" } do
	HAS_AUX[OP[n]] = true
end

----------------------------------------------------------------------------------------------------
-- Byte reader
----------------------------------------------------------------------------------------------------
local Reader = {}
Reader.__index = Reader

function Reader.new(s)
	return setmetatable({ s = s, p = 1 }, Reader)
end
function Reader:byte()
	local b = string.byte(self.s, self.p)
	if b == nil then
		error("unexpected end of bytecode at offset " .. self.p, 0)
	end
	self.p += 1
	return b
end
function Reader:varint()
	local result, shift = 0, 0
	repeat
		local b = self:byte()
		result += bit32.lshift(bit32.band(b, 0x7f), shift)
		shift += 7
	until bit32.band(b, 0x80) == 0 or shift > 35
	return result
end
function Reader:u32()
	if self.p + 3 > #self.s then
		error("unexpected end of bytecode at offset " .. self.p, 0)
	end
	local v = string.unpack("<I4", self.s, self.p)
	self.p += 4
	return v
end
function Reader:i32()
	local v = string.unpack("<i4", self.s, self.p)
	self.p += 4
	return v
end
function Reader:f32()
	local v = string.unpack("<f", self.s, self.p)
	self.p += 4
	return v
end
function Reader:f64()
	local v = string.unpack("<d", self.s, self.p)
	self.p += 8
	return v
end
function Reader:bytes(n)
	local v = string.sub(self.s, self.p, self.p + n - 1)
	if #v ~= n then
		error("unexpected end of bytecode at offset " .. self.p, 0)
	end
	self.p += n
	return v
end

----------------------------------------------------------------------------------------------------
-- Instruction decoding
----------------------------------------------------------------------------------------------------
local function sext(v, bits)
	local m = bit32.lshift(1, bits - 1)
	if v >= m then
		return v - bit32.lshift(1, bits)
	end
	return v
end

local band, rshift = bit32.band, bit32.rshift
local function decodeInsn(word, opKeyInverse)
	local op = band(word, 0xff)
	if opKeyInverse then
		op = (op * opKeyInverse) % 256
	end
	-- d / e: signed 16 / 24-bit fields (same as sext)
	local d = rshift(word, 16)
	if d >= 0x8000 then
		d -= 0x10000
	end
	local e = rshift(word, 8)
	if e >= 0x800000 then
		e -= 0x1000000
	end
	return {
		op = op,
		a = band(rshift(word, 8), 0xff),
		b = band(rshift(word, 16), 0xff),
		c = rshift(word, 24),
		d = d,
		e = e,
	}
end

-- Newer opcodes that are variants of older ones are rewritten onto the older form so the rest of the
-- decompiler only deals with one shape. The original opcode is kept in insn.rawop for disassembly.
local CLASS_OPS = {}
local function normalizeInsn(insn)
	local op = insn.op
	if op == OP.GETUDATAKS then
		insn.rawop, insn.op, insn.aux = op, OP.GETTABLEKS, bit32.band(insn.aux, 0xffff)
	elseif op == OP.SETUDATAKS then
		insn.rawop, insn.op, insn.aux = op, OP.SETTABLEKS, bit32.band(insn.aux, 0xffff)
	elseif op == OP.NAMECALLUDATA then
		insn.rawop, insn.op, insn.aux = op, OP.NAMECALL, bit32.band(insn.aux, 0xffff)
	elseif op == OP.CALLFB then
		insn.rawop, insn.op = op, OP.CALL -- CALL with a feedback slot in AUX
	elseif op == OP.FASTPCALL then
		insn.rawop, insn.op = op, OP.FASTCALL -- builtin fast path with a CALL fallback after it
	elseif op == OP.CMPPROTO then
		insn.rawop, insn.op = op, OP.JUMP -- prototype guard: take the general path
	elseif CLASS_OPS[op] then
		insn.unsupported = OPNAMES[op]
	elseif op > #OPNAMES then
		insn.unsupported = "OP" .. op
	end
end

local function inverseMod256(k)
	for i = 1, 255, 2 do
		if (k * i) % 256 == 1 then
			return i
		end
	end
	error("opcodeKey must be odd", 0)
end

----------------------------------------------------------------------------------------------------
-- Chunk parser
----------------------------------------------------------------------------------------------------
for _, n in { "NEWCLASSMEMBER", "NEWCLASS", "CONSTRUCT", "FINCONSTRUCT", "GETPRIVATEFIELD", "SETPRIVATEFIELD" } do
	CLASS_OPS[OP[n]] = true
end

local K_NIL, K_BOOL, K_NUMBER, K_STRING, K_IMPORT, K_TABLE, K_CLOSURE, K_VECTOR, K_TABLECONST = 0, 1, 2, 3, 4, 5, 6, 7, 8
local K_INTEGER, K_CLASSSHAPE, K_VECTOR64 = 9, 10, 11
local MIN_VERSION, MAX_VERSION = 3, 14
Decompiler.MIN_VERSION, Decompiler.MAX_VERSION = MIN_VERSION, MAX_VERSION

-- unsigned 64-bit varint kept exact as two 32-bit halves
local function readVar64(r)
	local lo, hi = 0, 0
	for i = 0, 9 do
		local b = r:byte()
		local v = bit32.band(b, 0x7f)
		for j = 0, 6 do
			if bit32.btest(v, bit32.lshift(1, j)) then
				local bitn = i * 7 + j
				if bitn < 32 then
					lo += 2 ^ bitn
				elseif bitn < 64 then
					hi += 2 ^ (bitn - 32)
				else
					error("uint64 varint overflow", 0)
				end
			end
		end
		if b < 128 then
			return lo, hi
		end
	end
	error("unterminated uint64 varint", 0)
end

local function parseChunk(bytecode, options)
	local r = Reader.new(bytecode)
	local version = r:byte()
	if version == 0 then
		error("bytecode contains a compile error: " .. string.sub(bytecode, 2), 0)
	end
	if version < MIN_VERSION or version > MAX_VERSION then
		error(("unsupported bytecode version %d (supported: %d-%d)"):format(version, MIN_VERSION, MAX_VERSION), 0)
	end
	local typesVersion = 0
	if version >= 4 then
		typesVersion = r:byte()
		if typesVersion > 3 then
			error(("unsupported types version %d"):format(typesVersion), 0)
		end
	end

	local strings = {}
	for i = 1, r:varint() do
		strings[i] = r:bytes(r:varint())
	end

	local userdataTypes = {}
	if typesVersion == 3 then
		local index = r:byte()
		while index ~= 0 do
			userdataTypes[index] = strings[r:varint()]
			index = r:byte()
		end
	end

	local opKeyInverse = options.opcodeKey and inverseMod256(options.opcodeKey) or nil

	local protos = {}
	local protoCount = r:varint()
	for pid = 0, protoCount - 1 do
		local p = { id = pid }
		-- v12+: each function body is prefixed with its byte size
		local declaredSize = version >= 12 and r:varint() or nil
		local bodyStart = r.p
		p.maxstack = r:byte()
		p.numparams = r:byte()
		p.nups = r:byte()
		p.isvararg = r:byte() ~= 0
		if version >= 4 then
			p.flags = r:byte()
			p.typeinfo = r:bytes(r:varint())
		end

		local sizecode = r:varint()
		if r.p + sizecode * 4 - 1 > #r.s then
			error("unexpected end of bytecode at offset " .. r.p, 0)
		end
		local words = table.create(sizecode)
		do
			local str, pos = r.s, r.p
			local i = 1
			while i + 31 <= sizecode do
				words[i], words[i + 1], words[i + 2], words[i + 3], words[i + 4], words[i + 5], words[i + 6], words[i + 7],
				words[i + 8], words[i + 9], words[i + 10], words[i + 11], words[i + 12], words[i + 13], words[i + 14], words[i + 15],
				words[i + 16], words[i + 17], words[i + 18], words[i + 19], words[i + 20], words[i + 21], words[i + 22], words[i + 23],
				words[i + 24], words[i + 25], words[i + 26], words[i + 27], words[i + 28], words[i + 29], words[i + 30], words[i + 31] =
					string.unpack("<I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4", str, pos)
				pos += 128
				i += 32
			end
			while i <= sizecode do
				words[i] = string.unpack("<I4", str, pos)
				pos += 4
				i += 1
			end
			r.p = pos
		end
		local code = {}
		local pc = 0
		while pc < sizecode do
			local insn = decodeInsn(words[pc + 1], opKeyInverse)
			insn.pc = pc
			if HAS_AUX[insn.op] then
				insn.aux = words[pc + 2]
				insn.size = 2
			else
				insn.size = 1
			end
			normalizeInsn(insn)
			code[pc] = insn
			pc += insn.size
		end
		p.sizecode = sizecode
		p.code = code
		p.words = words -- opt1: raw words, lets auto-detection re-decode opcodes without a second full parse

		local consts = {}
		for i = 0, r:varint() - 1 do
			local t = r:byte()
			local k
			if t == K_NIL then
				k = { type = "nil" }
			elseif t == K_BOOL then
				k = { type = "boolean", value = r:byte() ~= 0 }
			elseif t == K_NUMBER then
				k = { type = "number", value = r:f64() }
			elseif t == K_STRING then
				k = { type = "string", value = strings[r:varint()] }
			elseif t == K_IMPORT then
				k = { type = "import", id = r:u32() }
			elseif t == K_TABLE then
				local keys = {}
				for j = 1, r:varint() do
					keys[j] = r:varint()
				end
				k = { type = "table", keys = keys }
			elseif t == K_CLOSURE then
				k = { type = "closure", proto = r:varint() }
			elseif t == K_VECTOR then
				k = { type = "vector", value = { r:f32(), r:f32(), r:f32(), r:f32() } }
			elseif t == K_TABLECONST then
				local keys, vals = {}, {}
				for j = 1, r:varint() do
					keys[j] = r:varint()
					vals[j] = r:i32()
				end
				k = { type = "table", keys = keys, values = vals }
			elseif t == K_INTEGER and version >= 8 then
				local negative = r:byte()
				local lo, hi = readVar64(r)
				k = { type = "integer", negative = negative == 1, lo = lo, hi = hi }
			elseif t == K_CLASSSHAPE and version >= 10 then
				local shape = { name = r:varint(), properties = {}, methods = {} }
				local np = r:varint()
				local nm = r:varint()
				for j = 1, np do
					shape.properties[j] = r:varint()
				end
				for j = 1, nm do
					shape.methods[j] = r:varint()
				end
				k = { type = "classshape", value = shape }
			elseif t == K_VECTOR64 and version >= 13 then
				k = { type = "vector", value = { r:f64(), r:f64(), r:f64(), r:f64() } }
			else
				error(("unknown constant type %d in proto %d"):format(t, pid), 0)
			end
			consts[i] = k
		end
		p.k = consts

		local children = {}
		for i = 0, r:varint() - 1 do
			children[i] = r:varint()
		end
		p.p = children

		p.linedefined = r:varint()
		local dn = r:varint()
		p.debugname = dn ~= 0 and strings[dn] or nil

		if r:byte() ~= 0 then
			local gaplog2 = r:byte()
			local lineinfo = {}
			for i = 0, sizecode - 1 do
				lineinfo[i] = r:byte()
			end
			local intervals = bit32.rshift(sizecode - 1, gaplog2) + 1
			local abs = {}
			for i = 0, intervals - 1 do
				abs[i] = r:i32()
			end
			local lines = {}
			local last = 0
			for i = 0, sizecode - 1 do
				if bit32.band(i, bit32.lshift(1, gaplog2) - 1) == 0 then
					last = abs[bit32.rshift(i, gaplog2)]
				end
				lines[i] = last + lineinfo[i]
			end
			p.lines = lines
		end

		if r:byte() ~= 0 then
			local locvars = {}
			for i = 1, r:varint() do
				local name = strings[r:varint()]
				local startpc = r:varint()
				local endpc = r:varint()
				local reg = r:byte()
				locvars[i] = { name = name, startpc = startpc, endpc = endpc, reg = reg }
			end
			p.locvars = locvars
			local upnames = {}
			for i = 0, r:varint() - 1 do
				upnames[i] = strings[r:varint()]
			end
			p.upvalnames = upnames
		end
		if version >= 11 then
			-- feedback slots (runtime profiling data, not needed for decompilation)
			p.feedback = {}
			for i = 1, r:varint() do
				p.feedback[i] = { kind = r:byte(), value = r:varint() }
			end
		end
		if version >= 12 and p.flags and bit32.btest(p.flags, 8) then
			p.costLo, p.costHi = readVar64(r)
		end
		if declaredSize and r.p - bodyStart ~= declaredSize then
			error(("function %d: declared size %d but read %d bytes"):format(pid, declaredSize, r.p - bodyStart), 0)
		end
		protos[pid] = p
	end
	local mainId = r:varint()
	if not protos[mainId] then
		error(("invalid main function index %d"):format(mainId), 0)
	end
	-- extra data after a complete chunk (Roblox appends some): ignored, reported in the header
	local trailingBytes = #bytecode + 1 - r.p
	for pid = 0, protoCount - 1 do
		local p = protos[pid]
		for _, child in p.p do
			if not protos[child] then
				error(("function %d references missing child function %d"):format(pid, child), 0)
			end
		end
		for _, k in p.k do
			if k.type == "closure" and not protos[k.proto] then
				error(("function %d references missing function %d"):format(pid, k.proto), 0)
			end
		end
	end
	return {
		version = version,
		typesVersion = typesVersion,
		strings = strings,
		protos = protos,
		main = protos[mainId],
		userdataTypes = userdataTypes,
		trailingBytes = trailingBytes,
	}
end
Decompiler.parseChunk = parseChunk

----------------------------------------------------------------------------------------------------
-- Constant helpers
----------------------------------------------------------------------------------------------------
local function importPath(p, id)
	local count = bit32.rshift(id, 30)
	local names = {}
	local ids = { bit32.band(bit32.rshift(id, 20), 1023), bit32.band(bit32.rshift(id, 10), 1023), bit32.band(id, 1023) }
	for i = 1, count do
		local k = p.k[ids[i]]
		names[i] = k and k.value or "?"
	end
	return names
end

local function fmtNumber(n)
	if n ~= n then
		return "0/0"
	elseif n == math.huge then
		return "math.huge"
	elseif n == -math.huge then
		return "-math.huge"
	elseif n == math.floor(n) and math.abs(n) < 2 ^ 53 then
		if n == 0 and 1 / n < 0 then
			return "-0"
		end
		return string.format("%d", n)
	end
	for prec = 14, 17 do
		local s = string.format("%." .. prec .. "g", n)
		if tonumber(s) == n then
			return s
		end
	end
	return string.format("%.17g", n)
end

local ESCAPES = { ["\a"] = "\\a", ["\b"] = "\\b", ["\f"] = "\\f", ["\n"] = "\\n", ["\r"] = "\\r", ["\t"] = "\\t",
	["\v"] = "\\v", ["\\"] = "\\\\", ['"'] = '\\"' }

local function fmtString(s)
	local pattern = utf8.len(s) and '[%c\\"]' or '[%c\\"\128-\255]'
	local out = string.gsub(s, pattern, function(ch)
		local e = ESCAPES[ch]
		if e then
			return e
		end
		return string.format("\\%03d", string.byte(ch))
	end)
	return '"' .. out .. '"'
end

local function fmtConst(p, idx)
	local k = p.k[idx]
	if not k then
		return "<K" .. tostring(idx) .. "?>"
	end
	if k.type == "nil" then
		return "nil"
	elseif k.type == "boolean" or k.type == "number" then
		return k.type == "number" and fmtNumber(k.value) or tostring(k.value)
	elseif k.type == "string" then
		return fmtString(k.value)
	elseif k.type == "import" then
		return table.concat(importPath(p, k.id), ".")
	elseif k.type == "vector" then
		local v = k.value
		return ("vector.create(%s, %s, %s)"):format(fmtNumber(v[1]), fmtNumber(v[2]), fmtNumber(v[3]))
	elseif k.type == "integer" then
		return (k.negative and "-" or "") .. string.format("%.0f", k.hi * 2 ^ 32 + k.lo) .. "i64"
	elseif k.type == "classshape" then
		return "<class shape>"
	elseif k.type == "closure" then
		return "<closure proto " .. k.proto .. ">"
	elseif k.type == "table" then
		return "<table template>"
	end
	return "?"
end

----------------------------------------------------------------------------------------------------
-- Disassembler
----------------------------------------------------------------------------------------------------
local function disassembleProto(chunk, p, out)
	table.insert(out, ("-- proto %d '%s' params=%d vararg=%s ups=%d maxstack=%d line=%d"):format(p.id,
		p.debugname or "?", p.numparams, tostring(p.isvararg), p.nups, p.maxstack, p.linedefined))
	local pc = 0
	while pc < p.sizecode do
		local i = p.code[pc]
		local name = OPNAMES[i.rawop or i.op] or ("OP" .. i.op)
		local extra = ""
		local op = i.op
		if op == OP.LOADK or op == OP.GETIMPORT then
			extra = fmtConst(p, i.d)
		elseif op == OP.LOADKX then
			extra = fmtConst(p, i.aux)
		elseif op == OP.GETGLOBAL or op == OP.SETGLOBAL or op == OP.GETTABLEKS or op == OP.SETTABLEKS or op == OP.NAMECALL then
			extra = fmtConst(p, i.aux)
		elseif op >= OP.ADDK and op <= OP.POWK or op == OP.ANDK or op == OP.ORK or op == OP.IDIVK then
			extra = fmtConst(p, i.c)
		elseif op == OP.SUBRK or op == OP.DIVRK then
			extra = fmtConst(p, i.b)
		elseif op == OP.JUMPXEQKN or op == OP.JUMPXEQKS then
			extra = fmtConst(p, bit32.band(i.aux, 0xffffff)) .. (bit32.btest(i.aux, 0x80000000) and " NOT" or "")
		elseif op == OP.JUMPXEQKB then
			extra = tostring(bit32.band(i.aux, 1) == 1) .. (bit32.btest(i.aux, 0x80000000) and " NOT" or "")
		elseif op == OP.JUMPXEQKNIL then
			extra = bit32.btest(i.aux, 0x80000000) and "NOT" or ""
		end
		local target = ""
		if op == OP.JUMP or op == OP.JUMPBACK or op == OP.JUMPIF or op == OP.JUMPIFNOT or (op >= OP.JUMPIFEQ and op <= OP.JUMPIFNOTLT)
			or op == OP.FORNPREP or op == OP.FORNLOOP or op == OP.FORGLOOP or op == OP.FORGPREP or op == OP.FORGPREP_INEXT
			or op == OP.FORGPREP_NEXT or (op >= OP.JUMPXEQKNIL and op <= OP.JUMPXEQKS) then
			target = " -> " .. (pc + 1 + i.d)
		elseif op == OP.JUMPX then
			target = " -> " .. (pc + 1 + i.e)
		elseif op == OP.LOADB and i.c ~= 0 then
			target = " -> " .. (pc + 1 + i.c)
		end
		table.insert(out, ("%4d  %-15s A=%d B=%d C=%d D=%d%s%s%s"):format(pc, name, i.a, i.b, i.c, i.d,
			i.aux and (" aux=" .. i.aux) or "", target, extra ~= "" and ("  ; " .. extra) or ""))
		pc += i.size
	end
	if p.locvars then
		for _, lv in p.locvars do
			table.insert(out, ("  local %s R%d [%d, %d)"):format(lv.name, lv.reg, lv.startpc, lv.endpc))
		end
	end
	table.insert(out, "")
end

local parseAuto -- defined with Decompiler.decompile
function Decompiler.disassemble(bytecode, options)
	options = options or {}
	local chunk = parseAuto(bytecode, options)
	local out = {}
	for id = 0, #chunk.protos do
		disassembleProto(chunk, chunk.protos[id], out)
	end
	return table.concat(out, "\n")
end


----------------------------------------------------------------------------------------------------
-- Instruction classification
----------------------------------------------------------------------------------------------------
local COND_JUMPS = {}
for _, n in { "JUMPIF", "JUMPIFNOT", "JUMPIFEQ", "JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE",
	"JUMPIFNOTLT", "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN", "JUMPXEQKS" } do
	COND_JUMPS[OP[n]] = true
end

local IGNORED = {}
for _, n in { "NOP", "BREAK", "PREPVARARGS", "COVERAGE", "FASTCALL", "FASTCALL1", "FASTCALL2", "FASTCALL2K",
	"FASTCALL3", "NATIVECALL" } do
	IGNORED[OP[n]] = true
end

local function successors(p, i)
	local op, pc = i.op, i.pc
	local nextpc = pc + i.size
	if op == OP.JUMP or op == OP.JUMPBACK then
		return { pc + 1 + i.d }
	elseif op == OP.JUMPX then
		return { pc + 1 + i.e }
	elseif COND_JUMPS[op] then
		return { nextpc, pc + 1 + i.d }
	elseif op == OP.LOADB and i.c ~= 0 then
		return { pc + 1 + i.c }
	elseif op == OP.RETURN then
		return {}
	elseif op == OP.FORNPREP or op == OP.FORNLOOP or op == OP.FORGLOOP then
		return { nextpc, pc + 1 + i.d }
	elseif op == OP.FORGPREP or op == OP.FORGPREP_INEXT or op == OP.FORGPREP_NEXT then
		return { pc + 1 + i.d }
	end
	if nextpc < p.sizecode then
		return { nextpc }
	end
	return {}
end

-- ops whose target is pc + 1 + D
local JT_D = {}
for _, n in { "JUMP", "JUMPBACK", "FORNPREP", "FORNLOOP", "FORGPREP", "FORGPREP_INEXT", "FORGPREP_NEXT", "FORGLOOP" } do
	JT_D[OP[n]] = true
end
for op in COND_JUMPS do
	JT_D[op] = true
end
local OP_JUMPX, OP_LOADB = OP.JUMPX, OP.LOADB
-- memoized on the instruction: op/pc/c/d/e never change after parsing
local function jumpTarget(i)
	local jt = i.jt
	if jt ~= nil then
		return jt or nil
	end
	local op = i.op
	if JT_D[op] then
		jt = i.pc + 1 + i.d
	elseif op == OP_JUMPX then
		jt = i.pc + 1 + i.e
	elseif op == OP_LOADB and i.c ~= 0 then
		jt = i.pc + 1 + i.c
	end
	i.jt = jt or false
	return jt
end

local function endsBlock(i)
	return jumpTarget(i) ~= nil or i.op == OP.RETURN
end

local function range(a, b)
	local t = {}
	for r = a, b do
		table.insert(t, r)
	end
	return t
end

-- registers read / written by an instruction
local function readsWrites(i)
	local op, A, B, C = i.op, i.a, i.b, i.c
	if i.pseudo then
		return i.reads, { i.target }
	end
	if op == OP.LOADNIL or op == OP.LOADB or op == OP.LOADN or op == OP.LOADK or op == OP.LOADKX
		or op == OP.GETGLOBAL or op == OP.GETUPVAL or op == OP.GETIMPORT or op == OP.NEWCLOSURE
		or op == OP.DUPCLOSURE or op == OP.NEWTABLE or op == OP.DUPTABLE then
		return {}, { A }
	elseif op == OP.MOVE or op == OP.NOT or op == OP.MINUS or op == OP.LENGTH then
		return { B }, { A }
	elseif op == OP.SETGLOBAL or op == OP.SETUPVAL then
		return { A }, {}
	elseif op == OP.GETTABLE then
		return { B, C }, { A }
	elseif op == OP.SETTABLE then
		if i.ctor then
			return { C, A }, {}
		end
		return { B, C, A }, {}
	elseif op == OP.GETTABLEKS or op == OP.GETTABLEN then
		return { B }, { A }
	elseif op == OP.SETTABLEKS or op == OP.SETTABLEN then
		if i.ctor then
			return { A }, {}
		end
		return { B, A }, {}
	elseif op == OP.CAPTURE then
		if A == 0 or A == 1 then
			return { B }, {}
		end
		return {}, {}
	elseif op == OP.NAMECALL then
		return { B }, { A, A + 1 }
	elseif op == OP.CALL then
		local reads = B == 0 and range(A, i.mr or A) or range(A, A + B - 1)
		local writes = C == 0 and { A } or range(A, A + C - 2)
		return reads, writes
	elseif op == OP.RETURN then
		if B == 0 then
			return range(A, i.mr or A), {}
		end
		return range(A, A + B - 2), {}
	elseif op == OP.JUMPIF or op == OP.JUMPIFNOT or (op >= OP.JUMPXEQKNIL and op <= OP.JUMPXEQKS) then
		return { A }, {}
	elseif op >= OP.JUMPIFEQ and op <= OP.JUMPIFNOTLT then
		return { A, i.aux }, {}
	elseif (op >= OP.ADD and op <= OP.POW) or op == OP.AND or op == OP.OR or op == OP.IDIV then
		return { B, C }, { A }
	elseif (op >= OP.ADDK and op <= OP.POWK) or op == OP.ANDK or op == OP.ORK or op == OP.IDIVK then
		return { B }, { A }
	elseif op == OP.SUBRK or op == OP.DIVRK then
		return { C }, { A }
	elseif op == OP.CONCAT then
		return range(B, C), { A }
	elseif op == OP.SETLIST then
		local reads = i.ctor and {} or { A }
		local last = C == 0 and (i.mr or B) or (B + C - 2)
		for r = B, last do
			table.insert(reads, r)
		end
		return reads, {}
	elseif op == OP.FORNPREP or op == OP.FORGPREP or op == OP.FORGPREP_INEXT or op == OP.FORGPREP_NEXT then
		return { A, A + 1, A + 2 }, { A, A + 1, A + 2 }
	elseif op == OP.FORNLOOP then
		return {}, { A + 2 }
	elseif op == OP.FORGLOOP then
		return {}, range(A + 3, A + 2 + bit32.band(i.aux, 0xff))
	elseif op == OP.GETVARARGS then
		if B == 0 then
			return {}, { A }
		end
		return {}, range(A, A + B - 2)
	end
	return {}, {}
end

-- write set only (depends on parse-time fields only): cached on the instruction, callers must not modify it
local function writesOf(i)
	local w = i.wcache
	if not w then
		local _, ww = readsWrites(i)
		w = ww
		i.wcache = w
	end
	return w
end
----------------------------------------------------------------------------------------------------
-- Per-proto analysis
----------------------------------------------------------------------------------------------------
local function eachInsn(p)
	local pc = 0
	return function()
		while pc < p.sizecode do
			local i = p.code[pc]
			pc += i.size
			if i and not i.dead then
				return i
			end
		end
		return nil
	end
end

-- link multret consumers to their producer register
local function linkMultret(p)
	local last = nil
	for i in eachInsn(p) do
		local op = i.op
		if (op == OP.CALL and i.b == 0) or (op == OP.RETURN and i.b == 0) or (op == OP.SETLIST and i.c == 0) then
			i.mr = last
		end
		if (op == OP.CALL and i.c == 0) or (op == OP.GETVARARGS and i.b == 0) then
			last = i.a
		end
	end
end

local function encHash(n)
	if n == 0 then
		return 0
	end
	local b = 0
	while bit32.lshift(1, b) < n do
		b += 1
	end
	return b + 1
end
-- mark stores that belong to a table constructor
local function markConstructors(p, leaders)
	for i in eachInsn(p) do
		if i.op == OP.NEWTABLE or i.op == OP.DUPTABLE then
			local r = i.a
			-- hash entries seen so far (NEWTABLE only): a store from a local register belongs to the constructor
			-- only while the declared hash size still needs more entries
			local hashSeen = 0
			local function needHash()
				return i.op == OP.NEWTABLE and encHash(hashSeen) < i.b
			end
			-- v10: a keyed store is a constructor entry only if the constructor's declared shape still has room for
			-- it (NEWTABLE: encoded hash size; DUPTABLE: key present in the template). Otherwise folding it would
			-- change the table's allocation and thus #t for tables with holes (regress_r1 R004).
			local tmplKeys = nil
			local regConst = {} -- register -> string constant loaded into it during this scan
			if i.op == OP.DUPTABLE then
				tmplKeys = {}
				local tk = p.k[i.d]
				if tk and tk.keys then
					for _, kidx in tk.keys do
						local kk = p.k[kidx]
						if kk then
							tmplKeys[kk.value] = true
						end
					end
				end
			end
			-- v12: [k] stores with k inside the declared array size were predicted into the array part by the
			-- compiler (O1+: leading [1], [2], .. keys); they use no hash slot (regress R016)
			-- (only for constructors without positional items: with positional items the compiler sizes the array
			-- part from them and [k] keys are hash entries; regress R018)
			local hasPositional = false
			do
				local q = i.pc + i.size
				while q < p.sizecode and not leaders[q] do
					local jj = p.code[q]
					if jj.op == OP.SETLIST and jj.a == r then
						hasPositional = true
						break
					end
					q += jj.size
				end
			end
			local function inArray(j)
				return i.op == OP.NEWTABLE and not hasPositional and j.op == OP.SETTABLEN and (j.c + 1) <= (i.aux or 0)
			end
			local function fitsKeyed(j)
				if inArray(j) then
					return true
				end
				if i.op == OP.NEWTABLE then
					return encHash(hashSeen + 1) <= i.b
				end
				if j.op == OP.SETTABLEKS then
					local kk = p.k[j.aux]
					return kk ~= nil and tmplKeys[kk.value] == true
				elseif j.op == OP.SETTABLE then
					-- unoptimized code loads the key into a register first (LOADK); unknown keys do not fit
					local kv = regConst[j.c]
					return kv ~= nil and tmplKeys[kv] == true
				end
				return false
			end
			local pc = i.pc + i.size
			-- v12: the SETLIST that writes the last positional item (or a multret one) ends the constructor in the
			-- bytecode: Luau emits every keyed item before it (regress R017)
			local finalDone = false
			while pc < p.sizecode do
				if leaders[pc] then
					i.ctorCut = true
					break
				end
				local j = p.code[pc]
				local op = j.op
				if finalDone and (op == OP.SETTABLEKS or op == OP.SETTABLEN or op == OP.SETTABLE or op == OP.SETLIST) and j.b == r then
					break
				end
				if op == OP.LOADK then
					local kk = p.k[j.d]
					regConst[j.a] = kk and kk.type == "string" and kk.value or nil
				elseif op == OP.LOADKX then
					local kk = p.k[j.aux]
					regConst[j.a] = kk and kk.type == "string" and kk.value or nil
				else
					for _, w in writesOf(j) do
						regConst[w] = nil
					end
				end
				if (op == OP.SETTABLEKS or op == OP.SETTABLEN or op == OP.SETTABLE) and j.b == r and not fitsKeyed(j) then
					break
				elseif (op == OP.SETTABLEKS or op == OP.SETTABLEN) and j.b == r and j.a > r then
					j.ctor = true
					i.ctorEnd = j.pc
					-- v11: [n] = v entries occupy the constructor's hash part as well (regress R007)
					if not inArray(j) then
						hashSeen += 1
					end
				elseif op == OP.SETTABLE and j.b == r and j.a > r and j.c > r then
					j.ctor = true
					i.ctorEnd = j.pc
					hashSeen += 1
				elseif (op == OP.SETTABLEKS or op == OP.SETTABLEN or op == OP.SETTABLE) and j.b == r and j.a ~= r
					and (op ~= OP.SETTABLE or j.c ~= r) and needHash() then
					-- v11: SETTABLEN included ([n] = local; regress R009)
					-- key / value read from a local below the table register
					j.ctor = true
					i.ctorEnd = j.pc
					if not inArray(j) then
						hashSeen += 1
					end
				elseif op == OP.SETLIST and j.a == r and j.b > r then
					j.ctor = true
					i.ctorEnd = j.pc
					-- only a multret SETLIST is necessarily the last item (Luau flushes positional items before later
					-- keyed items, so keyed stores may follow other SETLISTs; regress R020)
					if j.c == 0 then
						finalDone = true
					end
				elseif not IGNORED[op] then
					local reads, writes = readsWrites(j)
					local stop = endsBlock(j)
					if stop then
						i.ctorCut = true
					end
					for _, x in reads do
						if x == r then
							stop = true
						end
					end
					for _, x in writes do
						if x <= r then
							stop = true
						end
					end
					if stop then
						break
					end
				end
				pc += j.size
			end
		end
	end
end

-- v11: lowest register closed by CLOSEUPVALS in [from, to) (repeat-until puts the close of the body's
-- captured locals into the condition / back-edge blocks, outside the structured body)
local function closeRegIn(p, from, to)
	local m = nil
	for pc = from, to - 1 do
		local i = p.code[pc]
		if i and i.op == OP.CLOSEUPVALS then
			m = m and math.min(m, i.a) or i.a
		end
	end
	return m
end

local function computeLeaders(p)
	local leaders = { [0] = true }
	for i in eachInsn(p) do
		local t = jumpTarget(i)
		if t then
			leaders[t] = true
			leaders[i.pc + i.size] = true
		elseif i.op == OP.RETURN then
			leaders[i.pc + i.size] = true
		end
	end
	return leaders
end

-- reaching definitions / def-use chains at instruction granularity
local function computeDefUse(p, knownLeaders)
	local insns = {}
	for i in eachInsn(p) do
		table.insert(insns, i)
		local reads, writes = readsWrites(i)
		i.reads = reads
		i.writes = writes
		i.succ = successors(p, i)
		i.defUses = {}
		i.useDefs = {}
	end
	-- Block-level version of the per-instruction search (finds exactly the same set of uses; callers only
	-- depend on the set, not the order). Blocks are straight-line runs, entered only at their first instruction.
	local leaders = knownLeaders or computeLeaders(p)
	local blockAt = {}
	do
		local cur = nil
		for _, i in insns do
			if leaders[i.pc] or not cur then
				cur = { start = i.pc, insns = {}, sum = {} }
				blockAt[i.pc] = cur
			end
			table.insert(cur.insns, i)
			if jumpTarget(i) or i.op == OP.RETURN then
				cur = nil
			end
		end
	end
	-- membership in an instruction's (tiny) read / write arrays
	local function inList(list, r)
		for k = 1, #list do
			if list[k] == r then
				return true
			end
		end
		return false
	end
	-- for register reg: instructions that read it before (and including) its first write, and whether it is written
	local function summary(b, reg)
		local sm = b.sum[reg]
		if sm then
			return sm
		end
		local reads, writes = {}, false
		for _, j in b.insns do
			if inList(j.reads, reg) then
				table.insert(reads, j)
			end
			if inList(j.writes, reg) then
				writes = true
				break
			end
		end
		sm = { reads = reads, writes = writes }
		b.sum[reg] = sm
		return sm
	end
	local function walk(startPcs, reg, onUse, seen)
		local visited = {}
		local stack = table.clone(startPcs)
		while #stack > 0 do
			local pc = table.remove(stack)
			if not visited[pc] then
				visited[pc] = true
				local b = blockAt[pc]
				if b and not (seen and seen[pc]) then
					local sm = summary(b, reg)
					for _, j in sm.reads do
						onUse(j)
					end
					if not sm.writes then
						for _, sp in b.insns[#b.insns].succ do
							table.insert(stack, sp)
						end
					end
				end
			end
		end
	end
	-- Fast path, same result as walk(): follow the chain of single forward successors first. Most temporaries
	-- are used and overwritten inside one straight-line run, so the general graph walk is rarely needed.
	local code = p.code
	local function addUse(j, r, defPc, uses)
		table.insert(uses, j.pc)
		local ud = j.useDefs[r]
		if not ud then
			ud = {}
			j.useDefs[r] = ud
		end
		table.insert(ud, defPc)
	end
	-- stamps instead of per-definition tables: chainMark[pc] == defId means pc is on the current fast chain,
	-- visitMark[pc] == walkId means the current walk already visited pc
	-- block-level liveness: liveIn[b][r] = r may be read on some path from the start of b before being written
	local liveIn = {}
	do
		local blist, kill, succs = {}, {}, {}
		for _, b in blockAt do
			table.insert(blist, b)
		end
		table.sort(blist, function(x, y)
			return x.start < y.start
		end)
		for _, b in blist do
			local g, k = {}, {}
			for _, j in b.insns do
				for _, r in j.reads do
					if not k[r] then
						g[r] = true
					end
				end
				for _, r in j.writes do
					k[r] = true
				end
			end
			kill[b] = k
			local sl = {}
			for _, sp in b.insns[#b.insns].succ do
				local sb = blockAt[sp]
				if sb then
					table.insert(sl, sb)
				end
			end
			succs[b] = sl
			liveIn[b] = g
		end
		local changed = true
		while changed do
			changed = false
			for n = #blist, 1, -1 do
				local b = blist[n]
				local li, k = liveIn[b], kill[b]
				for _, sb in succs[b] do
					for r in liveIn[sb] do
						if not li[r] and not k[r] then
							li[r] = true
							changed = true
						end
					end
				end
			end
		end
	end
	local chainMark, visitMark = {}, {}
	local defId, walkId = 0, 0
	local stack = {}
	local function walkDef(startPcs, reg, defPc, uses, seenId)
		walkId += 1
		local wid = walkId
		local n = #startPcs
		for k = 1, n do
			stack[k] = startPcs[k]
		end
		while n > 0 do
			local pc = stack[n]
			stack[n] = nil
			n -= 1
			if visitMark[pc] ~= wid then
				visitMark[pc] = wid
				local b = blockAt[pc]
				if b and liveIn[b][reg] and not (seenId and chainMark[pc] == seenId) then
					local sm = summary(b, reg)
					for _, j in sm.reads do
						addUse(j, reg, defPc, uses)
					end
					if not sm.writes then
						for _, sp in b.insns[#b.insns].succ do
							n += 1
							stack[n] = sp
						end
					end
				end
			end
		end
	end
	for _, i in insns do
		local ipc = i.pc
		for _, r in i.writes do
			local uses = {}
			defId += 1
			local id = defId
			local chained = false
			local cur = i
			local rest = nil
			while true do
				local succ = cur.succ
				if #succ ~= 1 then
					rest = succ
					break
				end
				local npc = succ[1]
				local j = code[npc]
				if npc <= cur.pc or not j or j.dead or chainMark[npc] == id then
					rest = succ
					break
				end
				local nb = blockAt[npc]
				if nb and not liveIn[nb][r] then
					-- dead from here on: no read of this value can follow
					rest = nil
					break
				end
				chained = true
				chainMark[npc] = id
				if inList(j.reads, r) then
					addUse(j, r, ipc, uses)
				end
				if inList(j.writes, r) then
					break
				end
				cur = j
			end
			if rest and #rest > 0 then
				walkDef(rest, r, ipc, uses, chained and id or nil)
			end
			i.defUses[r] = uses
		end
	end
	for r = 0, p.numparams - 1 do
		walk({ 0 }, r, function(j)
			j.useDefs[r] = j.useDefs[r] or {}
			table.insert(j.useDefs[r], -1)
		end)
	end
	p.insns = insns
end


local simplify -- forward declaration (defined with the region code)

----------------------------------------------------------------------------------------------------
-- Expression nodes
----------------------------------------------------------------------------------------------------
local function K(value, kind)
	return { t = "k", v = value, kind = kind or type(value) }
end
local function Reg(r)
	return { t = "reg", r = r }
end
local function Bin(op, l, r)
	return { t = "bin", op = op, l = l, r = r }
end
local function Un(op, e)
	return { t = "un", op = op, e = e }
end
local function Index(obj, key)
	return { t = "index", obj = obj, key = key }
end
local function IfE(c, a, b)
	return { t = "ife", c = c, a = a, b = b }
end

local function constExpr(p, idx)
	local k = p.k[idx]
	if not k or k.type == "nil" then
		return K(nil, "nil")
	elseif k.type == "boolean" then
		return K(k.value, "boolean")
	elseif k.type == "number" then
		return K(k.value, "number")
	elseif k.type == "string" then
		return K(k.value, "string")
	elseif k.type == "vector" then
		return { t = "k", kind = "vector", v = k.value }
	elseif k.type == "integer" then
		local mag = k.hi * 2 ^ 32 + k.lo
		return { t = "k", kind = "integer", v = k.negative and -mag or mag, exact = mag <= 2 ^ 53 }
	elseif k.type == "import" then
		local path = importPath(p, k.id)
		local e = { t = "global", name = path[1], import = true }
		for n = 2, #path do
			e = Index(e, K(path[n], "string"))
			e.import = true
		end
		return e
	end
	return K(nil, "nil")
end

-- registers of the function being lifted that closures capture by reference: reading them is reading
-- mutable state (any call may change them)
local REF_CAPTURED = nil

-- side = may call code, mem = reads mutable state, regs = registers read
local function summarize(e, s)
	s = s or { side = false, mem = false, regs = {} }
	local t = e.t
	if t == "reg" or t == "regref" then
		s.regs[e.r] = true
		if REF_CAPTURED and REF_CAPTURED[e.r] then
			s.mem = true
		end
	elseif t == "call" or t == "rawcall" then
		s.side = true
		s.mem = true
		if e.fn then
			summarize(e.fn, s)
		end
		if e.obj then
			summarize(e.obj, s)
		end
		for _, a in e.args do
			summarize(a, s)
		end
	elseif t == "global" or t == "upval" then
		if not e.import then
			s.mem = true
		end
	elseif t == "index" then
		if not e.import then
			s.mem = true
		end
		summarize(e.obj, s)
		summarize(e.key, s)
	elseif t == "bin" then
		summarize(e.l, s)
		summarize(e.r, s)
	elseif t == "un" then
		summarize(e.e, s)
	elseif t == "ife" then
		summarize(e.c, s)
		summarize(e.a, s)
		summarize(e.b, s)
	elseif t == "table" then
		for _, it in e.items do
			if it.k then
				summarize(it.k, s)
			end
			summarize(it.v, s)
		end
	elseif t == "closure" then
		for _, c in e.caps do
			if c.kind == "reg" then
				s.regs[c.r] = true
			end
		end
	elseif t == "method" then
		s.mem = true
		summarize(e.obj, s)
	elseif t == "iife" then
		s.side = true
		s.mem = true
		for _, st in e.stmts do
			if st.call then
				summarize(st.call, s)
			end
			for _, tg in st.targets or {} do
				if tg.t == "index" then
					summarize(tg.obj, s)
					summarize(tg.key, s)
				end
			end
			for _, v in st.values or {} do
				summarize(v, s)
			end
		end
		summarize(e.value, s)
	end
	return s
end

local function isSimple(e)
	return e.t == "k" or e.t == "reg" or e.t == "regref"
end

-- tag nested inlined expressions as belonging to an outer inlined definition
local function markOuter(e, seq)
	if type(e) ~= "table" or e.t == "closure" then
		return
	end
	if e.seq then
		e.outer = seq
	end
	for k, v in e do
		if type(v) == "table" and k ~= "caps" then
			if v.t then
				markOuter(v, seq)
			else
				for _, x in v do
					if type(x) == "table" then
						if x.t then
							markOuter(x, seq)
						else
							if x.k then
								markOuter(x.k, seq)
							end
							if x.v then
								markOuter(x.v, seq)
							end
						end
					end
				end
			end
		end
	end
end

----------------------------------------------------------------------------------------------------
-- Lifter: straight-line instructions -> statements, keeping single-use temporaries pending so they
-- can be folded into the expression that consumes them.
----------------------------------------------------------------------------------------------------
local Lifter = {}
Lifter.__index = Lifter

-- mode = "main" (inline decisions from def-use) or "region" (everything inline, no statements allowed)
function Lifter.new(chunk, p, mode)
	local self = setmetatable({}, Lifter)
	self.chunk = chunk
	self.p = p
	self.mode = mode
	self.pending = {}
	self.seq = 0
	self.stmts = {}
	self.openBatch = nil
	self.seqInfo = {}
	return self
end

function Lifter:fail(msg)
	if self.mode == "region" then
		error({ regionFail = msg })
	end
	self.failed = msg
end

function Lifter:canInline(i, r)
	if self.mode == "region" then
		return true
	end
	return self.inlinable(i, r)
end

function Lifter:pushStmt(s)
	table.insert(self.stmts, s)
end

function Lifter:materializeOlder(seq, sum)
	if sum and not sum.side and not sum.mem then
		return
	end
	local list = nil
	for r, pe in self.pending do
		local conflict = true
		if sum then
			conflict = (pe.sum.side and (sum.side or sum.mem)) or (pe.sum.mem and sum.side)
		end
		if pe.seq < seq and conflict then
			list = list or {}
			table.insert(list, r)
		end
	end
	if not list then
		return
	end
	if #list > 1 then
		table.sort(list, function(a, b)
			return self.pending[a].seq < self.pending[b].seq
		end)
	end
	for _, r in list do
		self:materialize(r)
	end
end

function Lifter:materialize(r)
	local pe = self.pending[r]
	if not pe then
		return
	end
	if self.mode == "region" then
		self:fail("materialize in region")
	end
	self.pending[r] = nil
	self:materializeOlder(pe.seq, pe.sum)
	if pe.group then
		for _, gr in pe.group.regs do
			self.pending[gr] = nil
		end
		self:pushStmt({ t = "assign", targets = table.clone(pe.group.targets), values = { pe.e }, pc = pe.pc })
		return
	end
	if pe.e.multret and (pe.e.t == "call" or pe.e.t == "vararg") then
		local pack = { t = "call", fn = Index({ t = "global", name = "table", import = true }, K("pack", "string")), args = { pe.e } }
		self.packed = self.packed or {}
		self.packed[r] = true
		self:pushStmt({ t = "assign", targets = { Reg(r) }, values = { pack }, pc = pe.pc, materialized = true })
		return
	end
	self:pushStmt({ t = "assign", targets = { Reg(r) }, values = { pe.e }, pc = pe.pc, materialized = true })
	if pe.ctorBuf then
		for _, st in pe.ctorBuf do
			self:pushStmt(st)
		end
		pe.ctorBuf = nil
	end
end

-- read register r. `conditional` = only evaluated on some paths (rhs of and/or)
function Lifter:get(r, conditional)
	local pe = self.pending[r]
	if pe then
		if pe.group then
			self.pending[r] = nil
			if pe.groupHead then
				return pe.e
			end
			return { t = "groupcont" }
		end
		if conditional and (pe.sum.side or pe.sum.mem) then
			self:materialize(r)
			return Reg(r)
		end
		self.pending[r] = nil
		if self.mode == "main" then
			self.seqInfo[pe.seq] = { pc = pe.pc, r = pe.reg or r }
			-- table constructors / closures are created before their items run; that order is not observable
			if (pe.sum.side or pe.sum.mem) and pe.e.t ~= "table" and pe.e.t ~= "closure" then
				pe.e.seq = pe.seq
				pe.e.seqSide = pe.sum.side
				pe.e.outer = pe.seq
			end
		end
		-- opt4: nesting depth carried by consumed values (cheap upper bound for the v13c depth limit)
		local pd = pe.depth or 1
		if pd > (self.consumedDepth or 0) then
			self.consumedDepth = pd
		end
		self.consumed = self.consumed or {}
		table.insert(self.consumed, pe.seq)
		self.consumedInfo = self.consumedInfo or {}
		self.consumedInfo[pe.seq] = { r = r, e = pe.e, sum = pe.sum }
		return pe.e
	end
	if self.mode == "region" then
		return self.regionRead(r)
	end
	if self.packed and self.packed[r] then
		self.packed[r] = nil
		return { t = "call", fn = Index({ t = "global", name = "table", import = true }, K("unpack", "string")),
			args = { Reg(r), K(1, "number"), Index(Reg(r), K("n", "string")) }, multret = true }
	end
	return Reg(r)
end

-- replace one expression object (by identity) inside a statement/expression tree
local function replaceObj(e, obj, with)
	if type(e) ~= "table" then
		return e
	end
	for k, v in e do
		if v == obj then
			e[k] = with
		elseif type(v) == "table" then
			replaceObj(v, obj, with)
		end
	end
	return e
end

local function hasVararg(x, seen)
	if type(x) ~= "table" then
		return false
	end
	if x.t == "vararg" then
		return true
	end
	if x.t == "closure" then
		return false
	end
	seen = seen or {}
	if seen[x] then
		return false
	end
	seen[x] = true
	for _, v in x do
		if type(v) == "table" and hasVararg(v, seen) then
			return true
		end
	end
	return false
end
-- a statement produced while a table constructor is still being filled (inlined call inside the constructor)
-- can stay inside the constructor (see fix_ctor_inline_stmt.py) when nothing can be reordered
function Lifter:tryCtorBuffer(s, must, cinfo)
	if self.mode ~= "main" or #must ~= 1 then
		return false
	end
	local pe = self.pending[must[1]]
	if not (pe and pe.e.t == "table" and pe.ctorEnd and self.curPc and self.curPc < pe.ctorEnd) then
		return false
	end
	if s.t == "assign" then
		for _, tg in s.targets do
			if tg.t == "reg" then
				return false
			end
		end
	elseif s.t ~= "callstmt" then
		return false
	end
	for seq, info in cinfo do
		if seq < pe.seq and (info.sum.side or info.sum.mem) then
			return false
		end
	end
	if hasVararg(s) then
		return false
	end
	pe.ctorBuf = pe.ctorBuf or {}
	table.insert(pe.ctorBuf, s)
	if s.call then
		summarize(s.call, pe.sum)
	end
	for _, tg in s.targets or {} do
		if tg.t == "index" then
			summarize(tg.obj, pe.sum)
			summarize(tg.key, pe.sum)
		end
	end
	for _, v in s.values or {} do
		summarize(v, pe.sum)
	end
	pe.sum.side = true
	pe.sum.mem = true
	return true
end
-- emit a statement, materializing pendings it could interfere with
function Lifter:emit(s, effects)
	if self.mode == "region" then
		self:fail("statement in value region")
		return
	end
	self.consumed = nil
	if next(self.pending) == nil then
		-- nothing pending: nothing can conflict (same result as the scan below with an empty `must`)
		self.consumedInfo = nil
		table.insert(self.stmts, s)
		return
	end
	effects = effects or { side = true, writes = {} }

	local cinfo = self.consumedInfo or {}
	self.consumedInfo = nil

	local must = {}
	for r, pe in self.pending do
		local readsWritten = false
		for w in effects.writes do
			if pe.sum.regs[w] then
				readsWritten = true
			end
		end
		-- reads of tables/globals can run metamethods, so they keep their order relative to each other too
		local conflict = (effects.side and (pe.sum.side or pe.sum.mem)) or (effects.mem and (pe.sum.mem or pe.sum.side))
		if readsWritten or conflict then
			table.insert(must, r)
		end
	end
	if #must == 0 then
		table.insert(self.stmts, s)
		return
	end
	if self:tryCtorBuffer(s, must, cinfo) then
		return
	end
	-- Values that must be evaluated before this statement are written out in original order. Values this
	-- statement already consumed that come earlier in that order (and touch memory/calls) are hoisted too,
	-- so nothing is reordered: e.g. `t[i], t[j] = t[j], t[i]` keeps both reads before both writes.
	local maxMust = -1
	for _, r in must do
		maxMust = math.max(maxMust, self.pending[r].seq)
	end
	local items = {}
	for _, r in must do
		table.insert(items, { seq = self.pending[r].seq, r = r })
	end
	for seq, info in cinfo do
		if seq < maxMust and (info.sum.side or info.sum.mem) then
			table.insert(items, { seq = seq, consumed = info })
		end
	end
	table.sort(items, function(a, b)
		return a.seq < b.seq
	end)
	for _, it in items do
		if it.consumed then
			local tmp = Reg(it.consumed.r)
			self:pushStmt({ t = "assign", targets = { tmp }, values = { it.consumed.e }, materialized = true, pc = s.pc })
			replaceObj(s, it.consumed.e, tmp)
		elseif self.pending[it.r] then
			self:materialize(it.r)
		end
	end
	table.insert(self.stmts, s)
end

-- register r is about to get a new value: pending expressions that still read the old value of r must be
-- evaluated first (Luau reuses registers after their last use)
function Lifter:clobber(r)
	if self.mode ~= "main" then
		return
	end
	local list = nil
	for pr, pe in self.pending do
		if pr ~= r and pe.sum.regs and pe.sum.regs[r] then
			list = list or {}
			table.insert(list, pr)
		end
	end
	if not list then
		return
	end
	if #list > 1 then
		table.sort(list, function(a, b)
			return self.pending[a].seq < self.pending[b].seq
		end)
	end
	for _, pr in list do
		if self.pending[pr] then
			self:materialize(pr)
		end
	end
end

-- define register r (written by instruction i) with expression e
-- v13c: expression nesting depth (memoized in a weak side table). Luau's compiler needs about one register per
-- nesting level of an expression, so inlining a value chain (e.g. an accumulator updated 160 times) into one
-- expression can exceed the 255-register limit. Values deeper than MAX_INLINE_DEPTH are stored instead (that is
-- the original evaluation point, so behaviour is unchanged).
local MAX_INLINE_DEPTH = 40
local DEPTH = setmetatable({}, { __mode = "k" })
local function exprDepth(e)
	local d = DEPTH[e]
	if d then
		return d
	end
	d = 0
	for _, v in e do
		if type(v) == "table" then
			local c = exprDepth(v)
			if c > d then
				d = c
			end
		end
	end
	if e.t then
		d += 1
	end
	DEPTH[e] = d
	return d
end

function Lifter:set(i, r, e)
	if self.mode == "region" and self.regionSet and self.regionSet(r, e) then
		return
	end
	self:clobber(r)
	if self.packed then
		self.packed[r] = nil
	end
	-- opt4: depth bound from the inlined values this instruction consumed; the exact tree walk only runs when
	-- the bound is already high or the value comes from a collapsed region (arbitrary tree)
	local depth = (self.consumedDepth or 0) + 1
	if self.mode == "main" and (depth > MAX_INLINE_DEPTH // 2 or i.pseudo) then
		depth = math.max(depth, exprDepth(e))
	end
	if self:canInline(i, r) and (self.mode ~= "main" or depth <= MAX_INLINE_DEPTH) then
		self.seq += 1
		self.pending[r] = { e = e, seq = self.seq, sum = summarize(e), pc = i.pc, reg = r,
			ctorEnd = e.t == "table" and i.ctorEnd or nil, depth = depth }
		return
	end
	if e.t == "table" and i.ctorEnd and self.mode == "main" then
		-- keep the table open until its constructor stores are folded in, then declare it
		self.seq += 1
		self.emitAtPcs = self.emitAtPcs or {}
		self.emitAtPcs[i.ctorEnd] = true
		self.pending[r] = { e = e, seq = self.seq, sum = summarize(e), pc = i.pc, reg = r, emitAt = i.ctorEnd,
			ctorEnd = i.ctorEnd }
		return
	end
	local sum = summarize(e)
	if e.multret and (e.t == "call" or e.t == "vararg") and self.mode == "main" then
		-- a multi-value result that is stored before use: keep every value
		local pack = { t = "call", fn = Index({ t = "global", name = "table", import = true }, K("pack", "string")), args = { e } }
		self:emit({ t = "assign", targets = { Reg(r) }, values = { pack }, pc = i.pc },
			{ side = sum.side, mem = sum.mem, writes = { [r] = true } })
		self.packed = self.packed or {}
		self.packed[r] = true
		return
	end
	self:emit({ t = "assign", targets = { Reg(r) }, values = { e }, pc = i.pc },
		{ side = sum.side, mem = sum.mem, writes = { [r] = true } })
end

function Lifter:setMulti(i, regs, e)
	if self.mode == "region" then
		self:fail("multi-value in region")
	end
	-- inline only when every result feeds the same generic-for prep
	local usePc = nil
	local ok = true
	for _, r in regs do
		if not self:canInline(i, r) then
			ok = false
			break
		end
		local u = i.defUses[r][1]
		if usePc == nil then
			usePc = u
		elseif usePc ~= u then
			ok = false
		end
	end
	local user = ok and usePc and self.p.code[usePc]
	if user and (user.op == OP.FORGPREP or user.op == OP.FORGPREP_INEXT or user.op == OP.FORGPREP_NEXT) then
		for _, r in regs do
			self:clobber(r)
		end
		self.seq += 1
		local group = { regs = regs, targets = {} }
		for n, r in regs do
			group.targets[n] = Reg(r)
			self.pending[r] = { e = e, seq = self.seq, sum = summarize(e), pc = i.pc, group = group, groupHead = n == 1 }
		end
		return
	end
	local targets, writes = {}, {}
	for n, r in regs do
		targets[n] = Reg(r)
		writes[r] = true
	end
	self:emit({ t = "assign", targets = targets, values = { e }, pc = i.pc }, { side = true, writes = writes })
end

local ARITH = {
	[OP.ADD] = "+", [OP.SUB] = "-", [OP.MUL] = "*", [OP.DIV] = "/", [OP.MOD] = "%", [OP.POW] = "^",
	[OP.IDIV] = "//", [OP.AND] = "and", [OP.OR] = "or",
}
local ARITHK = {
	[OP.ADDK] = "+", [OP.SUBK] = "-", [OP.MULK] = "*", [OP.DIVK] = "/", [OP.MODK] = "%", [OP.POWK] = "^",
	[OP.IDIVK] = "//", [OP.ANDK] = "and", [OP.ORK] = "or",
}

-- condition under which conditional jump i is taken
function Lifter:cond(i)
	local op, p = i.op, self.p
	if op == OP.JUMPIF then
		return self:get(i.a)
	elseif op == OP.JUMPIFNOT then
		return Un("not", self:get(i.a))
	elseif op >= OP.JUMPIFEQ and op <= OP.JUMPIFNOTLT then
		local a = self:get(i.a)
		local b = self:get(i.aux)
		if op == OP.JUMPIFEQ then
			return Bin("==", a, b)
		elseif op == OP.JUMPIFNOTEQ then
			return Bin("~=", a, b)
		elseif op == OP.JUMPIFLE then
			return Bin("<=", a, b)
		elseif op == OP.JUMPIFLT then
			return Bin("<", a, b)
		elseif op == OP.JUMPIFNOTLE then
			return Un("not", Bin("<=", a, b))
		end
		return Un("not", Bin("<", a, b))
	elseif op >= OP.JUMPXEQKNIL and op <= OP.JUMPXEQKS then
		local a = self:get(i.a)
		local k
		if op == OP.JUMPXEQKNIL then
			k = K(nil, "nil")
		elseif op == OP.JUMPXEQKB then
			k = K(bit32.band(i.aux, 1) == 1, "boolean")
		else
			k = constExpr(p, bit32.band(i.aux, 0xffffff))
		end
		return Bin(bit32.btest(i.aux, 0x80000000) and "~=" or "==", a, k)
	end
	error("not a conditional jump", 0)
end

function Lifter:args(from, to)
	local args = {}
	for r = from, to do
		local e = self:get(r)
		if e.t ~= "groupcont" then
			table.insert(args, e)
		end
	end
	return args
end

function Lifter:lift(i)
	-- values consumed by an earlier instruction that only produced a pending value must not leak into
	-- this instruction's statement bookkeeping
	self.consumed = nil
	self.consumedInfo = nil
	self.consumedDepth = 0
	self.curPc = i.pc
	local handled = self:lift1(i)
	local eap = self.emitAtPcs
	if eap and eap[i.pc] then
		for r, pe in self.pending do
			if pe.emitAt == i.pc then
				self:materialize(r)
			end
		end
	end
	return handled
end

local function stmtKey(p, op, i, self)
	if op == OP.SETTABLE then
		return self:get(i.c)
	elseif op == OP.SETTABLEKS then
		return K(p.k[i.aux].value, "string")
	end
	return K(i.c + 1, "number")
end

function Lifter:lift1(i)
	local op, p = i.op, self.p
	local A, B, C = i.a, i.b, i.c
	if i.pseudo then
		return self:liftPseudo(i)
	end
	if IGNORED[op] or op == OP.CAPTURE then
		return true
	end
	if op == OP.LOADNIL then
		self:set(i, A, K(nil, "nil"))
	elseif op == OP.LOADB then
		self:set(i, A, K(B ~= 0, "boolean"))
	elseif op == OP.LOADN then
		self:set(i, A, K(i.d, "number"))
	elseif op == OP.LOADK then
		self:set(i, A, constExpr(p, i.d))
	elseif op == OP.LOADKX then
		self:set(i, A, constExpr(p, i.aux))
	elseif op == OP.MOVE then
		local pe = self.pending[B]
		if self.mode == "main" and pe and not pe.group and pe.e.t ~= "self" and pe.e.t ~= "method" and self:canInline(i, A) then
			-- moving a pending value keeps its identity (and evaluation position)
			self:clobber(A)
			-- clobber may have had to write this very value out (it reads register A): then it is a plain read now
			if self.pending[B] == pe then
				self.pending[B] = nil
				self.pending[A] = pe
				return true
			end
		end
		self:set(i, A, self:get(B))
	elseif op == OP.GETGLOBAL then
		self:set(i, A, { t = "global", name = p.k[i.aux].value })
	elseif op == OP.SETGLOBAL then
		local v = self:get(A)
		self:emit({ t = "assign", targets = { { t = "global", name = p.k[i.aux].value } }, values = { v }, pc = i.pc })
	elseif op == OP.GETUPVAL then
		self:set(i, A, { t = "upval", i = B })
	elseif op == OP.SETUPVAL then
		local v = self:get(A)
		self:emit({ t = "assign", targets = { { t = "upval", i = B } }, values = { v }, pc = i.pc })
	elseif op == OP.CLOSEUPVALS then
		-- v15: a pending closure that captures a register >= A by reference was created BEFORE this close; it must
		-- not move past it (the dispatch fallback turns the close into a new box; regress R038)
		local w = {}
		local function scan(e, depth)
			if type(e) ~= "table" or depth > 40 then
				return
			end
			if e.t == "closure" and e.caps then
				for _, c in e.caps do
					if c.kind == "reg" and c.ref and c.r >= A then
						w[c.r] = true
					end
				end
			end
			for _, v in e do
				if type(v) == "table" then
					scan(v, depth + 1)
				end
			end
		end
		for _, pe in self.pending do
			scan(pe.e, 0)
		end
		self:emit({ t = "close", r = A, pc = i.pc }, { side = false, writes = w })
	elseif op == OP.GETIMPORT then
		self:set(i, A, constExpr(p, i.d))
	elseif op == OP.GETTABLE then
		local obj = self:get(B)
		self:set(i, A, Index(obj, self:get(C)))
	elseif op == OP.GETTABLEKS then
		self:set(i, A, Index(self:get(B), K(p.k[i.aux].value, "string")))
	elseif op == OP.GETTABLEN then
		self:set(i, A, Index(self:get(B), K(C + 1, "number")))
	elseif op == OP.SETTABLE or op == OP.SETTABLEKS or op == OP.SETTABLEN then
		local pend = i.ctor and self.pending[B]
		if pend and pend.e.t == "table" and pend.ctorBuf and op == OP.SETTABLE then
			-- statements must stay before the key: only allowed for keys without side effects / memory reads
			local kp = self.pending[i.c]
			if kp and (kp.sum.side or kp.sum.mem) then
				self:materialize(B)
				pend = nil
			end
		end
		if pend and pend.e.t == "table" then
			local key = stmtKey(p, op, i, self)
			local v = self:get(A)
			if pend.ctorBuf then
				v = { t = "iife", stmts = pend.ctorBuf, value = v }
				pend.ctorBuf = nil
			end
			table.insert(pend.e.items, { k = key, v = v })
			pend.e.arrayCount = nil
			pend.depth = math.max(pend.depth or 1, (self.consumedDepth or 0) + 1)
			summarize(key, pend.sum)
			summarize(v, pend.sum)
		else
			local pb = self.pending[B]
			if pb and not pb.group then
				local et = pb.e.t
				if not (et == "reg" or et == "global" or et == "upval" or et == "index" or et == "call") then
					self:materialize(B)
				end
			end
			local obj = self:get(B)
			local key = stmtKey(p, op, i, self)
			local v = self:get(A)
			self:emit({ t = "assign", targets = { Index(obj, key) }, values = { v }, pc = i.pc })
		end
	elseif op == OP.NEWCLOSURE or op == OP.DUPCLOSURE then
		-- an unused closure: nothing to print (and printing it would repeat the whole nested function body)
		if self.mode == "main" and i.defUses and i.defUses[A] and #i.defUses[A] == 0 then
			return true
		end
		local protoId = op == OP.NEWCLOSURE and p.p[i.d] or p.k[i.d].proto
		local caps = {}
		local pc = i.pc + i.size
		while p.code[pc] and p.code[pc].op == OP.CAPTURE do
			local c = p.code[pc]
			if c.a == 2 then
				table.insert(caps, { kind = "up", i = c.b })
			else
				table.insert(caps, { kind = "reg", r = c.b, ref = c.a == 1 })
			end
			pc += 1
		end
		self:set(i, A, { t = "closure", proto = protoId, caps = caps })
	elseif op == OP.NAMECALL then
		local obj = self:get(B)
		local name = p.k[i.aux].value
		if self:canInline(i, A) and self:canInline(i, A + 1) then
			self:clobber(A)
			self:clobber(A + 1)
			self.seq += 1
			self.pending[A] = { e = { t = "method", obj = obj, name = name }, seq = self.seq, sum = summarize(obj), pc = i.pc }
			self.pending[A + 1] = { e = { t = "self" }, seq = self.seq, sum = { regs = {} }, pc = i.pc }
		else
			self:set(i, A + 1, obj)
			self:set(i, A, Index(self:get(A + 1), K(name, "string")))
		end
	elseif op == OP.CALL then
		local fn = self:get(A)
		local call
		local last = B == 0 and i.mr or (A + B - 1)
		if fn.t == "method" then
			self:get(A + 1)
			call = { t = "call", obj = fn.obj, method = fn.name, args = self:args(A + 2, last) }
		else
			call = { t = "call", fn = fn, args = self:args(A + 1, last) }
		end
		if C == 1 then
			self:emit({ t = "callstmt", call = call, pc = i.pc })
		elseif C == 0 then
			call.multret = true
			self:set(i, A, call)
		elseif C == 2 then
			self:set(i, A, call)
		else
			call.multret = true
			self:setMulti(i, range(A, A + C - 2), call)
		end
	elseif op == OP.RETURN then
		local last = B == 0 and i.mr or (A + B - 2)
		self:emit({ t = "return", values = self:args(A, last), pc = i.pc })
	elseif ARITH[op] then
		local l = self:get(B)
		local r = self:get(C, op == OP.AND or op == OP.OR)
		self:set(i, A, Bin(ARITH[op], l, r))
	elseif ARITHK[op] then
		self:set(i, A, Bin(ARITHK[op], self:get(B), constExpr(p, C)))
	elseif op == OP.SUBRK then
		self:set(i, A, Bin("-", constExpr(p, B), self:get(C)))
	elseif op == OP.DIVRK then
		self:set(i, A, Bin("/", constExpr(p, B), self:get(C)))
	elseif op == OP.CONCAT then
		local parts = {}
		for r = B, C do
			table.insert(parts, self:get(r))
		end
		local e = parts[#parts]
		for n = #parts - 1, 1, -1 do
			e = Bin("..", parts[n], e)
		end
		self:set(i, A, e)
	elseif op == OP.NOT then
		self:set(i, A, Un("not", self:get(B)))
	elseif op == OP.MINUS then
		self:set(i, A, Un("-", self:get(B)))
	elseif op == OP.LENGTH then
		self:set(i, A, Un("#", self:get(B)))
	elseif op == OP.NEWTABLE then
		self:set(i, A, { t = "table", items = {}, ntB = B, ntAux = i.aux, ntCut = i.ctorCut })
	elseif op == OP.DUPTABLE then
		local tk = p.k[i.d]
		local items = {}
		if tk and tk.values then
			for n, kidx in tk.keys do
				if tk.values[n] >= 0 then
					table.insert(items, { k = constExpr(p, kidx), v = constExpr(p, tk.values[n]) })
				end
			end
		end
		self:set(i, A, { t = "table", items = items })
	elseif op == OP.SETLIST then
		local pend = i.ctor and self.pending[A]
		if pend and pend.ctorBuf then
			self:materialize(A)
			pend = nil
		end
		local last = C == 0 and i.mr or (B + C - 2)
		local vals = self:args(B, last)
		if pend and pend.e.t == "table" then
			local tbl = pend.e
			local arrayCount = tbl.arrayCount
			if not arrayCount then
				arrayCount = 0
				for _, it in tbl.items do
					if it.positional then
						arrayCount += 1
					end
				end
			end
			for n, v in vals do
				local index = i.aux + n - 1
				if index == arrayCount + 1 then
					table.insert(tbl.items, { v = v, positional = true })
					arrayCount += 1
				else
					table.insert(tbl.items, { k = K(index, "number"), v = v })
				end
				summarize(v, pend.sum)
			end
			tbl.arrayCount = arrayCount
			pend.depth = math.max(pend.depth or 1, (self.consumedDepth or 0) + 1)
		else
			local tbl = self:get(A)
			if C == 0 then
				local args = { tbl }
				for _, v in vals do
					table.insert(args, v)
				end
				local call = { t = "rawcall", code = ("(function(t, ...) table.move({...}, 1, select(\"#\", ...), %d, t) end)"):format(i.aux),
					args = args, setlistMulti = { index = i.aux, vals = vals, multret = true } }
				self:emit({ t = "callstmt", call = call, pc = i.pc })
			elseif #vals == 1 then
				self:emit({ t = "assign", targets = { Index(tbl, K(i.aux, "number")) }, values = vals, pc = i.pc, setlist = true })
			elseif (function()
				-- v11: side-effect-free values that do not read the table can be stored one by one (same result),
				-- which lets the rejoin pass restore the original constructor shape (regress R010)
				-- only constants and plain (non-ref-captured) registers: no metamethods, no memory reads
				-- v12: registers hold already-evaluated values and the table is unreachable until its constructor
				-- ends, so ref-captured registers are fine too (regress R018)
				for _, v in vals do
					if not (v.t == "k" or (v.t == "reg" and v.r ~= A)) then
						return false
					end
				end
				return true
			end)() then
				for n, v in vals do
					self:emit({ t = "assign", targets = { Index(tbl, K(i.aux + n - 1, "number")) }, values = { v }, pc = i.pc,
						setlist = true })
				end
			else
				local items = {}
				for _, v in vals do
					table.insert(items, { v = v, positional = true })
				end
				local call = { t = "call", fn = Index({ t = "global", name = "table", import = true }, K("move", "string")),
					args = { { t = "table", items = items }, K(1, "number"), K(#vals, "number"), K(i.aux, "number"), tbl },
					setlistMulti = { index = i.aux, vals = vals, target = tbl } }
				self:emit({ t = "callstmt", call = call, pc = i.pc })
			end
		end
	elseif op == OP.GETVARARGS then
		if B == 0 then
			self:set(i, A, { t = "vararg", multret = true })
		elseif B == 2 then
			self:set(i, A, { t = "vararg" })
		else
			self:setMulti(i, range(A, A + B - 2), { t = "vararg", multret = true })
		end
	else
		return false
	end
	return true
end

-- resolve register references inside a collapsed value-region tree
function Lifter:liftPseudo(i)
	local counts = {}
	local function count(e)
		if type(e) ~= "table" then
			return
		end
		if e.t == "regref" then
			counts[e.r] = (counts[e.r] or 0) + 1
			return
		end
		for k, v in e do
			if k ~= "t" and type(v) == "table" then
				count(v)
			end
		end
	end
	count(i.tree)
	local cache = {}
	local function resolve(e, conditional)
		if e.t == "regref" then
			local c = cache[e.r]
			if c then
				return c
			end
			local v = self:get(e.r, conditional)
			if counts[e.r] > 1 and not isSimple(v) then
				self:emit({ t = "assign", targets = { Reg(e.r) }, values = { v }, pc = i.pc },
					{ side = summarize(v).side, writes = { [e.r] = true } })
				v = Reg(e.r)
			end
			cache[e.r] = v
			return v
		elseif e.t == "ife" then
			return IfE(resolve(e.c, conditional), resolve(e.a, true), resolve(e.b, true))
		elseif e.t == "bin" then
			local l = resolve(e.l, conditional)
			return Bin(e.op, l, resolve(e.r, conditional or e.op == "and" or e.op == "or"))
		elseif e.t == "un" then
			return Un(e.op, resolve(e.e, conditional))
		end
		local copy = {}
		for k, v in e do
			if type(v) == "table" and k ~= "caps" then
				if v.t then
					copy[k] = resolve(v, conditional)
				else
					local arr = {}
					for n, x in v do
						if type(x) == "table" and x.t then
							arr[n] = resolve(x, conditional)
						elseif type(x) == "table" and (x.v or x.k) then
							arr[n] = { k = x.k and resolve(x.k, conditional), v = resolve(x.v, conditional), positional = x.positional }
						else
							arr[n] = x
						end
					end
					copy[k] = arr
				end
			else
				copy[k] = v
			end
		end
		return copy
	end
	self:set(i, i.target, simplify(resolve(i.tree, false), false))
	return true
end

----------------------------------------------------------------------------------------------------
-- Evaluation-order verification: inlined impure expressions must be evaluated in original order.
----------------------------------------------------------------------------------------------------
local STMT_ORDER -- stmtOrder, assigned below
local function evalOrder(e, list)
	if type(e) ~= "table" then
		return
	end
	local t = e.t
	if t == "call" then
		if e.obj then
			evalOrder(e.obj, list)
		end
		if e.fn then
			evalOrder(e.fn, list)
		end
		for _, a in e.args do
			evalOrder(a, list)
		end
	elseif t == "index" then
		evalOrder(e.obj, list)
		evalOrder(e.key, list)
	elseif t == "bin" then
		evalOrder(e.l, list)
		evalOrder(e.r, list)
	elseif t == "un" then
		evalOrder(e.e, list)
	elseif t == "ife" then
		evalOrder(e.c, list)
		evalOrder(e.a, list)
		evalOrder(e.b, list)
	elseif t == "table" then
		for _, it in e.items do
			if it.k then
				evalOrder(it.k, list)
			end
			evalOrder(it.v, list)
		end
	elseif t == "method" then
		evalOrder(e.obj, list)
	elseif t == "iife" then
		for _, st in e.stmts do
			for _, x in STMT_ORDER(st) do
				table.insert(list, x)
			end
		end
		evalOrder(e.value, list)
	end
	if e.seq then
		table.insert(list, e)
	end
end

local function stmtOrder(s)
	local list = {}
	if s.t == "assign" then
		for _, tg in s.targets do
			if tg.t == "index" then
				evalOrder(tg.obj, list)
				evalOrder(tg.key, list)
			end
		end
		for _, v in s.values do
			evalOrder(v, list)
		end
	elseif s.t == "callstmt" then
		evalOrder(s.call, list)
	elseif s.t == "return" then
		for _, v in s.values do
			evalOrder(v, list)
		end
	end
	return list
end

STMT_ORDER = stmtOrder
local function findOrderViolation(list)
	local sorted = true
	for j = 2, #list do
		if list[j - 1].seq > list[j].seq then
			sorted = false
			break
		end
	end
	if sorted then
		return nil
	end
	for j = 2, #list do
		for i = 1, j - 1 do
			local a, b = list[i], list[j]
			if a.seq > b.seq and (a.seqSide or b.seqSide) then
				-- write out the value that ran too late at its own position (its definition point); falling back to
				-- the enclosing value only if that definition is unknown
				return b.seq, b.outer
			end
		end
	end
	return nil
end


----------------------------------------------------------------------------------------------------
-- Boolean / conditional expression simplification (exact semantics)
-- condCtx = the result is only used for its truthiness
----------------------------------------------------------------------------------------------------
local COMPARE = { ["=="] = true, ["~="] = true, ["<"] = true, ["<="] = true, [">"] = true, [">="] = true }

local function isBoolExpr(e)
	if e.t == "k" then
		return e.kind == "boolean"
	elseif e.t == "un" then
		return e.op == "not"
	elseif e.t == "bin" then
		if COMPARE[e.op] then
			return true
		end
		if e.op == "and" or e.op == "or" then
			return isBoolExpr(e.l) and isBoolExpr(e.r)
		end
	end
	return false
end

local function isTrueK(e)
	return e.t == "k" and e.kind == "boolean" and e.v == true
end
local function isFalseK(e)
	return e.t == "k" and e.kind == "boolean" and e.v == false
end

local function eqExpr(a, b)
	if a == b then
		return true
	end
	if type(a) ~= "table" or type(b) ~= "table" or a.t ~= b.t then
		return false
	end
	for k, v in a do
		if k ~= "seq" and k ~= "outer" and k ~= "seqSide" then
			local w = b[k]
			if type(v) == "table" then
				if not eqExpr(v, w) then
					return false
				end
			elseif v ~= w then
				return false
			end
		end
	end
	for k in b do
		if a[k] == nil and k ~= "seq" and k ~= "outer" and k ~= "seqSide" then
			return false
		end
	end
	return true
end

local function negate(e, condCtx)
	if e.t == "k" and e.kind == "boolean" then
		return K(not e.v, "boolean")
	elseif e.t == "un" and e.op == "not" then
		if condCtx or isBoolExpr(e.e) then
			return e.e
		end
	elseif e.t == "bin" then
		if e.op == "==" then
			return Bin("~=", e.l, e.r)
		elseif e.op == "~=" then
			return Bin("==", e.l, e.r)
		elseif condCtx and (e.op == "and" or e.op == "or") then
			local nl, nr = negate(e.l, true), negate(e.r, true)
			local function cost(x)
				return (x.t == "un" and x.op == "not") and 1 or 0
			end
			if cost(nl) + cost(nr) < 2 then
				return Bin(e.op == "and" and "or" or "and", nl, nr)
			end
		end
	end
	return Un("not", e)
end

-- constant truthiness: true / false, nil if unknown
local function constTruth(e)
	if e.t == "k" then
		if e.kind == "nil" then
			return false
		elseif e.kind == "boolean" then
			return e.v
		end
		return true
	end
	return nil
end

local function foldCompare(e)
	if e.t ~= "bin" or not COMPARE[e.op] or e.l.t ~= "k" or e.r.t ~= "k" then
		return nil
	end
	local a, b = e.l, e.r
	if e.op == "==" or e.op == "~=" then
		if a.kind == "vector" or b.kind == "vector" then
			return nil
		end
		local eq = a.kind == b.kind and a.v == b.v
		if e.op == "==" then
			return eq
		end
		return not eq
	end
	if a.kind == "number" and b.kind == "number" then
		if e.op == "<" then
			return a.v < b.v
		elseif e.op == "<=" then
			return a.v <= b.v
		elseif e.op == ">" then
			return a.v > b.v
		end
		return a.v >= b.v
	end
	return nil
end

simplify = function(e, condCtx)
	local folded = foldCompare(e)
	if folded ~= nil then
		return K(folded, "boolean")
	end
	if e.t == "un" and e.op == "not" then
		local inner = simplify(e.e, true)
		local ct = constTruth(inner)
		if ct ~= nil then
			return K(not ct, "boolean")
		end
		return negate(inner, condCtx)
	end
	if e.t == "bin" and (e.op == "and" or e.op == "or") then
		-- the left operand may itself become the result, so it keeps value semantics unless condCtx
		local l = simplify(e.l, condCtx)
		local ct = constTruth(l)
		if ct ~= nil then
			if e.op == "and" then
				if ct then
					return simplify(e.r, condCtx)
				end
				return l
			end
			if ct then
				return l
			end
			return simplify(e.r, condCtx)
		end
		return Bin(e.op, l, simplify(e.r, condCtx))
	end
	if e.t ~= "ife" then
		return e
	end
	local c = simplify(e.c, true)
	local ct = constTruth(c)
	if ct ~= nil then
		return simplify(ct and e.a or e.b, condCtx)
	end
	local a = simplify(e.a, condCtx)
	local b = simplify(e.b, condCtx)
	if c.t == "un" and c.op == "not" then
		c, a, b = c.e, b, a
	elseif c.t == "bin" and c.op == "~=" then
		c, a, b = Bin("==", c.l, c.r), b, a
	end
	if a.t == "ife" and eqExpr(a.b, b) then
		return simplify(IfE(Bin("and", c, a.c), a.a, b), condCtx)
	end
	if b.t == "ife" and eqExpr(b.a, a) then
		return simplify(IfE(Bin("or", c, b.c), a, b.b), condCtx)
	end
	if isTrueK(a) and isFalseK(b) then
		if condCtx or isBoolExpr(c) then
			return c
		end
		return Un("not", negate(c, false))
	end
	if isFalseK(a) and isTrueK(b) then
		return negate(c, condCtx)
	end
	if isFalseK(a) then
		return Bin("and", negate(c, condCtx), b)
	end
	if isTrueK(b) then
		return Bin("or", negate(c, condCtx), a)
	end
	if isFalseK(b) and (condCtx or isBoolExpr(c)) then
		return Bin("and", c, a)
	end
	if isTrueK(a) and (condCtx or isBoolExpr(c)) then
		return Bin("or", c, b)
	end
	-- if c then (x or y) else y  ==>  c and x or y
	if a.t == "bin" and a.op == "or" and eqExpr(a.r, b) then
		return Bin("or", Bin("and", c, a.l), b)
	end
	return IfE(c, a, b)
end

----------------------------------------------------------------------------------------------------
-- Value regions: a forward-only DAG of blocks that computes a single register T and merges at M.
-- They come from `a and b or c`, comparisons used as values, and if-expressions.
----------------------------------------------------------------------------------------------------
local REGION_OK_OPS = {}
for _, n in { "LOADNIL", "LOADB", "LOADN", "LOADK", "LOADKX", "MOVE", "GETGLOBAL", "GETUPVAL", "GETIMPORT",
	"GETTABLE", "GETTABLEKS", "GETTABLEN", "NEWCLOSURE", "DUPCLOSURE", "CAPTURE", "NAMECALL", "CALL", "ADD", "SUB",
	"MUL", "DIV", "MOD", "POW", "ADDK", "SUBK", "MULK", "DIVK", "MODK", "POWK", "AND", "OR", "ANDK", "ORK", "CONCAT",
	"NOT", "MINUS", "LENGTH", "NEWTABLE", "DUPTABLE", "SETTABLE", "SETTABLEKS", "SETTABLEN", "SETLIST", "GETVARARGS",
	"SUBRK", "DIVRK", "IDIV", "IDIVK", "JUMP", "JUMPX", "JUMPIF", "JUMPIFNOT", "JUMPIFEQ", "JUMPIFLE", "JUMPIFLT",
	"JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT", "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN", "JUMPXEQKS", "NOP",
	"BREAK", "COVERAGE", "FASTCALL", "FASTCALL1", "FASTCALL2", "FASTCALL2K", "FASTCALL3", "NATIVECALL" } do
	REGION_OK_OPS[OP[n]] = true
end

local MARK = { t = "mark" }

local function containsNode(e, node, seen)
	if e == node then
		return true
	end
	if type(e) ~= "table" then
		return false
	end
	seen = seen or {}
	if seen[e] then
		return false
	end
	seen[e] = true
	for _, v in e do
		if type(v) == "table" and containsNode(v, node, seen) then
			return true
		end
	end
	return false
end

local function replaceNode(e, node, with, memo)
	if e == node then
		return with
	end
	if type(e) ~= "table" then
		return e
	end
	memo = memo or {}
	if memo[e] then
		return memo[e]
	end
	local copy = {}
	memo[e] = copy
	for k, v in e do
		copy[k] = type(v) == "table" and replaceNode(v, node, with, memo) or v
	end
	return copy
end

local function treeSize(e, limit)
	local nodes = 0
	local function walk(x)
		nodes += 1
		if nodes > limit then
			return
		end
		for _, v in x do
			if type(v) == "table" then
				if v.t then
					walk(v)
				else
					for _, y in v do
						if type(y) == "table" and y.t then
							walk(y)
						end
					end
				end
			end
		end
	end
	walk(e)
	return nodes
end

local function tryValueRegion(chunk, p, j, leaders)
	local f = j.pc + j.size
	local t = jumpTarget(j)
	if not t or t <= f then
		return false
	end
	local M = t
	local pc = f
	local openMulti = false
	while pc < M do
		local i = p.code[pc]
		if not i or i.dead then
			return false
		end
		if not REGION_OK_OPS[i.op] and not i.pseudo then
			return false
		end
		-- variable-result values are allowed only when produced and consumed inside the region
		local consumesMulti = (i.op == OP.CALL and i.b == 0) or (i.op == OP.SETLIST and i.c == 0)
		if consumesMulti then
			if not openMulti then
				return false
			end
			openMulti = false
		elseif openMulti then
			return false -- anything between producer and consumer other than argument setup is unexpected
		end
		if i.op == OP.CALL and (i.c == 1 or i.c > 2) then
			return false
		end
		if i.op == OP.GETVARARGS and i.b ~= 2 and i.b ~= 0 then
			return false
		end
		if (i.op == OP.CALL and i.c == 0) or (i.op == OP.GETVARARGS and i.b == 0) then
			openMulti = true
		end
		if (i.op == OP.SETTABLE or i.op == OP.SETTABLEKS or i.op == OP.SETTABLEN or i.op == OP.SETLIST) and not i.ctor then
			return false
		end
		local tt = jumpTarget(i)
		if tt then
			if tt <= pc or tt < f then
				return false
			end
			if tt > M then
				M = tt
			end
		end
		pc += i.size
	end
	if M > p.sizecode or pc ~= M or openMulti then
		return false
	end
	-- no outside jumps into the region (only jumps that target [f, M) can matter)
	local byTarget = p.jumpByTarget
	for tt = f, M - 1 do
		local lst = byTarget[tt]
		if lst then
			for _, i in lst do
				if not i.dead and p.code[i.pc] == i and (i.pc < j.pc or i.pc >= M) then
					return false
				end
			end
		end
	end
	-- target register = lowest register written
	local T = math.huge
	local written = {}
	pc = f
	while pc < M do
		local i = p.code[pc]
		for _, w in writesOf(i) do
			written[w] = true
			if w < T then
				T = w
			end
		end
		pc += i.size
	end
	if T == math.huge then
		return false
	end
	-- temporaries above T must be dead at M
	for w in written do
		if w ~= T then
			local q = M
			local steps = 0
			while q < p.sizecode and steps < 64 do
				local i = p.code[q]
				if i.dead then
					break
				end
				local reads, writes = readsWrites(i)
				for _, r in reads do
					if r == w then
						return false
					end
				end
				local isWritten = false
				for _, r in writes do
					if r == w then
						isWritten = true
					end
				end
				if isWritten or endsBlock(i) then
					break
				end
				q += i.size
				steps += 1
			end
		end
	end
	-- is T assigned at the tail of the head block (before the first jump)?
	local preAssigned = false
	do
		local s = j.pc
		while s > 0 and not leaders[s] do
			s -= 1
		end
		local list = {}
		local k = s
		while k < j.pc do
			table.insert(list, p.code[k])
			k += p.code[k].size
		end
		for n = #list, 1, -1 do
			local i = list[n]
			if not IGNORED[i.op] then
				local writes = writesOf(i)
				local writesT, allAbove = false, #writes > 0
				for _, w in writes do
					if w == T then
						writesT = true
					elseif w < T then
						allAbove = false
					end
				end
				if writesT then
					preAssigned = true
					break
				elseif not allAbove then
					break
				end
			end
		end
	end

	local budget = 120
	do
		-- number of walkFrom calls needed to enumerate every path (mirrors walkFrom's segmentation)
		local memoCalls = {}
		local function calls(startPc)
			if startPc == M then
				return 1
			end
			local c = memoCalls[startPc]
			if c then
				return c
			end
			local q = startPc
			local term = nil
			while q < M do
				local i = p.code[q]
				if (jumpTarget(i) and i.op ~= OP.LOADB) or i.op == OP.RETURN then
					term = i
					break
				end
				if i.op == OP.LOADB and i.c ~= 0 then
					term = i
					break
				end
				q += i.size
				if leaders[q] then
					break
				end
			end
			local n
			if not term then
				n = 1 + calls(q)
			elseif term.op == OP.RETURN then
				n = 1
			elseif term.op == OP.JUMP or term.op == OP.JUMPX or term.op == OP.LOADB then
				n = 1 + calls(jumpTarget(term))
			else
				n = 1 + calls(jumpTarget(term)) + calls(term.pc + term.size)
			end
			if n > 1000000 then
				n = 1000000
			end
			memoCalls[startPc] = n
			return n
		end
		if calls(j.pc) > budget then
			return false
		end
	end
	local ok, tree = pcall(function()
		local function walkFrom(startPc, cur, assigned)
			budget -= 1
			if budget < 0 then
				error({ regionFail = "budget" })
			end
			if startPc == M then
				if not assigned and not preAssigned then
					error({ regionFail = "unassigned path" })
				end
				return cur
			end
			local L = Lifter.new(chunk, p, "region")
			local state = { cur = cur, assigned = assigned, uses = 0 }
			L.regionRead = function(r)
				if r == T then
					state.uses += 1
					if state.uses > 1 and not isSimple(state.cur) then
						error({ regionFail = "dup" })
					end
					return state.cur
				end
				if written[r] and r > T and startPc ~= j.pc then
					error({ regionFail = "temp read before write" })
				end
				return { t = "regref", r = r }
			end
			L.regionSet = function(r, e)
				if r == T then
					state.cur = e
					state.assigned = true
					state.uses = 0
					return true
				end
				if r < T then
					error({ regionFail = "write below T" })
				end
				return false
			end
			local q = startPc
			local term = nil
			while q < M do
				local i = p.code[q]
				if (jumpTarget(i) and i.op ~= OP.LOADB) or i.op == OP.RETURN then
					term = i
					break
				end
				if i.op == OP.LOADB and i.c ~= 0 then
					L:lift(i)
					term = i
					break
				end
				if not L:lift(i) then
					error({ regionFail = "op" })
				end
				q += i.size
				if leaders[q] then
					break
				end
			end
			local function noPending()
				for _, pe in L.pending do
					if pe.e.t ~= "self" then
						error({ regionFail = "leftover" })
					end
				end
			end
			if not term then
				noPending()
				return walkFrom(q, state.cur, state.assigned)
			end
			local op = term.op
			if op == OP.JUMP or op == OP.JUMPX or op == OP.LOADB then
				noPending()
				return walkFrom(jumpTarget(term), state.cur, state.assigned)
			end
			if op == OP.RETURN then
				error({ regionFail = "return" })
			end
			local taken, fall = jumpTarget(term), term.pc + term.size
			if (op == OP.JUMPIF or op == OP.JUMPIFNOT) and term.a == T and not L.pending[T] then
				noPending()
				local v = state.cur
				local truthyPc, falsyPc = taken, fall
				if op == OP.JUMPIFNOT then
					truthyPc, falsyPc = fall, taken
				end
				local tr = walkFrom(truthyPc, v, state.assigned)
				local fa = walkFrom(falsyPc, MARK, state.assigned)
				if fa == MARK then
					fa = v
				end
				if tr == v and not containsNode(fa, MARK) then
					if fa == v then
						return v
					end
					if containsNode(fa, v) and not isSimple(v) then
						error({ regionFail = "dup" })
					end
					return Bin("or", v, fa)
				end
				if fa == v and not containsNode(tr, MARK) then
					if containsNode(tr, v) and not isSimple(v) then
						error({ regionFail = "dup" })
					end
					return Bin("and", v, tr)
				end
				if not isSimple(v) then
					error({ regionFail = "dup" })
				end
				return IfE(v, replaceNode(tr, MARK, v), replaceNode(fa, MARK, v))
			end
			local c = L:cond(term)
			noPending()
			if not isSimple(state.cur) and state.cur ~= MARK then
				error({ regionFail = "order" })
			end
			local a = walkFrom(taken, state.cur, state.assigned)
			local b = walkFrom(fall, state.cur, state.assigned)
			return IfE(c, a, b)
		end
		return walkFrom(j.pc, { t = "regref", r = T }, false)
	end)
	if not ok then
		if type(tree) == "table" and tree.regionFail then
			return false
		end
		error(tree, 0)
	end
	if containsNode(tree, MARK) then
		return false
	end
	do
		local span0 = 0
		local q0 = j.pc
		while q0 < M do
			span0 += 1
			q0 += p.code[q0].size
		end
		local limit0 = span0 * 8 + 40
		if treeSize(tree, limit0 + 1) > limit0 then
			return false
		end
	end
	tree = simplify(tree, false)
	-- reject trees that blew up through duplication (statements are better then)
	local span = 0
	local q = j.pc
	while q < M do
		span += 1
		q += p.code[q].size
	end
	if treeSize(tree, span * 3 + 13) > span * 3 + 12 then
		return false
	end
	local reads, seen = {}, {}
	local function collect(e)
		if type(e) ~= "table" then
			return
		end
		if e.t == "regref" then
			if not seen[e.r] then
				seen[e.r] = true
				table.insert(reads, e.r)
			end
			return
		end
		for _, v in e do
			if type(v) == "table" then
				collect(v)
			end
		end
	end
	collect(tree)
	local pc2 = f
	while pc2 < M do
		local i = p.code[pc2]
		i.dead = true
		pc2 += i.size
	end
	p.code[j.pc] = { op = -1, pseudo = true, pc = j.pc, size = M - j.pc, target = T, tree = tree, reads = reads,
		a = T, b = 0, c = 0, d = 0, e = 0 }
	return true
end

-- returns the leaders of the final instruction stream when they are known (last iteration changed nothing)
local function collapseValueRegions(chunk, p, leaders0)
	local stable = nil
	for _ = 1, 4 do
		local leaders = leaders0 or computeLeaders(p)
		leaders0 = nil
		local jumps, cands = {}, {}
		local byTarget = {}
		for i in eachInsn(p) do
			local t = jumpTarget(i)
			if t then
				table.insert(jumps, i)
				local lst = byTarget[t]
				if not lst then
					lst = {}
					byTarget[t] = lst
				end
				table.insert(lst, i)
			end
			if COND_JUMPS[i.op] then
				table.insert(cands, i)
			end
		end
		p.jumpList = jumps
		p.jumpByTarget = byTarget
		local changed = false
		for n = #cands, 1, -1 do
			local j = cands[n]
			if not j.dead and p.code[j.pc] == j and tryValueRegion(chunk, p, j, leaders) then
				changed = true
			end
		end
		if not changed then
			stable = leaders
			break
		end
	end
	p.jumpList = nil
	p.jumpByTarget = nil
	return stable
end


----------------------------------------------------------------------------------------------------
-- Blocks + per-block lifting
----------------------------------------------------------------------------------------------------
-- debug locals grouped by register (original order kept within each register)
local EMPTY_LIST = {}
local function locvarsOf(p, r)
	local by = p.locvarsByReg
	if not by then
		by = {}
		for _, lv in p.locvars do
			local l = by[lv.reg]
			if not l then
				l = {}
				by[lv.reg] = l
			end
			table.insert(l, lv)
		end
		p.locvarsByReg = by
	end
	return by[r] or EMPTY_LIST
end
local function isLocalDef(p, defPc, r, firstUse)
	if not p.locvars then
		return false
	end
	for _, lv in locvarsOf(p, r) do
		if lv.startpc > defPc and lv.startpc <= firstUse and lv.endpc > firstUse then
			return true
		end
	end
	return false
end

local function buildBlocks(chunk, p, knownLeaders)
	local leaders = knownLeaders or computeLeaders(p)
	local blocks, blockAt, blockOf = {}, {}, {}
	local cur = nil
	for i in eachInsn(p) do
		if leaders[i.pc] or not cur then
			cur = { start = i.pc, insns = {} }
			table.insert(blocks, cur)
			blockAt[i.pc] = cur
		end
		table.insert(cur.insns, i)
		blockOf[i.pc] = cur
		cur.endPc = i.pc + i.size
		if endsBlock(i) then
			cur.term = i
			cur = nil
		end
	end
	for _, b in blocks do
		b.succ = {}
		b.preds = {}
	end
	for _, b in blocks do
		for _, s in successors(p, b.insns[#b.insns]) do
			local sb = blockAt[s]
			if sb then
				table.insert(b.succ, sb)
				table.insert(sb.preds, b)
			end
		end
	end
	p.blocks, p.blockAt, p.blockOf = blocks, blockAt, blockOf

	local function inlinable(i, r)
		local uses = i.defUses and i.defUses[r]
		if not uses or #uses ~= 1 then
			return false
		end
		local u = uses[1]
		if u <= i.pc or blockOf[u] ~= blockOf[i.pc] then
			return false
		end
		local ui = p.code[u]
		if ui.op == OP.CAPTURE then
			return false
		end
		local cnt = 0
		for _, x in ui.reads do
			if x == r then
				cnt += 1
			end
		end
		if cnt ~= 1 then
			return false
		end
		local ud = ui.useDefs[r]
		if not ud or #ud ~= 1 or ud[1] ~= i.pc then
			return false
		end
		if isLocalDef(p, i.pc, r, u) then
			return false
		end
		if i.op == OP.NEWCLOSURE or i.op == OP.DUPCLOSURE then
			local pid = i.op == OP.NEWCLOSURE and p.p[i.d] or p.k[i.d].proto
			local cp = chunk.protos[pid]
			if cp and cp.debugname then
				return false -- named local functions stay named locals
			end
		end
		return true
	end

	-- registers captured by reference: assignments are visible to closures, never inline them
	local refCaptured = {}
	for i in eachInsn(p) do
		if i.op == OP.CAPTURE and i.a == 1 then
			refCaptured[i.b] = true
		end
	end
	REF_CAPTURED = refCaptured
	-- a by-reference capture of register r is open from the CAPTURE until a CLOSEUPVALS covering r
	-- (or the end of the function); outside these ranges the register is an ordinary temporary
	-- register r is open at pc when pc is reachable from a by-reference CAPTURE of r without passing a
	-- CLOSEUPVALS that covers r
	-- by-reference capture ranges as a forward dataflow over tracked registers (see opt_openflow.py)
	local OP_CAPTURE, OP_CLOSE = OP.CAPTURE, OP.CLOSEUPVALS
	local capIdx, capRegs = {}, {}
	for i in eachInsn(p) do
		if i.op == OP_CAPTURE and i.a == 1 and not capIdx[i.b] then
			table.insert(capRegs, i.b)
			capIdx[i.b] = #capRegs - 1
		end
	end
	local openIn = {}
	local nWords = (#capRegs + 31) // 32
	local band, bor, bnot, lshift = bit32.band, bit32.bor, bit32.bnot, bit32.lshift
	if #capRegs > 0 then
		-- mask (per word) of tracked registers >= a, cached per close operand
		local killCache = {}
		local function killMask(aReg)
			local m = killCache[aReg]
			if not m then
				m = table.create(nWords, 0)
				for r, k in capIdx do
					if r >= aReg then
						local w = k // 32 + 1
						m[w] = bor(m[w], lshift(1, k % 32))
					end
				end
				killCache[aReg] = m
			end
			return m
		end
		local keep, gen = {}, {}
		for _, blk in blocks do
			local K = table.create(nWords, 0xFFFFFFFF)
			local G = table.create(nWords, 0)
			for _, j in blk.insns do
				if j.op == OP_CAPTURE and j.a == 1 then
					local k = capIdx[j.b]
					local w = k // 32 + 1
					G[w] = bor(G[w], lshift(1, k % 32))
				elseif j.op == OP_CLOSE then
					local m = killMask(j.a)
					for w = 1, nWords do
						local nm = bnot(m[w])
						K[w] = band(K[w], nm)
						G[w] = band(G[w], nm)
					end
				end
			end
			keep[blk], gen[blk] = K, G
			openIn[blk] = table.create(nWords, 0)
		end
		local outOf = {}
		for _, blk in blocks do
			outOf[blk] = table.clone(gen[blk])
		end
		local changed = true
		while changed do
			changed = false
			for _, blk in blocks do
				local inW = openIn[blk]
				for _, pb in blk.preds do
					local o = outOf[pb]
					for w = 1, nWords do
						local v = bor(inW[w], o[w])
						if v ~= inW[w] then
							inW[w] = v
							changed = true
						end
					end
				end
				local o, K, G = outOf[blk], keep[blk], gen[blk]
				for w = 1, nWords do
					o[w] = bor(band(inW[w], K[w]), G[w])
				end
			end
		end
	end
	local function captureOpenAt(r, pc)
		local k = capIdx[r]
		if not k then
			return false
		end
		local B = blockOf[pc]
		if not B then
			return false
		end
		local st = band(openIn[B][k // 32 + 1], lshift(1, k % 32)) ~= 0
		for _, j in B.insns do
			local jpc = j.pc
			if jpc > pc then
				break
			end
			if j.op == OP_CAPTURE and j.a == 1 and j.b == r then
				st = true
			elseif jpc < pc and j.op == OP_CLOSE and j.a <= r then
				st = false
			end
		end
		return st
	end

	local function liftBlock(b, noInline)
		local L = Lifter.new(chunk, p, "main")
		L.inlinable = function(i, r)
			if captureOpenAt(r, i.pc) or noInline[i.pc .. ":" .. r] then
				return false
			end
			return inlinable(i, r)
		end
		local term = b.term
		for _, i in b.insns do
			if i ~= term or i.op == OP.RETURN or i.op == OP.LOADB then
				if not L:lift(i) then
					L:emit({ t = "comment", text = "unsupported opcode " .. tostring(OPNAMES[i.op] or i.op), pc = i.pc })
				end
			end
		end
		local res, extra = {}, {}
		if term then
			local op = term.op
			if COND_JUMPS[op] then
				res.cond = L:cond(term)
				table.insert(extra, res.cond)
			elseif op == OP.FORNPREP then
				local start = L:get(term.a + 2)
				local limit = L:get(term.a)
				local step = L:get(term.a + 1)
				res.forn = { start = start, limit = limit, step = step }
				table.insert(extra, start)
				table.insert(extra, limit)
				table.insert(extra, step)
			elseif op == OP.FORGPREP or op == OP.FORGPREP_INEXT or op == OP.FORGPREP_NEXT then
				local exprs = {}
				for r = term.a, term.a + 2 do
					local e = L:get(r)
					if e.t ~= "groupcont" then
						table.insert(exprs, e)
					end
				end
				while #exprs > 1 and exprs[#exprs].t == "k" and exprs[#exprs].kind == "nil" do
					table.remove(exprs)
				end
				res.forg = { exprs = exprs }
				for _, e in exprs do
					table.insert(extra, e)
				end
			end
		end
		local rest = {}
		for r, pe in L.pending do
			if pe.e.t ~= "self" then
				table.insert(rest, r)
			end
		end
		table.sort(rest, function(x, y)
			return L.pending[x].seq < L.pending[y].seq
		end)
		for _, r in rest do
			if L.pending[r] then
				L:materialize(r)
			end
		end
		res.stmts = L.stmts
		for _, s in L.stmts do
			local v, vo = findOrderViolation(stmtOrder(s))
			if v then
				return nil, L.seqInfo[v] or (vo and L.seqInfo[vo])
			end
		end
		local list = {}
		for _, e in extra do
			evalOrder(e, list)
		end
		local v, vo = findOrderViolation(list)
		if v then
			return nil, L.seqInfo[v] or (vo and L.seqInfo[vo])
		end
		return res
	end

	for _, b in blocks do
		local noInline = {}
		local res
		for _ = 1, 64 do
			local bad
			res, bad = liftBlock(b, noInline)
			if res or not bad then
				break
			end
			noInline[bad.pc .. ":" .. bad.r] = true
		end
		if not res then
			error("could not establish evaluation order in block at pc " .. b.start, 0)
		end
		b.cond, b.forn, b.forg, b.stmts = res.cond, res.forn, res.forg, res.stmts
	end
	REF_CAPTURED = nil
	return blocks
end

----------------------------------------------------------------------------------------------------
-- Structuring
----------------------------------------------------------------------------------------------------
local Structurer = {}
Structurer.__index = Structurer

function Structurer.new(chunk, p)
	-- dupBudget limits how many instructions may be copied into two branches (prevents exponential output)
	local self = setmetatable({ chunk = chunk, p = p, errors = 0, dupBudget = 200 }, Structurer)
	self.backSrc = {}
	for i in eachInsn(p) do
		local op = i.op
		if op == OP.JUMP or op == OP.JUMPBACK or op == OP.JUMPX or COND_JUMPS[op] then
			local t = jumpTarget(i)
			if t <= i.pc then
				self.backSrc[t] = self.backSrc[t] or {}
				table.insert(self.backSrc[t], i.pc)
			end
		end
	end
	self.reachable = {}
	local stack = { p.blockAt[0] }
	while #stack > 0 do
		local b = table.remove(stack)
		if b and not self.reachable[b] then
			self.reachable[b] = true
			for _, sb in b.succ do
				table.insert(stack, sb)
			end
		end
	end
	return self
end

-- a small block that only computes and returns: safe to duplicate
function Structurer:exitBlockStmts(pc)
	local b = self.p.blockAt[pc]
	if not b or not b.term or b.term.op ~= OP.RETURN or #b.stmts > 30 then
		return nil
	end
	return b.stmts
end

-- follow empty blocks that only jump forward
function Structurer:resolveTrivial(pc, keep)
	local guard = 0
	while pc ~= keep and guard < 50 do
		guard += 1
		local b = self.p.blockAt[pc]
		if b and #b.stmts == 0 and b.term and (b.term.op == OP.JUMP or b.term.op == OP.JUMPX) and #b.insns == 1 then
			local t = jumpTarget(b.term)
			if t <= pc then
				break
			end
			-- conditions jump *through* this block; it must not be printed again as its own statement
			self.routedThrough = self.routedThrough or {}
			self.routedThrough[pc] = true
			pc = t
		else
			break
		end
	end
	return pc
end

function Structurer:allUnreachable(from, to)
	for _, b in self.p.blocks do
		if b.start >= from and b.start < to and self.reachable[b] then
			return false
		end
	end
	return true
end

-- the block that ends exactly at pc (instructions can be two words long, so pc - 1 is not reliable)
function Structurer:blockEndingAt(pc)
	if not self.endAt then
		self.endAt = {}
		for _, b in self.p.blocks do
			self.endAt[b.endPc] = b
		end
	end
	return self.endAt[pc]
end

-- Luau rejects `repeat ... continue ... until x` when x is a local declared in the body after the continue.
-- If the until-condition reads registers written inside the loop and the body uses continue, use the exact
-- state-machine output for this function instead.
function Structurer:checkRepeatContinue(body, cond, s, e)
	local function hasContinue(list)
		for _, st in list do
			if st.t == "continue" then
				return true
			elseif st.t == "if" and (hasContinue(st.thenB) or (st.elseB and hasContinue(st.elseB))) then
				return true
			end
		end
		return false
	end
	if not hasContinue(body) then
		return
	end
	-- v14: the printer declares condition variables that the body writes before the loop (see Printer:stmt
	-- "repeat"), which is only unsafe when a closure in the loop captures one of them (it must see a fresh
	-- local per iteration). Only that case still needs the fallback.
	local regs = summarize(cond).regs
	local written = {}
	for _, i in self.p.insns do
		if i.pc >= s and i.pc < e and not i.dead then
			for _, w in i.writes do
				if regs[w] then
					written[w] = true
				end
			end
		end
	end
	-- a captured variable is declared (fresh) at its first write in the body; Luau only rejects the loop when
	-- that declaration comes after a continue (regress R034)
	local firstCont = math.huge
	local function scan(list, pcHint)
		for _, st in list do
			local here = st.pc or pcHint
			if st.t == "continue" then
				firstCont = math.min(firstCont, here or s)
			end
			for _, k in { "thenB", "elseB" } do
				if st[k] then
					scan(st[k], here)
				end
			end
		end
	end
	scan(body, s)
	local firstWrite = {}
	for _, i in self.p.insns do
		if i.pc >= s and i.pc < e and not i.dead then
			for _, w in i.writes do
				if written[w] and (not firstWrite[w] or i.pc < firstWrite[w]) then
					firstWrite[w] = i.pc
				end
			end
		end
	end
	for _, i in self.p.insns do
		if i.pc >= s and i.pc < e and not i.dead and i.op == OP.CAPTURE and written[i.b] and firstWrite[i.b] > firstCont then
			self.errors += 1
			return
		end
	end
end

-- L is a plain back-jump to the loop header: jumping to it is the same as `continue`
function Structurer:latchOf(L, header)
	local b = self.p.blockAt[L]
	if b and #b.stmts == 0 and #b.insns == 1 and b.term and (b.term.op == OP.JUMPBACK or b.term.op == OP.JUMP)
		and jumpTarget(b.term) == header then
		return L
	end
	return nil
end

function Structurer:isCondOnly(b)
	return b and b.cond ~= nil and #b.stmts == 0
end

local function isJumpOnly(b)
	return b and #b.stmts == 0 and #b.insns == 1 and b.term and (b.term.op == OP.JUMP or b.term.op == OP.JUMPX)
end

-- condition chain starting at block b (short-circuit condition with exactly two exits)
function Structurer:chain(b)
	local nodes = { b }
	local inChain = { [b.start] = true }
	-- resolveTrivial(s0) does not depend on the chain, only the inChain test does: cache the resolved targets
	local resolved = {}
	local function res(s0)
		local r = resolved[s0]
		if r == nil then
			r = self:resolveTrivial(s0, nil)
			resolved[s0] = r
		end
		return r
	end
	local function exitsOf()
		local ex, list = {}, {}
		for _, n in nodes do
			local t = n.term
			for k = 1, 2 do
				local s0 = k == 1 and (t.pc + t.size) or jumpTarget(t)
				local s = s0
				if not inChain[s] then
					s = res(s0)
				end
				if not inChain[s] and not ex[s] then
					ex[s] = true
					table.insert(list, s)
				end
			end
		end
		return ex, list
	end
	local best = 1
	while true do
		local last = nodes[#nodes]
		local cand = self.p.blockAt[last.endPc]
		if isJumpOnly(cand) then
			local after = self.p.blockAt[cand.endPc]
			if self:isCondOnly(after) then
				cand = after
			end
		end
		if not self:isCondOnly(cand) then
			break
		end
		local ex = exitsOf()
		if not ex[cand.start] then
			break
		end
		local predsOk = true
		for _, pb in cand.preds do
			if not inChain[pb.start] then
				predsOk = false
			end
		end
		if not predsOk then
			break
		end
		table.insert(nodes, cand)
		inChain[cand.start] = true
		local _, list = exitsOf()
		if #list == 2 then
			best = #nodes
		end
	end
	while #nodes > best do
		inChain[nodes[#nodes].start] = nil
		table.remove(nodes)
	end
	local _, list = exitsOf()
	local last = nodes[#nodes]
	return { nodes = nodes, exits = list, ft = last.term.pc + last.term.size, inChain = inChain }
end

-- truthiness condition under which the chain reaches `target`
function Structurer:chainCond(ch, target)
	local byStart = {}
	for _, n in ch.nodes do
		byStart[n.start] = n
	end
	local memo = {}
	local function sub(pc)
		local n = byStart[pc]
		if not n then
			pc = self:resolveTrivial(pc, ch.keepFt)
			n = byStart[pc]
		end
		if not n then
			return K(pc == target, "boolean")
		end
		if memo[pc] then
			return memo[pc]
		end
		local tr = IfE(n.cond, sub(jumpTarget(n.term)), sub(n.term.pc + n.term.size))
		memo[pc] = tr
		return tr
	end
	return simplify(sub(ch.nodes[1].start), true)
end

-- registers defined in [s, m) and used outside: must be declared before the construct
function Structurer:hoistInfo(s, m)
	local hoist, seen = {}, {}
	local insns = self.p.insns
	-- p.insns is in pc order: find the first instruction with pc >= s
	local lo, hi = 1, #insns + 1
	while lo < hi do
		local mid = (lo + hi) // 2
		if insns[mid].pc < s then
			lo = mid + 1
		else
			hi = mid
		end
	end
	for idx = lo, #insns do
		local i = insns[idx]
		if i.pc >= m then
			break
		end
		if not i.dead then
			for _, w in i.writes do
				for _, u in i.defUses[w] or {} do
					if (u < s or u >= m) and not seen[w] then
						seen[w] = true
						table.insert(hoist, { r = w, pc = i.pc })
					end
				end
			end
		end
	end
	table.sort(hoist, function(a, b)
		return a.r < b.r
	end)
	return hoist
end

function Structurer:unstructured(out, msg, pc)
	self.errors += 1
	table.insert(out, { t = "comment", text = ("decompiler: %s at pc %d"):format(msg, pc), pc = pc })
end

-- v13e: statements that leave the current loop through x: the loop's break-tail blocks (straight-line code after
-- the loop that only the loop reaches, see Structurer:loop) followed by break. nil if x is not a break target.
function Structurer:breakSeq(x, ctx)
	local tails = self.brkTails and ctx.brk and self.brkTails[ctx.brk]
	if not (x == ctx.brk or (ctx.brk2 and x == ctx.brk2) or (tails and tails[x])) then
		-- v14: the loop's exit block may be a bare jump; a condition chain resolves its target through it, so a
		-- jump to where that block leads is the same as `break` (regress R031)
		local xb = ctx.brk and self.p.blockAt[ctx.brk]
		if not (xb and isJumpOnly(xb) and x ~= ctx.brk and self:resolveTrivial(ctx.brk, nil, true) == x) then
			return nil
		end
	end
	local seq = {}
	local guard = 0
	while tails and tails[x] and guard < 16 do
		guard += 1
		self:appendStmts(seq, tails[x].stmts)
		x = tails[x].endPc
	end
	table.insert(seq, { t = "break" })
	return seq
end

function Structurer:appendStmts(out, stmts)
	for _, s in stmts do
		table.insert(out, s)
	end
end

function Structurer:range(s, e, ctx)
	if ctx.follows and ctx.followsFor ~= e then
		local keep = ctx.elseFor == e
		ctx = { brk = ctx.brk, brk2 = ctx.brk2, cont = ctx.cont, cont2 = ctx.cont2,
			elseStart = keep and ctx.elseStart or nil, elseEnd = keep and ctx.elseEnd or nil, elseFor = keep and ctx.elseFor or nil }
	end
	local p = self.p
	local out = {}
	local pc = s
	local guard = 0
	while pc < e do
		guard += 1
		if guard > 100000 then
			self:unstructured(out, "structuring did not converge", pc)
			break
		end
		local b = p.blockAt[pc]
		if not b then
			local i = p.code[pc]
			pc += i and i.size or 1
			continue
		end
		local forced = self.forceVisit and self.forceVisit[b.start]
		if not self.reachable[b] and not forced then
			pc = b.endPc
			continue
		end
		if self.routedThrough and self.routedThrough[b.start] and not self.backSrc[b.start] and not forced then
			-- only skip if nothing falls through into it (every predecessor reaches it by an explicit jump)
			local fallIn = false
			for _, pb in b.preds do
				if pb.endPc == b.start and pb.term and jumpTarget(pb.term) ~= b.start
					and not (pb.term.op == OP.JUMP or pb.term.op == OP.JUMPX or pb.term.op == OP.JUMPBACK
						or pb.term.op == OP.RETURN or (pb.term.op == OP.LOADB and pb.term.c ~= 0)) then
					fallIn = true
				elseif pb.endPc == b.start and not pb.term then
					fallIn = true
				end
			end
			if not fallIn then
				pc = b.endPc
				continue
			end
		end

		local srcs = self.backSrc[pc]
		local L = nil
		if srcs and pc ~= ctx.cont then
			for _, sp in srcs do
				if sp >= pc and sp < e and (not L or sp > L) then
					L = sp
				end
			end
		end
		if L then
			pc = self:loop(out, b, L, e, ctx)
			continue
		end

		self:appendStmts(out, b.stmts)
		local term = b.term
		if not term or term.pc >= e then
			pc = b.endPc
			continue
		end
		local op = term.op
		if op == OP.FORNPREP then
			local skipTo = jumpTarget(term)
			local loopPc = skipTo - 1
			for q = term.pc + 1, skipTo - 1 do
				local li = p.code[q]
				if li and not li.dead and li.op == OP.FORNLOOP and li.a == term.a and jumpTarget(li) == term.pc + 1 then
					loopPc = q
					break
				end
			end
			local exit = loopPc + 1
			local body = self:range(term.pc + 1, loopPc, { brk = exit, brk2 = skipTo ~= exit and skipTo or nil, cont = loopPc })
			table.insert(out, { t = "fornum", reg = term.a + 2, start = b.forn.start, limit = b.forn.limit,
				step = b.forn.step, body = body, pc = term.pc, s = term.pc, m = exit, hoist = self:hoistInfo(term.pc, exit) })
			pc = exit
		elseif op == OP.FORGPREP or op == OP.FORGPREP_INEXT or op == OP.FORGPREP_NEXT then
			local loopPc = jumpTarget(term)
			local li = p.code[loopPc]
			local exit = loopPc + li.size
			local body = self:range(term.pc + 1, loopPc, { brk = exit, cont = loopPc })
			local regs = {}
			for r = li.a + 3, li.a + 2 + bit32.band(li.aux, 0xff) do
				table.insert(regs, r)
			end
			table.insert(out, { t = "forin", regs = regs, exprs = b.forg.exprs, body = body, pc = term.pc,
				loopPc = loopPc, prep = op, s = term.pc, m = exit, hoist = self:hoistInfo(term.pc, exit) })
			pc = exit
		elseif COND_JUMPS[op] then
			pc = self:conditional(out, b, e, ctx)
		elseif op == OP.JUMP or op == OP.JUMPX or op == OP.JUMPBACK then
			local t = jumpTarget(term)
			local bseq = self:breakSeq(t, ctx)
			if bseq then
				bseq[#bseq].pc = term.pc
				self:appendStmts(out, bseq)
			elseif t == ctx.cont or (ctx.cont2 and t == ctx.cont2 and t > e) then
				if not (b.endPc >= e and t == e) then
					table.insert(out, { t = "continue", pc = term.pc })
				end
			elseif t == e or (t > e and ctx.follows and ctx.follows[t] and (b.endPc >= e or self:allUnreachable(b.endPc, e))) then
				-- falls to the end of the region (or jumps exactly where the region's end leads; v15: also when only
				-- dead code -- e.g. an inlined function's implicit `return nil` -- lies in between, regress R037)
			elseif t > term.pc and t < e and self:allUnreachable(b.endPc, t) then
				-- jump over dead code left behind by the optimizer (e.g. inlined functions)
				pc = t
				continue
			elseif t > term.pc and t < e then
				self:unstructured(out, "unexpected jump to pc " .. t, term.pc)
			else
				local exitStmts = self:exitBlockStmts(t)
				if exitStmts then
					self:appendStmts(out, exitStmts)
				else
					self:unstructured(out, "unexpected jump to pc " .. t, term.pc)
				end
			end
			pc = b.endPc
		elseif op == OP.LOADB then
			if jumpTarget(term) ~= e then
				self:unstructured(out, "boolean jump", term.pc)
			end
			pc = b.endPc
		else
			pc = b.endPc
		end
	end
	return out
end

function Structurer:conditional(out, b, e, ctx)
	local p = self.p
	local ch = self:chain(b)
	if #ch.exits ~= 2 then
		ch = { nodes = { b }, exits = { b.term.pc + b.term.size, jumpTarget(b.term) }, ft = b.term.pc + b.term.size }
	end
	local ft = ch.ft
	-- chain followed by an empty jump block:  [conds][JUMP X][then...][X]
	local ftBlock = p.blockAt[ft]
	if isJumpOnly(ftBlock) and #ch.exits == 2 then
		local X = self:resolveTrivial(ft, nil)
		local nextPc = ftBlock.endPc
		-- only valid when the "then" part [nextPc, X) lies inside the region being structured
		if X <= e and ((ch.exits[1] == X and ch.exits[2] == nextPc) or (ch.exits[2] == X and ch.exits[1] == nextPc)) then
			ft = nextPc
		end
	end
	if not (ch.exits[1] == ft or ch.exits[2] == ft) then
		-- a fall-through block that only jumps to one of the exits is the same place as that exit
		local rf = self:resolveTrivial(ft, nil)
		if rf == ch.exits[1] or rf == ch.exits[2] then
			ft = rf
		else
			ch.keepFt = ft
		end
	end
	local other = ch.exits[1] == ft and ch.exits[2] or ch.exits[1]
	local s = b.term.pc
	-- both exits leave this region: one is a loop break/continue, the other is the end of the region
	do
		local function kind(x)
			if self:breakSeq(x, ctx) then
				return "break"
			elseif (x == ctx.cont or x == ctx.cont2) and x ~= e then
				return "continue"
			end
			return nil
		end
		if #ch.exits == 2 and other ~= nil and other ~= ft then
			local kf, ko = kind(ft), kind(other)
			if kf and (other == e or ko) then
				local thenB = kf == "break" and self:breakSeq(ft, ctx) or { { t = kf } }
				table.insert(out, { t = "if", cond = self:chainCond(ch, ft), thenB = thenB, pc = s, s = s, m = e, hoist = {} })
				if ko and other ~= e then
					self:appendStmts(out, ko == "break" and self:breakSeq(other, ctx) or { { t = ko } })
				end
				return e
			end
		end
	end
	if other == ft or other == nil then
		-- both outcomes continue at the same place: keep the condition for its side effects
		table.insert(out, { t = "if", cond = self:chainCond(ch, ft), thenB = {}, pc = s, s = s, m = ft, hoist = {} })
		return ft
	end
	local obseq = self:breakSeq(other, ctx)
	if obseq then
		table.insert(out, { t = "if", cond = self:chainCond(ch, other), thenB = obseq, pc = s, s = s, m = ft, hoist = {} })
		return ft
	end
	if other == ctx.cont or (ctx.cont2 and other == ctx.cont2 and other > e) then
		table.insert(out, { t = "if", cond = self:chainCond(ch, other), thenB = { { t = "continue" } }, pc = s, s = s, m = ft, hoist = {} })
		return ft
	end
	if other > ft and other <= e then
		local thenEnd, merge = other, other
		local lastBlock = self:blockEndingAt(other)
		local lastI = lastBlock and lastBlock.term
		-- the jump that skips the else-branch marks the if/else boundary even when it is unreachable
		-- (e.g. the then-branch ends in a loop whose exit was redirected past it)
		-- v15: also when the whole last block is dead code (an inlined function's implicit `return nil` path;
		-- regress R037): dead blocks are never printed, but their jump still marks the boundary
		if lastI and lastI.pc + lastI.size == other and (lastI.op == OP.JUMP or lastI.op == OP.JUMPX) then
			local x = jumpTarget(lastI)
			if x > other and x <= e and x ~= ctx.brk then
				thenEnd = lastI.pc
				merge = x
			elseif x > e and ctx.follows and ctx.follows[x] and x ~= ctx.brk and x ~= ctx.cont then
				-- the then-branch jumps to where the enclosing region continues: everything after this
				-- if (up to the end of the region) is effectively its else-branch
				thenEnd = lastI.pc
				merge = e
			end
		end
		local cond = self:chainCond(ch, ft)
		-- then-branch ending in a conditional jump past the else-region: duplicate the else part
		if merge == other and lastI and COND_JUMPS[lastI.op] and lastI.pc + lastI.size == other and self.reachable[lastBlock] then
			local x = jumpTarget(lastI)
			local dupSize = 0
			for q = other, x - 1 do
				if p.code[q] and not p.code[q].dead then
					dupSize += 1
				end
			end
			if x > other and x <= e and x ~= ctx.brk and x ~= ctx.cont and lastBlock.start >= ft
				and dupSize <= 24 and self.dupBudget >= dupSize then
				self.dupBudget -= dupSize
				local thenB = lastBlock.start > ft and self:range(ft, lastBlock.start, ctx) or {}
				self:appendStmts(thenB, lastBlock.stmts)
				table.insert(thenB, { t = "if", cond = self:chainCond({ nodes = { lastBlock } }, other),
					thenB = self:range(other, x, ctx), pc = lastI.pc, s = lastI.pc, m = x, hoist = {} })
				table.insert(out, { t = "if", cond = cond, thenB = thenB, elseB = self:range(other, x, ctx), pc = s,
					s = s, m = x, hoist = self:hoistInfo(s, x) })
				return x
			end
		end
		local follows = { [merge] = true }
		if merge == e and ctx.follows then
			for k in ctx.follows do
				follows[k] = true
			end
		end
		local subThen = { brk = ctx.brk, brk2 = ctx.brk2, cont = ctx.cont, cont2 = ctx.cont2, follows = follows, followsFor = thenEnd }
		if merge ~= other then
			subThen.elseStart, subThen.elseEnd, subThen.elseFor = other, merge, thenEnd
		end
		local sub = { brk = ctx.brk, brk2 = ctx.brk2, cont = ctx.cont, cont2 = ctx.cont2, follows = follows, followsFor = merge }
		local thenB = self:range(ft, thenEnd, subThen)
		local elseB = nil
		if merge ~= other then
			elseB = self:range(other, merge, sub)
		end
		table.insert(out, { t = "if", cond = cond, thenB = thenB, elseB = elseB, pc = s, s = s, m = merge,
			hoist = self:hoistInfo(s, merge) })
		return merge
	end
	if ctx.elseStart and other == ctx.elseStart and other >= e and ctx.elseFor == e then
		local size = 0
		for q = ctx.elseStart, ctx.elseEnd - 1 do
			if p.code[q] and not p.code[q].dead then
				size += 1
			end
		end
		if size <= 40 and self.dupBudget >= size then
			self.dupBudget -= size
			local copyCtx = { brk = ctx.brk, brk2 = ctx.brk2, cont = ctx.cont, cont2 = ctx.cont2 }
			local thenB = self:range(ft, e, ctx)
			local elseB = self:range(ctx.elseStart, ctx.elseEnd, copyCtx)
			table.insert(out, { t = "if", cond = self:chainCond(ch, ft), thenB = thenB, elseB = elseB, pc = s, s = s, m = e,
				hoist = self:hoistInfo(s, e) })
			return e
		end
	end
	if ctx.follows and ctx.follows[other] and other > e then
		-- early exit to where the enclosing construct continues: guard the rest of this region
		local rest
		if ft >= e then
			-- v11: the fall-through was resolved past this region (e.g. to the loop exit); range(ft, e) would be
			-- empty and silently drop a break/continue (regress R011)
			if self:breakSeq(ft, ctx) then
				rest = self:breakSeq(ft, ctx)
			elseif ft == ctx.cont or (ctx.cont2 and ft == ctx.cont2) then
				rest = { { t = "continue" } }
			elseif ft == e then
				rest = {}
			else
				self:unstructured(out, "conditional fall-through past region to " .. ft, s)
				return e
			end
		else
			rest = self:range(ft, e, ctx)
		end
		table.insert(out, { t = "if", cond = self:chainCond(ch, ft), thenB = rest, pc = s, s = s, m = e,
			hoist = self:hoistInfo(s, e) })
		return e
	end
	local exitStmts = self:exitBlockStmts(other)
	if exitStmts then
		table.insert(out, { t = "if", cond = self:chainCond(ch, other), thenB = table.clone(exitStmts), pc = s, s = s, m = ft, hoist = {} })
		return ft
	end
	-- v14: the fall-through is only a bare jump to ft and the other exit lies between it and ft:
	--   [conds] -> ft0: JUMP ft ; other: <code> ; ft
	-- (e.g. nested ifs whose innermost then-branch is empty). This is `if <reach other> then <other..ft> end`.
	-- v15: ft may also lie past the region when the region's end leads there (the if is the last statement of an
	-- enclosing branch whose end jumps on to ft): then the if ends at e (regress R036)
	local fend = ft
	if ft > e and ((ctx.follows and ctx.follows[ft]) or self:resolveTrivial(e, nil, true) == ft) then
		fend = e
	end
	if ch.ft and ch.ft ~= ft and other > ch.ft and other < fend and fend <= e then
		local ok = true
		for _, bb in p.blocks do
			if bb.start >= ch.ft and bb.start < other and self.reachable[bb]
				and not (isJumpOnly(bb) and self:resolveTrivial(bb.start, nil, true) == ft) then
				ok = false
			end
		end
		if ok then
			local follows = { [ft] = true, [fend] = true }
			local sub = { brk = ctx.brk, brk2 = ctx.brk2, cont = ctx.cont, cont2 = ctx.cont2, follows = follows, followsFor = fend }
			table.insert(out, { t = "if", cond = self:chainCond(ch, other), thenB = self:range(other, fend, sub), pc = s, s = s,
				m = fend, hoist = self:hoistInfo(s, fend) })
			return fend
		end
	end
	self:unstructured(out, "conditional jump to " .. other, s)
	return ft
end

-- v14: a repeat body can jump past the presumed start of the until-condition (cs) into the condition itself;
-- then cs's statements are conditional, not the end of the body. The condition starts at the furthest such
-- target (all blocks from there to L were already accepted as condition blocks by the caller's walk).
function Structurer:untilStart(h, cs, L)
	local far = nil
	for _, bb in self.p.blocks do
		if bb.start >= h.start and bb.start < cs.start and bb.term and self.reachable[bb] then
			local t = jumpTarget(bb.term)
			if t and t > cs.start and t <= L and (not far or t > far) then
				far = t
			end
		end
	end
	local nb = far and self.p.blockAt[far]
	return nb or cs
end

function Structurer:loop(out, h, L, e, ctx)
	local p = self.p
	local li = p.code[L]
	local exit = L + li.size
	local hoist = self:hoistInfo(h.start, exit)
	if COND_JUMPS[li.op] then
		-- repeat ... until <cond> with a conditional back jump
		local cs = p.blockOf[L]
		while #cs.stmts == 0 do
			local prev = self:blockEndingAt(cs.start)
			-- a condition block with statements can still start the until-chain (its statements end the body)
			if prev and prev.cond and prev.start >= h.start and (prev ~= h or #prev.stmts > 0) then
				local function okT(x)
					return x == h.start or x == exit or (x >= cs.start and x <= L)
				end
				if okT(jumpTarget(prev.term)) and okT(prev.term.pc + prev.term.size) then
					cs = prev
				else
					break
				end
			else
				break
			end
		end
		cs = self:untilStart(h, cs, L)
		local nodes = {}
		for _, bb in p.blocks do
			if bb.start >= cs.start and bb.start <= L then
				table.insert(nodes, bb)
			end
		end
		local cond = self:chainCond({ nodes = nodes, keepFt = exit }, exit)
		-- `continue` jumps straight to the until-condition; if the condition block also holds body statements,
		-- a jump to its start is not a continue (it must still run those statements)
		local body = cs.start > h.start and self:range(h.start, cs.start, { brk = exit, cont = #cs.stmts == 0 and cs.start or -1 }) or {}
		self:appendStmts(body, cs.stmts)
		self:checkRepeatContinue(body, cond, h.start, exit)
		table.insert(out, { t = "repeat", body = body, cond = cond, pc = h.start, s = h.start, m = exit, hoist = hoist,
			condClose = closeRegIn(p, cs.start, exit) })
		return exit
	end

	-- while <cond> do ... end
	-- the optimizer may send the exit straight to where the jump-only block after the loop leads
	local exitR = self:resolveTrivial(exit, nil)
	local brk2 = exitR ~= exit and exitR or nil
	if brk2 then
		-- every loop exit goes straight to exitR: the jump block at exit is unreachable, but the structured loop
		-- ends there, so it must still be printed (as break / continue / nothing)
		local xb = p.blockAt[exit]
		if xb then
			self.forceVisit = self.forceVisit or {}
			self.forceVisit[exit] = true
		end
	end
	-- v13e: the loop's exits may jump past its natural exit: over dead code (e.g. an inlined function's unreachable
	-- trailing return) and over straight-line "tail" blocks that only the loop reaches (a return value assigned on
	-- one exit path). Then the real continuation is after those blocks and each tail becomes part of the break
	-- that enters it (regress R030). Checked before the while-<cond> form: a header condition that exits
	-- into a tail is printed as `if cond then <tail> break end` inside `while true`.
	if not brk2 then
		local loopJumps = {}
		for _, bb in p.blocks do
			if bb.start >= h.start and bb.start <= L and bb.term then
				local jt = jumpTarget(bb.term)
				if jt then
					loopJumps[jt] = true
				end
			end
		end
		local x, guard = exit, 0
		local seen, cand = {}, {}
		while guard < 16 do
			guard += 1
			local xb = p.blockAt[x]
			-- stop at the first place the loop's exits actually jump to: that is the continuation
			if not xb or self.backSrc[x] or (x ~= exit and loopJumps[x]) then
				break
			end
			if not self.reachable[xb] then
				seen[xb] = true
				x = xb.endPc
				continue
			end
			local ok = xb.term == nil
			for _, pb in xb.preds do
				if not ((pb.start >= h.start and pb.start <= L) or seen[pb]) then
					ok = false
				end
			end
			if not ok then
				break
			end
			seen[xb] = true
			table.insert(cand, xb)
			x = xb.endPc
		end
		local jumped = x ~= exit and loopJumps[x] == true
		if jumped then
			local tails = {}
			for _, xb in cand do
				tails[xb.start] = xb
			end
			self.brkTails = self.brkTails or {}
			self.brkTails[x] = tails
			local hoist2 = self:hoistInfo(h.start, x)
			local body = self:range(h.start, L, { brk = x, cont = h.start, cont2 = self:latchOf(L, h.start) })
			table.insert(out, { t = "while", cond = K(true, "boolean"), body = body, pc = h.start, s = h.start, m = x, hoist = hoist2 })
			return x
		end
	end
	if self:isCondOnly(h) then
		local ch = self:chain(h)
		if #ch.exits == 2 then
			local ex1, ex2 = ch.exits[1], ch.exits[2]
			local function isExit(x)
				return x == exit or x == exitR
			end
			if (isExit(ex1) and ex2 == ch.ft) or (isExit(ex2) and ex1 == ch.ft) then
				ch.keepFt = ch.ft
				local cond = self:chainCond(ch, ch.ft)
				local body = self:range(ch.ft, L, { brk = exit, brk2 = brk2, cont = h.start, cont2 = self:latchOf(L, h.start) })
				table.insert(out, { t = "while", cond = cond, body = body, pc = h.start, s = h.start, m = exit, hoist = hoist })
				return exit
			end
		end
	end
	-- repeat-until whose condition exits forward and falls into the back jump
	local lb = p.blockOf[L]
	if lb.start == L then
		local prev = self:blockEndingAt(L)
		if prev and prev.start >= h.start and prev.cond and prev.term.pc + prev.term.size == L then
			local cs = prev
			local t0 = jumpTarget(prev.term)
			if t0 == L or t0 == exit or (t0 >= cs.start and t0 < L) then
				while #cs.stmts == 0 do
					local pp = self:blockEndingAt(cs.start)
					if pp and pp.start >= h.start and pp.cond and (pp ~= h or #pp.stmts > 0) then
						local t1, t2 = jumpTarget(pp.term), pp.term.pc + pp.term.size
						if (t1 == L or t1 == exit or (t1 >= cs.start and t1 < L)) and (t2 == L or t2 == exit or (t2 >= cs.start and t2 < L)) then
							cs = pp
						else
							break
						end
					else
						break
					end
				end
				cs = self:untilStart(h, cs, L)
				local nodes = {}
				local hasExit = false
				for _, bb in p.blocks do
					if bb.start >= cs.start and bb.start < L then
						table.insert(nodes, bb)
						if bb.term and jumpTarget(bb.term) == exit then
							hasExit = true
						end
					end
				end
				-- a jump from the body straight to the back-jump skips the until-condition: not a repeat loop
				local bypass = false
				for _, bb in p.blocks do
					if bb.start >= h.start and bb.start < cs.start and bb.term and jumpTarget(bb.term) == L then
						bypass = true
					end
				end
				if hasExit and not bypass and (cs ~= h or #cs.stmts > 0) then
					local cond = self:chainCond({ nodes = nodes, keepFt = exit }, exit)
					-- `continue` jumps straight to the until-condition; if the condition block also holds body statements,
		-- a jump to its start is not a continue (it must still run those statements)
		local body = cs.start > h.start and self:range(h.start, cs.start, { brk = exit, cont = #cs.stmts == 0 and cs.start or -1 }) or {}
					self:appendStmts(body, cs.stmts)
					self:checkRepeatContinue(body, cond, h.start, exit)
					table.insert(out, { t = "repeat", body = body, cond = cond, pc = h.start, s = h.start, m = exit, hoist = hoist,
						condClose = closeRegIn(p, cs.start, exit) })
					return exit
				end
			end
		end
	end
	local body = self:range(h.start, L, { brk = exit, brk2 = brk2, cont = h.start, cont2 = self:latchOf(L, h.start) })
	table.insert(out, { t = "while", cond = K(true, "boolean"), body = body, pc = h.start, s = h.start, m = exit, hoist = hoist })
	return exit
end


----------------------------------------------------------------------------------------------------
-- Naming
----------------------------------------------------------------------------------------------------
local RESERVED = {}
for _, k in { "and", "break", "do", "else", "elseif", "end", "false", "for", "function", "if", "in", "local",
	"nil", "not", "or", "repeat", "return", "then", "true", "until", "while" } do
	RESERVED[k] = true
end
-- names we never pick for new locals (contextual keywords / confusing)
local AVOID = { continue = true, export = true, type = true, typeof = true, self = true }

local function isIdent(s)
	return type(s) == "string" and string.match(s, "^[%a_][%w_]*$") ~= nil and not RESERVED[s]
end

local function sanitize(name)
	if type(name) ~= "string" then
		return nil
	end
	name = string.gsub(name, "[^%w_]", "_")
	name = string.gsub(name, "_+", "_")
	if name == "" or name == "_" then
		return nil
	end
	if string.match(name, "^%d") then
		name = "_" .. name
	end
	if #name > 40 then
		name = string.sub(name, 1, 40)
	end
	return name
end

local function lowerFirst(s)
	return (string.gsub(s, "^%u", string.lower))
end

local function singular(s)
	if not s then
		return nil
	end
	local lower = string.lower(s)
	if lower == "children" then
		return string.sub(s, 1, -4)
	elseif lower == "descendants" then
		return "descendant"
	elseif string.match(s, "ies$") then
		return string.sub(s, 1, -4) .. "y"
	elseif string.match(s, "sses$") or string.match(s, "xes$") then
		return string.sub(s, 1, -3)
	elseif string.match(s, "[^s]s$") then
		return string.sub(s, 1, -2)
	end
	return nil
end

local SERVICE_LIKE = { GetService = true, FindService = true, FindFirstChild = true, WaitForChild = true,
	FindFirstChildOfClass = true, FindFirstChildWhichIsA = true, FindFirstAncestor = true,
	FindFirstAncestorOfClass = true, FindFirstAncestorWhichIsA = true }

local function inferName(e, fctx)
	if not e then
		return nil
	end
	local t = e.t
	if t == "call" then
		local a1 = e.args[1]
		local strArg = a1 and a1.t == "k" and a1.kind == "string" and a1.v or nil
		if e.method then
			if SERVICE_LIKE[e.method] and strArg then
				return sanitize(strArg)
			end
			if e.method == "GetAttribute" and strArg then
				return sanitize(lowerFirst(strArg))
			end
			if e.method == "Clone" then
				local n = inferName(e.obj, fctx)
				return n and sanitize(lowerFirst(n) .. "Clone") or "clone"
			end
			local rest = string.match(e.method, "^[gG]et(%u%w*)$")
			if rest then
				return sanitize(lowerFirst(rest))
			end
			if e.method == "Connect" or e.method == "Once" or e.method == "ConnectParallel" then
				return "connection"
			end
			return nil
		end
		local fn = e.fn
		if fn.t == "global" and fn.name == "require" and a1 then
			return inferName(a1, fctx)
		end
		if fn.t == "index" and fn.key.t == "k" and fn.key.v == "new" and fn.obj.t == "global" then
			if fn.obj.name == "Instance" and strArg then
				return sanitize(lowerFirst(strArg))
			end
			return sanitize(lowerFirst(fn.obj.name))
		end
		local fname = fn.t == "global" and fn.name or (fn.t == "index" and fn.key.t == "k" and fn.key.v)
		if type(fname) == "string" then
			local rest = string.match(fname, "^[gG]et(%u%w*)$")
			if rest then
				return sanitize(lowerFirst(rest))
			end
		end
		return nil
	elseif t == "index" then
		if e.key.t == "k" and e.key.kind == "string" then
			return sanitize(e.key.v)
		end
	elseif t == "global" then
		return sanitize(e.name)
	elseif t == "table" then
		return "tbl"
	elseif t == "k" and e.kind == "string" then
		return "str"
	end
	return nil
end

----------------------------------------------------------------------------------------------------
-- Function printing context (scopes, names)
----------------------------------------------------------------------------------------------------
local FuncCtx = {}
FuncCtx.__index = FuncCtx

function FuncCtx.new(printer, p, parent, upNames)
	local self = setmetatable({}, FuncCtx)
	self.printer = printer
	self.p = p
	self.parent = parent
	self.upNames = upNames or {}
	self.scopes = {}
	self.counts = {}
	self.indent = 0
	return self
end

function FuncCtx:isTaken(name)
	if name == "_" then
		return false
	end
	if not isIdent(name) or AVOID[name] then
		return true
	end
	if self.printer.globals[name] then
		return true
	end
	local c = self
	while c do
		if (c.counts[name] or 0) > 0 then
			return true
		end
		-- upNames never change after the context is created: look them up in a set
		local set = c.upSet
		if not set then
			set = {}
			for _, u in c.upNames do
				set[u] = true
			end
			c.upSet = set
		end
		if set[name] then
			return true
		end
		c = c.parent
	end
	return false
end

function FuncCtx:uniqueName(base, numbered)
	-- v15: sanitize() maps "_" to nil; unused variables must keep "_" (for _, v in ipairs(t))
	if base == "_" then
		return "_"
	end
	base = sanitize(base) or "v"
	if not numbered and not self:isTaken(base) then
		return base
	end
	local start = numbered and 1 or 2
	-- separate hints for the two start points (numbered: from 1, plain: from 2), each "all lower ones are taken"
	local all = self.nameHint
	if not all then
		all = { {}, {} }
		self.nameHint = all
	end
	local hints = all[start]
	local n = hints[base]
	if not n or n < start then
		n = start
	end
	while self:isTaken(base .. n) do
		n += 1
	end
	hints[base] = n
	return base .. n
end

function FuncCtx:pushScope()
	table.insert(self.scopes, { vars = {}, names = {} })
end

function FuncCtx:popScope()
	local s = table.remove(self.scopes)
	local all = self.nameHint
	for _, name in s.names do
		local c = self.counts[name] - 1
		self.counts[name] = c
		if c == 0 and all then
			-- the name is free again: every base it can be built from (base .. number) must restart below it
			for _, hints in all do
				for b, h in hints do
					if #name > #b and string.sub(name, 1, #b) == b then
						local num = string.sub(name, #b + 1)
						if string.match(num, "^%d+$") then
							local v = tonumber(num)
							if v < h then
								hints[b] = v
							end
						end
					end
				end
			end
		end
	end
end

function FuncCtx:declare(r, name)
	local s = self.scopes[#self.scopes]
	local var = { name = name, r = r, declSeq = self.seq or 0 }
	s.vars[r] = var
	s.list = s.list or {}
	table.insert(s.list, var)
	if name ~= "_" then
		table.insert(s.names, name)
		self.counts[name] = (self.counts[name] or 0) + 1
	end
	return var
end

function FuncCtx:lookup(r)
	for n = #self.scopes, 1, -1 do
		local v = self.scopes[n].vars[r]
		if v then
			return v
		end
	end
	return nil
end

function FuncCtx:activeVar(r)
	local v = self:lookup(r)
	if v and not v.dead and not v.capturedVal then
		return v
	end
	return nil
end

-- v11: with debug info, does a *different* local for register r start right after the write at pc?
-- Then the write initialises that new local; reusing an older variable of the same register would merge two
-- locals (wrong when the new one is captured per loop iteration: regress R008).
function FuncCtx:freshDebugLocal(r, pc, var)
	local p = self.p
	-- the dispatch fallback binds one long-lived variable per register on purpose: never split there
	if self.dispatch or not (p.locvars and pc and var) then
		return false
	end
	local ins = p.code[pc]
	local nextPc = pc + (ins and ins.size or 1)
	-- v12: several debug locals can start at the same pc (inlined parameters); fresh only if none of them is the
	-- variable already bound to the register (regress R021)
	local starts, matches = false, false
	for _, lv in locvarsOf(p, r) do
		if lv.startpc == nextPc then
			local nm = sanitize(lv.name)
			if nm then
				starts = true
				if string.sub(var.name, 1, #nm) == nm then
					matches = true
				end
			end
		end
	end
	return starts and not matches
end

-- debug-info name for a local in register r that becomes live after pc
function FuncCtx:debugName(r, pc, maxPc)
	pc = pc or -1
	local p = self.p
	if not p.locvars then
		return nil
	end
	local best = nil
	for _, lv in locvarsOf(p, r) do
		if lv.startpc > pc and (not maxPc or lv.startpc <= maxPc) then
			if not best or lv.startpc < best.startpc then
				best = lv
			end
		end
	end
	return best and sanitize(best.name)
end

----------------------------------------------------------------------------------------------------
-- Printer
----------------------------------------------------------------------------------------------------
local REJOIN_CTORS, MENTIONS_REG -- set once the rejoin pass is defined (driver section)
local encodedHashSize -- defined in the driver section
local Printer = {}
Printer.__index = Printer

local PREC = { ["or"] = 1, ["and"] = 2, ["<"] = 3, [">"] = 3, ["<="] = 3, [">="] = 3, ["~="] = 3, ["=="] = 3,
	[".."] = 4, ["+"] = 5, ["-"] = 5, ["*"] = 6, ["/"] = 6, ["//"] = 6, ["%"] = 6, ["^"] = 8 }
local RIGHT = { [".."] = true, ["^"] = true }
local FLIP = { ["<"] = ">", ["<="] = ">=" }
local COMPOUND = { ["+"] = true, ["-"] = true, ["*"] = true, ["/"] = true, ["//"] = true, ["%"] = true,
	["^"] = true, [".."] = true }

-- builtins known to return exactly one value (no truncating parentheses needed)
local SINGLE_RESULT = {}
for _, n in { "tostring", "tonumber", "type", "typeof", "rawget", "rawlen", "rawequal", "setmetatable", "getmetatable",
	"math.abs", "math.ceil", "math.floor", "math.max", "math.min", "math.sqrt", "math.clamp", "math.sign", "math.round",
	"math.random", "math.sin", "math.cos", "math.tan", "math.exp", "math.log", "math.pow", "math.noise", "math.fmod",
	"string.format", "string.len", "string.lower", "string.upper", "string.rep", "string.reverse", "string.sub",
	"string.char", "table.concat", "table.create", "table.clone", "table.find", "table.pack", "table.freeze",
	"Instance.new", "Vector3.new", "Vector2.new", "CFrame.new", "Color3.new", "Color3.fromRGB", "UDim2.new",
	"UDim2.fromScale", "UDim2.fromOffset", "UDim.new", "TweenInfo.new", "BrickColor.new", "vector.create",
	"buffer.create", "bit32.band", "bit32.bor", "bit32.bxor", "bit32.lshift", "bit32.rshift" } do
	SINGLE_RESULT[n] = true
end
local function isSingleResultCall(e)
	if e.t ~= "call" or e.method then
		return false
	end
	local f = e.fn
	if f.t == "global" and f.import then
		return SINGLE_RESULT[f.name] == true
	elseif f.t == "index" and f.import and f.obj.t == "global" and f.key.t == "k" then
		return SINGLE_RESULT[f.obj.name .. "." .. tostring(f.key.v)] == true
	end
	return false
end

function Printer.new(chunk, options)
	return setmetatable({ chunk = chunk, options = options, globals = {}, errors = 0 }, Printer)
end

-- `str`:format(...) built only from %* placeholders -> interpolated string
function Printer:interp(e, fctx)
	if not (e.method == "format" and e.obj.t == "k" and e.obj.kind == "string") then
		return nil
	end
	local fmt = e.obj.v
	local parts, lit = {}, {}
	local argi, pos = 0, 1
	while pos <= #fmt do
		local ch = string.sub(fmt, pos, pos)
		if ch == "%" then
			local nx = string.sub(fmt, pos + 1, pos + 1)
			if nx == "%" then
				table.insert(lit, "%")
				pos += 2
			elseif nx == "*" then
				argi += 1
				local a = e.args[argi]
				if not a or (a.multret and argi == #e.args) then
					return nil
				end
				table.insert(parts, { lit = table.concat(lit) })
				lit = {}
				table.insert(parts, { arg = a })
				pos += 2
			else
				return nil
			end
		else
			table.insert(lit, ch)
			pos += 1
		end
	end
	if argi ~= #e.args or argi == 0 then
		return nil
	end
	table.insert(parts, { lit = table.concat(lit) })
	local out = {}
	for _, part in parts do
		if part.lit then
			local s = string.sub(fmtString(part.lit), 2, -2)
			s = string.gsub(s, '\\"', '"')
			s = string.gsub(s, "`", "\\`")
			s = string.gsub(s, "{", "\\{")
			table.insert(out, s)
		else
			local s = self:expr(part.arg, fctx, 0)
			if string.sub(s, 1, 1) == "{" then
				s = "(" .. s .. ")"
			end
			table.insert(out, "{" .. s .. "}")
		end
	end
	return "`" .. table.concat(out) .. "`"
end

-- expression usable as a prefix (call target / indexed object)
function Printer:prefix(e, fctx)
	local t = e.t
	local s = self:expr(e, fctx, 0)
	if (t == "reg" or t == "global" or t == "upval" or t == "index" or t == "call") and string.sub(s, 1, 1) ~= "`" then
		return s
	end
	return "(" .. s .. ")"
end

function Printer:exprList(list, fctx)
	local out = {}
	for n, e in list do
		local s = self:expr(e, fctx, 0)
		if n == #list and (e.t == "call" or e.t == "vararg") and not e.multret and not isSingleResultCall(e) then
			s = "(" .. s .. ")"
		end
		out[n] = s
	end
	return table.concat(out, ", ")
end

function Printer:expr(e, fctx, ctxPrec)
	ctxPrec = ctxPrec or 0
	local t = e.t
	if t == "k" then
		local kind = e.kind
		if kind == "nil" then
			return "nil"
		elseif kind == "boolean" then
			return tostring(e.v)
		elseif kind == "number" then
			local s = fmtNumber(e.v)
			if (string.sub(s, 1, 1) == "-" and ctxPrec >= 7) or (s == "0/0" and ctxPrec > 0) then
				return "(" .. s .. ")"
			end
			return s
		elseif kind == "string" then
			return fmtString(e.v)
		elseif kind == "vector" then
			local v = e.v
			return ("%s(%s, %s, %s)"):format(self.options.vectorCtor or "Vector3.new", fmtNumber(v[1]), fmtNumber(v[2]), fmtNumber(v[3]))
		elseif kind == "integer" then
			-- 64-bit integer constant: printed as a number, flagged because the source type may differ
			self.errors += 1
			local s = string.format("%.0f", e.v) .. " --[[int64" .. (e.exact and "" or ", rounded") .. "]]"
			if string.sub(s, 1, 1) == "-" and ctxPrec >= 7 then
				return "(" .. s .. ")"
			end
			return s
		end
		return "nil"
	elseif t == "reg" then
		local v = fctx:lookup(e.r)
		if v then
			v.lastUse = fctx.seq -- v13b: name printed (scope wrapping)
			return v.name
		end
		self.errors += 1
		return "__R" .. e.r
	elseif t == "global" then
		if isIdent(e.name) then
			return e.name
		end
		return "_G[" .. fmtString(e.name) .. "]"
	elseif t == "upval" then
		return fctx.upNames[e.i] or ("__up" .. e.i)
	elseif t == "index" then
		local key = e.key
		local obj = self:prefix(e.obj, fctx)
		if key.t == "k" and key.kind == "string" and isIdent(key.v) then
			return obj .. "." .. key.v
		end
		return obj .. "[" .. self:expr(key, fctx, 0) .. "]"
	elseif t == "call" then
		if e.method then
			local s = self:interp(e, fctx)
			if s then
				return s
			end
			local obj = self:prefix(e.obj, fctx)
			if isIdent(e.method) then
				return obj .. ":" .. e.method .. "(" .. self:exprList(e.args, fctx) .. ")"
			end
			self.errors += 1
			return obj .. "[" .. fmtString(e.method) .. "](--[[self]] " .. self:exprList(e.args, fctx) .. ")"
		end
		return self:prefix(e.fn, fctx) .. "(" .. self:exprList(e.args, fctx) .. ")"
	elseif t == "vararg" then
		return "..."
	elseif t == "rawcall" then
		return e.code .. "(" .. self:exprList(e.args, fctx) .. ")"
	elseif t == "bin" then
		local op, l, r = e.op, e.l, e.r
		if FLIP[op] and l.t == "k" and r.t ~= "k" then
			op = FLIP[op]
			l, r = r, l
		end
		local prec = PREC[op]
		local ls, rs
		if RIGHT[op] then
			ls = self:expr(l, fctx, prec + 1)
			rs = self:expr(r, fctx, prec)
		else
			ls = self:expr(l, fctx, prec)
			rs = self:expr(r, fctx, prec + 1)
		end
		-- if-expressions swallow everything to their right: parenthesize as operands
		if l.t == "ife" then
			ls = "(" .. self:expr(l, fctx, 0) .. ")"
		end
		local s = ls .. " " .. op .. " " .. rs
		if prec < ctxPrec then
			return "(" .. s .. ")"
		end
		return s
	elseif t == "un" then
		local inner = self:expr(e.e, fctx, 7)
		if e.e.t == "ife" then
			inner = "(" .. self:expr(e.e, fctx, 0) .. ")"
		end
		local s
		if e.op == "not" then
			s = "not " .. inner
		elseif e.op == "-" then
			if string.sub(inner, 1, 1) == "-" then
				inner = "(" .. inner .. ")"
			end
			s = "-" .. inner
		else
			s = "#" .. inner
		end
		if 7 < ctxPrec then
			return "(" .. s .. ")"
		end
		return s
	elseif t == "ife" then
		local parts = { "if " .. self:expr(e.c, fctx, 0) .. " then " .. self:expr(e.a, fctx, 0) }
		local b = e.b
		while b.t == "ife" do
			table.insert(parts, " elseif " .. self:expr(b.c, fctx, 0) .. " then " .. self:expr(b.a, fctx, 0))
			b = b.b
		end
		table.insert(parts, " else " .. self:expr(b, fctx, 0))
		local s = table.concat(parts)
		if ctxPrec > 0 then
			return "(" .. s .. ")"
		end
		return s
	elseif t == "table" then
		-- v11: a NEWTABLE whose positional entries were split off (cut by a basic block, dispatch fallback, ...)
		-- keeps its original array-part size via trailing nil entries; the split-off stores write absolute
		-- indices afterwards, so contents are unchanged but #t with holes matches (regress R010 forced)
		local pad = 0
		-- v12: integer constant keys interact with the compiler's array prediction (O-level dependent) and a padded
		-- positional nil could overwrite them: no padding then (regress R016)
		local intKeys = false
		for _, it in e.items do
			if not it.positional and it.k and it.k.t == "k" and it.k.kind == "number" then
				intKeys = true
			end
		end
		if e.ntAux and e.ntAux > 0 and not intKeys then
			local np, multret = 0, false
			for _, it in e.items do
				if it.positional then
					np += 1
					if it.v.multret then
						multret = true
					end
				end
			end
			if not multret and np < e.ntAux then
				pad = e.ntAux - np
			end
		end
		-- v12: same for the hash part: nil-valued keyed entries reserve the declared hash size without creating
		-- keys, so later keyed stores do not trigger a rehash that would shrink the array part (regress R013)
		local hpad = 0
		if e.ntB and e.ntB > 0 and not intKeys then
			local nh = 0
			for _, it in e.items do
				if not it.positional then
					nh += 1
				end
			end
			if encodedHashSize(nh) < e.ntB then
				local target = e.ntB == 1 and 1 or (2 ^ (e.ntB - 2) + 1)
				hpad = math.max(0, target - nh)
			end
		end
		-- v12o: padding is only ever needed for items that were split off into later stores, at most one per
		-- instruction; a larger request comes from corrupt NEWTABLE operands and must not blow up memory
		-- (robust regression RB001: aux = 2^30 -> a billion nils)
		do
			local limit = (fctx.p and fctx.p.sizecode) or 0
			if pad > limit then
				pad = 0
			end
			if hpad > limit then
				hpad = 0
			end
		end
		if #e.items == 0 and pad == 0 and hpad == 0 then
			return "{}"
		end
		local out = {}
		for n, it in e.items do
			local vs = self:expr(it.v, fctx, 0)
			if it.positional then
				if n == #e.items and (it.v.t == "call" or it.v.t == "vararg") and not it.v.multret and not isSingleResultCall(it.v) then
					vs = "(" .. vs .. ")"
				end
				table.insert(out, vs)
			elseif it.k.t == "k" and it.k.kind == "string" and isIdent(it.k.v) then
				table.insert(out, it.k.v .. " = " .. vs)
			else
				table.insert(out, "[" .. self:expr(it.k, fctx, 0) .. "] = " .. vs)
			end
		end
		for _ = 1, pad do
			table.insert(out, "nil")
		end
		for _ = 1, hpad do
			table.insert(out, "_ = nil")
		end
		local flat = "{" .. table.concat(out, ", ") .. "}"
		if #flat <= 100 and not string.find(flat, "\n") then
			return flat
		end
		if string.find(flat, "\n") and not e.reindented then
			fctx.indent += 1
			local copy = table.clone(e)
			copy.reindented = true
			local s2 = self:expr(copy, fctx, ctxPrec)
			fctx.indent -= 1
			return s2
		end
		local base = e.reindented and fctx.indent - 1 or fctx.indent
		local ind = string.rep("\t", base + 1)
		return "{\n" .. ind .. table.concat(out, ",\n" .. ind) .. "\n" .. string.rep("\t", base) .. "}"
	elseif t == "closure" then
		return self:closure(e, fctx, nil)
	elseif t == "method" then
		return self:prefix(e.obj, fctx) .. "." .. e.name
	elseif t == "self" or t == "groupcont" then
		return ""
	elseif t == "iife" then
		-- statements that ran between two constructor entries (inlined call), kept in place
		local lines = {}
		fctx.indent += 1
		for _, st in e.stmts do
			self:stmt(st, fctx, lines, false)
		end
		self:line(lines, fctx, "return " .. self:exprList({ e.value }, fctx))
		fctx.indent -= 1
		return "(function()\n" .. table.concat(lines, "\n") .. "\n" .. string.rep("\t", fctx.indent) .. "end)()"
	end
	self.errors += 1
	return "--[[?" .. tostring(t) .. "]]nil"
end

function Printer:capNames(e, fctx)
	local names = {}
	for n, c in e.caps do
		if c.kind == "reg" then
			local v = fctx:lookup(c.r)
			if v then
				v.lastUse = fctx.seq
				names[n - 1] = v.name
				if not c.ref then
					-- captured by value => never reassigned in source; a later write is a new local
					v.capturedVal = true
				end
			else
				names[n - 1] = "__R" .. c.r
				self.errors += 1
			end
		else
			names[n - 1] = fctx.upNames[c.i] or ("__up" .. c.i)
		end
	end
	return names
end

-- print a closure; header = nil (anonymous) | "local function x" | "function a.b"
function Printer:closure(e, fctx, header, selfMethod)
	local p = self.chunk.protos[e.proto]
	local upNames = self:capNames(e, fctx)
	local child = FuncCtx.new(self, p, fctx, upNames)
	child.indent = fctx.indent + 1
	child:pushScope()
	local params = {}
	for r = 0, p.numparams - 1 do
		local name
		if r == 0 and selfMethod then
			name = "self"
		else
			name = child:uniqueName(child:debugName(r, -1, 0) or ("arg" .. (r + 1)))
		end
		child:declare(r, name)
		table.insert(params, name)
	end
	if selfMethod then
		table.remove(params, 1)
	end
	if p.isvararg then
		table.insert(params, "...")
	end
	local body = self:functionBody(p, child)
	child:popScope()
	local head = (header or "function") .. "(" .. table.concat(params, ", ") .. ")"
	if body == "" then
		return head .. " end"
	end
	return head .. "\n" .. body .. string.rep("\t", fctx.indent) .. "end"
end

function Printer:functionBody(p, fctx)
	if p.failed then
		self.errors += 1
		local ind = string.rep("\t", fctx.indent)
		local lines = { ind .. "-- decompilation failed: " .. tostring(p.failed) }
		local dis = {}
		disassembleProto(self.chunk, p, dis)
		for _, l in dis do
			table.insert(lines, ind .. "-- " .. l)
		end
		table.insert(lines, ind .. "error(\"function could not be decompiled\")")
		return table.concat(lines, "\n") .. "\n"
	end
	local stmts = p.ast
	local last = stmts[#stmts]
	if last and last.t == "return" and #last.values == 0 then
		stmts = table.clone(stmts)
		table.remove(stmts)
	end
	local out = {}
	self:block(stmts, fctx, out, true)
	if #out == 0 then
		return ""
	end
	return table.concat(out, "\n") .. "\n"
end

function Printer:line(out, fctx, s)
	table.insert(out, string.rep("\t", fctx.indent) .. s)
end

-- v13b: Luau allows at most 200 active locals per function. The structurer does not recover the source's
-- do ... end scopes, so a long block can declare more. When one scope declares more than WRAP_LIMIT locals,
-- groups of statements whose locals are never referenced after the group are wrapped in do ... end
-- (behaviour-neutral: every name is still visible wherever it is used). Smaller blocks are printed unchanged.
local WRAP_LIMIT, WRAP_CHUNK = 120, 80
function Printer:block(stmts, fctx, out, noScope, beforePop)
	if not noScope then
		fctx:pushScope()
	end
	local sc = fctx.scopes[#fctx.scopes]
	sc.list = sc.list or {}
	local list0 = #sc.list
	local lineAt, seqAt = {}, {}
	for n, s in stmts do
		lineAt[n], seqAt[n] = #out, fctx.seq or 0
		-- a close right before an exit only ends the variables on that exit path
		local nx = s.t == "close" and stmts[n + 1]
		if not (nx and (nx.t == "return" or nx.t == "break" or nx.t == "continue")) then
			self:stmt(s, fctx, out, n == #stmts)
		end
	end
	lineAt[#stmts + 1], seqAt[#stmts + 1] = #out, fctx.seq or 0
	-- uses from here on (e.g. a repeat's until-condition in beforePop) count as "after the block"
	fctx.seq = (fctx.seq or 0) + 1
	if beforePop then
		beforePop()
	end
	if #sc.list - list0 > WRAP_LIMIT then
		self:wrapScopes(#stmts, fctx, out, sc, list0, lineAt, seqAt)
	end
	if not noScope then
		fctx:popScope()
	end
end

function Printer:wrapScopes(N, fctx, out, sc, list0, lineAt, seqAt)
	-- statement n covers sequence numbers (seqAt[n], seqAt[n + 1]]; anything later is "after the block" (N + 1)
	local function stmtOf(q)
		if q > seqAt[N + 1] then
			return N + 1
		end
		local lo, hi = 1, N
		while lo < hi do
			local mid = (lo + hi) // 2
			if seqAt[mid + 1] < q then
				lo = mid + 1
			else
				hi = mid
			end
		end
		return lo
	end
	local reach, decls = {}, {}
	for k = list0 + 1, #sc.list do
		local v = sc.list[k]
		local d = stmtOf(v.declSeq)
		local u = math.max(d, stmtOf(v.lastUse or v.declSeq))
		reach[d] = math.max(reach[d] or d, u)
		decls[d] = (decls[d] or 0) + 1
	end
	local wraps = {}
	local ca, cb, cc = nil, nil, 0
	local function flush()
		if ca and cc > 0 then
			table.insert(wraps, { ca, cb })
		end
		ca, cb, cc = nil, nil, 0
	end
	local n = 1
	while n <= N do
		-- smallest group starting at n that contains every use of the locals declared inside it
		local b, cnt, m = n, 0, n
		while m <= b and b <= N do
			cnt += decls[m] or 0
			if (reach[m] or m) > b then
				b = reach[m]
			end
			m += 1
		end
		if b > N or cnt > WRAP_CHUNK then
			-- not closable (or too large to help): statement n stays at this level, later groups may still wrap
			flush()
			n += 1
		else
			if cc > 0 and cc + cnt > WRAP_CHUNK then
				flush()
			end
			ca = ca or n
			cb = b
			cc += cnt
			n = b + 1
		end
	end
	flush()
	-- safety net: drop a wrap if any name declared in it still appears in this block's later output
	local names = {}
	for k = list0 + 1, #sc.list do
		local v = sc.list[k]
		local d = stmtOf(v.declSeq)
		names[d] = names[d] or {}
		names[d][v.name] = true
	end
	local kept = {}
	for _, w in wraps do
		local set, any = {}, false
		for m = w[1], w[2] do
			for nm in names[m] or {} do
				set[nm] = true
				any = true
			end
		end
		local ok = true
		if any then
			for k = lineAt[w[2] + 1] + 1, #out do
				for tok in string.gmatch(out[k], "[%a_][%w_]*") do
					if set[tok] then
						ok = false
						break
					end
				end
				if not ok then
					break
				end
			end
		end
		if ok then
			table.insert(kept, w)
		end
	end
	wraps = kept
	local ind = string.rep("\t", fctx.indent)
	for w = #wraps, 1, -1 do
		local a, b = wraps[w][1], wraps[w][2]
		local first, last = lineAt[a] + 1, lineAt[b + 1]
		if last >= first then
			for k = first, last do
				out[k] = "\t" .. string.gsub(out[k], "\n", "\n\t")
			end
			table.insert(out, last + 1, ind .. "end")
			table.insert(out, first, ind .. "do")
		end
	end
end

function Printer:nested(stmts, fctx, out, beforePop)
	fctx.indent += 1
	self:block(stmts, fctx, out, false, beforePop)
	fctx.indent -= 1
end

function Printer:hoist(s, fctx, out)
	if not s.hoist then
		return
	end
	local names = {}
	for _, h in s.hoist do
		if not fctx:activeVar(h.r) then
			local name = fctx:debugName(h.r, h.pc - 1)
			name = fctx:uniqueName(name or "v", name == nil)
			fctx:declare(h.r, name)
			table.insert(names, name)
		end
	end
	if #names > 0 then
		self:line(out, fctx, "local " .. table.concat(names, ", "))
	end
end

-- A loop body that closes upvalues (CLOSEUPVALS r) creates fresh locals in registers >= r on every iteration.
-- Any older variable still mapped to those registers is dead at loop entry (Luau places body locals above all
-- live outer locals), so the body must declare new locals instead of reusing it.
function Printer:freshLoopRegs(body, fctx, extraMin, s0, m0)
	-- v12: a register that the loop writes and closures capture BY VALUE holds a fresh local every iteration
	-- (Luau only captures by value when the local is never reassigned): no outer variable may be reused for it,
	-- even without a CLOSEUPVALS (regress R015)
	if s0 and m0 and fctx.p.insns then
		local capV, wr = {}, {}
		for _, i in fctx.p.insns do
			if i.pc >= s0 and i.pc < m0 and not i.dead then
				if i.op == OP.CAPTURE and i.a == 0 then
					capV[i.b] = true
				end
				for _, w in i.writes do
					wr[w] = true
				end
			end
		end
		for r in capV do
			if wr[r] then
				for n = #fctx.scopes, 1, -1 do
					local v = fctx.scopes[n].vars[r]
					if v then
						v.dead = true
					end
				end
			end
		end
	end
	local minR = extraMin
	-- closes at the top level of the body and inside if-branches mark per-iteration locals; a close right before
	-- `return` is skipped (a return closes captured locals of the whole function, also ones outside the loop)
	local function scan(list)
		for n, st in list do
			if st.t == "close" then
				local nx = list[n + 1]
				if not (nx and nx.t == "return") then
					minR = minR and math.min(minR, st.r) or st.r
				end
			elseif st.t == "if" then
				scan(st.thenB)
				if st.elseB then
					scan(st.elseB)
				end
			end
		end
	end
	scan(body)
	if not minR then
		return
	end
	for n = #fctx.scopes, 1, -1 do
		for r, v in fctx.scopes[n].vars do
			if r >= minR then
				v.dead = true
			end
		end
	end
end

function Printer:isFuncPath(e)
	if e.t == "global" then
		return isIdent(e.name)
	elseif e.t == "index" then
		return e.key.t == "k" and e.key.kind == "string" and isIdent(e.key.v) and (e.obj.t == "reg" or self:isFuncPath(e.obj))
	end
	return false
end

-- statements may not start with '(' (ambiguous with the previous line)
local function guardLine(s)
	local c = string.sub(s, 1, 1)
	if c == "(" or c == "`" or c == '"' or c == "{" then
		return "do " .. s .. " end"
	end
	return s
end

function Printer:stmt(s, fctx, out, isLast)
	fctx.seq = (fctx.seq or 0) + 1
	local t = s.t
	if t == "assign" then
		self:assign(s, fctx, out)
	elseif t == "callstmt" then
		local str = self:expr(s.call, fctx, 0)
		if string.sub(str, 1, 1) == "`" then
			str = "local _ = " .. str
		end
		self:line(out, fctx, guardLine(str))
	elseif t == "return" then
		local str = #s.values > 0 and ("return " .. self:exprList(s.values, fctx)) or "return"
		self:line(out, fctx, isLast and str or ("do " .. str .. " end"))
	elseif t == "break" or t == "continue" then
		self:line(out, fctx, isLast and t or ("do " .. t .. " end"))
	elseif t == "rebox" then
		self:line(out, fctx, s.box .. " = {v = " .. s.box .. ".v}")
	elseif t == "comment" then
		self.errors += 1
		self:line(out, fctx, "-- " .. s.text)
	elseif t == "close" then
		-- CLOSEUPVALS: locals >= r go out of scope (logged so sibling if-branches can undo it)
		fctx.closeLog = fctx.closeLog or {}
		for n = #fctx.scopes, 1, -1 do
			for r, v in fctx.scopes[n].vars do
				if r >= s.r then
					if not v.dead then
						table.insert(fctx.closeLog, v)
					end
					v.dead = true
				end
			end
		end
	elseif t == "if" then
		self:hoist(s, fctx, out)
		-- closes in one branch must not affect its sibling branches; after the if they all apply
		fctx.closeLog = fctx.closeLog or {}
		local log = fctx.closeLog
		local mark = #log
		local ended = {}
		local function undoBranch()
			for k = #log, mark + 1, -1 do
				local v = log[k]
				v.dead = false
				table.insert(ended, v)
				log[k] = nil
			end
		end
		self:line(out, fctx, "if " .. self:expr(s.cond, fctx, 0) .. " then")
		self:nested(s.thenB, fctx, out)
		undoBranch()
		local elseB = s.elseB
		while elseB and #elseB == 1 and elseB[1].t == "if" and #(elseB[1].hoist or {}) == 0 do
			local e2 = elseB[1]
			self:line(out, fctx, "elseif " .. self:expr(e2.cond, fctx, 0) .. " then")
			self:nested(e2.thenB, fctx, out)
			undoBranch()
			elseB = e2.elseB
		end
		if elseB and #elseB > 0 then
			self:line(out, fctx, "else")
			self:nested(elseB, fctx, out)
			undoBranch()
		end
		for _, v in ended do
			if not v.dead then
				v.dead = true
				table.insert(log, v)
			end
		end
		self:line(out, fctx, "end")
	elseif t == "while" then
		self:hoist(s, fctx, out)
		self:line(out, fctx, "while " .. self:expr(s.cond, fctx, 0) .. " do")
		self:freshLoopRegs(s.body, fctx, nil, s.s, s.m)
		self:nested(s.body, fctx, out)
		self:line(out, fctx, "end")
	elseif t == "repeat" then
		self:hoist(s, fctx, out)
		local function hasContinue(list)
			for _, st in list do
				if st.t == "continue" then
					return true
				elseif st.t == "if" and (hasContinue(st.thenB) or (st.elseB and hasContinue(st.elseB))) then
					return true
				end
			end
			return false
		end
		if hasContinue(s.body) then
			local names = {}
			-- a live local captured by value is still the right variable if the loop never writes its register
			local function readOnlyCaptured(r)
				local v = fctx:lookup(r)
				if not (v and not v.dead and v.capturedVal) then
					return false
				end
				for _, i in fctx.p.insns or {} do
					if i.pc >= s.s and i.pc < s.m and not i.dead then
						for _, w in i.writes do
							if w == r then
								return false
							end
						end
					end
				end
				return true
			end
			for r in summarize(s.cond).regs do
				if not fctx:activeVar(r) and not readOnlyCaptured(r) then
					local dn = fctx:debugName(r, s.pc - 1)
					local name = fctx:uniqueName(dn or "v", dn == nil)
					fctx:declare(r, name)
					table.insert(names, name)
				end
			end
			if #names > 0 then
				table.sort(names)
				self:line(out, fctx, "local " .. table.concat(names, ", "))
			end
		end
		self:line(out, fctx, "repeat")
		self:freshLoopRegs(s.body, fctx, s.condClose, s.s, s.m)
		local condStr
		self:nested(s.body, fctx, out, function()
			condStr = self:expr(s.cond, fctx, 0)
		end)
		self:line(out, fctx, "until " .. condStr)
	elseif t == "fornum" then
		self:hoist(s, fctx, out)
		local header = self:expr(s.start, fctx, 0) .. ", " .. self:expr(s.limit, fctx, 0)
		if not (s.step.t == "k" and s.step.kind == "number" and s.step.v == 1) then
			header ..= ", " .. self:expr(s.step, fctx, 0)
		end
		-- v12: per-iteration scope reset happens before the loop variable exists (regress R012)
		self:freshLoopRegs(s.body, fctx, nil, s.s, s.m)
		fctx:pushScope()
		local name = fctx:debugName(s.reg, s.pc - 1, s.m)
		if not name then
			for _, cand in { "i", "j", "k", "l", "m", "n" } do
				if not fctx:isTaken(cand) then
					name = cand
					break
				end
			end
		end
		name = fctx:uniqueName(name or "i")
		fctx:declare(s.reg, name)
		self:line(out, fctx, "for " .. name .. " = " .. header .. " do")
		self:nested(s.body, fctx, out)
		fctx:popScope()
		self:line(out, fctx, "end")
	elseif t == "forin" then
		self:hoist(s, fctx, out)
		local exprs = self:exprList(s.exprs, fctx)
		-- v12: before the loop variables are declared (regress R012)
		self:freshLoopRegs(s.body, fctx, nil, s.s, s.m)
		fctx:pushScope()
		local first = s.exprs[1]
		local isPairs, isIpairs = false, s.prep == OP.FORGPREP_INEXT
		local coll = first
		if first and first.t == "call" and first.fn and first.fn.t == "global" then
			if first.fn.name == "ipairs" then
				isIpairs = true
				coll = first.args[1]
			elseif first.fn.name == "pairs" then
				isPairs = true
				coll = first.args[1]
			end
		elseif first and first.t == "global" and first.name == "next" then
			isPairs = true
			coll = s.exprs[2]
		end
		local valueName = singular(coll and inferName(coll, fctx))
		if valueName then
			valueName = lowerFirst(valueName)
		end
		local loopInsn = fctx.p.code[s.loopPc]
		local names = {}
		-- v15d: a loop variable the body assigns to (`for _, v in pairs(t) do v = nil end`) is not "unused":
		-- naming it `_` / dropping it would print a misleading `_ = nil`
		local writtenInBody = {}
		for _, i in fctx.p.insns or {} do
			if i.pc > s.pc and i.pc < s.loopPc and not i.dead then
				for _, w in i.writes do
					writtenInBody[w] = true
				end
			end
		end
		for n, r in s.regs do
			local used = (loopInsn.defUses and loopInsn.defUses[r] and #loopInsn.defUses[r] > 0) or writtenInBody[r]
			local name = fctx:debugName(r, s.pc - 1, s.m)
			if not name then
				if not used then
					name = "_"
				elseif n == 1 and (#s.regs > 1 or isPairs or isIpairs
					or (#s.exprs == 1 and first and first.t ~= "call")) then
					-- v15: the only variable of `for k in pairs(t)` / `for k in t` is the key
					name = isIpairs and "i" or "k"
				elseif n == 2 or #s.regs == 1 then
					name = valueName or "v"
				else
					name = "v" .. n
				end
			end
			name = fctx:uniqueName(name)
			fctx:declare(r, name)
			table.insert(names, name)
		end
		-- v15: trailing unused variables carry no information (`for k, _ in pairs(t)` -> `for k in pairs(t)`);
		-- the iterator is still called the same way, only fewer results are kept
		local shown = #names
		while shown > 1 and names[shown] == "_" do
			shown -= 1
		end
		self:line(out, fctx, "for " .. table.concat(names, ", ", 1, shown) .. " in " .. exprs .. " do")
		self:nested(s.body, fctx, out)
		fctx:popScope()
		self:line(out, fctx, "end")
	else
		self.errors += 1
		self:line(out, fctx, "-- unknown statement " .. tostring(t))
	end
end

function Printer:newLocalName(fctx, r, pc, value)
	local name = fctx:debugName(r, pc)
	if name then
		return fctx:uniqueName(name)
	end
	local inferred = value and inferName(value, fctx)
	if inferred then
		return fctx:uniqueName(inferred)
	end
	return fctx:uniqueName("v", true)
end

function Printer:assign(s, fctx, out)
	local targets, values = s.targets, s.values
	if #targets == 1 and targets[1].t == "reg" then
		local r = targets[1].r
		local v = values[1]
		local var = fctx:activeVar(r)
		if var and var.capturedVal then
			var = nil
		end
		if var and fctx:freshDebugLocal(r, s.pc, var) then
			var.dead = true
			var = nil
		end
		if var then
			var.lastUse = fctx.seq -- v13b: the existing variable's name is printed below
			if v.t == "bin" and COMPOUND[v.op] and v.l.t == "reg" and v.l.r == r then
				self:line(out, fctx, var.name .. " " .. v.op .. "= " .. self:expr(v.r, fctx, PREC[v.op] + (RIGHT[v.op] and 0 or 1)))
				return
			end
			if v.t == "closure" then
				self:line(out, fctx, self:closure(v, fctx, "function " .. var.name))
				return
			end
			self:line(out, fctx, var.name .. " = " .. self:expr(v, fctx, 0))
			return
		end
		if v.t == "closure" then
			local selfRef = false
			for _, c in v.caps do
				if c.kind == "reg" and c.r == r then
					selfRef = true
				end
			end
			local p = self.chunk.protos[v.proto]
			local name = fctx:debugName(r, s.pc) or sanitize(p.debugname)
			name = fctx:uniqueName(name or "fn", name == nil)
			if selfRef or p.debugname then
				fctx:declare(r, name)
				self:line(out, fctx, self:closure(v, fctx, "local function " .. name))
				return
			end
			local str = self:closure(v, fctx, nil)
			fctx:declare(r, name)
			self:line(out, fctx, "local " .. name .. " = " .. str)
			return
		end
		local str = self:expr(v, fctx, 0)
		local name = self:newLocalName(fctx, r, s.pc, v)
		fctx:declare(r, name)
		self:line(out, fctx, "local " .. name .. " = " .. str)
		return
	end

	-- function a.b.c() / function a:b() sugar
	if #targets == 1 and values[1].t == "closure" and targets[1].t ~= "reg" and self:isFuncPath(targets[1]) then
		local tg = targets[1]
		local p = self.chunk.protos[values[1].proto]
		local selfMethod = false
		if tg.t == "index" and p.numparams >= 1 and p.locvars then
			for _, lv in p.locvars do
				if lv.reg == 0 and lv.startpc == 0 and lv.name == "self" then
					selfMethod = true
				end
			end
		end
		local path = self:expr(tg, fctx, 0)
		if selfMethod then
			path = string.gsub(path, "%.([%w_]+)$", ":%1")
		end
		self:line(out, fctx, self:closure(values[1], fctx, "function " .. path, selfMethod))
		return
	end

	local valueStr
	if #targets == 1 and #values == 1 then
		valueStr = self:expr(values[1], fctx, 0)
	else
		valueStr = self:exprList(values, fctx)
	end
	local allNew, anyNew = true, false
	for _, tg in targets do
		local av = tg.t == "reg" and fctx:activeVar(tg.r)
		if av and av.capturedVal then
			av.dead = true
			av = nil
		end
		if tg.t == "reg" and not av then
			anyNew = true
		else
			allNew = false
		end
	end
	if allNew then
		local names = {}
		for n, tg in targets do
			names[n] = self:newLocalName(fctx, tg.r, s.pc, #targets == 1 and values[1] or nil)
			fctx:declare(tg.r, names[n])
		end
		self:line(out, fctx, "local " .. table.concat(names, ", ") .. " = " .. valueStr)
		return
	end
	if anyNew then
		local names = {}
		for _, tg in targets do
			if tg.t == "reg" and not fctx:activeVar(tg.r) then
				local name = self:newLocalName(fctx, tg.r, s.pc, nil)
				fctx:declare(tg.r, name)
				table.insert(names, name)
			end
		end
		self:line(out, fctx, "local " .. table.concat(names, ", "))
	end
	local ts = {}
	for n, tg in targets do
		if tg.t == "reg" then
			local var = fctx:activeVar(tg.r)
			if var then
				var.lastUse = fctx.seq
			end
			ts[n] = var and var.name or ("__R" .. tg.r)
		else
			ts[n] = self:expr(tg, fctx, 0)
		end
	end
	if #targets == 1 and #values == 1 then
		local v = values[1]
		if v.t == "bin" and COMPOUND[v.op] and eqExpr(v.l, targets[1]) and not summarize(targets[1]).side then
			self:line(out, fctx, guardLine(ts[1] .. " " .. v.op .. "= " .. self:expr(v.r, fctx, PREC[v.op] + (RIGHT[v.op] and 0 or 1))))
			return
		end
	end
	self:line(out, fctx, guardLine(table.concat(ts, ", ") .. " = " .. valueStr))
end

----------------------------------------------------------------------------------------------------
-- Driver
----------------------------------------------------------------------------------------------------
-- does statement/expression x mention register R (reads, writes, closure captures)?
local function mentionsReg(x, R, seen)
	if type(x) ~= "table" then
		return false
	end
	seen = seen or {}
	if seen[x] then
		return false
	end
	seen[x] = true
	if (x.t == "reg" or x.t == "regref" or x.kind == "reg") and x.r == R then
		return true
	end
	if x.t == "close" and type(x.r) == "number" and x.r <= R then
		return true
	end
	for _, v in x do
		if type(v) == "table" and mentionsReg(v, R, seen) then
			return true
		end
	end
	return false
end
encodedHashSize = function(n)
	if n == 0 then
		return 0
	end
	local b = 0
	while bit32.lshift(1, b) < n do
		b += 1
	end
	return b + 1
end
local function isConstKey(e)
	return e.t == "k"
end
-- rebuild constructors that were cut by control flow (see fix_ctor_rejoin.py)
local function rejoinCtors(list, nextTemp)
	for _, st in list do
		for _, key in { "thenB", "elseB", "body" } do
			if type(st[key]) == "table" then
				rejoinCtors(st[key], nextTemp)
			end
		end
	end
	local n = 1
	while n <= #list do
		local st = list[n]
		local tbl = st.t == "assign" and #st.targets == 1 and #st.values == 1 and st.targets[1].t == "reg" and st.values[1]
		if tbl and tbl.t == "table" and tbl.ntB ~= nil then
			local R = st.targets[1].r
			-- find the stores into R that follow, with only R-free statements in between
			local stores, lastStore = {}, nil
			local m = n + 1
			while m <= #list do
				local x = list[m]
				local tg = x.t == "assign" and #x.targets == 1 and #x.values == 1 and x.targets[1]
				local sm = x.t == "callstmt" and x.call.setlistMulti
				if tg and tg.t == "index" and tg.obj.t == "reg" and tg.obj.r == R and not mentionsReg(tg.key, R)
					and not mentionsReg(x.values[1], R) then
					table.insert(stores, m)
					lastStore = m
				elseif sm and ((sm.target and sm.target.t == "reg" and sm.target.r == R)
					or (not sm.target and x.call.args[1].t == "reg" and x.call.args[1].r == R)) and not mentionsReg(sm.vals, R) then
					-- v12: SETLIST emulated by table.move = positional items of the constructor (R019, R020);
					-- a multret one is necessarily the last item
					table.insert(stores, m)
					lastStore = m
					if sm.multret then
						break
					end
				elseif mentionsReg(x, R) then
					break
				end
				m += 1
			end
			-- v12: only the shortest prefix of stores that completes the declared constructor shape belongs to it;
			-- later stores into the table (e.g. t[1] = 0 after the constructor) are ordinary statements (regress R014)
			if lastStore then
				local ac, hc = 0, 0
				for _, it in tbl.items do
					if it.positional then
						ac += 1
					else
						hc += 1
					end
				end
				local cut = nil
				for idx, k in stores do
					local x = list[k]
					if x.t == "callstmt" then
						ac += #x.call.setlistMulti.vals
					else
					local key = x.targets[1].key
					if x.setlist and key.t == "k" and key.v == ac + 1 then
						ac += 1
					else
						hc += 1
					end
					end
					if ac == (tbl.ntAux or 0) and encodedHashSize(hc) == (tbl.ntB or 0) then
						cut = idx
						break
					end
				end
				if cut then
					for idx = #stores, cut + 1, -1 do
						table.remove(stores, idx)
					end
					lastStore = stores[#stores]
				end
			end
			local ok = lastStore ~= nil
			if ok then
				for k = n + 1, lastStore do
					if list[k].t == "return" or list[k].t == "break" or list[k].t == "continue" then
						ok = false
					end
				end
				for _, it in tbl.items do
					if it.v.multret then
						ok = false
					end
				end
			end
			if ok then
				-- planned shape
				local arrayCount, hashCount = 0, 0
				for _, it in tbl.items do
					if it.positional then
						arrayCount += 1
					else
						hashCount += 1
					end
				end
				local isStore = {}
				for _, k in stores do
					isStore[k] = true
				end
				local plan = {}
				for _, k in stores do
					local x = list[k]
					if x.t == "callstmt" then
						-- multret setlist must start right after the array items so far
						if x.call.setlistMulti.index ~= arrayCount + 1 then
							ok = false
						end
						arrayCount += #x.call.setlistMulti.vals
						table.insert(plan, { k = k, multi = true })
						continue
					end
					local key = x.targets[1].key
					if x.setlist and key.t == "k" and key.v == arrayCount + 1 then
						arrayCount += 1
						table.insert(plan, { k = k, positional = true })
					else
						hashCount += 1
						table.insert(plan, { k = k })
					end
				end
				if arrayCount ~= (tbl.ntAux or 0) or encodedHashSize(hashCount) ~= (tbl.ntB or 0) then
					ok = false
				end
				if ok then
					-- any intermediate statement after a store forces that store's key/value into temporaries
					local lastPlain = n
					for k = n + 1, lastStore do
						if not isStore[k] then
							lastPlain = k
						end
					end
					local out = {}
					local items = {}
					local function temp(e, pc)
						if e.t == "k" or lastPlain == n then
							return e
						end
						local r = nextTemp()
						table.insert(out, { t = "assign", targets = { Reg(r) }, values = { e }, pc = pc })
						return Reg(r)
					end
					for _, it in tbl.items do
						local kk = it.k and temp(it.k, st.pc) or nil
						table.insert(items, { k = kk, v = temp(it.v, st.pc), positional = it.positional })
					end
					local pi = 1
					for k = n + 1, lastStore do
						local x = list[k]
						if isStore[k] and plan[pi].multi then
							pi += 1
							local vs = x.call.setlistMulti.vals
							for vn, v in vs do
								if vn < #vs then
									v = temp(v, x.pc)
								end
								table.insert(items, { v = v, positional = true })
							end
						elseif isStore[k] then
							local pl = plan[pi]
							pi += 1
							local key, v = x.targets[1].key, x.values[1]
							if k < lastPlain then
								key = isConstKey(key) and key or temp(key, x.pc)
								v = temp(v, x.pc)
							end
							if pl.positional then
								table.insert(items, { v = v, positional = true })
							else
								table.insert(items, { k = key, v = v })
							end
						else
							table.insert(out, x)
						end
					end
					table.insert(out, { t = "assign", targets = { Reg(R) }, values = { { t = "table", items = items } },
						pc = st.pc })
					local newList = {}
					for k = 1, n - 1 do
						table.insert(newList, list[k])
					end
					for _, x in out do
						table.insert(newList, x)
					end
					local skip = #newList
					for k = lastStore + 1, #list do
						table.insert(newList, list[k])
					end
					table.clear(list)
					for k, x in newList do
						list[k] = x
					end
					n = skip + 1
					continue
				end
			end
		end
		n += 1
	end
end
REJOIN_CTORS, MENTIONS_REG = rejoinCtors, mentionsReg
local PROFILE = nil

local function analyzeProto(chunk, p)
	for _, i in p.code do
		if i.unsupported then
			error(("uses opcode %s at pc %d, which this decompiler does not support"):format(i.unsupported, i.pc), 0)
		end
	end
	local t = os.clock()
	local function lap(name)
		if PROFILE then
			PROFILE[name] = (PROFILE[name] or 0) + os.clock() - t
			t = os.clock()
		end
	end
	linkMultret(p)
	local leaders0 = computeLeaders(p)
	markConstructors(p, leaders0)
	lap("prep")
	local leaders = collapseValueRegions(chunk, p, leaders0) or computeLeaders(p)
	lap("regions")
	markConstructors(p, leaders)
	linkMultret(p)
	computeDefUse(p, leaders)
	lap("defuse")
	buildBlocks(chunk, p, leaders)
	do
		-- temporaries for rejoined constructors (block statements first, then the structured AST)
		local tempReg = 1000
		p.nextTemp = function()
			tempReg += 1
			return tempReg
		end
		for _, b in p.blocks do
			rejoinCtors(b.stmts, p.nextTemp)
		end
	end
	lap("lift")
	local st = Structurer.new(chunk, p)
	p.ast = st:range(0, p.sizecode, {})
	rejoinCtors(p.ast, p.nextTemp)
	p.structErrors = st.errors
	lap("structure")
end

function Decompiler._profile(on)
	PROFILE = on and {} or nil
	return PROFILE
end

local function collectGlobals(chunk)
	local g = {}
	for id = 0, #chunk.protos do
		local p = chunk.protos[id]
		for i in eachInsn(p) do
			if i.op == OP.GETGLOBAL or i.op == OP.SETGLOBAL then
				local k = p.k[i.aux]
				if k and k.value then
					g[k.value] = true
				end
			elseif i.op == OP.GETIMPORT then
				local k = p.k[i.d]
				if k and k.type == "import" then
					g[importPath(p, k.id)[1]] = true
				end
			end
		end
	end
	return g
end

-- Roblox client opcode encoding (op * 227 mod 256): pick the decoding with fewer impossible instructions
local ROBLOX_OPCODE_KEY = 227
local function badInsnCount(chunk)
	local bad = 0
	for id = 0, #chunk.protos do
		local p = chunk.protos[id]
		for pc, i in p.code do
			if i.unsupported then
				bad += 1
			else
				local t = jumpTarget(i)
				if t and (t < 0 or t >= p.sizecode) then
					bad += 1
				end
			end
		end
	end
	return bad
end
-- opt1: badInsnCount of the chunk parseChunk would produce with opcode key inverse `inv`, computed from the raw
-- words of an already parsed chunk (constants / debug info do not depend on opcodes). math.huge when that parse
-- would fail (userdata ops normalize aux = words[pc + 2], which is nil for the last word).
local NUM_OPS = #OPNAMES
local UDATA_OPS = { [OP.GETUDATAKS] = true, [OP.SETUDATAKS] = true, [OP.NAMECALLUDATA] = true }
local function badCountWithKey(chunk, inv)
	local bad = 0
	local OP_CMPPROTO = OP.CMPPROTO
	for id = 0, #chunk.protos do
		local p = chunk.protos[id]
		local words, n = p.words, p.sizecode
		local pc = 0
		while pc < n do
			local w = words[pc + 1]
			local op = band(w, 0xff)
			if inv then
				op = (op * inv) % 256
			end
			local size = 1
			if HAS_AUX[op] then
				size = 2
				if UDATA_OPS[op] and words[pc + 2] == nil then
					return math.huge
				end
			end
			if op == OP_CMPPROTO then
				op = OP.JUMP
			end
			if CLASS_OPS[op] or op > NUM_OPS then
				bad += 1
			else
				local t = nil
				if JT_D[op] then
					local d = rshift(w, 16)
					if d >= 0x8000 then
						d -= 0x10000
					end
					t = pc + 1 + d
				elseif op == OP_JUMPX then
					local e = rshift(w, 8)
					if e >= 0x800000 then
						e -= 0x1000000
					end
					t = pc + 1 + e
				elseif op == OP_LOADB then
					local c = rshift(w, 24)
					if c ~= 0 then
						t = pc + 1 + c
					end
				end
				if t and (t < 0 or t >= n) then
					bad += 1
				end
			end
			pc += size
		end
	end
	return bad
end

parseAuto = function(bytecode, options)
	if options.opcodeKey ~= nil then
		local o = options
		if options.opcodeKey == false then
			o = table.clone(options)
			o.opcodeKey = nil
		end
		local c = parseChunk(bytecode, o)
		c.detection = "explicit"
		return c
	end
	local okPlain, plain = pcall(parseChunk, bytecode, options)
	local badPlain = okPlain and badInsnCount(plain) or math.huge
	local o = table.clone(options)
	o.opcodeKey = ROBLOX_OPCODE_KEY
	-- opt1: the keyed decoding is only counted (from the plain parse's words) unless it is actually needed
	local okRbx, rbx, badRbx
	if okPlain then
		badRbx = badCountWithKey(plain, inverseMod256(ROBLOX_OPCODE_KEY))
		okRbx = badRbx ~= math.huge
		if okRbx and badPlain ~= 0 and badRbx < badPlain then
			okRbx, rbx = pcall(parseChunk, bytecode, o)
			badRbx = okRbx and badInsnCount(rbx) or math.huge
		end
	else
		okRbx, rbx = pcall(parseChunk, bytecode, o)
		badRbx = okRbx and badInsnCount(rbx) or math.huge
	end
	if okPlain and badPlain == 0 then
		-- v11: both decodings plausible -> keep plain but say so (strict mode refuses to guess)
		if badRbx == 0 then
			if options.strict then
				error("opcode encoding is ambiguous (plain and opcodeKey=227 both decode cleanly); pass opcodeKey", 0)
			end
			plain.detection = "ambiguous"
		else
			plain.detection = "plain"
		end
		return plain
	end
	if okRbx and badRbx < badPlain then
		rbx.robloxEncoded = true
		rbx.detection = "roblox"
		return rbx
	end
	if not okPlain then
		error(plain, 0)
	end
	plain.detection = "plain"
	return plain
end
function Decompiler.decompile(bytecode, options)
	options = options or {}
	if type(bytecode) ~= "string" then
		error("bytecode must be a string", 2)
	end
	if options.disassemble then
		return Decompiler.disassemble(bytecode, options)
	end
	local clock0 = os.clock()
	local chunk = parseAuto(bytecode, options)
	if options.strict and chunk.trailingBytes > 0 then
		error(("%d unexpected trailing bytes after the chunk (strict mode)"):format(chunk.trailingBytes), 0)
	end
	for id = 0, #chunk.protos do
		local p = chunk.protos[id]
		local ok, err = pcall(analyzeProto, chunk, p)
		if not ok then
			p.failed = tostring(err)
		end
	end
	local printer = Printer.new(chunk, options)
	printer.globals = collectGlobals(chunk)
	local fctx = FuncCtx.new(printer, chunk.main, nil, {})
	fctx:pushScope()
	local body = printer:functionBody(chunk.main, fctx)
	local structErrors = 0
	for id = 0, #chunk.protos do
		local pr = chunk.protos[id]
		if not pr.usedDispatch then
			structErrors += pr.structErrors or 0
		end
	end
	Decompiler.lastErrorCount = printer.errors + structErrors
	local ms = (os.clock() - clock0) * 1000
	Decompiler.lastInfo = {
		ms = ms,
		trailingBytes = chunk.trailingBytes,
		opcodeKey = chunk.robloxEncoded and ROBLOX_OPCODE_KEY or nil,
		detection = chunk.detection,
		warnings = Decompiler.lastErrorCount,
	}
	local header = ""
	if options.header ~= false then
		header = ("-- Decompiled in %.1f ms\n"):format(ms)
		header ..= ("-- Decompiled with LuauDecompiler (bytecode v%d, %d functions, %d warnings)\n"):format(
			chunk.version, #chunk.protos + 1, Decompiler.lastErrorCount)
		if chunk.robloxEncoded then
			header ..= "-- Roblox client opcode encoding detected (opcodeKey = 227)\n"
		elseif chunk.detection == "ambiguous" then
			header ..= "-- note: opcode encoding ambiguous; decoded as plain (pass opcodeKey = 227 to override)\n"
		end
	end
	-- v11: ignored input is never silent, even with header = false (a short parse of corrupt input looks like this)
	if chunk.trailingBytes and chunk.trailingBytes > 0 then
		header ..= ("-- note: %d trailing bytes after the chunk were ignored\n"):format(chunk.trailingBytes)
	end
	return header .. body
end

----------------------------------------------------------------------------------------------------
-- Fallback for control flow that cannot be expressed with if/while/repeat/for (e.g. a `return` inside a
-- loop of a function the optimizer inlined): the function is emitted as an explicit state machine over
-- its basic blocks. Every block keeps its original statements and jumps, so behaviour is preserved.
-- Only used for functions where structuring reported a problem.
----------------------------------------------------------------------------------------------------
local baseFunctionBody = Printer.functionBody
local baseClosure = Printer.closure
local MAX_DISPATCH_LOCALS = 180

-- a long-lived variable per register cannot give each loop iteration a fresh captured local
local function hasLoopScopedCaptures(p)
	local loops = {}
	for i in eachInsn(p) do
		local t = jumpTarget(i)
		if t and t <= i.pc then
			table.insert(loops, { t, i.pc })
		end
	end
	local refCap = false
	for i in eachInsn(p) do
		if i.op == OP.CAPTURE and i.a == 1 then
			refCap = true
		end
	end
	if not refCap then
		return false
	end
	for i in eachInsn(p) do
		if i.op == OP.CLOSEUPVALS then
			for _, l in loops do
				if i.pc >= l[1] and i.pc <= l[2] then
					return true
				end
			end
		end
	end
	return false
end

function Printer:functionBody(p, fctx)
	if not p.failed and ((p.structErrors or 0) > 0 or self.options.forceDispatch) and self.options.dispatchFallback ~= false then
		local savedErrors = self.errors
		local savedIndent = fctx.indent
		local savedScopes = #fctx.scopes
		local ok, res = pcall(self.dispatchBody, self, p, fctx)
		if ok then
			-- keep structErrors: the same function can be printed more than once (inlined copies)
			p.usedDispatch = true
			return res
		end
		self.errors = savedErrors
		fctx.indent = savedIndent
		while #fctx.scopes > savedScopes do
			fctx:popScope()
		end
		fctx.dispatch = nil
		fctx.dispatchLocals = nil
	end
	return baseFunctionBody(self, p, fctx)
end

-- In dispatch mode registers are long-lived variables, so a closure that captured a register *by value*
-- must not observe later writes to it: bind the captured values through a wrapper function.
function Printer:closure(e, fctx, header, selfMethod)
	if not fctx.dispatch then
		return baseClosure(self, e, fctx, header, selfMethod)
	end
	local valRegs, seen, boxed = {}, {}, {}
	for _, c in e.caps do
		if c.kind == "reg" and not seen[c.r] then
			local outerVar = fctx:lookup(c.r)
			if outerVar then
				outerVar.lastUse = fctx.seq
			end
			local isBox = c.ref and outerVar and string.sub(outerVar.name, -2) == ".v"
			if not c.ref or isBox then
				seen[c.r] = true
				boxed[c.r] = isBox
				table.insert(valRegs, c.r)
			end
		end
	end
	if #valRegs == 0 then
		return baseClosure(self, e, fctx, header, selfMethod)
	end
	if header and string.find(header, ":", 1, true) then
		-- `function a.b:m(...)` becomes `a.b.m = <wrapper>` with an explicit self parameter
		header = string.gsub(header, ":", ".")
		selfMethod = false
	end
	local targetName = header and string.match(header, "^function ([%w_%.]+)$")
	local targetReg = nil
	if targetName then
		for n = #fctx.scopes, 1, -1 do
			for r, v in fctx.scopes[n].vars do
				if v.name == targetName and targetReg == nil then
					targetReg = r
				end
			end
		end
	end
	-- the wrapper call needs one register per argument on top of the function's locals
	if fctx.dispatchLocals and fctx.dispatchLocals + #valRegs > 200 then
		error("closure wrapper would exceed the register limit", 0)
	end
	local args, params = {}, {}
	local selfName = nil
	fctx:pushScope()
	fctx.indent += 1
	for _, r in valRegs do
		if r == targetReg and not boxed[r] then
			selfName = fctx:uniqueName("self_fn")
			fctx:declare(r, selfName)
		else
			local outer = nil
			for n = #fctx.scopes - 1, 1, -1 do
				outer = outer or fctx.scopes[n].vars[r]
			end
			if boxed[r] then
				-- bind the box that exists now (a later CLOSEUPVALS replaces the outer box)
				table.insert(args, string.sub(outer.name, 1, -3))
				local nm = fctx:uniqueName("capbox", true)
				fctx.counts[nm] = (fctx.counts[nm] or 0) + 1
				fctx:declare(r, nm .. ".v")
				table.insert(params, nm)
			else
				table.insert(args, outer and outer.name or "nil")
				local nm = fctx:uniqueName("cap", true)
				fctx:declare(r, nm)
				table.insert(params, nm)
			end
		end
	end
	local inner = baseClosure(self, e, fctx, nil, selfMethod)
	fctx.indent -= 1
	fctx:popScope()
	local ind = string.rep("\t", fctx.indent)
	local body
	if selfName then
		body = ind .. "\tlocal " .. selfName .. "\n" .. ind .. "\t" .. selfName .. " = " .. inner .. "\n" .. ind .. "\treturn " .. selfName
	else
		body = ind .. "\treturn " .. inner
	end
	local wrapper = "(function(" .. table.concat(params, ", ") .. ")\n" .. body .. "\n" .. ind .. "end)(" ..
		table.concat(args, ", ") .. ")"
	if targetName then
		return targetName .. " = " .. wrapper
	end
	return wrapper
end

-- move cut table constructors to the block that fills them (see fix_dispatch_ctor_move.py)
local function moveDispatchCtors(p)
	if p.dispatchCtorsMoved or not p.nextTemp then
		return
	end
	p.dispatchCtorsMoved = true
	local blocks = p.blocks
	-- v12: blocks reachable from the entry; dead blocks left by the optimizer are not real predecessors (R014)
	local live = {}
	do
		local stack = { p.blockAt[0] }
		while #stack > 0 do
			local x = table.remove(stack)
			if x and not live[x] then
				live[x] = true
				for _, sb in x.succ do
					table.insert(stack, sb)
				end
			end
		end
	end
	local function blockMentions(b, R)
		return MENTIONS_REG(b.stmts, R) or MENTIONS_REG(b.cond, R) or MENTIONS_REG(b.forn, R) or MENTIONS_REG(b.forg, R)
			or (b.term and (b.term.op == OP.FORNPREP or b.term.op == OP.FORGPREP or b.term.op == OP.FORGPREP_INEXT
				or b.term.op == OP.FORGPREP_NEXT or b.term.op == OP.FORNLOOP or b.term.op == OP.FORGLOOP)
				and R >= b.term.a and R <= b.term.a + 3 + (b.term.aux and bit32.band(b.term.aux, 0xff) or 0))
	end
	for _, b in blocks do
		local list = b.stmts
		for n = #list, 1, -1 do
			local st = list[n]
			local tbl = st.t == "assign" and #st.targets == 1 and #st.values == 1 and st.targets[1].t == "reg"
				and st.values[1]
			local hasMulti = false
			if tbl and tbl.t == "table" then
				for _, it in tbl.items do
					if it.v.multret then
						hasMulti = true -- a temporary would truncate it to one value (regress R022)
					end
				end
			end
			if tbl and tbl.t == "table" and tbl.ntB ~= nil and not hasMulti then
				local R = st.targets[1].r
				local laterUse = false
				for k = n + 1, #list do
					if MENTIONS_REG(list[k], R) then
						laterUse = true
					end
				end
				if not laterUse and not MENTIONS_REG(b.cond, R) and not MENTIONS_REG(b.forn, R)
					and not MENTIONS_REG(b.forg, R) then
					-- blocks reachable from b without passing a block that mentions R: none of them may use R except
					-- the single first user, and every way into that user must come from this region
					local region, user, ok = { [b] = true }, nil, true
					local stack = {}
					for _, sb in b.succ do
						table.insert(stack, sb)
					end
					while #stack > 0 do
						local x = table.remove(stack)
						if x == b then
							ok = false -- loops back to the creation: a later iteration would see the moved table
						elseif not region[x] then
							region[x] = true
							if blockMentions(x, R) then
								if user and user ~= x then
									ok = false
								end
								user = x
							else
								for _, sb in x.succ do
									table.insert(stack, sb)
								end
							end
						end
					end
					if ok and user then
						for _, pb in user.preds do
							if live[pb] and (not region[pb] or pb == user) then
								ok = false
							end
						end
					end
					if ok and user then
						-- v12m: the user block must not lie on a cycle, or the moved creation would run once per
						-- iteration instead of once (regress R025)
						local seen, st2 = {}, {}
						for _, sb in user.succ do
							table.insert(st2, sb)
						end
						-- a cycle that goes back through the creation block b is fine: the table is re-created every
						-- iteration in the original as well
						seen[b] = true
						while #st2 > 0 and ok do
							local x = table.remove(st2)
							if x == user then
								ok = false
							elseif not seen[x] then
								seen[x] = true
								for _, sb in x.succ do
									table.insert(st2, sb)
								end
							end
						end
					end
					local first = ok and user and user.stmts[1]
					local tg = first and first.t == "assign" and #first.targets == 1 and first.targets[1]
					if tg and tg.t == "index" and tg.obj.t == "reg" and tg.obj.r == R then
						-- evaluate the existing entries here, create the table in the using block
						local repl, items = {}, {}
						local function temp(e)
							if e.t == "k" then
								return e
							end
							local r = p.nextTemp()
							table.insert(repl, { t = "assign", targets = { Reg(r) }, values = { e }, pc = st.pc })
							return Reg(r)
						end
						for _, it in tbl.items do
							local kk = it.k and temp(it.k) or nil
							table.insert(items, { k = kk, v = temp(it.v), positional = it.positional })
						end
						local moved = table.clone(tbl)
						moved.items = items
						table.remove(list, n)
						for k = #repl, 1, -1 do
							table.insert(list, n, repl[k])
						end
						table.insert(user.stmts, 1, { t = "assign", targets = { Reg(R) }, values = { moved }, pc = st.pc })
						REJOIN_CTORS(user.stmts, p.nextTemp)
					end
				end
			end
		end
	end
end
function Printer:dispatchBody(p, fctx)
	moveDispatchCtors(p)
	fctx.dispatch = true
	fctx:pushScope()
	local out = {}
	-- registers that appear in the printed statements / conditions / loop headers
	local used = {}
	local seen = {}
	local function collect(x)
		if type(x) ~= "table" or seen[x] then
			return
		end
		seen[x] = true
		if (x.t == "reg" or x.t == "regref") and type(x.r) == "number" then
			used[x.r] = true
		elseif x.kind == "reg" and type(x.r) == "number" then
			used[x.r] = true -- closure capture of a register
		end
		for _, v in x do
			if type(v) == "table" then
				collect(v)
			end
		end
	end
	for _, b in p.blocks do
		collect(b.stmts)
		collect(b.cond)
		collect(b.forn)
		collect(b.forg)
		local term = b.term
		if term then
			local op = term.op
			if op == OP.FORNPREP or op == OP.FORNLOOP or op == OP.FORGPREP or op == OP.FORGPREP_INEXT
				or op == OP.FORGPREP_NEXT then
				for r = term.a, term.a + 2 do
					used[r] = true
				end
			elseif op == OP.FORGLOOP then
				for r = term.a, term.a + 2 + bit32.band(term.aux, 0xff) do
					used[r] = true
				end
			end
		end
	end
	for i in eachInsn(p) do
		if i.op == OP.CAPTURE and i.a ~= 2 then
			used[i.b] = true
		end
	end
	local nUsed = 0
	for _ in used do
		nUsed += 1
	end
	-- printed expressions may need about as many temporaries as the original function did
	if nUsed + p.maxstack > 240 then
		error("function too large for the dispatch fallback", 0)
	end
	local refCap = {}
	for i in eachInsn(p) do
		if i.op == OP.CAPTURE and i.a == 1 then
			refCap[i.b] = true
		end
	end
	local names, boxes, boxOf = {}, {}, {}
	local usedList = {}
	for r in used do
		if type(r) == "number" and r >= 0 then
			table.insert(usedList, r)
		end
	end
	table.sort(usedList)
	for _, r in usedList do
		if not fctx:lookup(r) then
			if refCap[r] then
				local box = fctx:uniqueName("box" .. r)
				fctx.counts[box] = (fctx.counts[box] or 0) + 1
				table.insert(fctx.scopes[#fctx.scopes].names, box)
				fctx:declare(r, box .. ".v")
				table.insert(boxes, box)
				boxOf[r] = box
			else
				local nm = fctx:uniqueName("r" .. r)
				fctx:declare(r, nm)
				table.insert(names, nm)
			end
		end
	end
	if #names > MAX_DISPATCH_LOCALS then
		error("too many registers for dispatch fallback", 0)
	end
	fctx.dispatchLocals = #names + #boxes + 2
	local function R(r)
		local v = fctx:lookup(r)
		if not v then
			error("unknown register in dispatch: " .. r, 0)
		end
		v.lastUse = fctx.seq
		return v.name
	end
	self:line(out, fctx, "-- note: control flow could not be fully structured; emitted as a state machine")
	for n = 1, #names, 20 do
		self:line(out, fctx, "local " .. table.concat(names, ", ", n, math.min(n + 19, #names)))
	end
	for _, box in boxes do
		self:line(out, fctx, "local " .. box .. " = {}")
	end
	local pcVar = fctx:uniqueName("__pc")
	fctx:declare(-1, pcVar)
	self:line(out, fctx, "local " .. pcVar .. " = 0")
	self:line(out, fctx, "while true do")
	fctx.indent += 1
	local first = true
	local function go(t)
		self:line(out, fctx, pcVar .. " = " .. t)
	end
	local function branch(cond, yes, no)
		self:line(out, fctx, "if " .. cond .. " then")
		fctx.indent += 1
		go(yes)
		fctx.indent -= 1
		self:line(out, fctx, "else")
		fctx.indent += 1
		go(no)
		fctx.indent -= 1
		self:line(out, fctx, "end")
	end
	for _, b in p.blocks do
		self:line(out, fctx, (first and "if " or "elseif ") .. pcVar .. " == " .. b.start .. " then")
		first = false
		fctx.indent += 1
		fctx:pushScope()
		local stmts = {}
		for sn, st in b.stmts do
			if st.t ~= "close" then
				table.insert(stmts, st)
			elseif b.stmts[sn + 1] and b.stmts[sn + 1].t == "return" then
				-- v10: a close right before a return only ends the function's captures. Values of the return
				-- (inlined calls / closures) were computed before the CLOSEUPVALS in the bytecode, so they must
				-- keep seeing the current box: no rebox (regress_r1 R001-R003)
			else
				-- end of a scope whose locals were captured: later captures must see a fresh variable
				local regs = {}
				for r in boxOf do
					if r >= st.r then
						table.insert(regs, r)
					end
				end
				table.sort(regs)
				for _, r in regs do
					table.insert(stmts, { t = "rebox", box = boxOf[r] })
				end
			end
		end
		local term = b.term
		local op = term and term.op
		for n, st in stmts do
			self:stmt(st, fctx, out, n == #stmts)
		end
		if not term then
			go(b.endPc)
		elseif op == OP.RETURN then
			-- the return statement is part of the block
		elseif op == OP.JUMP or op == OP.JUMPX or op == OP.JUMPBACK or op == OP.LOADB then
			go(jumpTarget(term))
		elseif COND_JUMPS[op] then
			branch(self:expr(b.cond, fctx, 0), jumpTarget(term), term.pc + term.size)
		elseif op == OP.FORNPREP then
			local A = term.a
			self:line(out, fctx, ("%s, %s, %s = %s, %s, %s"):format(R(A), R(A + 1), R(A + 2),
				self:expr(b.forn.limit, fctx, 0), self:expr(b.forn.step, fctx, 0), self:expr(b.forn.start, fctx, 0)))
			branch(("if %s > 0 then %s <= %s else %s <= %s"):format(R(A + 1), R(A + 2), R(A), R(A), R(A + 2)),
				term.pc + term.size, jumpTarget(term))
		elseif op == OP.FORNLOOP then
			local A = term.a
			self:line(out, fctx, R(A + 2) .. " += " .. R(A + 1))
			branch(("if %s > 0 then %s <= %s else %s <= %s"):format(R(A + 1), R(A + 2), R(A), R(A), R(A + 2)),
				jumpTarget(term), term.pc + term.size)
		elseif op == OP.FORGPREP or op == OP.FORGPREP_INEXT or op == OP.FORGPREP_NEXT then
			local A = term.a
			local vals = #b.forg.exprs > 0 and self:exprList(b.forg.exprs, fctx) or "nil"
			self:line(out, fctx, ("%s, %s, %s = %s"):format(R(A), R(A + 1), R(A + 2), vals))
			-- generalized iteration: tables iterate through __iter or next
			self:line(out, fctx, ("if type(%s) == \"table\" then"):format(R(A)))
			fctx.indent += 1
			local mt = fctx:uniqueName("__mt")
			self:line(out, fctx, ("local %s = getmetatable(%s)"):format(mt, R(A)))
			self:line(out, fctx, ("if type(%s) == \"table\" and %s.__iter then"):format(mt, mt))
			self:line(out, fctx, ("\t%s, %s, %s = %s.__iter(%s)"):format(R(A), R(A + 1), R(A + 2), mt, R(A)))
			self:line(out, fctx, "else")
			self:line(out, fctx, ("\t%s, %s, %s = next, %s, nil"):format(R(A), R(A + 1), R(A + 2), R(A)))
			self:line(out, fctx, "end")
			fctx.indent -= 1
			self:line(out, fctx, "end")
			go(jumpTarget(term))
		elseif op == OP.FORGLOOP then
			local A = term.a
			local vars = {}
			for r = A + 3, A + 2 + bit32.band(term.aux, 0xff) do
				table.insert(vars, R(r))
			end
			self:line(out, fctx, ("%s = %s(%s, %s)"):format(table.concat(vars, ", "), R(A), R(A + 1), R(A + 2)))
			self:line(out, fctx, ("if %s ~= nil then"):format(vars[1]))
			fctx.indent += 1
			self:line(out, fctx, R(A + 2) .. " = " .. vars[1])
			go(jumpTarget(term))
			fctx.indent -= 1
			self:line(out, fctx, "else")
			fctx.indent += 1
			go(term.pc + term.size)
			fctx.indent -= 1
			self:line(out, fctx, "end")
		else
			error("unsupported terminator in dispatch: " .. tostring(OPNAMES[op]), 0)
		end
		fctx:popScope()
		fctx.indent -= 1
	end
	self:line(out, fctx, "else")
	self:line(out, fctx, "\treturn")
	self:line(out, fctx, "end")
	fctx.indent -= 1
	self:line(out, fctx, "end")
	fctx:popScope()
	fctx.dispatch = nil
	fctx.dispatchLocals = nil
	return table.concat(out, "\n") .. "\n"
end

return Decompiler
