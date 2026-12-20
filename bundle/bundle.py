"""bundle.py -- build the single-file decompiler from src/ (deterministic, line-preserving).

usage: python bundle/bundle.py [--src DIR] --out FILE [--report FILE] [--wrap function|nested|do] [--quiet]
  --wrap do is EXPERIMENTAL (not the design: modules share the main chunk's 200-local budget; kept to measure what
  function wrappers cost -- closure sharing): per-module counts are then private locals (+ shared ones)
  --wrap nested (default): every module is its own function (own 200-local / 255-register budget),
  but module k's wrapper is opened inside module k-1's wrapper and all wrappers close together on the footer's line:
      do (function(...) <module 1> ... do (function(...) <module k> ... end)(...) end end)(...) end <footer>
  (`do` starts the call statement: it cannot continue the previous line's statement and is valid in an empty block)
  so a later module sees the earlier modules' top-level locals LEXICALLY (upvalues), exactly as in the single file:
  no import / export copies, and the Luau compiler still inlines / constant-folds / FASTCALLs across modules (the
  function wrappers' copies lose that at O2). The analysis and its refusals are the same as for --wrap function.
  Reads DIR/modules.txt and DIR/<name>.luau. kind `chunk` modules are copied as they are (bundle top level); every
  kind `module` file in the older --wrap function format becomes
      ;(function(__E, ...) local <imports> = __E.<imports> <module text> __E.<exports> = <exports> end)(__E, ...)
  where the wrapper code is put on the module's FIRST line (and the next module's first line) so the bundle has
  exactly as many lines as the modules together: bundle line = module start + module line - 1 (bundle.map.json).
  Imports/exports come from the Luau compiler: each module compiled alone (O0, debug level 2) lists the names it does
  not declare (GETGLOBAL/SETGLOBAL/GETIMPORT) and the locals alive at its end. A free name binds to the LAST earlier
  module that declares it at top level (what lexical scoping did in the single file); if no earlier module declares
  it, it stays a global (as it was).
  Refuses to build (exit 2) when the module layout would change behaviour:
    cross-write  a module assigns a name another module declared (the copy would diverge),
    late-write   a closure assigns an exported top-level local after its module ran (importers hold a stale copy).
  Fix either by moving the code, or by hoisting the name into a kind-chunk module (shared by all modules).
"""
import hashlib, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, HERE)
import luaubc  # noqa: E402

E = "__E"
# A name whose exported top-level binding is initialised with a LITERAL and is PROVABLY NEVER WRITTEN afterwards is
# re-declared in each importing module (`local LOCAL_LIMIT = 200`) instead of copied from __E: same value, and the
# compiler can still fold the constant, exactly as in the single file. The proof is the compiler's (bytecode of the
# module compiled alone, O0 g2): no instruction inside the binding's live range writes its register (plain / compound /
# multiple assignment, `function name()` statement) and no closure writes it (SETUPVAL through any capture chain); the
# initialiser seen in the bytecode must equal the literal written in the declaration line. A BUILTIN path (`local band
# = bit32.band`, `local t = type`) is never re-declared (rev_modsplit R7): re-reading it in the importer would see any
# change that code outside the bundle (an environment callback, an __index getter run during module initialisation)
# made to the global / library table after the definer captured it; the copy import keeps the captured value.
# Anything else is a copy import (exported through __E, subject to the late-write barrier).
LITERAL = re.compile(r"^(?:-?\d+(?:\.\d+)?(?:[eE][-+]?\d+)?|-?0[xX][0-9a-fA-F]+|true|false|nil|\"[^\"\\\n]*\"|'[^'\\\n]*')$")
BUILTIN = re.compile(r"^(?:(?:bit32|string|table|math|utf8|buffer|coroutine|os|vector|debug)\.[A-Za-z_]\w*|type|typeof|"
                     r"select|tostring|tonumber|pairs|ipairs|next|rawget|rawset|rawequal|rawlen|setmetatable|"
                     r"getmetatable|error|assert|pcall|xpcall|unpack)$")
DECL_LINE = re.compile(r"^\s*local\s+([A-Za-z_]\w*(?:\s*,\s*[A-Za-z_]\w*)*)\s*=\s*(.*?)\s*;?\s*(?:--.*)?$")


