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

	Version v16j (work in progress). Changes since v16g (details at the `-- v16h:` / `-- v16i:` / `-- v16j:` comments,
	tests in regress.luau):
	  v16h  loop bodies print `if c then <rest> end` instead of `if not c then continue end <rest>` (tail guards);
	        `a and b and c` without nested parentheses
	  v16i  R046 multiple assignment not rebuilt across code that can observe captured targets; R047-R053
	        condition temporaries instead of the `_pc` state machine; R054 tail-guard nesting capped (per loop and
	        by total depth), long guard runs printed as guard clauses; R055 scope wrapping counts locals of
	        enclosing scopes; R056 closures inside and/or / if-expression values count as captures; R057
	        evaluation order: arithmetic, comparisons, concatenation, #, unary minus, field and global reads (and
	        imports when the chunk uses getfenv/setfenv) can run code and keep their order, stores to captured
	        locals stay after pending code, strict-order lifting when ordering does not converge; R058 one
	        condition temporary per function
	  v16j  R060 string escapes and R061 identifiers use ASCII classes (locale independent); R062 collision-free hash
	        padding for split constructors; R063 uncertain keyed stores stay statements to preserve array/hash
	        allocation; R064 value regions keep dead-result effects and their evaluation order; R065 de-inlined
	        calls to enclosing functions bind the exact closure definition (dominating, immutable, in scope) or
	        stay inlined
	        staged conditions use one collision-safe `cond` flag, oriented toward its consumer; first restrict
	        staging to condition regions that failed ordinary structuring (regress R047-R053, RF12)
	        loop-exit recovery after the ordinary retries: optimized breaks and continue tails (regress RF01-RF08)
	        converging condition exits keep their effects and skip only dead code / bare jumps (regress RF09-RF11)
]]

local Decompiler = {} --[[shared: names several modules assign; see src/README.md]] local ASSIGNS_LOCAL, CLOSURE_WRITTEN, CUR_BLOCK, DI_CHUNK, ENV_DYNAMIC, MENTIONS_REG, REF_CAPTURED, REJOIN_CTORS, encodedHashSize, isIdent, parseAuto, simplify

