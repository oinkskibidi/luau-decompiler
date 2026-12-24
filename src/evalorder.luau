----------------------------------------------------------------------------------------------------
-- Evaluation-order verification: inlined impure expressions must be evaluated in original order.
----------------------------------------------------------------------------------------------------
local STMT_ORDER -- stmtOrder, assigned below
-- v16j: operators whose operands Luau's compiler reads straight from a local's register when the instruction runs
local LATE_OPS = { ["+"] = true, ["-"] = true, ["*"] = true, ["/"] = true, ["//"] = true, ["%"] = true, ["^"] = true,
	["=="] = true, ["~="] = true, ["<"] = true, ["<="] = true, [">"] = true, [">="] = true }
-- v16j: a register value with an evaluation position of its own (`seq`: a MOVE of a register captured by
-- reference, read at the MOVE) is printed as that local. Where the local is an operand that Luau reads straight
-- from its register -- arithmetic / comparison operands, index object and key, a constructor key (stored after its
-- value), the object of a method call (NAMECALL is emitted after the arguments), the object and key of a store --
-- the printed code reads it only when that instruction runs, after the other operands: it is ordered there, so a
-- call among them that changes the variable makes the copy a statement (regress RD008)
local function isCopyLeaf(x, store)
	if type(x) ~= "table" or x.seq == nil then
		return false
	end
	if x.t == "reg" then
		return true
	end
	-- v16k fix_k (CS): in the second order check (Lifter.csLateMode, liftBlock) an upvalue read that another closure
	-- can write is read late as well: recompiled at O2 the printed function may be inlined into the upvalue's owner,
	-- where the upvalue is a register read in place (gen_r5b R5B_NEW6)
	local cs = Lifter.csLate
	if x.t == "upval" and cs ~= nil and Lifter.upvalShared(cs, x.i) then
		if Lifter.csLateMode ~= true then
			Lifter.csMaybe = true -- v16k fix_k (CS v8): the late pass can differ here
			return false
		end
		if store and #store.targets == 1 and #store.values == 1 then
			local tg = store.targets[1]
			if x == tg.obj and tg.key.t == "k" and type(tg.key.v) == "string"
				and Lifter.directFieldReceiver(cs, x.i) then
				return false
			end
		end
		Lifter.csLateLeaves[x] = true -- v16k fix_k (CS v5): moved late (findLateViolation)
		return true
	end
	return false
end
-- closureWrittenSet follows transitive SETUPVALs. Also require a completed,
-- structured analysis for each capturing child; decline forwarded cells and
-- restored inline bodies rather than relying on incomplete write information.
local function readOnlyFastcallCopy(a)
	local cs = Lifter.csLate
	if not cs or not CLOSURE_WRITTEN or a.t ~= "reg" or not a.seq or CLOSURE_WRITTEN[a.r] then
		return false
	end
	if not cs.knownCaptors then
		local chunk = cs.chunk
		local sites = Lifter.closureSites(chunk).byParent
		local known = {}
		for _, site in sites[cs.p.id] do
			local q = chunk.protos[site.child]
			for _, cap in site.caps do
				if cap.a == 1 then
					known[cap.b] = known[cap.b] ~= false and q ~= nil and not q.failed and q.structErrors == 0
						and #site.caps == q.nups and not chunk.inlineCallers[q.id] and #sites[q.id] == 0
				end
			end
		end
		cs.knownCaptors = known
	end
	return cs.knownCaptors[a.r] == true
end