def literal_value(text):
    """the value a LITERAL / BUILTIN source text denotes, in init_value's terms (None: not a supported literal)"""
    if BUILTIN.match(text):
        return ("path", text)
    if not LITERAL.match(text):
        return None
    if text in ("true", "false"):
        return ("bool", text == "true")
    if text == "nil":
        return ("nil",)
    if text[0] in "\"'":
        return ("str", text[1:-1])
    neg = text.startswith("-")
    body = text[1:] if neg else text
    v = float(int(body, 16)) if body[:2] in ("0x", "0X") else float(body)
    return ("num", -v if neg else v)


def init_value(p, li):
    """the value local li of proto p is initialised with, read from its O0 bytecode: ("num", v) | ("str", s) |
    ("bool", b) | ("nil",) | ("path", "lib.name") (a global or a field of one) | None (anything else)"""
    nm, s, e, r = p.locals[li]
    code = p.code
    last = max((j for j, ins in enumerate(code) if ins[0] < s), default=-1)

    def val(j, reg):
        for jj in range(j, -1, -1):
            pc, op, a, b, c, d, aux = code[jj]
            if reg not in luaubc.reg_access(op, a, b, c, d, aux)[1]:
                continue
            n = luaubc.OPNAMES[op]
            if n in ("LOADK", "LOADKX"):
                kind, v = p.k[d if n == "LOADK" else aux]
                return ("num", float(v)) if kind == "number" else ("str", v) if kind == "string" else None
            if n == "LOADN":
                return ("num", float(d))
            if n == "LOADB":
                return ("bool", bool(b)) if c == 0 else None
            if n == "LOADNIL":
                return ("nil",)
            if n == "MINUS":
                v = val(jj - 1, b)
                return ("num", -v[1]) if v and v[0] == "num" else None
            if n == "GETGLOBAL":
                return ("path", p.k[aux][1])
            if n == "GETTABLEKS":
                v = val(jj - 1, b)
                return ("path", v[1] + "." + p.k[aux][1]) if v and v[0] == "path" else None
            if n == "GETIMPORT":
                cnt = aux >> 30
                ids = [(aux >> 20) & 1023, (aux >> 10) & 1023, aux & 1023][:cnt]
                return ("path", ".".join(p.k[i][1] for i in ids))
            return None
        return None
    return val(last, r) if last >= 0 else None


def const_value(m, name):
    """the literal / builtin source text the exported binding `name` of module m is re-declared with in importers, or
    None (copy import). Requires the compiler's proof described above; analyze() turns builtin paths into copy imports
    (R7)."""
    li = m["top"].get(name)
    p = m.get("main")
    if li is None or p is None:
        return None
    if luaubc.register_writes(p, li) or (m["main_id"], li) in m["cwrites"]:
        return None  # written after its declaration: a copy import (R1: compound writes are writes too)
    line_no = luaubc.decl_line(p, li)
    lines = m["text"].split("\n")
    if not 1 <= line_no <= len(lines):
        return None
    mt = DECL_LINE.match(lines[line_no - 1])
    if not mt:
        return None
    ns = [x.strip() for x in mt.group(1).split(",")]
    vs = [x.strip() for x in mt.group(2).split(",")]
    if ns.count(name) != 1 or len(vs) != len(ns):
        return None
    rhs = vs[ns.index(name)]
    want = literal_value(rhs)
    if want is None or init_value(p, li) != want:
        return None
    return rhs


def load_modules(src_dir):
    mods = []
    for ln in open(os.path.join(src_dir, "modules.txt")):
        ln = ln.split("#", 1)[0].strip()
        if not ln:
            continue
        name, kind = ln.split()
        assert kind in ("chunk", "module"), ln
        text = open(os.path.join(src_dir, name + ".luau"), newline="").read()
        mods.append({"name": name, "kind": kind, "text": text})
    return mods


