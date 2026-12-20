"""check.py -- gates for a bundled build against the unsplit build it came from (PROJECT/bundle).

usage: python bundle/check.py ORIG.luau BUNDLE.luau CHECK [options]
  load      the bundle compiles at all 9 O/g configs, and each compiled form loads and decompiles a sample set with
            the same output as the source-loaded ORIG (ORIG's own 9-config load status is printed for comparison)
  globals   global names read/written per line (GETGLOBAL/SETGLOBAL/GETIMPORT, O1 g1): must be identical
  global-names  reject new global reads or writes regardless of line numbers or access counts
  bindings  (+ globals) every access to a top-level / module-level variable (line, read / write / capture) resolves to
            the same declaration in both builds (O0 g2 bytecode, imports traced through __E exports); const imports
            provably never written; exported bindings never written by closures
  codegen   every function of ORIG compiles to the same instructions/constants in the bundle (matched by line +
            name; upvalue indices ignored) at O0/O1/O2, g1 and g0; differences are listed per function. Gate: at
            O1 (pluau / Roblox Studio default) the only allowed difference is lost closure sharing (DUPCLOSURE ->
            NEWCLOSURE); O2 differences (cross-module inlining) are reported for the CPU gate.
            --closure-fix reports direct deltas, requires the exact proven cache patch + nested split, and
            separately checks codegen against the patched single file at all optimization levels.
  outputs   decompiled text identical on TESTFILE(s) x 9 configs, --modes normal,forced,roblox [--shard K/N]
            [--fuzz fuzz_r1:12000-12099,fuzz_r2:4000-4049] (generated programs from tests/<gen>.py gen(seed))
  cpu       diagnostic only, paired process CPU: ORIG, BUNDLE, COPY-of-ORIG control; --rounds N --inner K
            --sample PATH (owner-supplied bytecode) [--opt 2] [--qos none] (default: user-initiated QoS)
Exit status 1 when a gate fails. Uses tests/harness_r3.py (read-only) for compile/decompile helpers.
"""
import collections, hashlib, math, os, re, statistics, sys, time

sys.dont_write_bytecode = True  # never write __pycache__ into tests/ (cloud job records hash tests/)
HERE = os.path.dirname(os.path.abspath(__file__))


def _find_root():
    """PROJECT (bundle/ next to tests/) or the cloud runner repo (tests/ found by walking up); env DECOMPILER_ROOT wins"""
    if os.environ.get("DECOMPILER_ROOT"):
        return os.path.abspath(os.environ["DECOMPILER_ROOT"])
    d = HERE
    while True:
        if os.path.exists(os.path.join(d, "tests", "harness_r3.py")):
            return d
        up = os.path.dirname(d)
        if up == d:
            return os.path.abspath(os.path.join(HERE, ".."))
        d = up


ROOT = _find_root()
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tests"))
import luaubc as L  # noqa: E402

CONFIGS = [(O, g) for O in (0, 1, 2) for g in (0, 1, 2)]
SAMPLES = [
    "local t = {1, 2, 3} for i, v in t do print(i, v) end return #t",
    "local function f(a, b) if a > b then return a - b elseif a == b then return 0 end return b end return f(3, 4), f(5, 1)",
    "local s = 0 for i = 1, 10 do if i % 3 == 0 then continue end s += i end while s > 5 do s -= 4 end return s",
    "local M = {} function M:go(x) return self.k .. x end M.k = 'v' local c = 0 local g = function() c += 1 return c end return M:go(g())",
]


def opt(args, name, default, conv=str):
    if name in args:
        i = args.index(name)
        v = conv(args[i + 1])
        del args[i:i + 2]
        return v
    return default


def check_load(orig, bundle):
    import pluau
    import harness_r3 as H
    ok = True
    osrc, bsrc = open(orig).read(), open(bundle).read()
    ref = H.Decompiler(orig)
    sample_bc = [H.compile_src(s, O, g) for s in SAMPLES for O, g in ((0, 2), (1, 1), (2, 0))]
    want = [ref.decompile(bc) for bc in sample_bc]
    for O, g in CONFIGS:
        try:
            L.compile(osrc, O, g)
            ost = "loads"
        except L.CompileError as e:
            ost = "FAILS (" + str(e).split(":", 2)[-1].strip()[:60] + ")"
        try:
            bc = L.compile(bsrc, O, g)
        except L.CompileError as e:
            print(f"LOAD O{O}g{g} bundle COMPILE ERROR {e}")
            ok = False
            continue
        vm = pluau.Lua()
        dec = vm.load_chunk(bc, name="=dec", is_binary_chunk=True)()[0]
        vm.globals().set("DEC", dec)
        f = vm.load_chunk("local bc = ... local ok, r = pcall(DEC.decompile, bc, {header=false, vectorCtor='vector.create'})"
                          " return ok, tostring(r), DEC.lastErrorCount or -1")
        same = 0
        for bcs, w in zip(sample_bc, want):
            okd, r, n = f(vm.create_string(bcs))
            r = r.as_bytes().decode(errors="replace") if hasattr(r, "as_bytes") else str(r)
            same += (okd, r, n) == w
        good = same == len(want)
        ok &= good
        print(f"LOAD O{O}g{g} bundle loads, {same}/{len(want)} sample outputs identical   | unsplit: {ost}")
    return ok


