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
	self.closureVars = {} -- v16j: closure-definition pc -> its printed variable (regress R3B_B1b)
	self.counts = {}
	self.indent = 0
	-- v16k read2: measure declarations in the scopes actually printed, not bytecode assignments (R2).
	self.printedLocals, self.localRoot = {}, {}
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

-- v16k read1: may a parameter of this new function take `name` although a variable of an enclosing function has it
-- (shadowing that variable inside)? Only if the function never refers to it: it reaches enclosing variables through
-- its upvalues (upNames, which also carry every capture of its nested closures) and, for calls the de-inliner
-- restored, by the name of an enclosing closure variable (Printer:expr "outerlocal"); globals are printed by name.
-- Used for `argN` parameters without a debug name (RD14: `local function inner(arg12)` inside `outer(arg1, arg2)`)
-- DK2: for a function's exact debug name, reg is the register being redeclared. Contextual keywords are legal
-- here. Earlier names must be replaced by this declaration or already hidden from lookup; reject unlisted aliases.
function FuncCtx:canShadow(name, debugName, reg)
	if not isIdent(name) or (AVOID[name] and not debugName) or self.printer.globals[name] then
		return false
	end
	local count = self.counts[name] or 0
	if count > 0 then
		if not reg then
			return false
		end
		for _, sc in self.scopes do
			for _, v in sc.list or EMPTY_LIST do
				if v.name == name then
					if v.r == nil or (v.r ~= reg and self:lookup(v.r) == v) then
						return false
					end
					count -= 1
				end
			end
		end
		if count ~= 0 then
			return false
		end
	end
	for _, u in self.upNames do
		if u == name then
			return false
		end
	end
	local c = self.parent
	while c do
		for _, v in c.closureVars do
			if v.name == name then
				return false
			end
		end
		c = c.parent
	end
	return true
end

function FuncCtx:uniqueName(base, numbered)
	-- v15: sanitize() maps "_" to nil; unused variables must keep "_" (for _, v in ipairs(t))
	if base == "_" then
		-- v16k read1: not when the chunk uses a global `_`: a read of it in the variable's scope would read the
		-- variable (an unused for-in variable at g0/g1 hid the global; regress RR1_01_*)
		if not self.printer.globals["_"] then
			return "_"
		end
		base = "unused"
	end
	base = sanitize(base, true) or "v"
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
	-- v16k read1: a base ending in a digit is numbered after `_` (`arg1_2`; `arg12` read as the 12th argument; RD14)
	local sep = string.match(base, "%d$") and "_" or ""
	while self:isTaken(base .. sep .. n) do
		n += 1
		if n == start + 1 and not hints[base] then
			-- Ancestor scopes stay active while this child prints. Match the mode's start and
			-- exact base so lower suffixes use the same separator (e.g. arg1_2).
			local ancestor = self.parent
			while ancestor do
				local allHints = ancestor.nameHint
				local inherited = allHints and allHints[start][base]
				if inherited then
					n = math.max(n, inherited)
					break
				end
				ancestor = ancestor.parent
			end
		end
	end
	hints[base] = n
	return base .. sep .. n
end

-- v16k fix_p (DL): compare old and corrected bindings with identical uniqueness and receiver rules.
function FuncCtx:closureName(base, p, r, bindPc)
	-- DK2: preserve a repeated definition's exact name only if no live binding is hidden.
	if base and base ~= "_" and base ~= "self" and p.lines ~= nil and base == p.debugname
		and self:isTaken(base) and self:canShadow(base, true, r) then
		return base
	end
	local name = self:uniqueName(base or "fn", base == nil)
	-- v16k read1: a closure reached by its printed name must not hide a method's receiver.
	if name == "self" and bindPc then
		local n = 2
		while self:isTaken("self" .. n) do
			n += 1
		end
		name = "self" .. n
	end
	return name
end

function FuncCtx:pushScope(newFunction)
	local previous = self.localRoot
	if newFunction then
		self.localRoot = {}
	end
	table.insert(self.scopes, { vars = {}, names = {}, localRootBefore = previous, printedLocals = {} })
end

function FuncCtx:popScope()
	local s = table.remove(self.scopes)
	for _, v in s.printedLocals do
		v.localEnd = math.min(v.localEnd or math.huge, (self.seq or 0) + 0.5)
	end
	self.localRoot = s.localRootBefore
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
						if string.match(b, "%d$") then
							num = string.match(num, "^_(%d+)$") or "" -- v16k read1: `arg1_2` (FuncCtx:uniqueName)
						end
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

function FuncCtx:trackLocal(var)
	var.localRoot = self.localRoot
	table.insert(self.printedLocals, var)
	table.insert(var.scope.printedLocals, var)
end

