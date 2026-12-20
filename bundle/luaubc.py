"""luaubc.py -- Luau bytecode reader for the module bundler (PROJECT/bundle).

The Luau compiler (pluau) is the scope oracle: a module compiled on its own shows every name it does not declare as
GETGLOBAL / SETGLOBAL / GETIMPORT, and its debug info (debug level 2) lists the locals of its main function with live
ranges. Nothing here parses Luau source.

API
  compile(src, O=0, g=2) -> bytes                      (raises CompileError)
  Chunk(bc)                                            .protos[id] -> Proto, .main (id)
  Proto: .code [(pc, op, a, b, c, d, aux)], .k, .children, .linedefined, .debugname, .locals [(name, start, end, reg)],
         .upnames, .nups, .numparams, .maxstack, .line(pc)
  free_names(chunk) -> {name: {"r": [lines], "w": [lines]}}  (GETGLOBAL/GETIMPORT root = read, SETGLOBAL = write)
  top_locals(chunk) -> [(name, reg, startpc)] of the main function, alive at its end, in declaration order
  upvalue_sources(chunk) -> {proto_id: {upidx: main-local index or None}}
  late_writes(chunk) -> {main-local index: [(line, proto debugname)]}  (SETUPVAL to a main-function local)
  peak_locals(proto) -> max number of simultaneously active debug locals (the 200 limit) and the pc where it occurs
  module_wrappers(chunk, first_lines, nested) -> {first line: wrapper proto} (bundle.py wrap function / nested)
"""
import struct

import pluau

OPNAMES = ["NOP", "BREAK", "LOADNIL", "LOADB", "LOADN", "LOADK", "MOVE", "GETGLOBAL", "SETGLOBAL",
           "GETUPVAL", "SETUPVAL", "CLOSEUPVALS", "GETIMPORT", "GETTABLE", "SETTABLE", "GETTABLEKS", "SETTABLEKS",
           "GETTABLEN", "SETTABLEN", "NEWCLOSURE", "NAMECALL", "CALL", "RETURN", "JUMP", "JUMPBACK", "JUMPIF",
           "JUMPIFNOT", "JUMPIFEQ", "JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT", "ADD", "SUB",
           "MUL", "DIV", "MOD", "POW", "ADDK", "SUBK", "MULK", "DIVK", "MODK", "POWK", "AND", "OR", "ANDK", "ORK",
           "CONCAT", "NOT", "MINUS", "LENGTH", "NEWTABLE", "DUPTABLE", "SETLIST", "FORNPREP", "FORNLOOP", "FORGLOOP",
           "FORGPREP_INEXT", "FASTCALL3", "FORGPREP_NEXT", "NATIVECALL", "GETVARARGS", "DUPCLOSURE", "PREPVARARGS",
           "LOADKX", "JUMPX", "FASTCALL", "COVERAGE", "CAPTURE", "SUBRK", "DIVRK", "FASTCALL1", "FASTCALL2",
           "FASTCALL2K", "FORGPREP", "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN", "JUMPXEQKS", "IDIV", "IDIVK"]
OP = {n: i for i, n in enumerate(OPNAMES)}
HAS_AUX = {OP[n] for n in ["GETGLOBAL", "SETGLOBAL", "GETIMPORT", "GETTABLEKS", "SETTABLEKS", "NAMECALL", "JUMPIFEQ",
                           "JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT", "NEWTABLE", "SETLIST",
                           "FORGLOOP", "LOADKX", "FASTCALL2", "FASTCALL2K", "FASTCALL3", "JUMPXEQKNIL", "JUMPXEQKB",
                           "JUMPXEQKN", "JUMPXEQKS"]}


class CompileError(Exception):
    pass


def compile(src, O=0, g=2):
    try:
        bc = bytes(pluau.Compiler(O, g, 0, 0).compile(src))
    except Exception as e:  # pluau raises on syntax / limit errors
        raise CompileError(str(e)) from None
    if bc[:1] == b"\x00":
        raise CompileError(bc[1:].decode("utf-8", "replace"))
    return bc


