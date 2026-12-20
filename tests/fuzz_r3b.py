"""fuzz_r3b.py -- random program generator + differential checker, round 3b (2026 session, gen_opus).

python fuzz_r3b.py BUILD SEED_START COUNT [modes...] [--configs O,g;O,g] [--dump SEED] [--extra OPTS] [--known]

Same CLI and output as fuzz_r2.py (FAIL lines, SUMMARY, normal-mode state-machine fallbacks, '# COMPLETE'), plus one
'SUMMARY [mode] pass X/Y {...}' line per mode.
Extra options: --extra ', deinline=false' (appended to the decompiler options of every mode), --known (also generate
constructs that hit already-known bugs, see KNOWN below; off by default so they do not mask new bugs).
With modes normal and roblox both selected, the roblox output must also equal the normal output (roblox_diff).

Validation fixes (2026-11-01, second gen_opus session; previous version kept as fuzz_r3b_orig_prev_agent.py):
pcall results of main* / helpers / closures are logged through R() (runtime error messages carry 't:LINE:' at g1/g2
-> false mismatches); long-bracket string keys get spaces (`t[[=[x]=]]` is a call with a long string); unary minus
before a literal starting with '-' is parenthesised (`--0` is a comment); `({..})[2]` instead of `{..}[2]`;
`select("#")` with no extra arguments; a new local is declared only after its initialiser was generated (no
self-references); s_funlit chooses its form before declaring the variable; the U+20AC utf8.char builtin is a KB1
construct (only with --known). Validated on seeds 0-199: 0 compile errors, 0 timeouts, 0 nondeterministic traces,
0 top-level errors (see validate_r3b.py).

Focus (beyond fuzz_r1 / fuzz_r2): O2 inlining / v16 DE-INLINING, expressions, constants and data.
  * 5-12 small local helpers per program (1-10 lines) of ~30 shapes: single / multiple / early returns, if-elseif
    returns, numeric / while loops (with break), and/or chains, calls to earlier helpers (nested inlining), varargs,
    upvalue reads (by value and by reference) and writes, parameter writes, function-typed parameters called with
    function literals, recursion, tables / strings / builtins inside helpers, side effects through a local logger
    (callee has upvalues) or a global logger (upvalue-free callee -> de-inlinable in nested functions too);
  * helpers called from many contexts: statements, expression values, if AND elseif / while / repeat-until
    conditions, empty-if conditions, and/or operands, comparisons, nested f(g(x)), arguments with side effects,
    extra arguments, constant arguments (constant folding), function-literal arguments, tail calls, multiple
    assignment, table constructors (also last multret item), interpolation, compound assignment with
    side-effecting keys, inside loops; from the defining function, from nested functions (main*), from closures
    inside them (outer local functions / upvalues), helpers local to main*, helpers in do-blocks whose register is
    reused afterwards, `local f = function` helpers, reassigned function locals, manual copies of helper bodies;
  * table constructors with holes / explicit nil / mixed positional, keyed and [expr] items / trailing multret
    calls / nesting, #t with holes, table.insert / remove / unpack / concat / clone / find / move;
  * string escapes (\\0, \\n, \\r, \\t, \\\\, quotes, ]], ]=], bytes >= 128, control chars, \\x, \\u{}, \\z), keyword
    keys, interpolation with nested expressions and braces; number edge constants (0/0, +-math.huge, -0, 1e308,
    5e-324, 0.1, 2^53+1, hex / binary / underscores, ...), // % ^ with negatives, bit32, math.*, string.*,
    select / raw* / type / typeof / table.* / vector (FASTCALL paths);
  * metamethods (__index function and table chains, __newindex, __call, __concat, __unm, __len, __eq, __lt, __le,
    __add .. __idiv, __pow, __mod, __iter) with every call logged;
  * Roblox-like code on a deterministic mock (game:GetService, Instance.new, :WaitForChild, :FindFirstChild,
    .Changed:Connect / GetPropertyChangedSignal callbacks fired synchronously, method chains).
Every observable effect goes through LOG (printed once at the end). Determinism: no tostring of tables / functions,
no pairs-order dependent output, no time / random, NaN printed as 'nan', strings printed byte-escaped, errors are
tables or level-0 strings, loop counters read-only, loops / recursion bounded.
"""
import sys, os, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import harness_r3 as H

# constructs that trigger already-known bugs (only generated with --known)
#   KB1: valid UTF-8 string constants whose continuation bytes are 0x80-0x9F / 0xAD (e.g. "\u{20AC}"): fmtString's
#        locale-dependent %c escapes those bytes only -> output is not valid UTF-8 (see found_r3b.luau, KB1_*).
#        Generated with --known: KNOWN_UTF8 string literals and utf8.char(.., 8364) == "..\u{20ac}" in s_builtins.
KNOWN_UTF8 = [b"\xe2\x82\xac", b"\xe2\x80\x94x", b"\xe3\x81\x82", b"\xc2\x80"]

PRELUDE = r'''local LOG = {}
local function esc(s)
	local o = {}
	for i = 1, #s do
		local b = string.byte(s, i)
		o[i] = if b >= 32 and b < 127 and b ~= 92 then string.char(b) else "\\" .. b
	end
	return table.concat(o)
end
local function fmt(v)
	local t = type(v)
	if t == "number" then
		if v ~= v then
			return "nan"
		end
		return string.format("%.17g", v)
	elseif t == "string" then
		return "'" .. esc(v) .. "'"
	elseif t == "vector" then
		return string.format("v(%.9g,%.9g,%.9g)", v.x, v.y, v.z)
	elseif t == "table" then
		local id = rawget(v, "id")
		return if id ~= nil then "T" .. tostring(id) else "tbl"
	elseif t == "boolean" or t == "nil" then
		return tostring(v)
	end
	return t
end
local function log(...)
	local n = select("#", ...)
	local p = {}
	for i = 1, n do
		p[i] = fmt((select(i, ...)))
	end
	LOG[#LOG + 1] = table.concat(p, " ")
end
function glog(...)
	log(...)
end
local function T(x)
	log("T", x)
	return x
end
function GT(x)
	log("GT", x)
	return x
end
local function E(e)
	if type(e) == "table" then
		return rawget(e, "code") or "tbl"
	end
	return (string.gsub(tostring(e), "^[^\n]-:%d+: ", ""))
end
local function R(ok, ...)
	if ok then
		return ok, ...
	end
	return ok, E((...))
end
local D = {3, -2, 0.5, 7, 0, 10, -7, 2, 1, 4}
local SD = {"abc", "Hello", "", "x y", "a\0b", "end"}
local KC = 0
local function K(k)
	KC += 1
	log("K", k)
	return k
end'''

PRELUDE_OBJ = r'''local MT = {}
local VID = 0
local function V(n)
	VID += 1
	return setmetatable({n = n, id = VID}, MT)
end
local function N(x)
	if type(x) == "table" then
		return rawget(x, "n")
	end
	return x
end
MT.__add = function(a, b) log("__add", N(a), N(b)) return V(N(a) + N(b)) end
MT.__sub = function(a, b) log("__sub", N(a), N(b)) return V(N(a) - N(b)) end
MT.__mul = function(a, b) log("__mul", N(a), N(b)) return V(N(a) * N(b)) end
MT.__div = function(a, b) log("__div", N(a), N(b)) return V(N(a) / N(b)) end
MT.__mod = function(a, b) log("__mod", N(a), N(b)) return V(N(a) % N(b)) end
MT.__idiv = function(a, b) log("__idiv", N(a), N(b)) return V(N(a) // N(b)) end
MT.__pow = function(a, b) log("__pow", N(a), N(b)) return V(N(a) ^ N(b)) end
MT.__unm = function(a) log("__unm", N(a)) return V(-N(a)) end
MT.__concat = function(a, b) log("__concat", N(a), N(b)) return tostring(N(a)) .. "&" .. tostring(N(b)) end
MT.__len = function(a) log("__len", N(a)) return 2 * N(a) end
MT.__eq = function(a, b) log("__eq", N(a), N(b)) return N(a) == N(b) end
MT.__lt = function(a, b) log("__lt", N(a), N(b)) return N(a) < N(b) end
MT.__le = function(a, b) log("__le", N(a), N(b)) return N(a) <= N(b) end
MT.__call = function(self, x, y) log("__call", N(self), x, y) return N(self) + (x or 0), "c" end
MT.__index = function(t, k) log("__index", k) if k == "dbl" then return 2 * rawget(t, "n") end return nil end
MT.__newindex = function(t, k, v) log("__newindex", k, v) rawset(t, k, v) end
MT.__iter = function(t)
	local i = 0
	return function()
		i += 1
		if i <= 3 then
			return i, rawget(t, "n") * i
		end
		return nil
	end
end
local BASEC = {greet = function(self, x) log("greet", rawget(self, "id"), x) return "hi" .. tostring(x) end, kind = "base"}
local MIDC = setmetatable({mid = function(self) return "mid" end}, {__index = BASEC})
local FNC = setmetatable({}, {__index = function(t, k) log("FNC.__index", k) return MIDC[k] end})
local function C(id)
	return setmetatable({id = id}, {__index = FNC})
end'''

