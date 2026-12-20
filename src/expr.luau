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
REF_CAPTURED = nil
-- v16k fix_k (AK): the registers of REF_CAPTURED whose shared cell a closure can WRITE (see closureWrittenSet): only
-- these can change while a call (or code run by a metamethod) runs
CLOSURE_WRITTEN = nil
-- v16k fix_k (AK): the block liftBlock is lifting (pending values never outlive it)
CUR_BLOCK = nil
-- v16i: the chunk can replace or modify its environment (it mentions getfenv / setfenv): then even imported
-- globals (GETIMPORT) are looked up through the environment's __index at run time, i.e. may run code (regress R057)
ENV_DYNAMIC = false
-- v16k fix-r4a Z: imported globals whose read cannot run code (decompileOnce): Luau's standard library names that the
-- chunk never assigns, when ENV_DYNAMIC is off. __index of the environment runs only for MISSING keys, and these are
-- always present; any other global read may run a guard / lazy loader on the environment's metatable (possibly set
-- by another script) and is ordered like a call (R4A_O1). Roblox's game / workspace / script are not listed: they
-- are missing outside Roblox (R4A_Z4). A library maps to the set of its standard members: an imported path
-- `lib.member` is pure, any other imported path (`math.custom`, `lib.x`, `a.b.c`) is ordered (R4A_Z6)
-- v16k fix-r4a: kept in Decompiler.GLOBAL_PURE (lead rule: no new chunk-level local; Luau's 200-local limit)

-- side = may call code, mem = reads mutable state, regs = registers read
-- v16k opt: `known` (optional) maps expression nodes to their exact summary (inlined pending values, see
-- Lifter:get); a known node is merged instead of walked again
local function summarize(e, s, known)
	s = s or { side = false, mem = false, regs = {} }
	if known then
		local c = known[e]
		if c then
			if c.side then
				s.side = true
			end
			if c.mem then
				s.mem = true
			end
			local regs = s.regs
			for r in c.regs do
				regs[r] = true
			end
			return s
		end
	end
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
			summarize(e.fn, s, known)
		end
		if e.obj then
			summarize(e.obj, s, known)
		end
		for _, a in e.args do
			summarize(a, s, known)
		end
	elseif t == "global" or t == "upval" then
		-- v16k fix-r4a Z: an imported global too, unless it is a standard name (GLOBAL_PURE; regress R4A_O1)
		local pure = Decompiler.GLOBAL_PURE -- v16k fix-r4a: no chunk-level local (lead rule)
		if not e.import or ENV_DYNAMIC or (t == "global" and not (pure and pure[e.name])) then
			s.mem = true
			-- v16i: a global read can run the environment's __index (code) -- ordered like a call (regress R057)
			if t == "global" then
				s.side = true
			end
		else
			-- v16k fix-f CL (option B): a standard name's read runs no code, but its value can change whenever the
			-- program's own code runs -- a `require`d module, any function value from another chunk (`math.floor = f`,
			-- `getfenv(2).tostring = g`): it stays before every call / metamethod that follows it (regress CL01-CL05)
			s.mem = true
			-- v16k fix-f CL-g: and the read itself can run code -- that code can remove the name and give the
			-- environment an __index getter, which GETIMPORT runs outside a safe environment; no read is provably
			-- getter-free (another chunk can call getfenv / setfenv): ordered like a call, also against other
			-- reads (regress CLG02-CLG04; rev_fix_f R12 RVCL10)
			s.side = true
		end
	elseif t == "index" then
		-- v16k fix-r4a Z: an imported path too, unless it is a standard library member (GLOBAL_PURE; R4A_Z6)
		local o, members = e.obj, nil
		local pure = Decompiler.GLOBAL_PURE -- v16k fix-r4a: no chunk-level local (lead rule)
		if e.import and not ENV_DYNAMIC and pure and o.t == "global" and o.import then
			members = pure[o.name]
		end
		if not (type(members) == "table" and e.key.t == "k" and members[e.key.v] == true) then
			-- v16i: a field read can run __index or raise an error: ordered like a call (regress R057)
			s.mem = true
			s.side = true
		else
			-- v16k fix-f CL-g: a standard member's read too -- the program's own code can remove the member and
			-- give the library table an __index getter (`math.ceil = nil; setmetatable(math, ...)`; CLG01, CLG04)
			s.mem = true
			s.side = true
		end
		summarize(e.obj, s, known)
		summarize(e.key, s, known)
	elseif t == "bin" then
		summarize(e.l, s, known)
		summarize(e.r, s, known)
		-- v16i: arithmetic, concatenation and comparisons can run metamethods or raise errors, so they keep their
		-- order relative to other effects (only `and` / `or` and constant operands are pure; regress R057)
		-- (`==` / `~=` with a constant operand never runs __eq and never fails)
		local op, l, r = e.op, e.l, e.r
		local pure = op == "and" or op == "or" or ((op == "==" or op == "~=") and (l.t == "k" or r.t == "k"))
		if not pure and l.t == "k" and r.t == "k" then
			-- v16k fix-r4a V: constant operands run no metamethod, but the operation still raises for kinds it does
			-- not accept (`nil + 1`, `1 < "a"`, `nil .. "x"`; Luau folds only the valid ones): pure only when it
			-- cannot fail (regress R4A_M1)
			local lk, rk = l.kind, r.kind
			if op == ".." then
				pure = (lk == "string" or lk == "number") and (rk == "string" or rk == "number")
			elseif op == "<" or op == "<=" or op == ">" or op == ">=" then
				pure = (lk == "number" and rk == "number") or (lk == "string" and rk == "string")
			else
				pure = lk == "number" and rk == "number"
			end
		end
		if not pure then
			s.side = true
			s.mem = true
		end
	elseif t == "un" then
		summarize(e.e, s, known)
		-- v16i: `-x` / `#x` can run __unm / __len or fail (regress R057)
		-- v16k fix-r4a V: with a constant only `-number` and `#string` cannot fail (`-nil`, `#5` raise; R4A_M1)
		local x = e.e
		if e.op ~= "not" and not (x.t == "k" and ((e.op == "-" and x.kind == "number") or (e.op == "#" and x.kind == "string"))) then
			s.side = true
			s.mem = true
		end
	elseif t == "ife" then
		summarize(e.c, s, known)
		summarize(e.a, s, known)
		summarize(e.b, s, known)
	elseif t == "table" then
		for _, it in e.items do
			if it.k then
				summarize(it.k, s, known)
			end
			summarize(it.v, s, known)
		end
	elseif t == "closure" then
		for _, c in e.caps do
			if c.kind == "reg" then
				s.regs[c.r] = true
			end
		end
	elseif t == "method" then
		s.mem = true
		summarize(e.obj, s, known)
	elseif t == "iife" then
		s.side = true
		s.mem = true
		for _, st in e.stmts do
			if st.call then
				summarize(st.call, s, known)
			end
			for _, tg in st.targets or {} do
				if tg.t == "index" then
					summarize(tg.obj, s, known)
					summarize(tg.key, s, known)
				end
			end
			for _, v in st.values or {} do
				summarize(v, s, known)
			end
		end
		summarize(e.value, s, known)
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