class _R:
    def __init__(self, b):
        self.b, self.p = b, 0

    def byte(self):
        v = self.b[self.p]
        self.p += 1
        return v

    def varint(self):
        r = s = 0
        while True:
            v = self.byte()
            r |= (v & 127) << s
            s += 7
            if not v & 128:
                return r

    def take(self, n):
        v = self.b[self.p:self.p + n]
        self.p += n
        return v

    def u32(self):
        return struct.unpack("<I", self.take(4))[0]

    def i32(self):
        return struct.unpack("<i", self.take(4))[0]


class Proto:
    def line(self, pc):
        if self.lineinfo is None:
            return 0
        return self.abslineinfo[pc >> self.linegaplog2] + self.lineinfo[pc]


class Chunk:
    def __init__(self, bc):
        r = _R(bc)
        self.version = r.byte()
        if self.version == 0:
            raise CompileError(bc[1:].decode("utf-8", "replace"))
        tv = r.byte() if self.version >= 4 else 0
        strings = [None] + [bytes(r.take(r.varint())).decode("utf-8", "replace") for _ in range(r.varint())]
        self.strings = strings
        if tv == 3:
            i = r.byte()
            while i:
                r.varint()
                i = r.byte()
        self.protos = []
        self.count_offset = r.p
        for pid in range(r.varint()):
            p = Proto()
            p.start = r.p
            p.closure_offsets = []
            p.id = pid
            p.maxstack, p.numparams, p.nups, p.isvararg = r.byte(), r.byte(), r.byte(), r.byte()
            if self.version >= 4:
                p.flags = r.byte()
                r.take(r.varint())
            n = r.varint()
            words = struct.unpack("<%dI" % n, r.take(4 * n))
            p.sizecode = n
            ks = []
            for _ in range(r.varint()):
                t = r.byte()
                if t == 0:
                    ks.append(("nil", None))
                elif t == 1:
                    ks.append(("boolean", bool(r.byte())))
                elif t == 2:
                    ks.append(("number", struct.unpack("<d", r.take(8))[0]))
                elif t == 3:
                    ks.append(("string", strings[r.varint()]))
                elif t == 4:
                    ks.append(("import", r.u32()))
                elif t == 5:
                    ks.append(("table", tuple(r.varint() for _ in range(r.varint()))))
                elif t == 6:
                    p.closure_offsets.append(r.p)
                    ks.append(("closure", r.varint()))
                elif t == 7:
                    ks.append(("vector", struct.unpack("<4f", r.take(16))))
                elif t == 8:
                    ks.append(("tablek", tuple((r.varint(), r.i32()) for _ in range(r.varint()))))
                else:
                    raise ValueError("unknown constant type %d" % t)
            p.k = ks
            p.child_offset = r.p
            p.children = [r.varint() for _ in range(r.varint())]
            p.child_end = r.p
            p.linedefined = r.varint()
            dn = r.varint()
            p.debugname = strings[dn] if dn else None
            p.lineinfo = None
            if r.byte():
                p.linegaplog2 = r.byte()
                intervals = ((n - 1) >> p.linegaplog2) + 1
                li, last = [], 0
                for _ in range(n):
                    last = (last + r.byte()) & 0xFF
                    li.append(last)
                ab, last = [], 0
                for _ in range(intervals):
                    last += r.i32()
                    ab.append(last)
                p.lineinfo, p.abslineinfo = li, ab
            p.locals, p.upnames = [], []
            if r.byte():
                for _ in range(r.varint()):
                    nm = strings[r.varint()]
                    p.locals.append((nm, r.varint(), r.varint(), r.byte()))
                p.upnames = [strings[r.varint()] for _ in range(r.varint())]
            code, pc = [], 0
            while pc < n:
                w = words[pc]
                op = w & 0xFF
                aux = words[pc + 1] if op in HAS_AUX and pc + 1 < n else None
                d = (w >> 16) & 0xFFFF
                if d >= 0x8000:
                    d -= 0x10000
                code.append((pc, op, (w >> 8) & 0xFF, (w >> 16) & 0xFF, (w >> 24) & 0xFF, d, aux))
                pc += 2 if aux is not None else 1
            p.code = code
            p.end = r.p
            self.protos.append(p)
        self.main = r.varint()