def analyze(mods, problems=None):
    """fills m['top'] (name -> local index of its LAST top-level declaration), m['free'], m['late'], m['main'] ...;
    computes imports / exports; -> list of error strings (and appends dicts to `problems`: kind, name, definer)"""
    errors = []
    problems = [] if problems is None else problems
    for m in mods:
        try:
            ch = luaubc.Chunk(luaubc.compile(m["text"], 0, 2))
        except luaubc.CompileError as e:
            errors.append(f"{m['name']}: does not compile alone: {e}")
            m.update(top={}, free={}, late={}, imports=[], exports=[], main=None, main_id=None, cwrites={}, ch=None)
            continue
        if E in luaubc.free_names(ch) or any(nm == E for nm, s_, e_, r_ in ch.protos[ch.main].locals):
            errors.append(f"{m['name']}: uses the name {E}, which the bundle reserves for its module table")
        top = {}
        for li, nm, reg, s in luaubc.top_locals(ch):
            top[nm] = li
        m["top"] = top
        m["free"] = luaubc.free_names(ch)
        m["late"] = luaubc.late_writes(ch)
        m["main"] = ch.protos[ch.main]
        m["main_id"] = ch.main
        m["ch"] = ch
        m["cwrites"] = luaubc.closure_writes(ch)
        m["fenv"] = luaubc.uses_fenv(ch)
        m["locals_main"] = ch.protos[ch.main].locals
        m["peak_alone"] = luaubc.peak_locals(ch.protos[ch.main])[0]  # the module compiled alone (O0 g2)
        m["imports"], m["exports"] = [], []
    for m in mods:  # R4: every name the header's shared list announces must really be a top-level local of the header
        if m["kind"] != "chunk":
            continue
        for mt in re.finditer(r"--\[\[shared: [^\]]*\]\] local ([A-Za-z_]\w*(?:, [A-Za-z_]\w*)*)", m["text"]):
            for name in mt.group(1).split(", "):
                if name not in m["top"]:
                    errors.append(f"{m['name']}: shared name {name} is not a top-level local of {m['name']} (the "
                                  f"declaration is commented out or scoped); refusing to build")
    for n, m in enumerate(mods):
        for name in sorted(m["free"]):
            definer = None
            for k in range(n - 1, -1, -1):
                if name in mods[k]["top"]:
                    definer = k
                    break
            if definer is None:
                continue  # a real global, exactly as in the single file
            d = mods[definer]
            use = m["free"][name]
            if d["kind"] == "chunk":
                continue  # bundle-level local: visible to every later module, assignments are shared
            if m["kind"] == "chunk":
                errors.append(f"{m['name']}: top-level code uses {name} from module {d['name']} (lines {use['r'][:5]})")
                continue
            if use["w"]:
                errors.append(f"cross-write: {m['name']} assigns {name} (declared by {d['name']}) at module lines "
                              f"{use['w'][:8]}")
                problems.append({"kind": "cross-write", "name": name, "definer": d["name"], "by": m["name"]})
            cv = const_value(d, name)
            if cv is not None and BUILTIN.match(cv):
                cv = None  # R7: a builtin path is copied (captured value), never re-read in the importer
            m["imports"].append((name, d["name"], cv))
            if cv is None and name not in d["exports"]:
                d["exports"].append(name)
    for m in mods:
        if m["kind"] != "module":
            continue
        for name in m["exports"]:
            li = m["top"][name]
            if li in m["late"]:
                errors.append(f"late-write: {m['name']} exports {name} but closures assign it after the module ran: "
                              f"{m['late'][li][:6]}")
                problems.append({"kind": "late-write", "name": name, "definer": m["name"], "by": m["name"]})
    return errors


def emit(mods, wrap="function"):
    """-> (bundle text, map rows). wrap: "function" (each module in its own function: own 200-local / 255-register
    budget), "nested" (each module in its own function, opened inside the previous module's function: same budgets,
    lexical access to earlier modules -- no imports / exports) or "do" (each module in a do-block of the main chunk:
    its locals go out of scope at the block end, and its top-level locals stay at function depth 0, so Luau still
    shares closures that capture them -- DUPCLOSURE -- exactly as in the unsplit file)"""
    if wrap == "nested":
        return emit_nested(mods)
    out_lines, rows = [], []
    pending_close = None  # exports + close of the previous wrapped module, to be put on the next line written
    first_wrapped = True
    line_no = 0
    for m in mods:
        lines = m["text"].split("\n")
        trailing_nl = m["text"].endswith("\n")
        if trailing_nl:
            lines = lines[:-1]
        if not lines:
            continue
        prefix = ""
        if pending_close is not None:
            prefix += pending_close
            pending_close = None
        if m["kind"] == "module":
            if first_wrapped:
                prefix += f"local {E} = {{}};"
                first_wrapped = False
            prefix += f"(function({E}, ...) " if wrap == "function" else "do "
            names = [n for n, _, cv in m["imports"] if cv is None]
            if names:
                prefix += "local " + ", ".join(names) + " = " + ", ".join(f"{E}.{n}" for n in names) + " "
            for n, _, cv in m["imports"]:
                if cv is not None:
                    prefix += f"local {n} = {cv} "
            exp = "".join(f"{E}.{n} = {n} " for n in m["exports"])
            pending_close = exp + (f"end)({E}, ...);" if wrap == "function" else "end ")
        start = line_no + 1
        lines[0] = prefix + lines[0]
        m["prefix"] = prefix
        out_lines.extend(lines)
        line_no += len(lines)
        rows.append({"module": m["name"], "kind": m["kind"], "first": start, "last": line_no, "prefix": prefix,
                     "imports": [f"{n}<{d}" + (f" (= {cv})" if cv is not None else "") for n, d, cv in m["imports"]], "exports": list(m["exports"])})
    if pending_close is not None:
        out_lines.append(pending_close)
        rows.append({"module": "(close)", "kind": "generated", "first": line_no + 1, "last": line_no + 1,
                     "prefix": pending_close, "imports": [], "exports": []})
    return "\n".join(out_lines) + "\n", rows