def globals_by_line(src):
    out = collections.Counter()
    ch = L.Chunk(L.compile(src, 1, 1))
    for name, rw in L.free_names(ch).items():
        for k in ("r", "w"):
            for line in rw[k]:
                out[(name, k, line)] += 1
    return out


def global_names(src):
    return {(name, access) for name, access, _ in globals_by_line(src)}


def find_map(bundle):
    import json
    digest = None
    for mp in (os.path.splitext(bundle)[0] + ".map.json",
               os.path.join(HERE, "out", os.path.splitext(os.path.basename(bundle))[0] + ".map.json")):
        if os.path.exists(mp):
            with open(mp) as f:
                mapping = json.load(f)
            if digest is None:
                with open(bundle, "rb") as f:
                    digest = hashlib.sha256(f.read()).hexdigest()
            if mapping.get("sha256") == digest:
                return mapping
            print(f"Ignoring {mp}: missing or mismatched SHA-256 for {bundle}", file=sys.stderr)
    return None


def check_globals(orig, bundle):
    import re
    a, b = globals_by_line(open(orig).read()), globals_by_line(open(bundle).read())
    mp = find_map(bundle)
    if mp:  # builtin re-declared by a constant import (`local band = bit32.band` on a module's first line)
        for row in mp["modules"]:
            for imp in row.get("imports", []):
                m = re.match(r"\w+<\w+ \(= ([A-Za-z_]\w*)(?:\.\w+)?\)$", imp)
                if m and not m.group(1)[0].isdigit() and m.group(1) not in ("true", "false", "nil"):
                    a[(m.group(1), "r", row["first"])] += 1
    names = sorted({k[0] for k in a})
    if a == b:
        print(f"GLOBALS identical: {sum(a.values())} accesses of {len(names)} names at the same lines ({', '.join(names)})")
        return True
    for k in sorted(set(a) | set(b)):
        if a[k] != b[k]:
            print(f"GLOBALS DIFF {k}: unsplit {a[k]} bundle {b[k]}")
    return False


def _ordinals(p, idxs):
    """local index -> ordinal among the given locals of p with the same (name, declaration line), by start pc"""
    groups = collections.defaultdict(list)
    for li in idxs:
        groups[(p.locals[li][0], L.decl_line(p, li))].append(li)
    out = {}
    for lst in groups.values():
        for k, li in enumerate(sorted(lst, key=lambda i: (p.locals[i][1], p.locals[i][3]))):
            out[li] = k
    return out