def free_names(ch):
    out = {}
    for p in ch.protos:
        for pc, op, a, b, c, d, aux in p.code:
            if op == OP["GETGLOBAL"] or op == OP["SETGLOBAL"]:
                name = p.k[aux][1]
                kind = "r" if op == OP["GETGLOBAL"] else "w"
            elif op == OP["GETIMPORT"]:
                name = p.k[(aux >> 20) & 1023][1]
                kind = "r"
            else:
                continue
            out.setdefault(name, {"r": [], "w": []})[kind].append(p.line(pc))
    return out


def top_locals(ch):
    """main-function locals alive at its end (module top level), in declaration order"""
    m = ch.protos[ch.main]
    return [(i, nm, reg, s) for i, (nm, s, e, reg) in enumerate(m.locals) if e == m.sizecode]


def _local_at(p, reg, pc, upto):
    """local in register reg live at pc (or starting by `upto`: a recursive `local function` captures itself)"""
    best = None
    for i, (nm, s, e, r) in enumerate(p.locals):
        if r == reg and s <= upto and pc < e:
            if best is None or s >= p.locals[best][1]:
                best = i
    return best


def upvalue_sources(ch):
    """-> {proto_id: {upidx: index into main.locals or None}} following NEWCLOSURE/DUPCLOSURE + CAPTURE chains"""
    src = {ch.main: {}}
    order = [ch.main]
    while order:
        pid = order.pop()
        p = ch.protos[pid]
        code = p.code
        for j, (pc, op, a, b, c, d, aux) in enumerate(code):
            if op == OP["NEWCLOSURE"]:
                child = p.children[d]
            elif op == OP["DUPCLOSURE"]:
                child = p.k[d][1]
            else:
                continue
            ups = {}
            k = j + 1
            while k < len(code) and code[k][1] == OP["CAPTURE"]:
                k += 1
            upto = code[k][0] if k < len(code) else p.sizecode
            k = j + 1
            while k < len(code) and code[k][1] == OP["CAPTURE"]:
                _, _, kind, idx, _, _, _ = code[k]
                ui = k - j - 1
                if kind in (0, 1):  # VAL / REF: a register of p
                    ups[ui] = _local_at(p, idx, pc, upto) if pid == ch.main else None
                else:  # UPVAL: p's upvalue idx
                    ups[ui] = src.get(pid, {}).get(idx)
                k += 1
            src[child] = ups
            order.append(child)
    return src


def upvalue_roots(ch):
    """-> {proto_id: {upidx: (owner proto id, local index) or None}}: the local (of the outermost function holding it)
    each upvalue finally refers to, following NEWCLOSURE/DUPCLOSURE + CAPTURE chains (needs debug level 2)"""
    roots = {ch.main: {}}
    order = [ch.main]
    while order:
        pid = order.pop()
        p = ch.protos[pid]
        code = p.code
        for j, (pc, op, a, b, c, d, aux) in enumerate(code):
            if op == OP["NEWCLOSURE"]:
                child = p.children[d]
            elif op == OP["DUPCLOSURE"]:
                child = p.k[d][1]
            else:
                continue
            k = j + 1
            while k < len(code) and code[k][1] == OP["CAPTURE"]:
                k += 1
            upto = code[k][0] if k < len(code) else p.sizecode
            ups = {}
            k = j + 1
            while k < len(code) and code[k][1] == OP["CAPTURE"]:
                kind, idx = code[k][2], code[k][3]
                ui = k - j - 1
                if kind in (0, 1):  # VAL / REF: a register of p
                    li = _local_at(p, idx, pc, upto)
                    ups[ui] = (pid, li) if li is not None else None
                else:  # UPVAL: p's own upvalue idx
                    ups[ui] = roots.get(pid, {}).get(idx)
                k += 1
            roots[child] = ups
            order.append(child)
    return roots