PRELUDE_RBX = r'''local function Signal()
	local s = {list = {}}
	function s:Connect(fn)
		table.insert(self.list, fn)
		local c = {}
		function c.Disconnect()
			local i = table.find(s.list, fn)
			if i then
				table.remove(s.list, i)
			end
		end
		return c
	end
	function s:Fire(...)
		local l = table.clone(self.list)
		for i = 1, #l do
			l[i](...)
		end
	end
	return s
end
local IID = 0
local PROPS, KIDS, SIGS, PSIG = {}, {}, {}, {}
local IM = {}
local IMT = {}
IMT.__index = function(o, k)
	local p = PROPS[o]
	if p[k] ~= nil then
		return p[k]
	end
	if IM[k] then
		return IM[k]
	end
	if k == "Changed" then
		return SIGS[o]
	end
	for _, c in ipairs(KIDS[o]) do
		if PROPS[c].Name == k then
			return c
		end
	end
	return nil
end
IMT.__newindex = function(o, k, v)
	local p = PROPS[o]
	if k == "Parent" then
		local old = p.Parent
		if old then
			local l = KIDS[old]
			local i = table.find(l, o)
			if i then
				table.remove(l, i)
			end
		end
		if v then
			table.insert(KIDS[v], o)
		end
	end
	p[k] = v
	SIGS[o]:Fire(k)
	if PSIG[o][k] then
		PSIG[o][k]:Fire()
	end
end
local function newInst(cls, name)
	IID += 1
	local o = setmetatable({id = "I" .. IID}, IMT)
	PROPS[o] = {ClassName = cls, Name = name or cls}
	KIDS[o] = {}
	SIGS[o] = Signal()
	PSIG[o] = {}
	return o
end
function IM:FindFirstChild(n)
	for _, c in ipairs(KIDS[self]) do
		if PROPS[c].Name == n then
			return c
		end
	end
	return nil
end
function IM:WaitForChild(n)
	local c = self:FindFirstChild(n)
	if not c then
		c = newInst("Model", n)
		c.Parent = self
	end
	return c
end
function IM:GetChildren()
	return table.clone(KIDS[self])
end
function IM:IsA(c)
	return PROPS[self].ClassName == c
end
function IM:GetFullName()
	local p = PROPS[self].Parent
	if p then
		return p:GetFullName() .. "." .. PROPS[self].Name
	end
	return PROPS[self].Name
end
function IM:Destroy()
	self.Parent = nil
end
function IM:GetService(n)
	return self:FindFirstChild(n) or self:WaitForChild(n)
end
function IM:GetPropertyChangedSignal(k)
	local s = PSIG[self][k]
	if not s then
		s = Signal()
		PSIG[self][k] = s
	end
	return s
end
function IM:SetAttribute(k, v)
	PROPS[self]["@" .. k] = v
	SIGS[self]:Fire("@" .. k)
end
function IM:GetAttribute(k)
	return PROPS[self]["@" .. k]
end
game = newInst("DataModel", "game")
workspace = game:GetService("Workspace")
Instance = {new = function(cls, parent)
	local o = newInst(cls)
	if parent then
		o.Parent = parent
	end
	return o
end}
Vector3 = {new = function(x, y, z) return vector.create(x or 0, y or 0, z or 0) end}'''

NUM_LITS = ["0", "1", "2", "3", "5", "7", "10", "-1", "-3", "0.5", "1.5", "-2.25", "0.1", "100", "1e3", "0x10",
            "0xff", "1_000", "0b101", "12.75", "1e-3", "3.14159", "-0", "0.2", "255", "1024", "-100", "2^10"]
SPECIAL_NUMS = ["0/0", "-(0/0)", "math.huge", "-math.huge", "1e308", "5e-324", "2^53+1", "2^53", "1e309", "-1e309", "-0",
                "0x7FFFFFFF", "0xFFFFFFFF", "0xFFFFFFFFFFFFFFFF", "2^63", "-2^63", "1.7976931348623157e308",
                "2.2250738585072014e-308", "4.9e-324", "0.1 + 0.2", "1/3", "-1/3", "9007199254740993",
                "123456789012345678", "1e-310", "-5e-324", "0.1", "1e15", "1e16", "-1e-7", "123.456e2",
                "0x1p4" if False else "16", "1e100", "2^-1074", "-0.0", "0.0", "100000000000000000000"]
STR_POOL = [b"", b"a", b"abc", b"Hello", b"x y", b"a\0b", b"\0", b"\nstart", b"line1\nline2", b"tab\there",
            b"cr\rlf\n", b"back\\slash", b'q"uote', b"s'ingle", b"]]", b"x]]y", b"]=]", b"[[x]]", b"--[[c", b"--",
            b"\x80\xff", b"\x01\x1f\x7f", b"%d%s%%", b"{brace}", b"`tick`", b"end", b"nil", b"and", b"\r\n",
            b"\\n", b"\x00\x00z", b"\xc3\xa9t\xc3\xa9", b"\xff\xfe", b"0x10", b"12", b" 7 ", b"1e2", b"-0",
            b"long string with several words to make it longer than forty bytes", b"\t", b"\x7f", b"$1",
            b"\xc3\xa9\xc3\xa0", b"\xd0\xb4\xd0\xb0", b"a.b.c", b"A-Z", b"%", b"\\"]
KEYWORD_KEYS = ["end", "nil", "and", "or", "not", "if", "then", "for", "in", "do", "while", "until", "repeat",
                "return", "break", "local", "function", "true", "false", "else", "elseif", "continue", "type",
                "typeof", "export", "self", "_", "__index", "1a", "a b", "", "a\0b", "x-y", "goto", "_G"]
SERVICES = ["Players", "ReplicatedStorage", "RunService", "Lighting", "Workspace", "TweenService"]
CLASSES = ["Part", "Folder", "Model", "IntValue", "StringValue", "Script"]


class Helper:
    def __init__(self, name, params, ret, shape, nups, level, apply_f=False):
        self.name = name        # Lua local name
        self.params = params    # list of 'n' / 's' / 'f'
        self.ret = ret          # 'n' 'b' 's' 'v' 'nn' 't'
        self.shape = shape
        self.nups = nups        # True if it references upvalues (logger / BASE / ACC / ...)
        self.level = level
        self.apply_f = apply_f  # first param is a function n -> n


class Sc:
    """lexical scope: vars = [(name, type, readonly)], helpers visible, flags"""

    def __init__(self, vars, helpers, loop=None, func=False, level="top", depth=0, objs=False, rbx=False):
        self.vars, self.helpers, self.loop, self.func, self.level, self.depth = vars, helpers, loop, func, level, depth
        self.objs, self.rbx = objs, rbx

    def child(self, **kw):
        s = Sc(list(self.vars), list(self.helpers), self.loop, self.func, self.level, self.depth + 1, self.objs, self.rbx)
        for k, v in kw.items():
            setattr(s, k, v)
        return s

    def of(self, *types, rw=False):
        return [n for n, t, ro in self.vars if t in types and not (rw and ro)]