class _Bindings:
    """every access to a variable declared in top-level (module-level) code, as (line, kind, identity): kind r / w
    (register operand of top-level code, GETUPVAL / SETUPVAL in a function) or c (captured by a closure created in
    top-level code); identity = the declaration the access resolves to: ("L", name, declaration line, ordinal) for a
    top-level binding, ("I", function line, function name, name, declaration line) for a local of a function"""

    def keep(self, p, pc, op, b, kind, idn):
        """False for bundle plumbing (overridden by bindings_bundle)"""
        return True

    def __init__(self, src):
        self.ch = L.Chunk(L.compile(src, 0, 2))
        self.roots = L.upvalue_roots(self.ch)
        self.main = self.ch.protos[self.ch.main]
        self.cw = L.closure_writes(self.ch, self.roots)
        self.problems = []
        self.acc = set()

    def inner_ident(self, pid, li):
        p = self.ch.protos[pid]
        return ("I", p.linedefined, p.debugname, p.locals[li][0], L.decl_line(p, li))

    def record_code(self, p, ident_of, skip=lambda pc, op, a, b, c, aux, reg: False, plumbing=()):
        """register accesses of top-level code p (main or a module wrapper) + captures made there (a capture of one of
        p's upvalues is resolved to its root); closures whose proto is in `plumbing` (module wrappers) are skipped"""
        for j, (pc, op, a, b, c, d, aux) in enumerate(p.code):
            ln = p.line(pc)
            if op == L.OP["CAPTURE"]:
                k = j - 1
                while k >= 0 and p.code[k][1] == L.OP["CAPTURE"]:
                    k -= 1
                cop, cd = p.code[k][1], p.code[k][5]
                child = p.children[cd] if cop == L.OP["NEWCLOSURE"] else p.k[cd][1]
                if child in plumbing:
                    continue
                if a in (0, 1):
                    k2 = j
                    while k2 < len(p.code) and p.code[k2][1] == L.OP["CAPTURE"]:
                        k2 += 1
                    upto = p.code[k2][0] if k2 < len(p.code) else p.sizecode
                    li = L._local_at(p, b, p.code[k][0], upto)
                    idn = ident_of(p.id, li) if li is not None else None
                else:
                    rt = self.roots.get(p.id, {}).get(b)
                    idn = ident_of(*rt) if rt is not None else None
                if idn is not None and self.keep(p, pc, op, b, "c", idn):
                    self.acc.add((ln, "c", idn))
                continue
            if op in (L.OP["GETUPVAL"], L.OP["SETUPVAL"]):  # top-level code of a module wrapper reaching a
                rt = self.roots.get(p.id, {}).get(b)        # bundle-level (header / hoisted) binding
                idn = ident_of(*rt) if rt is not None else ("?", "upvalue", b)
                kind = "r" if op == L.OP["GETUPVAL"] else "w"
                if idn is not None and self.keep(p, pc, op, b, kind, idn):
                    self.acc.add((ln, kind, idn))
            rd, wr = L.reg_access(op, a, b, c, d, aux)
            for kind, regs in (("r", rd), ("w", wr)):
                for reg in regs:
                    if skip(pc, op, a, b, c, aux, reg):
                        continue
                    li = L.local_at(p, reg, pc)
                    if li is not None:
                        idn = ident_of(p.id, li)
                        if idn is not None and self.keep(p, pc, op, b, kind, idn):
                            self.acc.add((ln, kind, idn))

    def record_functions(self, top_ids, ident_of):
        """GETUPVAL / SETUPVAL in every function that is not top-level code"""
        for p in self.ch.protos:
            if p.id in top_ids:
                continue
            for pc, op, a, b, c, d, aux in p.code:
                if op in (L.OP["GETUPVAL"], L.OP["SETUPVAL"]):
                    rt = self.roots.get(p.id, {}).get(b)
                    if rt is None:
                        self.problems.append(f"line {p.line(pc)}: upvalue {b} of {p.debugname or '(anonymous)'} "
                                             f"has no resolvable root")
                        continue
                    idn = ident_of(*rt)
                    kind = "r" if op == L.OP["GETUPVAL"] else "w"
                    if idn is not None and self.keep(p, pc, op, b, kind, idn):
                        self.acc.add((p.line(pc), kind, idn))


def bindings_unsplit(src):
    B = _Bindings(src)
    m = B.main
    ords = _ordinals(m, range(len(m.locals)))

    def ident_of(pid, li):
        if pid == B.ch.main:
            return ("L", m.locals[li][0], L.decl_line(m, li), ords[li])
        return B.inner_ident(pid, li)
    B.record_code(m, ident_of)
    B.record_functions({B.ch.main}, ident_of)
    return B