def late_writes(ch):
    """main-function locals written from inside closures (SETUPVAL), -> {local index: [(line, function name)]}"""
    roots = upvalue_roots(ch)
    out = {}
    for p in ch.protos:
        if p.id == ch.main:
            continue
        for pc, op, a, b, c, d, aux in p.code:
            if op == OP["SETUPVAL"]:
                rt = roots.get(p.id, {}).get(b)
                if rt is not None and rt[0] == ch.main:
                    out.setdefault(rt[1], []).append((p.line(pc), p.debugname or "?"))
    return out


_N = {n: OP[n] for n in OPNAMES}
_W_A = {_N[n] for n in ("LOADNIL", "LOADB", "LOADN", "LOADK", "LOADKX", "GETGLOBAL", "GETUPVAL", "GETIMPORT",
                        "NEWCLOSURE", "DUPCLOSURE", "NEWTABLE", "DUPTABLE")}
_W_A_R_B = {_N[n] for n in ("MOVE", "GETTABLEKS", "GETTABLEN", "ADDK", "SUBK", "MULK", "DIVK", "MODK", "POWK", "IDIVK",
                            "ANDK", "ORK", "NOT", "MINUS", "LENGTH")}
_W_A_R_BC = {_N[n] for n in ("GETTABLE", "ADD", "SUB", "MUL", "DIV", "MOD", "POW", "IDIV", "AND", "OR")}
_R_A = {_N[n] for n in ("SETGLOBAL", "SETUPVAL", "JUMPIF", "JUMPIFNOT", "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN",
                        "JUMPXEQKS")}
_R_AB = {_N[n] for n in ("SETTABLEKS", "SETTABLEN")}
_R_A_AUX = {_N[n] for n in ("JUMPIFEQ", "JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT")}


def reg_access(op, a, b, c, d, aux):
    """-> (reads, writes): register numbers an instruction reads / writes (compiler view of a Luau v6 instruction).
    A variable-length (multret) range is represented by its first register only: such ranges always start above the
    live locals. CAPTURE is not listed here (see captures in upvalue_roots); CLOSEUPVALS is no access."""
    if op in _W_A:
        return (), (a,)
    if op in _W_A_R_B:
        return (b,), (a,)
    if op in _W_A_R_BC:
        return (b, c), (a,)
    if op in _R_A:
        return (a,), ()
    if op in _R_AB:
        return (a, b), ()
    if op == _N["SETTABLE"]:
        return (a, b, c), ()
    if op in _R_A_AUX:
        return (a, aux & 0xFF), ()
    if op == _N["NAMECALL"]:
        return (b,), (a, a + 1)
    if op == _N["CALL"]:
        return (tuple(range(a, a + b)) if b else (a,)), (tuple(range(a, a + c - 1)) if c else (a,))
    if op == _N["RETURN"]:
        return (tuple(range(a, a + b - 1)) if b else (a,)), ()
    if op == _N["GETVARARGS"]:
        return (), (tuple(range(a, a + b - 1)) if b else (a,))
    if op == _N["CONCAT"]:
        return tuple(range(b, c + 1)), (a,)
    if op == _N["SETLIST"]:
        return (a,) + (tuple(range(b, b + c - 1)) if c else (b,)), ()
    if op in (_N["SUBRK"], _N["DIVRK"]):
        return (c,), (a,)
    if op in (_N["FORNPREP"], _N["FORNLOOP"]):
        return (a, a + 1, a + 2), (a, a + 1, a + 2)
    if op in (_N["FORGPREP"], _N["FORGPREP_INEXT"], _N["FORGPREP_NEXT"]):
        return (a, a + 1, a + 2), (a, a + 1, a + 2)
    if op == _N["FORGLOOP"]:
        return (a, a + 1, a + 2), (a + 2,) + tuple(range(a + 3, a + 3 + (aux & 0xFF)))
    if op == _N["FASTCALL1"]:
        return (b,), ()
    if op == _N["FASTCALL2"]:
        return (b, aux & 0xFF), ()
    if op == _N["FASTCALL2K"]:
        return (b,), ()
    if op == _N["FASTCALL3"]:
        return (b, aux & 0xFF, (aux >> 8) & 0xFF), ()
    return (), ()  # NOP BREAK JUMP JUMPBACK JUMPX CLOSEUPVALS PREPVARARGS FASTCALL COVERAGE NATIVECALL CAPTURE