class LayoutError(Exception):
    pass


def emit_nested(mods):
    """wrap "nested": module k's wrapper `do (function(...) ` opens on its first line INSIDE module k-1's wrapper; every
    wrapper closes on the first line of the next kind-chunk module (the footer: `end)(...) end ` once per open wrapper)
    or, without one, on one generated last line. (Luau has no empty statement, so a `;` separator would be a syntax
    error in a module without statements; `do` needs no separator.) A kind-chunk module may only come before the first module (header) or
    after the last one (footer): one in between would end the nesting, so later modules could not see earlier ones."""
    out_lines, rows = [], []
    depth = 0
    closed = False
    line_no = 0
    for m in mods:
        lines = m["text"].split("\n")
        if m["text"].endswith("\n"):
            lines = lines[:-1]
        if not lines:
            continue
        prefix = ""
        if m["kind"] == "module":
            if closed:
                raise LayoutError(f"{m['name']}: a kind-chunk module stands between wrapped modules (wrap nested "
                                  f"needs every chunk module before the first or after the last module)")
            prefix = "do (function(...) "
            depth += 1
        elif depth:
            prefix = "end)(...) end " * depth
            depth = 0
            closed = True
        start = line_no + 1
        lines[0] = prefix + lines[0]
        m["prefix"] = prefix
        out_lines.extend(lines)
        line_no += len(lines)
        uses = [f"{n}<{d}" for n, d, cv in m.get("imports", [])]
        rows.append({"module": m["name"], "kind": m["kind"], "first": start, "last": line_no, "prefix": prefix,
                     "imports": [], "exports": [], "uses": uses})
    if depth:
        close = "end)(...) end " * depth
        out_lines.append(close)
        rows.append({"module": "(close)", "kind": "generated", "first": line_no + 1, "last": line_no + 1,
                     "prefix": close, "imports": [], "exports": []})
    return "\n".join(out_lines) + "\n", rows


def module_peaks(bundle_text, rows, mods=None, wrap="function"):
    """per wrapped module: peak active locals and max registers of its function at O0 g2 (the tightest config).
    wrap "do": a module has no function of its own; its peak = the module compiled alone, and what counts for the
    200-local limit is the bundle main chunk's peak (shared names + the largest module)"""
    ch = luaubc.Chunk(luaubc.compile(bundle_text, 0, 2))
    if wrap == "do":
        # compiler scope data (R3): a module's locals are the main-chunk locals DECLARED on its lines (a module's first
        # line holds only its own import declarations; the previous module's exports and `end` declare nothing);
        # its peak = max over pcs of its simultaneously live locals ([startpc, endpc) scopes); shared = the locals
        # declared before the first module (header + hoisted names + __E), live for the whole bundle
        mp = ch.protos[ch.main]
        mods_rows = [r for r in rows if r["kind"] == "module"]
        first = min(r["first"] for r in mods_rows)
        shared = [li for li in range(len(mp.locals)) if luaubc.decl_line(mp, li) < first or mp.locals[li][0] == E]
        out = {}
        for r in mods_rows:
            own = [mp.locals[li] for li in range(len(mp.locals)) if r["first"] <= luaubc.decl_line(mp, li) <= r["last"]
                   and mp.locals[li][0] != E]
            ev = sorted([(s_, 1) for nm, s_, e_, rg in own] + [(e_, -1) for nm, s_, e_, rg in own],
                        key=lambda t: (t[0], t[1]))
            cur = best = 0
            for _, dv in ev:
                cur += dv
                best = max(best, cur)
            out[r["module"]] = {"peak_locals": best, "max_stack": "-", "imports": len(r["imports"]),
                                "with_shared": best + len(shared)}
        out["(bundle main chunk)"] = {"peak_locals": luaubc.peak_locals(mp)[0], "max_stack": mp.maxstack, "imports": 0,
                                      "shared_chunk_locals": len(shared)}
        return out
    byline = {}
    if wrap == "nested":  # wrappers nest: module k's wrapper is a child of module k-1's (and has upvalues)
        byline = luaubc.module_wrappers(ch, {r["first"] for r in rows if r["kind"] == "module"}, True)
    for cid in ch.protos[ch.main].children:  # module wrappers are the main chunk's anonymous direct children
        p = ch.protos[cid]
        if p.debugname is None and wrap != "nested":
            byline.setdefault(p.linedefined, p)
    out = {}
    for r in rows:
        if r["kind"] != "module":
            continue
        p = byline.get(r["first"])
        if p is None:
            continue
        peak, _ = luaubc.peak_locals(p)
        out[r["module"]] = {"peak_locals": peak, "max_stack": p.maxstack, "imports": len(r["imports"])}
        if wrap == "nested":
            out[r["module"]]["upvalues"] = p.nups  # Luau limit: 200 upvalues per function
    mp = ch.protos[ch.main]
    out["(bundle main chunk)"] = {"peak_locals": luaubc.peak_locals(mp)[0], "max_stack": mp.maxstack, "imports": 0}
    return out