def bindings_bundle(src, mapping, unsplit):
    """the same view of a bundle: module wrappers (wrap function) or do-blocks (wrap do) are top-level code; an import
    local is identified with the binding its value comes from (copy import: the last __E.<name> export before it,
    read from the bundle's bytecode; const import: the definer's top-level binding, which must be provably never
    written and initialised with the same value); a hoisted name with the unsplit file's unique top-level binding of
    that name; and its declaration-turned-assignment (`X = v` on that binding's declaration line) is not an access"""
    B = _Bindings(src)
    m, ch = B.main, B.ch
    wrap = mapping.get("wrap", "function")
    rows = [r for r in mapping["modules"] if r["kind"] == "module"]
    first_module_line = min(r["first"] for r in rows) if rows else 10 ** 9
    # top-level code regions: (proto, [(row, local indices of that module)])
    wrappers = {}
    if wrap == "function":
        for cid in m.children:
            q = ch.protos[cid]
            if q.debugname is None:
                wrappers.setdefault(q.linedefined, q)
    elif wrap == "nested":  # module k's wrapper is a child of module k-1's wrapper (found structurally)
        wrappers = L.module_wrappers(ch, {r["first"] for r in rows}, True)
    regions = []
    for r in rows:
        if wrap in ("function", "nested"):
            q = wrappers.get(r["first"])
            if q is None:
                B.problems.append(f"module {r['module']}: no wrapper function at line {r['first']}")
                continue
            idxs = list(range(len(q.locals)))
        else:
            q = m
            idxs = [li for li, (nm, s_, e_, rg) in enumerate(m.locals) if r["first"] <= L.decl_line(m, li) <= r["last"]
                    and nm != "__E"]
        regions.append((r, q, idxs))
    um = unsplit.main
    utop = collections.defaultdict(list)
    for li, (nm, s_, e_, rg) in enumerate(um.locals):
        if e_ == um.sizecode:
            utop[nm].append(li)
    uords = _ordinals(um, range(len(um.locals)))
    hoisted = set()
    for li, (nm, s_, e_, rg) in enumerate(m.locals):
        if L.decl_line(m, li) < first_module_line and nm != "__E":
            ln = L.decl_line(m, li)
            same = [ui for ui in range(len(um.locals)) if um.locals[ui][0] == nm and L.decl_line(um, ui) == ln]
            if not same:
                hoisted.add(li)
    ident = {}  # (proto id, local index) -> identity or None (plumbing)

    b_decls = set()  # (name, declaration line) of every top-level / module-level local the bundle declares itself
    for li, (nm, s_, e_, rg) in enumerate(m.locals):
        if li not in hoisted:
            b_decls.add((nm, L.decl_line(m, li)))
    for r, q, idxs in regions:
        if q.id != ch.main:
            for li in idxs:
                b_decls.add((q.locals[li][0], L.decl_line(q, li)))

    def uident(nm):
        """the unsplit binding a hoisted name stands for: the top-level declaration of that name the bundle no
        longer declares (split.py turned it into an assignment / comment); exactly one must exist"""
        lst = [ui for ui in utop.get(nm, []) if (nm, L.decl_line(um, ui)) not in b_decls]
        if len(lst) != 1:
            B.problems.append(f"hoisted name {nm}: {len(lst)} unsplit top-level bindings without a bundle "
                              f"declaration (expected exactly 1)")
            return ("?", nm)
        ui = lst[0]
        return ("L", nm, L.decl_line(um, ui), uords[ui])
    main_own = [li for li in range(len(m.locals)) if li not in hoisted and m.locals[li][0] != "__E"]
    if wrap == "do":
        main_own = [li for li in main_own if L.decl_line(m, li) < first_module_line or L.decl_line(m, li) >
                    max(r["last"] for r in rows)]
    mords = _ordinals(m, main_own)

    for li in range(len(m.locals)):
        nm = m.locals[li][0]
        if nm == "__E":
            ident[(ch.main, li)] = None
        elif li in hoisted:
            ident[(ch.main, li)] = uident(nm)
        elif li in mords:
            ident[(ch.main, li)] = ("L", nm, L.decl_line(m, li), mords[li])
    exported = {}  # __E key -> identity of the binding last exported under it
    consts = []
    for r, q, idxs in regions:
        imps = [x for x in r.get("imports", []) if "(=" not in x] + [x for x in r.get("imports", []) if "(=" in x]
        names = [x.split("<")[0] for x in imps]  # the prefix declares copy imports first, then const imports
        on_first = sorted((li for li in idxs if L.decl_line(q, li) == r["first"] and q.locals[li][0] != "__E"),
                          key=lambda i: (q.locals[i][1], q.locals[i][3]))
        imp_locals = on_first[:len(names)]
        if [q.locals[li][0] for li in imp_locals] != names:
            B.problems.append(f"module {r['module']}: import locals {[q.locals[li][0] for li in imp_locals]} do not "
                              f"match the map's imports {names}")
            continue
        own = [li for li in idxs if li not in imp_locals and q.locals[li][0] != "__E"]
        oords = _ordinals(q, own)
        for li in own:
            ident[(q.id, li)] = ("L", q.locals[li][0], L.decl_line(q, li), oords[li])
        for li, spec in zip(imp_locals, imps):
            nm = q.locals[li][0]
            if "(=" in spec:
                consts.append((r, q, li, spec))
                ident[(q.id, li)] = ("const", nm, spec.split("<")[1].split(" ")[0])
            else:
                if nm not in exported:
                    B.problems.append(f"module {r['module']}: imports {nm} but no earlier module exports it")
                ident[(q.id, li)] = exported.get(nm, ("?", nm))
        if wrap == "function":
            for li in range(len(q.locals)):
                if q.locals[li][0] == "__E":
                    ident[(q.id, li)] = None
        # exports of this module: SETTABLEKS R(x), R(__E), "name"
        for pc, op, a, b, c, d, aux in q.code:
            if op == L.OP["SETTABLEKS"]:
                tli = L.local_at(q, b, pc)
                if tli is not None and q.locals[tli][0] == "__E":
                    sli = L.local_at(q, a, pc)
                    key = q.k[aux][1]
                    exported[key] = ident.get((q.id, sli), ("?", key)) if sli is not None else ("?", key)
    for (r, q, li, spec) in consts:  # a const import stands for the definer's binding: prove it immutable
        nm, dname = q.locals[li][0], spec.split("<")[1].split(" ")[0]
        import bundle as BU
        cvtext = spec.split("(= ", 1)[1][:-1] if "(= " in spec else ""
        if BU.BUILTIN.match(cvtext):  # R7: the importer would re-read a global / library field that outside code
            B.problems.append(f"const import {nm}<{dname} re-reads the builtin path {cvtext}: its value can change "
                              f"between the modules (rev_modsplit R7); it must be a copy import")
            continue
        dreg = next(((rr, qq, ii) for rr, qq, ii in regions if rr["module"] == dname), None)
        if dreg is None:
            B.problems.append(f"const import {nm}<{dname}: definer not found")
            continue
        rr, qq, ii = dreg
        # the binding = the unsplit file's top-level binding of that name declared in the definer's lines (the one
        # alive at the end of the file; debug scopes there are unambiguous), and its counterpart in the bundle
        s_cands = [ui for ui in utop.get(nm, []) if rr["first"] <= L.decl_line(um, ui) <= rr["last"]]
        if not s_cands:
            B.problems.append(f"const import {nm}<{dname}: no top-level binding {nm} in {dname} in the unsplit file")
            continue
        ui = max(s_cands, key=lambda x: um.locals[x][1])
        sid = ("L", nm, L.decl_line(um, ui), uords[ui])
        ident[(q.id, li)] = sid
        b_cands = [x for x in ii if qq.locals[x][0] == nm and ident.get((qq.id, x)) == sid]
        if len(b_cands) != 1:
            B.problems.append(f"const import {nm}<{dname}: {len(b_cands)} bundle bindings match {sid}")
            continue
        dli = b_cands[0]
        for where, pp, idx, cw in (("unsplit", um, ui, unsplit.cw.get((unsplit.ch.main, ui))),
                                   ("bundle", qq, dli, B.cw.get((qq.id, dli)))):
            tw = L.register_writes(pp, idx)
            if tw or cw:
                B.problems.append(f"const import {nm}<{dname}: the binding is written after its declaration in the "
                                  f"{where} build (top-level lines {[ln for _, ln in tw]}, closures {cw})")
        try:
            import bundle as BU
            vals = (BU.init_value(um, ui), BU.init_value(qq, dli), BU.init_value(q, li))
        except Exception as e:  # noqa: BLE001
            vals = (("err", str(e)), None, None)
        if vals[0] is None or len(set(vals)) != 1:
            B.problems.append(f"const import {nm}<{dname}: initial values differ (unsplit, definer, importer: {vals})")
    for key, idn in list(exported.items()):  # copy imports: the exported binding must not change after the export
        pass
    for r, q, idxs in regions:
        for li in idxs:
            idn = ident.get((q.id, li))
            if idn and idn[0] == "L" and (q.id, li) in B.cw and idn in exported.values():
                B.problems.append(f"late write: exported binding {idn} is assigned by closures {B.cw[(q.id, li)][:4]}")
    top_ids = {ch.main} | {q.id for _, q, _ in regions}
    hoisted_ids = {ident.get((ch.main, h)) for h in hoisted}

    def ident_of(pid, li):
        if (pid, li) in ident:
            return ident[(pid, li)]
        if pid in top_ids:
            return None  # bundle plumbing (__E parameter)
        return B.inner_ident(pid, li)

    def keep(p, pc, op, b, kind, idn):
        if op in (L.OP["SETTABLEKS"], L.OP["GETTABLEKS"]):  # export `__E.x = x` / import `local x = __E.x`
            tli = L.local_at(p, b, pc)
            if tli is not None and p.locals[tli][0] == "__E":
                return False
        # a hoisted binding's declaration became `X = v` on its declaration line: that write is the declaration
        if kind == "w" and idn in hoisted_ids and idn[0] == "L" and p.line(pc) == idn[2]:
            return False
        return True
    B.keep = keep
    wrapper_ids = {q.id for _, q, _ in regions if q.id != ch.main}
    for _, q, _ in regions:
        if q.id == ch.main:
            continue
        B.record_code(q, ident_of, plumbing=wrapper_ids)  # wrap nested: creating the next module's wrapper is plumbing
    B.record_code(m, ident_of, plumbing=wrapper_ids)
    B.record_functions(top_ids, ident_of)
    return B