def local_at(p, reg, pc):
    """index of the debug local held in register reg at pc (None: a temporary)"""
    return _local_at(p, reg, pc, pc)


def decl_line(p, li):
    """line of the instruction that completes local li's declaration (the one just before it becomes active)"""
    s = p.locals[li][1]
    return p.line(max(0, min(s, p.sizecode) - 1))


def register_writes(p, li):
    """writes to local li after its declaration: [(pc, line)] -- instructions inside its live range that write its
    register (an assignment, compound assignment, multiple assignment or `function name()` statement)"""
    nm, s, e, r = p.locals[li]
    out = []
    for pc, op, a, b, c, d, aux in p.code:
        if s <= pc < e and r in reg_access(op, a, b, c, d, aux)[1]:
            out.append((pc, p.line(pc)))
    return out


def closure_writes(ch, roots=None):
    """-> {(owner proto id, local index): [(line, function name)]}: SETUPVAL writes from closures to a local of an
    enclosing function (any depth)"""
    roots = roots if roots is not None else upvalue_roots(ch)
    out = {}
    for p in ch.protos:
        for pc, op, a, b, c, d, aux in p.code:
            if op == OP["SETUPVAL"]:
                rt = roots.get(p.id, {}).get(b)
                if rt is not None:
                    out.setdefault(rt, []).append((p.line(pc), p.debugname or "?"))
    return out


def uses_fenv(ch):
    """getfenv / setfenv mentioned anywhere (Luau then disables its builtin assumptions)"""
    names = free_names(ch)
    return "getfenv" in names or "setfenv" in names


def peak_locals(p):
    """(max simultaneously active debug locals, pc) -- needs debug level 2"""
    ev = []
    for nm, s, e, r in p.locals:
        ev.append((s, 1))
        ev.append((e, -1))
    ev.sort(key=lambda t: (t[0], t[1]))
    cur = best = 0
    at = 0
    for pc, dv in ev:
        cur += dv
        if cur > best:
            best, at = cur, pc
    return best, at


def module_wrappers(ch, firsts, nested):
    """{module first line: wrapper proto}, found STRUCTURALLY: a wrapper is the only anonymous function defined on its
    module's first line among the children of the main chunk (wrap function) or of the previous module's wrapper (wrap
    nested); a function the module itself defines on that line is a child of the wrapper, never a candidate. A line
    without exactly one candidate is left out (and stops the nested chain)"""
    out = {}
    parent = ch.protos[ch.main]
    for line in sorted(firsts):
        hits = [ch.protos[c] for c in parent.children
                if ch.protos[c].debugname is None and ch.protos[c].linedefined == line]
        if len(hits) != 1:
            if nested:
                break
            continue
        out[line] = hits[0]
        if nested:
            parent = hits[0]
    return out