-- v16i: `parent` = nearest enclosing value that has an evaluation order (seq); recorded as e.orderParent so a
-- violation can write out the outermost late value instead of a piece of it (findOrderViolation)
local function evalOrder(e, list, parent)
	if type(e) ~= "table" then
		return
	end
	local t = e.t
	local me = e.seq and e or parent
	-- v16k fix-r4a: also the SETLIST stand-in (rawcall): its arguments run in order like any call's; they were never
	-- order-checked (regress R4A_H1)
	if t == "call" or t == "rawcall" then
		local lateObj = e.obj and e.method and isCopyLeaf(e.obj)
		if e.obj and not lateObj then
			evalOrder(e.obj, list, me)
		end
		if e.fn and not e.fastcall then
			evalOrder(e.fn, list, me)
		end
		-- v16k fix_k (CS): in the second order check a builtin FASTCALL reads arguments that are locals from their
		-- registers when it runs (once O2 inlining removed a call among them)
		-- v16k fix_k (CS v9): outside the late pass the arguments are walked in order exactly as before
		if Lifter.csLateMode ~= true then
			if Lifter.csLate and Lifter.fastcallLike(e) then
				Lifter.csMaybe = true -- v16k fix_k (CS v8): the late pass can reorder these arguments
			end
			if e.lateCopy and readOnlyFastcallCopy(e.args[1]) then
				-- The first argument is a read-only REF copy. Keep its real
				-- position in the FASTCALL replay below, not a second, earlier read.
				evalOrder(e.args[2], list, me)
			else
				for _, a in e.args do
					evalOrder(a, list, me)
				end
			end
		elseif not Lifter.fastcallLike(e) then
			for _, a in e.args do
				evalOrder(a, list, me)
			end
		else
			-- (a register copy only when a closure can write the register's cell: CLOSURE_WRITTEN)
			local late = nil
			for _, a in e.args do
				if isCopyLeaf(a) and (a.t ~= "reg" or (CLOSURE_WRITTEN ~= nil and CLOSURE_WRITTEN[a.r] == true)) then
					Lifter.csLateLeaves[a] = true -- v16k fix_k (CS v5): moved late (findLateViolation)
					late = late or {}
					table.insert(late, a)
				else
					evalOrder(a, list, me)
				end
			end
			if late then
				for _, a in late do
					evalOrder(a, list, me)
				end
			end
		end
		-- v16k fix-r4a: FASTCALL1/2/2K/3 read an argument that is a local straight from its register when they run,
		-- after every argument was evaluated; the printed call (same builtin, same arguments) compiles the same way,
		-- while the state-machine fallback reads a register captured by reference (`box.v`) in argument order. A copy
		-- (MOVE of such a register) is ordered at both positions: nothing between them may run code (regress R4A_C6)
		if e.fastcall == "n" then
			for _, a in e.args do
				if isCopyLeaf(a) then
					evalOrder(a, list, me)
				end
			end
		end
		-- v16k fix-r4a: a builtin call (FASTCALL) loads its function after the arguments, in the original and in the
		-- recompiled printed call; with getfenv/setfenv that load is an environment lookup and must not be ordered
		-- before them (it forced the arguments into statements / table.pack; regress R4A_C1)
		if e.fn and e.fastcall then
			evalOrder(e.fn, list, me)
		end
		if lateObj then
			evalOrder(e.obj, list, me)
		end
	elseif t == "index" or (t == "bin" and LATE_OPS[e.op]) then
		local a, b = e.obj, e.key
		if t == "bin" then
			a, b = e.l, e.r
		end
		local la, lb = isCopyLeaf(a), isCopyLeaf(b)
		if not la then
			evalOrder(a, list, me)
		end
		if not lb then
			evalOrder(b, list, me)
		end
		if la then
			evalOrder(a, list, me)
		end
		if lb then
			evalOrder(b, list, me)
		end
	elseif t == "bin" then
		evalOrder(e.l, list, me)
		evalOrder(e.r, list, me)
	elseif t == "un" then
		evalOrder(e.e, list, me)
	elseif t == "ife" then
		evalOrder(e.c, list, me)
		evalOrder(e.a, list, me)
		evalOrder(e.b, list, me)
	elseif t == "table" then
		for _, it in e.items do
			local lk = it.k and isCopyLeaf(it.k)
			if it.k and not lk then
				evalOrder(it.k, list, me)
			end
			evalOrder(it.v, list, me)
			if lk then
				evalOrder(it.k, list, me)
			end
		end
	elseif t == "method" then
		evalOrder(e.obj, list, me)
	elseif t == "iife" then
		for _, st in e.stmts do
			for _, x in STMT_ORDER(st) do
				table.insert(list, x)
			end
		end
		evalOrder(e.value, list, me)
	end
	if e.seq then
		e.orderParent = parent
		table.insert(list, e)
	end
end

local function stmtOrder(s)
	local list = {}
	if s.t == "assign" then
		local late = {}
		for _, tg in s.targets do
			if tg.t == "index" then
				for _, x in { tg.obj, tg.key } do
					if isCopyLeaf(x, s) then
						table.insert(late, x) -- v16j: read by the store (regress RD008)
					else
						evalOrder(x, list)
					end
				end
			end
		end
		for _, v in s.values do
			evalOrder(v, list)
		end
		for _, x in late do
			evalOrder(x, list)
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
	-- v16j: one pass (the whole-block check in liftBlock passes long lists): the first j that has an earlier
	-- element i with a larger seq where one of the two has side effects, then the first such i -- the same pair
	-- the former all-pairs scan found (same results). maxAll / maxSide = largest seq so far of any / of a
	-- side-effecting element
	local maxAll, maxSide = -math.huge, -math.huge
	for j = 1, #list do
		local b = list[j]
		local bs = b.seq
		if maxSide > bs or (b.seqSide and maxAll > bs) then
			for i = 1, j - 1 do
				local a = list[i]
				if a.seq > bs and (a.seqSide or b.seqSide) then
					-- write out the value that ran too late at its own position (its definition point); falling back to
					-- the enclosing value only if that definition is unknown
					-- v16i: rather the outermost enclosing value that still ran before a (it contains b, so b is then
					-- evaluated in time too): `local v = math.floor(x / 2)` instead of splitting the call apart
					local x, guard = b, 0
					while x.orderParent and x.orderParent.seq and x.orderParent.seq < a.seq and guard < 64 do
						x = x.orderParent
						guard += 1
					end
					return x.seq, x.outer, x -- v16k fix_close: + the value itself (findOrderViolations)
				end
			end
		end
		if bs > maxAll then
			maxAll = bs
		end
		if b.seqSide and bs > maxSide then
			maxSide = bs
		end
	end
	return nil
end

-- v16k fix_k (CS v5): does evaluating e run a call (a call, a raw call or an inlined function body anywhere in it)?
-- Metamethods do not count (see findLateViolation); unknown node kinds do
Lifter.CS_NO_CALL = { k = true, reg = true, regref = true, upval = true, global = true, closure = true, vararg = true,
	self = true, outerlocal = true } -- v16k fix_k (CS v10): a Lifter field, no chunk-level local
function Lifter.hasCall(e)
	if type(e) ~= "table" then
		return false
	end
	local t = e.t
	if Lifter.CS_NO_CALL[t] then
		return false
	elseif t == "bin" then
		return Lifter.hasCall(e.l) or Lifter.hasCall(e.r)
	elseif t == "un" then
		return Lifter.hasCall(e.e)
	elseif t == "index" then
		return Lifter.hasCall(e.obj) or Lifter.hasCall(e.key)
	elseif t == "ife" then
		return Lifter.hasCall(e.c) or Lifter.hasCall(e.a) or Lifter.hasCall(e.b)
	elseif t == "method" then
		return Lifter.hasCall(e.obj)
	elseif t == "table" then
		for _, it in e.items do
			if Lifter.hasCall(it.k) or Lifter.hasCall(it.v) then
				return true
			end
		end
		return false
	end
	return true -- call, rawcall, iife, anything else
end
Lifter.csLateLeaves = {}
-- v16k fix_k (CS v5): the second order check's violation (list = the late order of a statement or of the block's
-- extra values): a late leaf b (Lifter.csLateLeaves) evaluated after an element a that started after b's original
-- read (a.seq > b.seq) and contains a call -- a call that can write b's cell then runs before b is read. Only the
-- leaves move between the two orders, so every new inversion pairs a leaf with an element it moved past; inversions
-- against metamethod-only effects are not cross-O call hazards. Same write-out choice as findOrderViolation
function Lifter.findLateViolation(list)
	local leaves = Lifter.csLateLeaves
	for j = 2, #list do
		local b = list[j]
		if leaves[b] then
			local bs = b.seq
			for i = 1, j - 1 do
				local a = list[i]
				if a.seq > bs and Lifter.hasCall(a) then
					local x, guard = b, 0
					while x.orderParent and x.orderParent.seq and x.orderParent.seq < a.seq and guard < 64 do
						x = x.orderParent
						guard += 1
					end
					return x.seq, x.outer
				end
			end
		end
	end
	return nil
end