def check_bindings(orig, bundle):
    """every variable access of the unsplit build resolves to the same declaration in the bundle (and vice versa);
    const imports are provably never written; exported bindings are not written by closures; globals per line agree"""
    ok = check_globals(orig, bundle)
    mp = find_map(bundle)
    if mp is None:
        print("BINDINGS no matching map.json next to the bundle (or in bundle/out): cannot verify")
        return False
    U = bindings_unsplit(open(orig).read())
    Bb = bindings_bundle(open(bundle).read(), mp, U)
    only_u, only_b = sorted(U.acc - Bb.acc), sorted(Bb.acc - U.acc)
    for x in only_u[:15]:
        print(f"BINDINGS only in unsplit: line {x[0]} {x[1]} {x[2]}")
    for x in only_b[:15]:
        print(f"BINDINGS only in bundle:  line {x[0]} {x[1]} {x[2]}")
    for pr in (U.problems + Bb.problems)[:20]:
        print(f"BINDINGS problem: {pr}")
    good = not only_u and not only_b and not U.problems and not Bb.problems
    print(f"BINDINGS {'identical' if good else 'DIFFER'}: {len(U.acc)} accesses (line, read/write/capture, declaration) "
          f"in the unsplit build, {len(Bb.acc)} in the bundle; {len(only_u)} only in unsplit, {len(only_b)} only in "
          f"bundle, {len(U.problems) + len(Bb.problems)} problems")
    return ok and good