function FuncCtx:declare(r, name)
	local s = self.scopes[#self.scopes]
	local var = { name = name, r = r, declSeq = self.seq or 0, scope = s }
	s.vars[r] = var
	s.list = s.list or {}
	table.insert(s.list, var)
	self:trackLocal(var)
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

-- v16j: bind when the closure is assigned, never by a register's stale or later web (regress RDI08)
function FuncCtx:bindClosure(e, var)
	if e.bindPc then
		self.closureVars[e.bindPc] = var
	end
end

function FuncCtx:activeVar(r)
	local v = self:lookup(r)
	-- v16k read1: a `_` variable is never assigned again: a later write declares a new variable, so no read of a local
	-- `_` is ever printed and several `_` declarations cannot hide each other (RD10, FuncCtx:discardLocal)
	if v and not v.dead and not v.capturedVal and v.name ~= "_" then
		return v
	end
	return nil
end

-- v16k fix_scopes D2a: Luau starts the debug locals of `local a, b, c = e1, e2, e3` after the LAST value is stored, so
-- the store of e1 into a's register r is not followed by a's start: only the code computing e2, e3 into registers
-- above r lies in between, and the locals of r and of registers above r start at the same pc. -> that pc, or nil
-- (fuzz_scopes seed 3 O0g2: the source's `local a448, a449, a450 = t[45] + 0, ...` printed as `a282 = t[45] + 0`, a
-- dead local of an earlier block, which tied every block in between into one scope: > 200 locals)
-- (a FuncCtx field in a do ... end block, not chunk-level locals: the main chunk is at Luau's 200-local limit,
-- lead rule 2026-11-03)
do
	local MULTI_STOP = {}
	function FuncCtx.multiLocalStart(p, r, from, anyPosition)
		if not next(MULTI_STOP) then
			for _, n in { "JUMPBACK", "FORNPREP", "FORNLOOP", "FORGLOOP", "FORGPREP", "FORGPREP_INEXT", "FORGPREP_NEXT",
				"RETURN", "CLOSEUPVALS" } do
				MULTI_STOP[OP[n]] = true
			end
		end
		local starts = p.locStartsAt
		if not starts then
			starts = {}
			for _, lv in p.locvars do
				starts[lv.startpc] = starts[lv.startpc] or {}
				table.insert(starts[lv.startpc], lv.reg)
			end
			p.locStartsAt = starts
		end
		local q = from
		while q < p.sizecode do
			local at = starts[q]
			if at then
				local mine, above = false, false
				for _, reg in at do
					if reg == r then
						mine = true
					elseif reg > r or anyPosition then
						above = true
					end
				end
				if mine then
					return if above then q else nil
				end
			end
			local j = p.code[q]
			if not j then
				return nil
			end
			if not j.dead then
				if MULTI_STOP[j.op] then
					return nil
				end
				for _, w in writesOf(j) do
					if w <= r then
						return nil
					end
				end
			end
			q += j.size
		end
		return nil
	end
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
	-- v16k read1 (backlog RDB1): a constructor's value is complete after its item stores (ins.ctorEnd), a closure's
	-- after its CAPTUREs, and Luau starts the local there -- a `local function` local even AT its closure (so that the
	-- closure can capture it). Nothing writes r in between, so a debug local of r starting there holds this value
	-- (only nextPc was checked: the old variable was reused, `v1 = {i, i * 2, KC}` for `local t = {...}`,
	-- `function v1()` for `local function show()`)
	local startPcs = { nextPc }
	if ins then
		if (ins.op == OP.NEWTABLE or ins.op == OP.DUPTABLE) and ins.ctorEnd and ins.ctorEnd > pc then
			local e = p.code[ins.ctorEnd]
			table.insert(startPcs, ins.ctorEnd + (e and e.size or 1))
		elseif ins.op == OP.NEWCLOSURE or ins.op == OP.DUPCLOSURE then
			local q = nextPc
			while p.code[q] and p.code[q].op == OP.CAPTURE do
				q += p.code[q].size or 1
			end
			if q ~= nextPc then
				table.insert(startPcs, q)
			end
			table.insert(startPcs, pc)
		end
	end
	-- v12: several debug locals can start at the same pc (inlined parameters); fresh only if none of them is the
	-- variable already bound to the register (regress R021)
	local starts, matches = false, false
	-- v16k perf: only the locals starting at nextPc (sorted index, see locvarsOf)
	-- v16k fix_scopes D2a: the locals of `local a, b, c = e1, e2, e3` all start after the LAST value is stored; the
	-- store of e1 is this write when only e2, e3 are computed (into the registers above r) up to that start
	-- (port: D2a's second pass visits the locals starting at that pc through the same sorted index)
	local rec = locvarsOf(p, r, true)
	local lvs = rec.lvs
	local startPc = nextPc
	for pass = 1, 2 do
		-- v16k integ (#31 RDB1 x #29 D2a): pass 1 scans RDB1's start positions (startPcs[1] = nextPc), pass 2
		-- D2a's multi-local start when no local starts at any of them (see the merge REPORT)
		for k = 1, (pass == 1 and #startPcs or 1) do
			local at = pass == 1 and startPcs[k] or startPc
			for n = rec.from(at), #lvs do
				local lv = lvs[n]
				if lv.startpc ~= at then
					break
				end
				local nm = sanitize(lv.name, true)
				if nm then
					starts = true
					if string.sub(var.name, 1, #nm) == nm then
						matches = true
					end
				end
			end
		end
		-- The multi-local scan can only find a start for r at or after nextPc.
		-- Check this after the direct positions: a recursive closure can start at pc.
		if starts or #lvs == 0 or lvs[#lvs].startpc < nextPc then
			break
		end
		startPc = FuncCtx.multiLocalStart(p, r, nextPc)
		if not startPc then
			break
		end
	end
	if not starts or matches then
		return false
	end
	-- v16j: a local declared at this write is visible only in the current block. When the new debug local starts
	-- at a merge point (its initial value is computed with control flow that stayed statements, e.g. the and/or
	-- argument of an O2-inlined call whose operands contain inlined statements), its reads also see definitions
	-- on the other paths -- earlier in the code than this write, which is the last one before the merge. Those
	-- paths assign the variable already bound to the register, and the reads after the merge use it: keep it
	-- (declaring `local ha` inside the else branch left the read after the merge with the other path's variable:
	-- fuzz_r3b B5; regress_names2 RN007, RN008). Later assignments of the new local (pc after this write) do not
	-- prevent the split.
	if ins and not ins.dead and ins.defUses then
		for _, u in ins.defUses[r] or EMPTY_LIST do
			local ui = p.code[u]
			for _, d in (ui and ui.useDefs and ui.useDefs[r]) or EMPTY_LIST do
				if d < pc then
					return false
				end
			end
		end
	end
	return true
end

-- debug-info name for a local in register r that becomes live after pc
function FuncCtx:debugName(r, pc, maxPc)
	pc = pc or -1
	local p = self.p
	if not p.locvars then
		return nil
	end
	-- v16k perf: the first local with startpc > pc in the sorted index (see locvarsOf), if it starts by maxPc
	local rec = locvarsOf(p, r, true)
	local best = rec.lvs[rec.from(pc + 1)]
	if best and maxPc and best.startpc > maxPc then
		best = nil
	end
	return best and sanitize(best.name, true)
end

-- v16j: debug-info name for the local that the value written to r at pc initializes. debugName (the earliest debug
-- local of r that starts after pc) also named a compiler temporary after a local declared much later in the same
-- register, after other writes of r (`local tmp = x or 1` ... `local tmp2 = y`; `local tmp = {}` for a metatable
-- temporary). The local must hold the written value: one of the value's reads lies in the local's range, or nothing
-- writes r between pc and the local's start (straight-line order). inclusive: a local starting at pc counts too.
-- (style_names SN003, SN004, SN011, SN012)
function FuncCtx:initDebugName(r, pc, inclusive)
	local p = self.p
	if not (p.locvars and pc) then
		return self:debugName(r, pc)
	end
	-- v16k perf: the first local with startpc > pc (>= pc if inclusive) in the sorted index (see locvarsOf)
	local rec = locvarsOf(p, r, true)
	local best = rec.lvs[rec.from(inclusive and pc or pc + 1)]
	if not best then
		return nil
	end
	local i = p.code[pc]
	local uses = i and not i.dead and i.defUses and i.defUses[r]
	if uses then
		for _, u in uses do
			if u >= best.startpc and u < best.endpc then
				return sanitize(best.name, true)
			end
		end
	end
	local q = pc + (i and i.size or 1)
	while q < best.startpc do
		local j = p.code[q]
		if j then
			if not j.dead then
				for _, w in writesOf(j) do
					if w == r then
						return nil
					end
				end
			end
			q += j.size
		else
			q += 1
		end
	end
	return sanitize(best.name, true)
end

-- v16k read1: does the write to r at pc initialize a debug local named `_` that nothing reads, captures or assigns
-- while it is live (`local _, n = string.gsub(s, "a", "")`)? sanitize maps `_` to nil, so it was printed `vN` (RD10).
-- Such a local may keep the name `_`: it is never read, and FuncCtx:activeVar never hands a `_` variable out for a
-- later write, so the output never reads a local `_` and several `_` declarations cannot hide each other.
function FuncCtx:discardLocal(r, pc)
	local p = self.p
	if self.dispatch or not (p.locvars and pc) then
		return false
	end
	-- the local initDebugName looks at (the first one of r starting after pc); nothing between the write and the
	-- local's end may read, capture or write r (no other write initializes it, `_` is never read or assigned)
	local rec = locvarsOf(p, r, true)
	local lv = rec.lvs[rec.from(pc + 1)]
	local i = p.code[pc]
	local uses = i and not i.dead and i.defUses and i.defUses[r]
	if not (lv and lv.name == "_" and uses and #uses == 0) then
		return false
	end
	local q = pc + i.size
	while q < lv.endpc do
		local j = p.code[q]
		if j then
			if not j.dead then
				local reads, writes = readsWrites(j)
				if table.find(reads, r) or table.find(writes, r) or (j.capRefs and j.capRefs[r])
					or (j.capVals and j.capVals[r]) then
					return false
				end
			end
			q += j.size
		else
			q += 1
		end
	end
	return true
end