def main():
    args = sys.argv[1:]
    src_dir = os.path.join(HERE, "..", "src")
    out = report = None
    quiet = "--quiet" in args
    if quiet:
        args.remove("--quiet")
    if "--src" in args:
        i = args.index("--src"); src_dir = args[i + 1]; del args[i:i + 2]
    if "--out" in args:
        i = args.index("--out"); out = args[i + 1]; del args[i:i + 2]
    if "--report" in args:
        i = args.index("--report"); report = args[i + 1]; del args[i:i + 2]
    wrap = "nested"
    if "--wrap" in args:
        i = args.index("--wrap"); wrap = args[i + 1]; del args[i:i + 2]
    if not out or wrap not in ("function", "nested", "do"):
        raise SystemExit(__doc__)
    mods = load_modules(src_dir)
    errors = analyze(mods)
    if errors:
        print("\n".join("ERROR " + e for e in errors), file=sys.stderr)
        sys.exit(2)
    try:
        text, rows = emit(mods, wrap)
    except LayoutError as e:
        print("ERROR", e, file=sys.stderr)
        sys.exit(2)
    peaks = {}
    try:
        peaks = module_peaks(text, rows, mods, wrap)
    except luaubc.CompileError as e:
        print("ERROR bundle does not compile at O0 g2:", e, file=sys.stderr)
        sys.exit(2)
    if wrap == "nested":
        for row in rows:
            if row["kind"] == "module" and row["module"] not in peaks:
                raise SystemExit(f"missing wrapper budget: {row['module']}")
        for name, counts in peaks.items():
            for key, label, threshold, limit in (("peak_locals", "locals", 180, 200),
                                                 ("max_stack", "registers", 230, 255),
                                                 ("upvalues", "upvalues", 180, 200)):
                if counts.get(key, 0) > threshold:
                    print(f"::warning::{name}: {counts[key]}/{limit} {label} (above {threshold})")
    with open(out, "w", newline="") as f:
        f.write(text)
    sha = hashlib.sha256(text.encode()).hexdigest()
    mapping = {"bundle": os.path.basename(out), "sha256": sha, "modules": rows, "local_headroom": peaks}
    if wrap != "function":
        mapping["wrap"] = wrap
    mp = report or os.path.join(HERE, "out", os.path.splitext(os.path.basename(out))[0] + ".map.json")
    if os.path.dirname(mp):
        os.makedirs(os.path.dirname(mp), exist_ok=True)
    with open(mp, "w") as f:
        json.dump(mapping, f, indent=1)
    if not quiet:
        print(f"{'module':13s} {'lines':>13s} {'imports':>7s} {'exports':>7s} {'peak locals':>11s} {'max regs':>8s}"
              + (f" {'upvalues':>8s}" if wrap == "nested" else ""))
        for r in rows:
            pk = peaks.get(r["module"], {})
            print(f"{r['module']:13s} {r['first']:6d}-{r['last']:6d} {len(r['imports']):7d} {len(r['exports']):7d} "
                  f"{pk.get('peak_locals', '-'):>11} {pk.get('max_stack', '-'):>8}"
                  + (f" {pk.get('upvalues', '-'):>8}" if wrap == "nested" else ""))
        pk = peaks.get("(bundle main chunk)", {})
        print(f"(bundle main chunk) peak locals {pk.get('peak_locals')} max regs {pk.get('max_stack')}")
    print(f"# bundle {out} sha256 {sha[:8]} lines {text.count(chr(10))} map {mp}")


if __name__ == "__main__":
    main()