def successors(p, j):
    """code indices control can reach after instruction j of proto p (decoded Luau v6 control flow)"""
    code = p.code
    pc, op, a, b, c, d, aux = code[j]
    n = OPNAMES[op]
    idx = getattr(p, "_pcidx", None)
    if idx is None:
        idx = p._pcidx = {ins[0]: k for k, ins in enumerate(code)}

    def at(target_pc):
        return [idx[target_pc]] if target_pc in idx else []
    nxt = [j + 1] if j + 1 < len(code) else []
    if n == "RETURN":
        return []
    if n in ("JUMP", "JUMPBACK"):
        return at(pc + 1 + d)
    if n == "JUMPX":
        e = a | (b << 8) | (c << 16)
        e = e - (1 << 24) if e & (1 << 23) else e
        return at(pc + 1 + e)
    if n == "LOADB":
        return at(pc + 1 + c) if c else nxt
    if n in ("JUMPIF", "JUMPIFNOT", "JUMPIFEQ", "JUMPIFLE", "JUMPIFLT", "JUMPIFNOTEQ", "JUMPIFNOTLE", "JUMPIFNOTLT",
             "JUMPXEQKNIL", "JUMPXEQKB", "JUMPXEQKN", "JUMPXEQKS", "FORNPREP", "FORNLOOP", "FORGLOOP"):
        return nxt + at(pc + 1 + d)
    if n in ("FORGPREP", "FORGPREP_INEXT", "FORGPREP_NEXT"):
        return at(pc + 1 + d)
    if n in ("FASTCALL", "FASTCALL1", "FASTCALL2", "FASTCALL2K", "FASTCALL3"):
        return nxt + at(pc + 2 + c)
    return nxt


_PROPAGATE = {OP[n] for n in ("MOVE", "AND", "OR", "ANDK", "ORK")}
_READ_OK = {OP[n] for n in ("GETTABLEKS", "GETTABLEN", "GETTABLE", "JUMPIF", "JUMPIFNOT", "JUMPXEQKNIL", "JUMPXEQKB",
                            "JUMPXEQKN", "JUMPXEQKS", "JUMPIFEQ", "JUMPIFNOTEQ", "NOT")}


def root_escapes(ch, root):
    """True unless the compiler's view proves the global table `root` (e.g. bit32) is only READ through: its value
    (GETGLOBAL root / one-name GETIMPORT root), followed by flow-sensitive dataflow through each function's control
    flow graph (copies MOVE / AND / OR / ANDK / ORK keep it, any other write kills it), may only reach field / index
    reads with it as the table (GETTABLEKS / GETTABLEN / GETTABLE, not as a key), truthiness tests, comparisons, `not`
    and further copies. Anything else -- a store into it or of it (SETTABLE*, SETGLOBAL, SETUPVAL, SETLIST), a call
    argument or callee (CALL, NAMECALL, FASTCALL arguments), RETURN, CONCAT / arithmetic, a closure capture, a generic
    for over it, or a module-level local still holding it when the module's code ends -- is an escape (True)."""
    for p in ch.protos:
        code = p.code
        if not code:
            continue
        state = [None] * len(code)  # tainted registers on entry to each instruction (None: not reached yet)
        state[0] = frozenset()
        work = [0]
        while work:
            j = work.pop()
            pc, op, a, b, c, d, aux = code[j]
            cur = set(state[j])
            n = OPNAMES[op]
            seed = (n == "GETGLOBAL" and p.k[aux][1] == root) or \
                   (n == "GETIMPORT" and (aux >> 30) == 1 and p.k[(aux >> 20) & 1023][1] == root)
            rd, wr = reg_access(op, a, b, c, d, aux)
            used = cur.intersection(rd)
            if n == "CAPTURE":
                if a in (0, 1) and b in cur:
                    return True
            elif used and op not in _PROPAGATE:
                if op not in _READ_OK:
                    return True
                if op == OP["GETTABLE"] and c in cur:  # the table used as a key
                    return True
            if seed:
                out = (cur - set(wr)) | {a}
            elif op in _PROPAGATE:
                src = (b, c) if n in ("AND", "OR") else (b,)
                out = (cur - {a}) | ({a} if any(x in cur for x in src) else set())
            else:
                out = cur - set(wr)
            out = frozenset(out)
            for k in successors(p, j):
                if state[k] is None or not out <= state[k]:
                    state[k] = out if state[k] is None else state[k] | out
                    work.append(k)
            if p.id == ch.main and not successors(p, j) and n == "RETURN":
                for li, (nm, s_, e_, rg) in enumerate(p.locals):  # module-level locals alive at its end
                    if e_ == p.sizecode and rg in out:
                        return True
    return False