class Gen:
    def __init__(self, seed, known=False):
        self.r = random.Random(seed)
        self.known = known
        self.uid = 0
        self.objs = self.r.random() < 0.45
        self.rbx = self.r.random() < 0.35
        self.top_helpers = []
        self.lines_before_main = []

    def nm(self, p="v"):
        self.uid += 1
        return f"{p}{self.uid}"

    # ------------------------------------------------------------------ literals
    def lua_str(self, bs):
        r = self.r
        printable = all(32 <= b < 127 or b == 10 for b in bs)
        if printable and r.random() < 0.15 and b"]]" not in bs and not bs.startswith(b"\n") and not bs.endswith(b"]") \
                and b"\n" not in bs:
            lvl = "=" * r.randint(0, 2)
            return f"[{lvl}[{bs.decode()}]{lvl}]"
        try:
            u = bs.decode("utf-8")
        except UnicodeDecodeError:
            u = None
        q = r.choice(['"', "'"])
        out = []
        if u is not None and any(ord(c) > 127 for c in u) and r.random() < 0.5:
            for c in u:
                o = ord(c)
                if o > 127:
                    out.append(f"\\u{{{o:x}}}" if r.random() < 0.7 else c)
                elif c == q or c == "\\":
                    out.append("\\" + c)
                elif 32 <= o < 127:
                    out.append(c)
                else:
                    out.append(f"\\{o:03d}")
            return q + "".join(out) + q
        for i, b in enumerate(bs):
            ch = chr(b)
            if ch == q or ch == "\\":
                out.append("\\" + ch)
            elif ch == "\n":
                out.append(r.choice(["\\n", "\\010", "\\x0a"]))
            elif ch == "\r":
                out.append(r.choice(["\\r", "\\013", "\\x0D"]))
            elif ch == "\t":
                out.append(r.choice(["\\t", "\\009", "\t"]))
            elif ch == "\0":
                out.append(r.choice(["\\0" if not (i + 1 < len(bs) and 48 <= bs[i + 1] <= 57) else "\\000", "\\000", "\\x00"]))
            elif 32 <= b < 127:
                out.append(ch)
            else:
                out.append(r.choice([f"\\{b:03d}", f"\\x{b:02x}", f"\\x{b:02X}"]))
        s = "".join(out)
        if len(s) > 6 and r.random() < 0.08:
            k = r.randint(1, len(s) - 1)
            # \z skips the following whitespace (must not split an escape)
            if "\\" not in s[max(0, k - 4):k + 1]:
                s = s[:k] + "\\z   " + s[k:]
        return q + s + q

    def bkey(self, lit):
        """[lit] for an index / constructor key: a long-bracket literal right after '[' would open a long string"""
        return f"[ {lit} ]" if lit.startswith("[") else f"[{lit}]"

    def str_lit(self):
        r = self.r
        if self.known and r.random() < 0.1:
            return self.lua_str(r.choice(KNOWN_UTF8))
        if r.random() < 0.12:
            bs = bytes(r.choice([r.randint(0, 255), r.randint(32, 126), r.randint(32, 126), r.randint(0, 31)])
                       for _ in range(r.randint(0, 6)))
            if not self.known:
                bs = self._avoid_known(bs)
            return self.lua_str(bs)
        return self.lua_str(r.choice(STR_POOL))

    def _avoid_known(self, bs):
        try:
            u = bs.decode("utf-8")
        except UnicodeDecodeError:
            return bs
        if any(0x80 <= b <= 0x9F or b == 0xAD for b in bs):
            return bytes(b if b < 128 else 0xFF for b in bs)  # invalid UTF-8 -> printed fully escaped
        return bs

    def neg(self, x):
        """unary minus; '-' before a literal starting with '-' would start a comment"""
        return f"-({x})" if x.startswith("-") else f"-{x}"

    def num_lit(self):
        return self.r.choice(NUM_LITS)

    # ------------------------------------------------------------------ expressions
    def helpers_of(self, sc, *rets):
        return [h for h in sc.helpers if h.ret in rets]

    def args_for(self, sc, h, d):
        r = self.r
        out = []
        for i, pt in enumerate(h.params):
            if pt == "f":
                out.append(self.fn_arg(sc, d))
            elif pt == "s":
                out.append(self.sval(sc, d + 1))
            else:
                c = r.random()
                if c < 0.15:
                    out.append(r.choice(["1", "2", "3", "0", "-1", "0.5", "7"]))   # constant argument (folding)
                elif c < 0.55:
                    vs = sc.of("n", "i")
                    out.append(r.choice(vs) if vs else self.num_lit())
                else:
                    out.append(self.nval(sc, d + 1))
        if r.random() < 0.06:
            out.append(r.choice(["T(0)", "GT(1)", "K(2)", '"extra"']))  # extra argument: evaluated, then dropped
        return ", ".join(out)

    def fn_arg(self, sc, d):
        r = self.r
        k = r.randrange(5)
        nh = [h for h in self.helpers_of(sc, "n") if h.params == ["n"]]
        if k == 0 and nh:
            return r.choice(nh).name
        if k == 1:
            return f"function(q) return q * {r.choice(['2', '3', '-1', '0.5'])} + {r.choice(['1', '0', '7'])} end"
        if k == 2:
            return "function(q) glog(\"lit\", q) return q - 1 end"
        if k == 3:
            vs = sc.of("n", "i")
            v = r.choice(vs) if vs else "1"
            return f"function(q) return q + {v} end"
        return "function(q) if q > 2 then return q // 2 end return q * 3 end"

    def hcall(self, sc, d, rets=("n",)):
        hs = self.helpers_of(sc, *rets)
        if not hs:
            return None
        h = self.r.choice(hs)
        return f"{h.name}({self.args_for(sc, h, d)})"

    def ival(self, sc, d=0):
        """small finite integer"""
        r = self.r
        k = r.randrange(9)
        vs = sc.of("i")
        if k < 3 and vs:
            return r.choice(vs)
        if k == 3 and sc.of("a"):
            return f"#{r.choice(sc.of('a'))}"
        if k == 4 and sc.of("n"):
            return f"math.floor({r.choice(sc.of('n'))}) % {r.choice([3, 4, 5, 7])}"
        if k == 5 and sc.of("s"):
            return f"#{r.choice(sc.of('s'))}"
        if k == 6:
            return "select(\"#\"" + "".join(", " + r.choice(['nil', '1', '2']) for _ in range(r.randint(0, 3))) + ")"
        return str(r.choice([0, 1, 2, 3, 4, 5]))

    def nval(self, sc, d=0):
        """finite number"""
        r = self.r
        if d > 3:
            vs = sc.of("n", "i")
            return r.choice(vs) if vs and r.random() < 0.7 else self.num_lit()
        k = r.randrange(100)
        if k < 22:
            vs = sc.of("n", "i")
            if vs:
                return r.choice(vs)
        if k < 32:
            return self.num_lit()
        if k < 55:
            c = self.hcall(sc, d)
            if c:
                return c
        if k < 70:
            op = r.choice(["+", "-", "*", "+", "-", "*", "/", "//", "%", "%"])
            a = self.nval(sc, d + 1)
            if op in ("/", "//", "%"):
                b = r.choice(["2", "3", "-3", "4", "0.5", "7", "-2"])
            else:
                b = self.nval(sc, d + 1)
            return f"({a} {op} {b})"
        if k < 73:
            return self.neg(self.nval(sc, d + 1))
        if k < 80:
            a, b = self.nval(sc, d + 1), self.nval(sc, d + 1)
            return r.choice([f"math.max({a}, {b})", f"math.min({a}, {b}, 3)", f"math.abs({a})", f"math.floor({a})",
                             f"math.ceil({a} / 2)", f"math.clamp({a}, -5, 5)", f"math.sign({a})", f"math.round({a} / 3)",
                             f"math.fmod({a}, 3)", f"bit32.band(math.floor({a}) % 256, 0x0f)", f"select(2, {a}, {b})",
                             f"(select(\"#\", {a}, {b}))"])
        if k < 85:
            return f"(if {self.bval(sc, d + 1)} then {self.nval(sc, d + 1)} else {self.nval(sc, d + 1)})"
        if k < 88:
            return f"({self.bval(sc, d + 1)} and {self.nval(sc, d + 1)} or {self.nval(sc, d + 1)})"
        if k < 92:
            return f"{r.choice(['T', 'GT'])}({self.nval(sc, d + 1)})"
        if k < 94 and sc.of("s"):
            return f"#{r.choice(sc.of('s'))}"
        if k < 96 and sc.of("a"):
            return f"#{r.choice(sc.of('a'))}"
        if k < 98 and sc.of("o"):
            return f"{r.choice(sc.of('o'))}.n"
        c = self.hcall(sc, d)
        return c or self.num_lit()

    def bval(self, sc, d=0):
        r = self.r
        k = r.randrange(100)
        if d > 3:
            return f"{self.nval(sc, 4)} {r.choice(['<', '>', '==', '~=', '<=', '>='])} {self.nval(sc, 4)}"
        if k < 30:
            c = self.hcall(sc, d, ("b",))
            if c:
                return r.choice([c, c, f"not {c}"])
        if k < 60:
            return f"{self.nval(sc, d + 1)} {r.choice(['<', '>', '==', '~=', '<=', '>='])} {self.nval(sc, d + 1)}"
        if k < 68:
            return f"({self.bval(sc, d + 1)} {r.choice(['and', 'or'])} {self.bval(sc, d + 1)})"
        if k < 72:
            return f"not ({self.bval(sc, d + 1)})"
        if k < 76 and sc.of("s"):
            return f"{r.choice(sc.of('s'))} {r.choice(['<', '<=', '==', '~=', '>'])} {self.sval(sc, d + 1)}"
        if k < 80 and len(sc.of("o")) >= 1:
            a, b = r.choice(sc.of("o")), r.choice(sc.of("o"))
            return f"{a} {r.choice(['<', '<=', '==', '~=', '>', '>='])} {b}"
        if k < 83:
            return f"rawequal({self.nval(sc, d + 1)}, {self.nval(sc, d + 1)})"
        if k < 86:
            return f"type({self.nval(sc, d + 1)}) == \"number\""
        if k < 90:
            return f"T({self.nval(sc, d + 1)} > {self.nval(sc, d + 1)})"
        c = self.hcall(sc, d, ("b",))
        return c or "true"

    def sval(self, sc, d=0):
        r = self.r
        if d > 3:
            vs = sc.of("s")
            return r.choice(vs) if vs and r.random() < 0.6 else self.str_lit()
        k = r.randrange(100)
        if k < 18 and sc.of("s"):
            return r.choice(sc.of("s"))
        if k < 32:
            return self.str_lit()
        if k < 50:
            c = self.hcall(sc, d, ("s",))
            if c:
                return c
        if k < 60:
            return f"{self.sval(sc, d + 1)} .. {self.sval(sc, d + 1)}"
        if k < 66:
            return f"tostring({self.nval(sc, d + 1)})"
        if k < 72:
            return self.interp(sc, d + 1)
        if k < 80:
            s = self.sval(sc, d + 1)
            return r.choice([f"string.upper({s})", f"({s}):lower()", f"string.sub({s}, 2, -1)", f"({s}):rep(2, \"|\")",
                             f"string.reverse({s})", f"string.format(\"%s=%d\", {s}, {self.ival(sc, d + 1)})",
                             f"string.format(\"%5.2f|%q\", {self.nval(sc, d + 1)}, {s})", f"({s}):sub(-2)",
                             f"string.rep({s}, {self.ival(sc, d + 1)} % 3)", f"(string.gsub({s}, \"%a\", \"<%0>\"))",
                             f"string.char(65 + {self.ival(sc, d + 1)} % 26)"])
        if k < 86:
            return f"({self.nval(sc, d + 1)} .. \"\")"
        if k < 90 and sc.of("o"):
            return f"({r.choice(sc.of('o'))} .. {self.str_lit()})"
        c = self.hcall(sc, d, ("s",))
        return c or self.str_lit()

    def interp(self, sc, d):
        r = self.r
        parts = []
        for _ in range(r.randint(1, 3)):
            txt = r.choice(["", "a", "x=", " ", "\\{", "}", "%", "%d", "\\`", "\\n", "\\\\", "--", "]]", "é"])
            parts.append(txt)
            e = r.randrange(5)
            if e == 0:
                parts.append("{" + self.nval(sc, d + 1) + "}")
            elif e == 1:
                parts.append("{" + self.sval(sc, d + 1) + "}")
            elif e == 2:
                parts.append("{" + self.bval(sc, d + 1) + "}")
            elif e == 3:
                c = self.hcall(sc, d + 1, ("n", "s", "b"))
                parts.append("{" + (c or "nil") + "}")
            else:
                inner = "`in{" + self.nval(sc, d + 2) + "}`"
                parts.append("{" + inner + "}")
        return "`" + "".join(parts) + "`"

    def anyval(self, sc, d=0):
        r = self.r
        k = r.randrange(10)
        if k < 4:
            return self.nval(sc, d)
        if k < 6:
            return self.bval(sc, d)
        if k < 8:
            return self.sval(sc, d)
        if k == 8:
            return r.choice(["nil", "true", "false"])
        c = self.hcall(sc, d, ("nn", "v", "t"))
        return c or "nil"

    # ------------------------------------------------------------------ helpers (callees)
    def make_helper(self, sc, level):
        """-> (lines, Helper). Bodies only use params, globals, BASE / ACC / logger upvalues, earlier helpers."""
        r = self.r
        name = self.nm("h")
        np = r.choice([1, 1, 2, 2, 2, 3])
        ps = [f"{name}_{c}" for c in "abc"[:np]]
        hsc = Sc([(p, "n", False) for p in ps], list(sc.helpers), func=True, level=level, depth=2)
        # body expressions in helpers: shallower, and they call earlier helpers only sometimes
        def nv(d=1):
            return self.nval(hsc, d + 1)

        def bv(d=1):
            return self.bval(hsc, d + 1)
        lg = r.choice(["glog", "glog", "log"])
        nups = lg == "log"
        a = ps[0]
        b = ps[1] if np > 1 else ps[0]
        shape = r.randrange(32)
        params = ["n"] * np
        ret = "n"
        body = []
        if shape == 0:
            body = [f"return {nv()}"]
        elif shape == 1:
            body = [f"return {a} * {r.choice(['2', '3', '-1', '0.5'])} + {b}"]
        elif shape == 2:
            t = self.nm("t")
            body = [f"local {t} = {nv()}", f"{lg}(\"{name}\", {t})", f"return {t} + {a}"]
        elif shape == 3:
            body = [f"if {bv()} then", f"\treturn {nv()}", "end", f"return {nv()}"]
        elif shape == 4:
            body = [f"if {a} > {b} then", f"\treturn {a} - {b}", f"elseif {a} < {r.choice(['-1', '0', '1'])} then",
                    f"\treturn -{a}", "end", f"return {nv()}"]
        elif shape == 5:
            s, i = self.nm("s"), self.nm("i")
            body = [f"local {s} = {nv()}", f"for {i} = 1, {r.randint(1, 4)} do", f"\t{s} = ({s} + {a} * {i}) % 1000"]
            if r.random() < 0.4:
                body += [f"\tif {s} > {r.choice(['5', '20', '100'])} then", "\t\tbreak", "\tend"]
            body += ["end", f"return {s}"]
        elif shape == 6:
            n_, s = self.nm("n"), self.nm("s")
            body = [f"local {n_}, {s} = 0, {a}", f"while {n_} < {r.randint(1, 3)} and {s} < 1e6 do", f"\t{n_} += 1",
                    f"\t{s} = {s} * 2 + {b}", "end", f"return {s} + {n_}"]
        elif shape == 7:
            body = [f"return ({bv()} and {nv()} or {nv()}) + {a}"]
        elif shape == 8:
            hs = [h for h in self.helpers_of(hsc, "n") if not h.apply_f]
            if hs:
                h1, h2 = r.choice(hs), r.choice(hs)
                body = [f"return {h1.name}({self.args_for(hsc, h1, 2)}) * 2 - {h2.name}({self.args_for(hsc, h2, 2)})"]
            else:
                body = [f"return {a} + 1"]
        elif shape == 9:
            body = [f"{a} = {a} + {r.choice(['1', '2', b])}", f"if {a} > {r.choice(['3', '5', '0'])} then",
                    f"\t{a} = {a} % 3", "end", f"return {a} * {b}"]
        elif shape == 10:
            nups = True
            body = [f"return {a} * 2 + BASE"]
        elif shape == 11:
            nups = True
            body = [f"ACC += {a}", f"return ACC"]
        elif shape == 12:
            t = self.nm("t")
            body = [f"local {t} = {{{a}, {b}, {a} + {b}}}", f"return #{t} + {t}[2]"]
        elif shape == 13:
            body = [f"return #(tostring({a}) .. \"x\") + {b}"]
        elif shape == 14:
            body = [f"return math.max({a}, {b}) + bit32.band(math.floor(math.abs({a})) % 1024, 7)"]
        elif shape == 15:
            nups = True
            body = [f"return T({a}) + T({b})"]
        elif shape == 16:
            body = [f"return GT({a}) - {b}"]
        elif shape == 17:   # boolean, side effect through a logger
            ret = "b"
            body = [f"{lg}(\"{name}\", {a})", f"return {a} % 2 == {r.choice(['0', '1'])}"]
        elif shape == 18:
            ret = "b"
            body = [f"return {a} > {b}"]
        elif shape == 19:
            ret = "b"
            body = [f"if {a} > {b} then", "\treturn true", "end", f"{lg}(\"{name}\")", f"return {a} == {b}"]
        elif shape == 20:
            ret = "b"
            body = [f"return not ({a} < {b}) or {a} ~= {a}"]
        elif shape == 21:   # string result
            ret = "s"
            body = [f"return \"<\" .. tostring({a}) .. \">\""]
        elif shape == 22:
            ret = "s"
            params[0] = "s"
            body = [f"return {a} .. \"-\" .. string.rep(\"ab\", {b if np > 1 else '2'} % 3)"]
            if np == 1:
                body = [f"return string.upper({a}) .. {a}:lower()"]
        elif shape == 23:
            ret = "s"
            body = [f"{lg}(\"{name}\", {a})", f"return `{a}:{{{a}}}|{{{b} * 2}}`".replace(f"`{a}:", "`v:")]
        elif shape == 24:   # no result
            ret = "v"
            body = [f"{lg}(\"{name}\", {a}, {b})"]
        elif shape == 25:
            ret = "v"
            nups = True
            body = [f"TBL[#TBL + 1] = {a}", f"if #TBL > 3 then", "\ttable.remove(TBL, 1)", "end"]
        elif shape == 26:   # two results
            ret = "nn"
            body = [f"return {a} + 1, {b} * 2"]
        elif shape == 27:
            ret = "nn"
            body = [f"if {a} > {b} then", f"\treturn {a}, {b}", "end", f"return {b}, {a}"]
        elif shape == 28:   # function-typed first parameter, called inside
            if np == 1:
                ps.append(f"{name}_b")
                np = 2
            params = ["f"] + ["n"] * (np - 1)
            f_, x_ = ps[0], ps[1]
            body = r.choice([[f"return {f_}({x_}) + 1"], [f"local y = {f_}({x_})", f"return y * y"],
                             [f"if {x_} > 0 then", f"\treturn {f_}({x_})", "end", f"return {x_}"],
                             [f"{f_}({x_})", f"return {x_}"]])
            hh = Helper(name, params, "n", shape, nups, level, apply_f=True)
            return [f"local function {name}({', '.join(ps)})"] + ["\t" + l for l in body] + ["end"], hh
        elif shape == 29:   # table result
            ret = "t"
            body = [f"return {{{a}, nil, {b}}}"] if r.random() < 0.5 else [f"return {{x = {a}, {b}, [3] = {a}}}"]
        elif shape == 30:   # unused parameter / param written before read
            body = [f"{b} = 5", f"return {a} + {b}"] if np > 1 else [f"{a} = 5", f"return {a}"]
        else:               # longer helper: loop + early return inside the loop
            i = self.nm("i")
            body = [f"for {i} = 1, 3 do", f"\tif {a} * {i} > {r.choice(['4', '6', '10'])} then",
                    f"\t\t{lg}(\"{name}\", {i})", f"\t\treturn {i}", "\tend", "end", f"return {nv()}"]
        h = Helper(name, params, ret, shape, nups, level)
        kind = r.random()
        if kind < 0.12 and ret in ("n", "b"):
            # `local f = function` form (also inlinable)
            head = f"local {name} = function({', '.join(ps)})"
        else:
            head = f"local function {name}({', '.join(ps)})"
        return [head] + ["\t" + l for l in body] + ["end"], h

    # ------------------------------------------------------------------ statements
    def block(self, sc, n=None):
        out = []
        for _ in range(n if n is not None else self.r.randint(1, 4 if sc.depth < 3 else 2)):
            out += self.stmt(sc)
        return out

    def ind(self, lines):
        return ["\t" + l for l in lines]

    def newvar(self, sc, t, p="v", ro=False):
        v = self.nm(p)
        sc.vars.append((v, t, ro))
        return v

    def stmt(self, sc):
        r = self.r
        deep = sc.depth >= 4
        table_ = [
            ("local_n", 5), ("local_call", 10), ("assign", 4), ("log", 11), ("hstmt", 6), ("if", 9 if not deep else 3),
            ("empty_if", 3), ("while", 3 if not deep else 0), ("repeat", 2 if not deep else 0),
            ("for", 4 if not deep else 0), ("forin", 2 if not deep else 0), ("closure", 4 if not deep else 1),
            ("funlit", 2), ("table", 5), ("string", 4), ("special", 2), ("builtins", 4), ("meta", 5 if sc.objs else 0),
            ("rbx", 6 if sc.rbx else 0), ("pcall", 2), ("do", 2 if not deep else 0), ("multi", 4), ("compound", 3),
            ("ret", 2 if sc.func else 0), ("brk", 3 if sc.loop else 0), ("lhelper", 2 if sc.level != "top" and not deep else 0),
            ("copy", 1), ("order", 2), ("reassign", 1 if not deep else 0), ("vararg", 1), ("rec", 1),
        ]
        tot = sum(w for _, w in table_)
        x = r.randrange(tot)
        for k, w in table_:
            if x < w:
                return getattr(self, "s_" + k)(sc)
            x -= w
        return []

    # each s_* returns a list of lines (indentation relative to the current block)
    def s_local_n(self, sc):
        e = self.nval(sc)
        return [f"local {self.newvar(sc, 'n')} = {e}"]

    def s_local_call(self, sc):
        r = self.r
        k = r.randrange(7)
        if k == 0:
            c = self.hcall(sc, 0, ("nn",))
            if c:
                if r.random() < 0.5:
                    a, b = self.nm(), self.nm()
                    l = [f"local {a}, {b} = {c}"]
                    sc.vars += [(a, "n", False), (b, "n", False)]
                    return l + [f"log({a}, {b})"]
                a, b, cc = self.nm(), self.nm(), self.nm()
                l = [f"local {a}, {b}, {cc} = {c}"]
                sc.vars += [(a, "n", False), (b, "n", False)]
                return l + [f"log({a}, {b}, {cc})"]
        if k == 1:
            c = self.hcall(sc, 0, ("s",))
            if c:
                e = c
                return [f"local {self.newvar(sc, 's')} = {e}"]
        if k == 2:
            c = self.hcall(sc, 0, ("b",))
            if c:
                v = self.nm("b")
                return [f"local {v} = {c}", f"log({v})"]
        if k == 3:
            c = self.hcall(sc, 0, ("v", "t"))
            if c:
                v = self.nm("z")
                return [f"local {v} = {c}", f"log({v} == nil, type({v}))"]
        c = self.hcall(sc, 0)
        if not c:
            return self.s_local_n(sc)
        if r.random() < 0.4:
            c = f"{c} {r.choice(['+', '-', '*'])} {self.nval(sc, 1)}"
        e = c
        return [f"local {self.newvar(sc, 'n')} = {e}"]

    def s_assign(self, sc):
        r = self.r
        vs = sc.of("n", rw=True)
        if not vs:
            return self.s_local_n(sc)
        v = r.choice(vs)
        k = r.randrange(4)
        if k == 0:
            return [f"{v} = ({self.nval(sc)}) % 1000"]
        if k == 1:
            return [f"{v} {r.choice(['+=', '-=', '*='])} {self.nval(sc, 1)}", f"{v} %= 997"]
        if k == 2:
            c = self.hcall(sc, 0)
            return [f"{v} = {c or self.nval(sc)}"]
        return [f"{v} = if {self.bval(sc)} then {self.nval(sc, 1)} else {v}"]

    def s_log(self, sc):
        r = self.r
        items = []
        for _ in range(r.randint(1, 4)):
            k = r.randrange(10)
            if k < 5:
                items.append(self.nval(sc))
            elif k < 7:
                items.append(self.bval(sc))
            elif k < 9:
                items.append(self.sval(sc))
            else:
                items.append(self.anyval(sc))
        if r.random() < 0.15:
            c = self.hcall(sc, 0, ("nn",))
            if c:
                items.append(c)   # multret last argument
        if r.random() < 0.1:
            c = self.hcall(sc, 0, ("nn",))
            if c:
                items.insert(0, f"({c})")
        return [f"log({', '.join(items)})"]

    def s_hstmt(self, sc):
        r = self.r
        hs = sc.helpers
        if not hs:
            return self.s_log(sc)
        h = r.choice(hs)
        return [f"{h.name}({self.args_for(sc, h, 0)})"]

    def cond(self, sc):
        r = self.r
        k = r.randrange(10)
        if k < 4:
            c = self.hcall(sc, 0, ("b",))
            if c:
                if r.random() < 0.3:
                    return f"{c} {r.choice(['and', 'or'])} {self.bval(sc, 1)}"
                return c if r.random() < 0.75 else f"not {c}"
        if k < 6:
            c = self.hcall(sc, 0, ("n",))
            if c:
                return f"{c} {r.choice(['>', '<', '>=', '<=', '==', '~='])} {self.nval(sc, 1)}"
        return self.bval(sc)

    def s_if(self, sc):
        r = self.r
        out = [f"if {self.cond(sc)} then"] + self.ind(self.block(sc.child()))
        for _ in range(r.choice([0, 1, 1, 2, 3])):
            out += [f"elseif {self.cond(sc)} then"]
            body = self.block(sc.child()) if r.random() < 0.85 else []
            out += self.ind(body)
        if r.random() < 0.5:
            out += ["else"] + self.ind(self.block(sc.child()))
        return out + ["end"]

    def s_empty_if(self, sc):
        r = self.r
        k = r.randrange(6)
        c = self.cond(sc)
        if k == 0 and sc.objs and sc.of("o"):
            a, b = r.choice(sc.of("o")), r.choice(sc.of("o"))
            c = r.choice([f"{a} < {b}", f"{a}.dbl", f"#{a} > 1", f"{a} == {b}", f"({a} .. \"x\") == \"\""])
        if k == 1:
            return [f"if {c} then", "else", "end"]
        if k == 2:
            return [f"if {c} then", f"elseif {self.cond(sc)} then", "end"]
        if k == 3:
            return [f"if {c} then", "else", f"\tlog(\"else\", {self.nval(sc, 2)})", "end"]
        return [f"if {c} then", "end"]

    def s_while(self, sc):
        r = self.r
        w = self.nm("w")
        inner = sc.child(loop="while")
        inner.vars.append((w, "i", True))
        lim = r.randint(1, 3)
        k = r.randrange(3)
        if k == 0:
            c = self.hcall(sc, 1, ("b",))
            cond = f"{w} < {lim} and {c}" if c else f"{w} < {lim}"
        elif k == 1:
            c = self.hcall(inner, 1, ("n",))
            cond = f"{w} < {lim} and ({c or w}) ~= 1e9"
        else:
            cond = f"{w} < {lim}"
        return [f"local {w} = 0", f"while {cond} do", f"\t{w} += 1"] + self.ind(self.block(inner)) + ["end"]

    def s_repeat(self, sc):
        r = self.r
        w, u = self.nm("w"), self.nm("u")
        inner = sc.child(loop="repeat")
        inner.vars += [(w, "i", True), (u, "n", True)]
        c = self.hcall(inner, 1, ("b",))
        until = f"{u} >= {r.randint(2, 6)}" + (f" or {c}" if c and r.random() < 0.6 else "")
        return [f"local {w} = 0", "repeat", f"\t{w} += 1", f"\tlocal {u} = {w} * 2"] + \
            self.ind(self.block(inner)) + [f"until {until}"]

    def s_for(self, sc):
        r = self.r
        i = self.nm("i")
        inner = sc.child(loop="for")
        inner.vars.append((i, "i", True))
        a, b, st = r.choice([(1, 3, ""), (3, 1, ", -1"), (0, 1, ", 0.5"), (5, 1, ", -2"), (1, 0, ""), (1, 4, ", 2")])
        if r.random() < 0.3:
            b = f"math.min({self.ival(sc)}, 4)"
        body = self.block(inner)
        if r.random() < 0.3:
            c = self.nm("c")
            body = [f"local {c} = {i} * 2", f"CL[#CL + 1] = function() {c} += 1 return {c} end"] + body
        return [f"for {i} = {a}, {b}{st} do"] + self.ind(body) + ["end"]

    def s_forin(self, sc):
        r = self.r
        k, v = self.nm("k"), self.nm("x")
        inner = sc.child(loop="for")
        inner.vars += [(k, "i", True), (v, "n", True)]
        kind = r.randrange(4)
        if kind == 0:
            it = f"ipairs({{{self.nval(sc, 2)}, {self.nval(sc, 2)}, {r.choice(['nil', '3'])}, 4}})"
        elif kind == 1:
            it = f"{{{self.nval(sc, 2)}, {self.nval(sc, 2)}}}"
        elif kind == 2 and sc.objs:
            it = f"V({self.nval(sc, 2)})"
        else:
            arrs = sc.of("a")
            it = f"ipairs({arrs[0]})" if arrs else f"ipairs({{1, 2}})"
        return [f"for {k}, {v} in {it} do", f"\tlog(\"it\", {k}, {v})"] + self.ind(self.block(inner, r.randint(0, 2))) + ["end"]

    def s_closure(self, sc):
        r = self.r
        f = self.nm("cf")
        p = self.nm("p")
        inner = sc.child(func=True, loop=None, level="closure")
        inner.vars.append((p, "n", False))
        body = self.block(inner, r.randint(1, 3))
        rv = self.nval(inner)
        lines = [f"local {f} = function({p})"] + self.ind(body) + [f"\treturn {rv}", "end"]
        k = r.randrange(4)
        if k == 0:
            lines += [f"log({f}({self.nval(sc, 1)}), {f}({self.nval(sc, 1)}))"]
        elif k == 1:
            lines += [f"CL[#CL + 1] = {f}"]
        elif k == 2:
            # capture a helper as a value too (callee reached through an upvalue)
            hs = [h for h in self.helpers_of(sc, "n") if h.params == ["n"]]
            if hs:
                h = r.choice(hs)
                lines = [f"local {f} = function({p})", f"\tlocal hv = {h.name}", f"\tlog(hv == {h.name})"] + \
                    self.ind(body) + [f"\treturn {h.name}({p}) + {rv}", "end", f"log({f}({self.nval(sc, 1)}))"]
            else:
                lines += [f"log({f}(1))"]
        else:
            lines += [f"log(R(pcall({f}, {self.nval(sc, 1)})))"]
        return lines

    def s_funlit(self, sc):
        r = self.r
        hs = [h for h in sc.helpers if h.apply_f]
        if not hs:
            return self.s_hstmt(sc)
        h = r.choice(hs)
        c = f"{h.name}({self.args_for(sc, h, 0)})"
        k = r.randrange(3)   # (choose first: newvar must only run when the declaration is emitted)
        if k == 0:
            return [f"log({c})"]
        if k == 1:
            return [f"local {self.newvar(sc, 'n')} = {c}"]
        return [c]

    def s_table(self, sc):
        r = self.r
        t = self.nm("t")
        k = r.randrange(8)
        if k == 0:   # holes / explicit nil / mixed
            items = []
            for _ in range(r.randint(0, 6)):
                c = r.randrange(6)
                if c == 0:
                    items.append("nil")
                elif c == 1:
                    items.append(f"{r.choice(['x', 'y', 'n'])} = {self.nval(sc, 2)}")
                elif c == 2:
                    items.append(f"[{r.randint(1, 8)}] = {self.nval(sc, 2)}")
                elif c == 3:
                    items.append(f"{self.bkey(self.str_lit())} = {r.randint(0, 9)}")
                else:
                    items.append(self.nval(sc, 2))
            if r.random() < 0.3:
                c = self.hcall(sc, 1, ("nn",))
                if c:
                    items.append(c)   # trailing multret
            sep = r.choice([", ", "; ", ", "])
            return [f"local {t} = {{{sep.join(items)}}}",
                    f"log(#{t}, {t}[1], {t}[2], {t}[3], {t}.x, select(\"#\", table.unpack({t})), rawlen({t}))"]
        if k == 1:   # field stores after an empty constructor (allocation history)
            lines = [f"local {t} = {{}}"]
            for _ in range(r.randint(1, 5)):
                key = r.choice([str(r.randint(1, 5)), f"\"k{r.randint(1, 3)}\"", f"#{t} + 1", f"#{t} + 2"])
                lines.append(f"{t}[{key}] = {self.nval(sc, 2)}")
            lines.append(f"log(#{t}, {t}[1], {t}[3], {t}.k1, {t}.k2)")
            return lines
        if k == 2:   # dense array var + table library
            lines = [f"local {t} = {{{', '.join(self.nval(sc, 2) for _ in range(r.randint(1, 4)))}}}"]
            sc.vars.append((t, "a", False))
            for _ in range(r.randint(1, 3)):
                c = r.randrange(6)
                if c == 0:
                    lines.append(f"table.insert({t}, {self.nval(sc, 2)})")
                elif c == 1:
                    lines.append(f"table.insert({t}, 1, {self.nval(sc, 2)})")
                elif c == 2:
                    lines.append(f"log(\"rm\", table.remove({t}))")
                elif c == 3:
                    lines.append(f"{t}[#{t} + 1] = {self.nval(sc, 2)}")
                elif c == 4:
                    lines.append(f"table.sort({t}, function(p, q) return p > q end)")
                else:
                    lines.append(f"log(table.find({t}, {self.nval(sc, 2)}), table.concat({t}, \",\"))")
            lines.append(f"log(#{t}, table.concat({t}, \" \"), table.unpack({t}))")
            return lines
        if k == 3:   # nested constructors with helper calls and keyword keys
            kk = r.choice(KEYWORD_KEYS)
            inner = ", ".join(self.nval(sc, 2) for _ in range(r.randint(0, 3)))
            return [f"local {t} = {{a = {{{inner}}}, {self.bkey(self.lua_str(kk.encode()))} = {self.nval(sc, 2)}, "
                    f"{{{self.nval(sc, 2)}, nil}}, f = {self.sval(sc, 2)}}}",
                    f"log(#{t}.a, {t}{self.bkey(self.lua_str(kk.encode()))}, #{t}[1], {t}.f, #{t})"]
        if k == 4:   # table.create / move / clone / clear / freeze
            n = r.randint(1, 5)
            return [f"local {t} = table.create({n}, {self.nval(sc, 2)})",
                    f"{t}[{r.randint(1, n + 2)}] = nil",
                    f"local {t}b = table.move({t}, 1, {n}, 2, table.clone({t}))",
                    f"log(#{t}, #{t}b, {t}b[1], {t}b[{n + 1}], table.isfrozen({t}))",
                    f"table.clear({t})", f"log(#{t}, next({t}) == nil)"]
        if k == 5:   # array with holes built in a loop + ipairs/#
            i = self.nm("i")
            return [f"local {t} = {{}}", f"for {i} = 1, {r.randint(2, 6)} do",
                    f"\tif {i} % {r.randint(2, 3)} ~= 0 then", f"\t\t{t}[{i}] = {i} * {self.nval(sc, 3)}", "\tend", "end",
                    f"log(#{t}, select(\"#\", table.unpack({t})))",
                    f"for k, v in ipairs({t}) do log(\"ip\", k, v) end"]
        if k == 6:   # [expr] keys with side effects, order of evaluation in constructors
            return [f"local {t} = {{[K(1)] = T(10), [K(\"s\")] = T(20), T(30), [K(2)] = {self.nval(sc, 2)}}}",
                    f"log({t}[1], {t}[2], {t}.s, #{t})"]
        # helper-returned tables
        c = self.hcall(sc, 1, ("t",))
        if c:
            return [f"local {t} = {c}", f"log(#{t}, {t}[1], {t}[2], {t}[3], {t}.x)"]
        return [f"local {t} = {{{self.nval(sc, 2)}, nil, nil, {self.nval(sc, 2)}}}", f"log(#{t})"]

    def s_string(self, sc):
        r = self.r
        k = r.randrange(6)
        if k == 0:
            e = self.sval(sc)
            return [f"local {self.newvar(sc, 's')} = {e}"]
        if k == 1:
            s = self.sval(sc, 1)
            v = self.nm("s")
            sc.vars.append((v, "s", False))
            return [f"local {v} = {s}", f"log({v}, #{v}, string.byte({v}, 1, -1))"]
        if k == 2:
            return [f"log({self.interp(sc, 0)})"]
        if k == 3:
            vs = sc.of("s", rw=True)
            if vs:
                v = r.choice(vs)
                return [f"{v} ..= {self.sval(sc, 1)}", f"log({v})"]
        if k == 4:
            s = self.sval(sc, 1)
            return [f"log(string.find({s}, {self.str_lit()}, 1, true), string.match({s}, \"(%w+)\"), "
                    f"(string.gsub({s}, \"[^ -~]\", \"?\")), select(2, string.gsub({s}, \"%s\", \"\")))"]
        a, b = self.str_lit(), self.str_lit()
        return [f"log({a}, {b}, {a} .. {b}, #({a} .. {b}), {a} < {b}, {a} == {b})"]

    def s_special(self, sc):
        r = self.r
        vs = sc.of("n", "i")
        v = r.choice(vs) if vs else "D[5]"
        items = []
        for _ in range(r.randint(2, 6)):
            c = r.randrange(9)
            sp = r.choice(SPECIAL_NUMS)
            if c < 3:
                items.append(sp)
            elif c == 3:
                items.append(f"1 / ({sp})")
            elif c == 4:
                items.append(f"{v} {r.choice(['//', '%', '/', '^'])} {r.choice(['0', '-0', '-3', '3', '-0.5', '2', '-2'])}")
            elif c == 5:
                items.append(f"-{v} {r.choice(['//', '%'])} {r.choice(['3', '-3', '0.5'])}")
            elif c == 6:
                items.append(f"{sp} {r.choice(['<', '<=', '==', '~=', '>', '>='])} {v}")
            elif c == 7:
                items.append(f"not ({sp} {r.choice(['<', '<=', '>', '>='])} {v})")
            else:
                items.append(f"1 / ({v} * {r.choice(['0', '-0', '-1'])})")
        lines = [f"log({', '.join(items)})"]
        if r.random() < 0.4:
            sp = r.choice(["0/0", "D[5] / D[5]", "math.huge - math.huge"])
            n_ = self.nm("nan")
            lines += [f"local {n_} = {sp}",
                      f"if not ({n_} < {v}) then log(\"nlt\") end",
                      f"if {n_} >= {v} then log(\"ge\") else log(\"notge\") end",
                      f"log({n_} == {n_}, {n_} ~= {n_}, not ({n_} <= {v}), {v} > {n_}, math.max({n_}, 1), math.min(1, {n_}))"]
        return lines

    def s_builtins(self, sc):
        r = self.r
        a, b = self.nval(sc, 2), self.nval(sc, 2)
        i = self.ival(sc, 2)
        s = self.sval(sc, 2)
        pool = [
            f"math.max({a}, {b}, 1)", f"math.min({a}, {self.neg(b)})", f"math.abs({a})", f"math.floor({a} / 3)",
            f"math.ceil({self.neg(a)} / 2)", f"math.sqrt(math.abs({a}))", f"math.fmod({a}, 3)", f"math.modf({a})",
            f"math.sign({a})", f"math.clamp({a}, -3, 3)", f"math.round({a})", f"math.frexp({a})", f"math.ldexp({i}, 3)",
            f"math.log(math.abs({a}) + 1, 2)", f"math.exp({i} % 3)", "math.pi",
            f"bit32.band({i}, 3)", f"bit32.bor({i}, 8)", f"bit32.bxor(-1, {i})", f"bit32.lshift({i}, 30)",
            f"bit32.arshift(-{i}, 1)", f"bit32.rshift(-{i}, 1)", f"bit32.bnot({i})", f"bit32.extract({i}, 0, 2)",
            f"bit32.replace({i}, 3, 4, 2)", f"bit32.lrotate({i}, 31)", f"bit32.rrotate({i}, 1)", f"bit32.countlz({i})",
            f"bit32.countrz({i})", f"bit32.btest({i}, 1)", f"bit32.byteswap({i})", f"bit32.band(0xFF, 0x0F)",
            f"type({a})", f"typeof({s})", f"select(\"#\", {a}, nil)", f"select(-1, {a}, {b})", f"select(2, {a}, {b}, 7)",
            f"rawequal({s}, {s})", f"rawlen({{{a}, {b}}})", f"rawget({{x = {a}}}, \"x\")",
            f"string.byte({s}, 1)", f"string.len({s})", f"string.char(72, 105)", f"({s}):len()",
            f"string.format(\"%d|%5.1f|%x|%s\", {i}, {a}, {i}, {s})", f"tostring({a})", f"tonumber(\"0x1F\")",
            f"tonumber(\"  12  \")", f"tonumber(\"1e2\")", f"tonumber(\"z\", 36)", f"tonumber({s})",
            f"vector.create({a}, {b}, {i})", f"vector.create(1, 2, 3)", f"vector.magnitude(vector.create(3, 4, 0))",
            f"vector.create({a}, 1, 0) * 2", f"-vector.create({i}, 0, 1)", f"vector.create(1, {i}, 3).y",
            f"vector.dot(vector.create({a}, 0, 1), vector.create(2, 2, 2))", f"vector.floor(vector.create(1.5, -1.5, {i}))",
            f"table.pack({a}, nil).n", f"#table.pack({a}, {b})", f"(table.unpack({{{a}, {b}}}, 2))",
            f"string.split(\"a,b,,c\", \",\")[3] == \"\"", f"#string.split({s}, \" \")",
            # KB1: U+20AC's continuation bytes 0x82 / 0xAC hit the known fmtString bug -> only with --known
            (f"utf8.char(72, 228, 8364) == \"H\\u{{e4}}\\u{{20ac}}\"" if self.known else
             f"utf8.char(72, 228, 1078) == \"H\\u{{e4}}\\u{{436}}\""), f"utf8.len(\"h\\u{{e9}}\")",
        ]
        items = r.sample(pool, r.randint(2, 6))
        return [f"log({', '.join(items)})"]

    def s_meta(self, sc):
        r = self.r
        os_ = sc.of("o")
        if len(os_) < 2 or r.random() < 0.3:
            e = self.nval(sc, 2)
            o = self.newvar(sc, "o", "o")
            return [f"local {o} = V({e})"]
        a, b = r.choice(os_), r.choice(os_)
        k = r.randrange(10)
        if k == 0:
            return [f"log(N({a} + {b}), N({a} - 1), N(2 * {b}), N({a} / {b}), N({a} % 3), N({a} // 2), N({a} ^ 2), N(-{a}))"]
        if k == 1:
            return [f"log({a} .. \"s\", \"p\" .. {b}, {a} .. {b}, 1 .. {a} .. \"x\" .. {b})"]
        if k == 2:
            return [f"log(#{a}, {a} == {b}, {a} ~= {b}, {a} < {b}, {a} <= {b}, {a} > {b}, {a} >= {b}, rawequal({a}, {b}))"]
        if k == 3:
            return [f"log({a}({self.nval(sc, 2)}), {a}.dbl, {a}.missing, rawget({a}, \"dbl\"))"]
        if k == 4:
            return [f"{a}.extra = {self.nval(sc, 2)}", f"{a}.extra = {self.nval(sc, 2)}", f"rawset({a}, \"raw\", 1)",
                    f"log({a}.extra, {a}.raw)"]
        if k == 5:
            return [f"for i, v in {a} do", "\tlog(\"iter\", i, v)", "end"]
        if k == 6:
            c = self.cond(sc)
            return [f"if {a} < {b} then", f"\tlog(\"lt\")", f"elseif {c} then", f"\tlog(\"c\")",
                    f"elseif {a} == {b} then", f"\tlog(\"eq\")", "end"]
        if k == 7:
            o = self.nm("co")
            return [f"local {o} = C({self.lua_str(r.choice([b'c1', b'c2', b'end']))})",
                    f"log({o}:greet({self.nval(sc, 2)}), {o}:mid(), {o}.kind, rawget({o}, \"kind\"))"]
        if k == 8:
            return [f"{a} = {a} + {b}", f"log(N({a}))"] if (a, "o", False) in sc.vars else [f"log(N({a} * {b}))"]
        return [f"log(not ({a} < {b}), not ({a} <= {b}), -{a} == {b}, #{a} + #{b})"]

    def s_rbx(self, sc):
        r = self.r
        insts = sc.of("I")
        k = r.randrange(11)
        if not insts or k == 0:
            v = self.newvar(sc, "I", "inst")
            c = r.randrange(4)
            if c == 0:
                return [f"local {v} = game:GetService(\"{r.choice(SERVICES)}\")"]
            if c == 1:
                return [f"local {v} = Instance.new(\"{r.choice(CLASSES)}\")"]
            if c == 2:
                return [f"local {v} = Instance.new(\"{r.choice(CLASSES)}\", workspace)"]
            return [f"local {v} = workspace:WaitForChild(\"{r.choice(['A', 'B', 'Model'])}\")"]
        a = r.choice(insts)
        if k == 1:
            return [f"{a}.Name = {self.sval(sc, 2)}", f"log({a}.Name, {a}.ClassName)"]
        if k == 2:
            b = r.choice(insts)
            return [f"if {a} ~= {b} and not {b}:IsA(\"DataModel\") and {a}.Parent ~= {b} then",
                    f"\t{b}.Parent = {a}", "end", f"log({a}:GetFullName(), #{a}:GetChildren())"]
        if k == 3:
            p = self.nm("prop")
            inner = sc.child(func=True, loop=None, level="closure")
            inner.vars.append((p, "s", True))
            body = self.block(inner, r.randint(0, 2))
            return [f"{a}.Changed:Connect(function({p})", f"\tlog(\"changed\", {p})"] + self.ind(body) + ["end)"]
        if k == 4:
            return [f"log({a}:FindFirstChild({self.lua_str(r.choice([b'A', b'Model', b'x']))}) ~= nil, {a}:IsA(\"Part\"))"]
        if k == 5:
            return [f"log(workspace:WaitForChild(\"A\"):WaitForChild(\"B\"):GetFullName())"]
        if k == 6:
            return [f"{a}:SetAttribute(\"hp\", {self.nval(sc, 2)})", f"log({a}:GetAttribute(\"hp\"), {a}:GetAttribute(\"none\"))"]
        if k == 7:
            v = self.nm("conn")
            return [f"local {v} = {a}:GetPropertyChangedSignal(\"Name\"):Connect(function()",
                    f"\tlog(\"name\", {a}.Name)", "end)", f"{a}.Name = \"n{self.uid}\"", f"{v}.Disconnect()",
                    f"{a}.Name = \"m{self.uid}\""]
        if k == 8:
            return [f"for _, ch in ipairs({a}:GetChildren()) do", "\tlog(\"child\", ch.Name, ch:GetFullName())", "end"]
        if k == 9:
            return [f"log(Instance.new(\"Part\", {a}):GetFullName(), Vector3.new({self.nval(sc, 2)}, 1, 2))"]
        hs = self.helpers_of(sc, "n")
        if hs:
            h = r.choice(hs)
            return [f"{a}.Name = tostring({h.name}({self.args_for(sc, h, 1)}))", f"log({a}.Name)"]
        return [f"log({a}.Name)"]

    def s_pcall(self, sc):
        r = self.r
        ok, e = self.nm("ok"), self.nm("e")
        k = r.randrange(5)
        if k == 0:
            return [f"local {ok}, {e} = pcall(function() error({{code = {self.nval(sc, 2)}}}) end)", f"log({ok}, E({e}))"]
        if k == 1:
            return [f"local {ok}, {e} = pcall(error, \"plain\", 0)", f"log({ok}, E({e}))"]
        if k == 2:
            hs = [h for h in sc.helpers if not h.apply_f]
            if hs:
                h = r.choice(hs)
                return [f"log(R(pcall({h.name}, {self.args_for(sc, h, 1)})))"]
        if k == 3:
            return [f"local {ok}, {e} = pcall(function(z) return z.field.deep end, {{}})", f"log({ok}, E({e}))"]
        return [f"local {ok}, {e} = pcall(function(z) if z > 1 then error(\"big\", 0) end return z end, {self.nval(sc, 2)})",
                f"log({ok}, E({e}))"]

    def s_do(self, sc):
        r = self.r
        inner = sc.child()
        lines = ["do"]
        if r.random() < 0.5 and sc.level != "closure":
            hl, h = self.make_helper(inner, "do")
            inner.helpers.append(h)
            lines += self.ind(hl)
            for _ in range(r.randint(1, 3)):
                lines.append(f"\tlog({h.name}({self.args_for(inner, h, 1)}))" if h.ret != "v" else
                             f"\t{h.name}({self.args_for(inner, h, 1)})")
        lines += self.ind(self.block(inner, r.randint(1, 2)))
        lines.append("end")
        # the next local reuses the block's registers (web)
        e = self.nval(sc, 1)
        v = self.newvar(sc, "n")
        lines.append(f"local {v} = {e}")
        return lines

    def s_multi(self, sc):
        r = self.r
        vs = sc.of("n", rw=True)
        if len(vs) < 2:
            return self.s_local_call(sc)
        a, b = r.sample(vs, 2)
        k = r.randrange(6)
        if k == 0:
            return [f"{a}, {b} = {b}, {a}", f"log({a}, {b})"]
        if k == 1:
            return [f"{a}, {b} = {b}, {self.nval(sc, 1)}", f"log({a}, {b})"]
        if k == 2:
            c = self.hcall(sc, 1, ("nn",))
            if c:
                return [f"{a}, {b} = {c}", f"log({a}, {b})"]
        if k == 3:
            t = self.nm("t")
            return [f"local {t} = {b}", f"{b} = {self.nval(sc, 1)}", f"{a} = {t}", f"log({a}, {b})"]
        if k == 4:
            return [f"{a}, {b} = {self.nval(sc, 1)}, {a} + {b}", f"log({a}, {b})"]
        t = self.nm("t")
        return [f"local {t} = {{1, 2, 3}}", f"{t}[1], {t}[{self.ival(sc, 1)} % 3 + 1] = {t}[3], {self.nval(sc, 1)}",
                f"log({t}[1], {t}[2], {t}[3])"]

    def s_compound(self, sc):
        r = self.r
        k = r.randrange(4)
        if k == 0:
            return [f"CT[K({r.randint(1, 3)})] += {self.nval(sc, 1)}", "log(CT[1], CT[2], CT[3], KC)"]
        if k == 1:
            return [f"CT[K({r.randint(1, 3)})] {r.choice(['-=', '*=', '//=', '%='])} {r.choice(['2', '3', '-2'])}",
                    "log(CT[1], CT[2], CT[3])"]
        if k == 2:
            vs = sc.of("n", rw=True)
            if vs:
                v = r.choice(vs)
                return [f"{v} {r.choice(['+=', '-=', '*=', '//=', '%=', '^=', '/='])} {r.choice(['2', '3', '-2', '0.5'])}",
                        f"{v} = {v} % 1000", f"log({v})"]
        return [f"CS[K(\"s\")] ..= {self.sval(sc, 1)}", "log(CS.s)"]

    def s_ret(self, sc):
        r = self.r
        k = r.randrange(4)
        c = self.hcall(sc, 0) or self.nval(sc)
        if k == 0:
            return [f"if {self.cond(sc)} then", f"\treturn {c}", "end"]
        if k == 1:
            return [f"if {self.cond(sc)} then", f"\treturn {self.nval(sc, 1)}, \"early\"", "end"]
        if k == 2 and not sc.loop:
            return [f"do", f"\treturn {c}", "end"]
        return [f"if {self.cond(sc)} then", f"\treturn", "end"]

    def s_brk(self, sc):
        r = self.r
        kind = "break" if sc.loop == "repeat" else r.choice(["break", "continue"])
        return [f"if {self.cond(sc)} then", f"\t{kind}", "end"]

    def s_lhelper(self, sc):
        r = self.r
        hl, h = self.make_helper(sc, sc.level)
        sc.helpers.append(h)
        lines = list(hl)
        f = self.nm("cl")
        inner = sc.child(func=True, loop=None, level="closure")
        if h.ret in ("n", "b", "s"):
            lines += [f"local {f} = function(q)", f"\treturn {h.name}({self.args_for(inner, h, 1)})", "end",
                      f"log({h.name}({self.args_for(sc, h, 1)}), {f}(1))"]
        else:
            lines += [f"{h.name}({self.args_for(sc, h, 1)})"]
        return lines

    def s_copy(self, sc):
        """manual copy of a one-line expression helper's body (identical code at g0: no line info)"""
        r = self.r
        hs = [h for h in sc.helpers if h.shape in (1,) and len(h.params) == 2]
        vs = sc.of("n", "i")
        if not hs or len(vs) < 2:
            return self.s_log(sc)
        h = r.choice(hs)
        x, y = r.sample(vs, 2)
        mul = r.choice(['2', '3', '-1', '0.5'])
        return [f"log({x} * {mul} + {y}, {h.name}({x}, {y}))"]

    def s_order(self, sc):
        """evaluation order around helpers that write upvalue ACC / the logger"""
        r = self.r
        k = r.randrange(4)
        if k == 0:
            return [f"log(ACC + BUMP({r.choice(['1', '2'])}), ACC, BUMP(1) - ACC)"]
        if k == 1:
            return [f"local {self.newvar(sc, 'n')} = ACC * 2 + BUMP(3) + ACC"]
        if k == 2:
            return [f"log(T(1) + T(2) * T(3), T(4) .. T(\"x\"), ({{T(5), T(6)}})[2])"]
        return [f"ACC, CT[1] = BUMP(1), ACC", "log(ACC, CT[1])"]

    def s_reassign(self, sc):
        r = self.r
        f = self.nm("rf")
        x = self.nval(sc, 2)
        return [f"local {f} = function(q) return q * 2 + 1 end", f"log({f}({x}))",
                f"{f} = function(q) return q - 1 end", f"log({f}({x}))"]

    def s_vararg(self, sc):
        r = self.r
        f = self.nm("va")
        hs = [h for h in self.helpers_of(sc, "n") if h.params == ["n"]]
        call = f"{hs[0].name}((select(1, ...)))" if hs else "(select(1, ...))"
        return [f"local function {f}(...)", f"\tlocal n = select(\"#\", ...)",
                f"\tif n == 0 then return 0 end", f"\treturn {call} + n, ...", "end",
                f"log({f}(), {f}({self.nval(sc, 2)}), {f}({self.nval(sc, 2)}, nil))",
                f"log(select(\"#\", {f}(1, 2, 3)))"]

    def s_rec(self, sc):
        r = self.r
        f = self.nm("rec")
        return [f"local function {f}(n)", "\tif not (n > 0) then", "\t\treturn 0", "\tend",
                f"\treturn n + {f}(n - 1)", "end", f"log({f}({self.ival(sc, 2)} % 6), {f}(3))"]

    # ------------------------------------------------------------------ program
    def program(self):
        r = self.r
        top = Sc([], [], level="top", objs=self.objs, rbx=self.rbx)
        lines = PRELUDE.split("\n")
        if self.objs:
            lines += PRELUDE_OBJ.split("\n")
        if self.rbx:
            lines += PRELUDE_RBX.split("\n")
        lines += ["local BASE = D[2] + D[4]", "local ACC = 0", "local TBL = {}", "local CL = {}", "local CT = {0, 0, 0}",
                  "local CS = {s = \"\"}", "local function BUMP(d)", "\tACC += d", "\treturn ACC", "end"]
        # top-level data locals (non-constant at compile time)
        for i in range(r.randint(2, 4)):
            v = self.newvar(top, "n", "g")
            lines.append(f"local {v} = D[{r.randint(1, 10)}]")
        sv = self.newvar(top, "s", "gs")
        lines.append(f"local {sv} = SD[{r.randint(1, 6)}]")
        if self.objs:
            for _ in range(2):
                o = self.newvar(top, "o", "go")
                lines.append(f"local {o} = V(D[{r.randint(1, 10)}])")
        # top-level helpers
        for _ in range(r.randint(5, 10)):
            hl, h = self.make_helper(top, "top")
            top.helpers.append(h)
            lines += hl
        # statements in the defining function
        for _ in range(r.randint(3, 6)):
            lines += self.stmt(top)
        # main functions (nested: helpers reached through upvalues / enclosing functions)
        mains = []
        for m in range(r.randint(1, 2)):
            name = f"main{m + 1}"
            msc = Sc([("a", "n", False), ("b", "n", False), ("c", "n", False), ("s", "s", False)],
                     list(top.helpers), func=True, level=name, depth=1, objs=self.objs, rbx=self.rbx)
            msc.vars += [(n, t, True) for n, t, _ in top.vars]   # outer locals: read through upvalues
            body = []
            for _ in range(r.randint(0, 2)):
                hl, h = self.make_helper(msc, name)
                msc.helpers.append(h)
                body += hl
            body += self.block(msc, r.randint(5, 10))
            body.append(f"return {self.nval(msc)}")
            lines += [f"local function {name}(a, b, c, s)"] + self.ind(body) + ["end"]
            mains.append(name)
        for name in mains:
            for _ in range(r.randint(2, 3)):
                args = ", ".join(f"D[{r.randint(1, 10)}]" for _ in range(3))
                lines.append(f"log(\"{name}\", R(pcall({name}, {args}, SD[{r.randint(1, 6)}])))")
        lines += ["for i = 1, #CL do", "\tlog(\"CL\", i, CL[i](i))", "end",
                  "log(\"end\", ACC, KC, #TBL, CT[1], CT[2], CT[3], CS.s)",
                  "print(table.concat(LOG, \"\\n\"))"]
        return "\n".join(lines) + "\n"