def norm_code(p):
    out, caps = [], []
    for pc, op, a, b, c, d, aux in p.code:
        n = L.OPNAMES[op] if op < len(L.OPNAMES) else op
        if n in ("GETUPVAL", "SETUPVAL"):
            out.append((n, a))
        elif n == "CAPTURE":
            out.append((n,))
            caps.append(a)
        else:
            out.append((n, a, b, c, aux))
    return out, caps


def norm_k(ch, p):
    """closure constants name their proto by global id, which shifts when module wrappers are added: use its line/name"""
    out = []
    for t, v in p.k:
        if t == "closure":
            q = ch.protos[v]
            out.append((t, q.linedefined, q.debugname))
        else:
            out.append((t, v))
    return out


def proto_groups(ch):
    g = collections.defaultdict(list)
    for p in ch.protos:
        if p.id == ch.main:
            continue
        g[(p.linedefined, p.debugname, p.numparams, p.isvararg)].append(p)
    return g


def check_codegen(orig, bundle, configs=((0, 1), (1, 1), (2, 1), (0, 0), (1, 0), (2, 0)), closure_fix=False):
    osrc, bsrc = open(orig, newline="").read(), open(bundle, newline="").read()
    if not closure_fix:
        return compare_codegen(osrc, bsrc, configs)
    import closure_fix as fix
    import bundle as bundler
    import split
    print("# Direct comparison (including the cache edits):")
    compare_codegen(osrc, bsrc, configs)
    patched, _, targets = fix.patch(osrc)
    bad = fix.check_callbacks(patched, targets)
    if bad:
        print(f"unsafe callback captures: {bad}")
        return False
    lines, layout = split.plan(patched)
    modules = [dict(name=name, kind=kind, text="\n".join(lines[start - 1:end]) + "\n")
               for name, kind, start, end in layout]
    split.hoist(modules, [])
    if bundler.emit(modules, "nested")[0] != bsrc:
        print("bundle differs from the exact closure fix + nested split")
        return False
    print(f"# Exact nested split with {len(targets)} proven callback caches. Comparing to patched single file:")
    return compare_codegen(patched, bsrc, configs, all_levels=True)


def compare_codegen(osrc, bsrc, configs, all_levels=False):
    all_ok = True
    for O, g in configs:
        try:
            co = L.Chunk(L.compile(osrc, O, g))
        except L.CompileError as e:
            print(f"CODEGEN O{O}g{g}: unsplit does not compile ({str(e)[:80]})")
            all_ok = False
            continue
        cb = L.Chunk(L.compile(bsrc, O, g))
        go, gb = proto_groups(co), proto_groups(cb)
        same = capdiff = 0
        diffs = []
        unmatched = 0
        for key, plist in go.items():
            blist = gb.get(key, [])
            if len(blist) != len(plist):
                unmatched += len(plist)
                diffs.append((key, "no match in bundle (%d vs %d)" % (len(plist), len(blist))))
                continue
            for pa, pb in zip(plist, blist):
                na, ca = norm_code(pa)
                nb, cbp = norm_code(pb)
                ka, kb = norm_k(co, pa), norm_k(cb, pb)
                if na == nb and ka == kb and pa.maxstack == pb.maxstack:
                    same += 1
                    if ca != cbp:
                        capdiff += 1
                    continue
                ops_a = collections.Counter(x[0] for x in na)
                ops_b = collections.Counter(x[0] for x in nb)
                delta = {k: ops_b[k] - ops_a[k] for k in set(ops_a) | set(ops_b) if ops_b[k] != ops_a[k]}
                diffs.append((key, f"insns {len(na)} -> {len(nb)}, k {len(pa.k)} -> {len(pb.k)}, maxstack "
                                   f"{pa.maxstack} -> {pb.maxstack}, op delta {dict(sorted(delta.items()))}"))
        extra = sum(len(v) for k, v in gb.items() if k not in go)
        total = sum(len(v) for v in go.values())
        share = [d for d in diffs if re.search(r"op delta \{'DUPCLOSURE': -(\d+), 'NEWCLOSURE': \1\}$", d[1])]
        print(f"CODEGEN O{O}g{g}: {same}/{total} functions compile identically (upvalue indices ignored; "
              f"{capdiff} differ only in capture kinds of the closures they create); {len(diffs)} differ, of which "
              f"{len(share)} only lose closure sharing (DUPCLOSURE -> NEWCLOSURE); bundle-only functions {extra} "
              f"(including module wrappers)")
        for key, why in sorted(diffs, key=lambda d: d[0][0]):
            print(f"   line {key[0]:6d} {key[1] or '(anonymous)'}: {why}")
        if all_levels or O == 1:
            all_ok &= len(share) == len(diffs)
    return all_ok


def load_case_sets(files, fuzz):
    """-> [(label, [(name, src)])]: test files (--== name sections) and generated fuzz programs (gen(seed))"""
    import importlib
    import harness_r3 as H
    sets = [(os.path.basename(p), H.load_cases(p)) for p in files]
    for spec in fuzz:
        mod, rng = spec.split(":")
        a, b = map(int, rng.split("-"))
        gen = importlib.import_module(mod).gen
        sets.append((spec, [(f"{mod}:{seed}", gen(seed)) for seed in range(a, b + 1)]))
    return sets


def check_outputs(orig, bundle, files, modes, shard, fuzz=()):
    import harness_r3 as H
    k, n = shard
    osrc = open(orig).read()
    ok = True
    sets = load_case_sets(files, fuzz)
    for mode in modes:
        extra = ", forceDispatch=true" if mode == "forced" else ""
        da, db = H.Decompiler(orig, extra), H.Decompiler(bundle, extra)
        offs = H.code_offsets(osrc)[1] if mode == "roblox" else None
        total = diff = 0
        t0 = time.time()
        for label, cases in sets:
            for ci, (name, src) in enumerate(cases):
                if ci % n != k:
                    continue
                for O, g in CONFIGS:
                    bc = H.compile_src(src, O, g)
                    if bc[:1] == b"\x00":
                        continue
                    inp = H.roblox_encode(bc, offs(bc)) if mode == "roblox" else bc
                    total += 1
                    ra, rb = da.decompile(inp), db.decompile(inp)
                    if ra != rb:
                        diff += 1
                        if diff <= 20:
                            print(f"OUTPUT DIFF [{mode}] {label} {name} O{O}g{g}", flush=True)
        ok &= diff == 0
        print(f"OUTPUTS [{mode}] shard {k}/{n} {', '.join(lb for lb, _ in sets)}: {total} decompiled, "
              f"{diff} differ ({time.time() - t0:.0f}s)", flush=True)
    return ok


def copy_dispersion(ratios, sample):
    """Robust log-MAD in percent, with the review's frozen investigation thresholds."""
    logs = [math.log(x) for x in ratios]
    middle = statistics.median(logs)
    rsd = 100 * 1.4826 * statistics.median(abs(x - middle) for x in logs)
    return rsd, (not 1.6375 <= rsd <= 4.9301 if sample else rsd > 2.5)