def gen(seed, known=False):
    return Gen(seed, known).program()


NOTE = "-- note: 24 trailing bytes after the chunk were ignored\n"


def main():
    args = sys.argv[1:]
    cfgs = H.CONFIGS
    extra = ""
    known = False
    if "--configs" in args:
        i = args.index("--configs"); cfgs = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]; del args[i:i + 2]
    if "--extra" in args:
        i = args.index("--extra"); extra = args[i + 1]; del args[i:i + 2]
    if "--known" in args:
        args.remove("--known"); known = True
    if "--dump" in args:
        i = args.index("--dump"); print(gen(int(args[i + 1]), known)); return
    build, s0, cnt = args[0], int(args[1]), int(args[2])
    modes = args[3:] or ["normal"]
    decs = {m: H.Decompiler(build, extra + (", forceDispatch=true" if m == "forced" else "")) for m in modes}
    if "roblox" in modes:
        _keep, offs = H.code_offsets(open(build).read())
    tally = {}
    per_mode = {m: {} for m in modes}
    fallback = 0
    rterr = 0
    t0 = time.time()
    print(f"# fuzz_r3b build={build} seeds={s0}..{s0 + cnt - 1} modes={modes} configs={len(cfgs)} extra={extra!r} "
          f"known={known}", flush=True)
    for seed in range(s0, s0 + cnt):
        src = gen(seed, known)
        for O, g in cfgs:
            bc = H.compile_src(src, O, g)
            if bc[:1] == b"\x00":
                tally["badtest"] = tally.get("badtest", 0) + 1
                print(f"BADTEST seed={seed} compile: {bc[1:160]}", flush=True)
                break
            texts = {}
            for m, d in decs.items():
                inp = H.roblox_encode(bc, offs(bc)) if m == "roblox" else None
                st, det, text = H.check(d, src, O, g, bc=bc, decomp_input=inp)
                if st == "pass" and m == "roblox" and "normal" in texts and texts["normal"] is not None:
                    t2 = text[len(NOTE):] if text.startswith(NOTE) else text
                    if t2 != texts["normal"]:
                        st, det = "roblox_diff", "encoded output differs from plain"
                texts[m] = text
                if m == "normal" and text and "state machine" in text:
                    fallback += 1
                if st == "pass" and m == "normal" and "\n=> ERROR" in H.run_bytecode(bc)[1]:
                    rterr += 1
                tally[st] = tally.get(st, 0) + 1
                per_mode[m][st] = per_mode[m].get(st, 0) + 1
                if st != "pass":
                    print(f"FAIL [{m}] seed={seed} O{O}g{g} {st}: {det[:200]}", flush=True)
    for m in modes:
        t = per_mode[m]
        print(f"SUMMARY [{m}] pass {t.get('pass', 0)}/{sum(t.values())} {dict(sorted(t.items()))}", flush=True)
    print(f"SUMMARY {dict(sorted(tally.items()))} normal-mode state-machine fallbacks={fallback} "
          f"runtime-error-programs(normal checks)={rterr} elapsed={time.time() - t0:.0f}s", flush=True)
    print("# COMPLETE", flush=True)


if __name__ == "__main__":
    main()