def check_cpu(orig, bundle, rounds, inner, tests, sample, olevel=None, qos=True):
    """abcpu2 method: one process, every build gets its own VM; each round runs every build once (rotating order);
    process CPU per pass; ratio of mins and median of per-round paired ratios with ~95% interval"""
    import pluau
    import harness_r3 as H
    import fuzz_r1 as F
    import scale_r2 as S
    if qos and sys.platform == "darwin":  # as tests' abcpu2 --qos ui: ask macOS for more P-core time (all builds alike)
        import ctypes
        rc = ctypes.CDLL(None).pthread_set_qos_class_self_np(ctypes.c_uint(0x19), ctypes.c_int(0))
        print(f"# qos user-initiated: {'ok' if rc == 0 else 'failed %d' % rc}")
    builds = [orig, bundle, orig]  # A/A control: independent VM loaded from identical bytes
    real = open(sample, "rb").read()
    corpus = [H.compile_src(S.program(32), O, g) for O, g in ((2, 0), (1, 2))]
    for name, src in H.load_cases(tests):
        for O, g in ((2, 2), (0, 0)):
            bc = H.compile_src(src, O, g)
            if bc[:1] != b"\x00":
                corpus.append(bc)
    corpus += [H.compile_src(F.gen(seed), 2, 0) for seed in range(40)]
    keep = []

    def mk(build):
        vm = pluau.Lua()
        comp = pluau.Compiler(olevel, 1, 0, 0) if olevel is not None else None
        chunk = vm.load_chunk(open(build).read(), name="=dec", compiler=comp) if comp else \
            vm.load_chunk(open(build).read(), name="=dec")
        vm.globals().set("DEC", chunk()[0])
        fc = vm.load_chunk("local list = ... for i = 1, #list do DEC.decompile(list[i], {header = false}) end")
        fr = vm.load_chunk("local bc = ... DEC.decompile(bc, {header = false})")
        lst = vm.create_table()
        for i, x in enumerate(corpus):
            lst.set(i + 1, vm.create_string(x))
        rs = vm.create_string(real)
        keep.append((vm, fc, fr, lst, rs))

        def run():
            c0 = time.process_time()
            fc(lst)
            c = time.process_time() - c0
            best = math.inf
            for _ in range(inner):
                c0 = time.process_time()
                fr(rs)
                best = min(best, time.process_time() - c0)
            return c, best
        return run

    runs = [mk(b) for b in builds]
    for r in runs:
        r()
    res = [([], []) for _ in builds]
    for k in range(rounds):
        order = list(range(len(builds)))
        order = order[k % len(order):] + order[:k % len(order)]
        if k % 2:
            order.reverse()
        for j in order:
            c, t = runs[j]()
            res[j][0].append(c)
            res[j][1].append(t)

    def ci(rs):
        s = sorted(rs)
        n = len(s)
        kk = max(0, int(math.floor(n / 2 - 1.96 * math.sqrt(n) / 2)))
        return s[kk], s[min(n - 1, n - 1 - kk)]
    sample_name = os.path.basename(sample)
    print(f"CPU rounds={rounds} inner={inner} corpus={len(corpus)} chunks + {sample_name}; load1={os.getloadavg()[0]:.1f}; "
          f"builds loaded at {'O%d g1' % olevel if olevel is not None else 'the pluau default (O1 g1)'}; "
          "process CPU; ratios vs the unsplit build (first row)")
    c0, t0 = res[0]
    for b, (c, t), label in zip(builds, res, ("unsplit", "bundle", "copy of unsplit (A/A control)")):
        rc = [x / y for x, y in zip(c, c0)]
        rt = [x / y for x, y in zip(t, t0)]
        lc, hc = ci(rc)
        lt, ht = ci(rt)
        print(f"CPU {label:30s} corpus min {min(c) * 1000:8.1f} med {statistics.median(c) * 1000:8.1f} ms "
              f"x{min(c) / min(c0):.3f} paired {statistics.median(rc):.3f} [{lc:.3f},{hc:.3f}] | {sample_name} min "
              f"{min(t) * 1000:6.1f} med {statistics.median(t) * 1000:6.1f} x{min(t) / min(t0):.3f} paired "
              f"{statistics.median(rt):.3f} [{lt:.3f},{ht:.3f}]", flush=True)
    for i, metric in enumerate(("corpus", "sample")):
        base, candidate, copy = [r[i] for r in res]
        rsd, flag = copy_dispersion([x / y for x, y in zip(copy, base)], i == 1)
        ratios = [v / math.sqrt(a * b) for v, a, b in zip(candidate, base, copy)]
        low, high = ci(ratios)
        print(f"CPU {metric} candidate/sqrt(base*copy) {statistics.median(ratios):.4f} [{low:.4f},{high:.4f}] "
              f"copy log-MAD dispersion {rsd:.3f}% {'R15 FLAG' if flag else ''}")
    return True


def main():
    args = sys.argv[1:]
    if len(args) < 3:
        raise SystemExit(__doc__)
    modes = opt(args, "--modes", "normal,forced", str).split(",")
    shard = tuple(map(int, opt(args, "--shard", "0/1").split("/")))
    rounds = opt(args, "--rounds", 7, int)
    inner = opt(args, "--inner", 3, int)
    olevel = opt(args, "--opt", None, int)
    qos = opt(args, "--qos", "ui") != "none"
    tests = opt(args, "--tests", os.path.join(ROOT, "tests", "all.luau"))
    orig, bundle, what = args[0], args[1], args[2]
    fuzz = [x for x in opt(args, "--fuzz", "").split(",") if x]
    files = args[3:] or ([] if fuzz else [os.path.join(ROOT, "tests", "all.luau")])
    t0 = time.time()
    if what == "load":
        ok = check_load(orig, bundle)
    elif what == "globals":
        ok = check_globals(orig, bundle)
    elif what == "global-names":
        added = global_names(open(bundle).read()) - global_names(open(orig).read())
        for name, access in sorted(added):
            print(f"NEW GLOBAL {access}: {name}")
        ok = not added
    elif what == "bindings":
        ok = check_bindings(orig, bundle)
    elif what == "codegen":
        ok = check_codegen(orig, bundle, closure_fix="--closure-fix" in args)
    elif what == "outputs":
        ok = check_outputs(orig, bundle, files, modes, shard, fuzz)
    elif what == "cpu":
        sample = opt(args, "--sample", None)
        if not sample:
            raise SystemExit("cpu requires --sample PATH to a bytecode sample")
        ok = check_cpu(orig, bundle, rounds, inner, tests, sample, olevel, qos)
    else:
        raise SystemExit(__doc__)
    print(f"# {what}: {'PASS' if ok else 'FAIL'} ({time.time() - t0:.1f}s)")
    print("# COMPLETE", flush=True)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
