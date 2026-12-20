"""drift_check.py -- keep the module tree and the single-file chain in step (PROJECT/bundle).

usage:
  python bundle/drift_check.py tree SRC_DIR SINGLE.luau [--bundle BUNDLE.luau]
      Before v17 the module tree is only ever GENERATED from the authoritative single-file chain build: split SINGLE
      (split.py, same anchors and hoists) and compare with SRC_DIR byte for byte (module files + the module list;
      comment lines of modules.txt ignored). With --bundle also rebuild the bundle from SRC_DIR (bundle.py) and compare
      it with BUNDLE (after v17: the installed bundle must be exactly bundle(src/)). Exit 1 on any drift, listing it.
  python bundle/drift_check.py diff FIX.diff --base BASE.luau [--watch MODULE,MODULE...]
      For a producer's single-file diff against BASE (a chain build): apply it (patch), split both sides, and report
      per module the hunks, changed lines and the top-level functions they touch (compiler view: module-level function
      ranges of the module compiled alone), plus anything that needs a hand look at the switch: a changed section
      anchor (the cut moves), a changed hoisted declaration line, a new or removed hoisted name, a changed import/export
      set, or a module's peak locals growth. --watch flags modules declared stable / already extracted. Exit 0 always
      (it is a report); exit 1 only if the diff does not apply.
"""
import difflib, json, os, re, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, HERE)
import luaubc  # noqa: E402
import bundle as B  # noqa: E402


def run(cmd, ok=(0,)):
    r = subprocess.run(cmd, capture_output=True, text=True)
    out = "\n".join(l for l in (r.stdout + r.stderr).splitlines() if "Lua VM is being closed" not in l)
    if r.returncode not in ok:
        raise SystemExit(f"{' '.join(cmd)} failed rc={r.returncode}:\n{out}")
    return r.returncode, out


def split(single, dst, label):
    _, out = run([sys.executable, os.path.join(HERE, "split.py"), single, "--src", dst, "--label", label,
                  "--map", os.path.join(dst, "..", f"{label}.linemap.tsv")])
    return out


def module_list(src):
    return [l.strip() for l in open(os.path.join(src, "modules.txt")) if l.strip() and not l.startswith("#")]


def tree(args):
    src, single = args[0], args[1]
    bundle = args[args.index("--bundle") + 1] if "--bundle" in args else None
    tmp = tempfile.mkdtemp(prefix="drift_")
    drift = []
    try:
        split(single, os.path.join(tmp, "src"), "drift")
        ref = os.path.join(tmp, "src")
        if module_list(src) != module_list(ref):
            drift.append(f"module list differs: {module_list(src)} vs split {module_list(ref)}")
        names = sorted({f for f in os.listdir(src) if f.endswith(".luau")} | {f for f in os.listdir(ref)
                                                                               if f.endswith(".luau")})
        for f in names:
            a = os.path.join(src, f)
            b = os.path.join(ref, f)
            if not os.path.exists(a) or not os.path.exists(b):
                drift.append(f"{f}: only in {'split' if os.path.exists(b) else 'tree'}")
                continue
            ta, tb = open(a, newline="").read(), open(b, newline="").read()
            if ta != tb:
                d = list(difflib.unified_diff(tb.splitlines(), ta.splitlines(), f"split/{f}", f"tree/{f}", n=0,
                                              lineterm=""))
                drift.append(f"{f}: {sum(1 for l in d if l.startswith('@@'))} hunk(s) differ from the split\n    " +
                             "\n    ".join(d[:12]))
        if bundle:
            out = os.path.join(tmp, "rebuilt.luau")
            wrap = "nested"  # build.py default when no generated map is present
            bmap = os.path.splitext(bundle)[0] + ".map.json"
            if os.path.exists(bmap):
                import json
                wrap = json.load(open(bmap)).get("wrap", "function")
            run([sys.executable, os.path.join(HERE, "bundle.py"), "--src", src, "--out", out, "--report",
                 os.path.join(tmp, "rebuilt.map.json"), "--wrap", wrap, "--quiet"])
            if open(out, "rb").read() != open(bundle, "rb").read():
                drift.append(f"bundle {bundle} != bundle.py(--src {src})")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    for d in drift:
        print("DRIFT " + d)
    print(f"# drift tree: {'NONE' if not drift else str(len(drift)) + ' finding(s)'} ({src} vs split({single})"
          f"{', bundle checked' if bundle else ''})")
    return 1 if drift else 0


def functions_of(text):
    """module-level functions of a module compiled alone: [(first line, last line, name)] (nested ones inside)"""
    try:
        ch = luaubc.Chunk(luaubc.compile(text, 0, 2))
    except luaubc.CompileError:
        return []
    out = []
    main = ch.protos[ch.main]

    def last_line(p):
        best = max((p.line(pc) for pc, *_ in p.code), default=p.linedefined)
        for c in p.children:
            best = max(best, last_line(ch.protos[c]))
        return best
    for c in main.children:
        p = ch.protos[c]
        out.append((p.linedefined, last_line(p) + 1, p.debugname or "(anonymous)"))
    return sorted(out)


def hoist_lines(linemap):
    """{module: {module line, ...}} of hoisted declarations, from split.py's linemap (# edit module:line: ...)"""
    out = {}
    for l in open(linemap):
        m = re.match(r"# edit (\w+):(\d+): ", l)
        if m:
            out.setdefault(m.group(1), set()).add(int(m.group(2)))
    hoisted = set()
    for l in open(linemap):
        if l.startswith("# hoisted:"):
            hoisted = set(l.split(":", 1)[1].split())
    return out, hoisted


def diff(args):
    fix = os.path.abspath(args[0])
    base = args[args.index("--base") + 1]
    watch = set(args[args.index("--watch") + 1].split(",")) if "--watch" in args else set()
    tmp = tempfile.mkdtemp(prefix="driftdiff_")
    try:
        shutil.copyfile(base, os.path.join(tmp, "base.luau"))
        r = subprocess.run(["patch", "-s", "-o", "patched.luau", "base.luau", fix], cwd=tmp, capture_output=True,
                           text=True)
        if r.returncode:
            print(f"# drift diff: {os.path.basename(fix)} does not apply to {base}:\n{r.stdout}{r.stderr}")
            return 1
        sides = {}
        for side in ("base", "patched"):
            split(os.path.join(tmp, side + ".luau"), os.path.join(tmp, side, "src"), side)
            sides[side] = os.path.join(tmp, side, "src")
        hb, hset_b = hoist_lines(os.path.join(tmp, "base", "base.linemap.tsv"))
        hp, hset_p = hoist_lines(os.path.join(tmp, "patched", "patched.linemap.tsv"))
        notes = []
        if module_list(sides["base"]) != module_list(sides["patched"]):
            notes.append("the module list changes (a section anchor was added, removed or renamed)")
        if hset_b != hset_p:
            notes.append(f"hoisted names change: added {sorted(hset_p - hset_b)}, removed {sorted(hset_b - hset_p)}")
        lm = {}
        for side in ("base", "patched"):
            rows = [l.split("\t") for l in open(os.path.join(tmp, side, side + ".linemap.tsv")) if not l.startswith("#")]
            lm[side] = {r[0]: (int(r[1]), int(r[2])) for r in rows}
        mods_b = B.load_modules(sides["base"])
        mods_p = B.load_modules(sides["patched"])
        B.analyze(mods_b)
        B.analyze(mods_p)
        io_b = {m["name"]: (sorted(i[0] for i in m["imports"]), sorted(m["exports"])) for m in mods_b}
        io_p = {m["name"]: (sorted(i[0] for i in m["imports"]), sorted(m["exports"])) for m in mods_p}
        touched = 0
        for name in module_list(sides["patched"]):
            name = name.split()[0]
            fa, fb = os.path.join(sides["base"], name + ".luau"), os.path.join(sides["patched"], name + ".luau")
            ta = open(fa, newline="").read() if os.path.exists(fa) else ""
            tb = open(fb, newline="").read() if os.path.exists(fb) else ""
            if ta == tb:
                continue
            touched += 1
            sm = difflib.SequenceMatcher(a=ta.split("\n"), b=tb.split("\n"), autojunk=False)
            hunks = [op for op in sm.get_opcodes() if op[0] != "equal"]
            changed_new = set()
            changed_old = set()
            for tag, i1, i2, j1, j2 in hunks:
                changed_old.update(range(i1 + 1, i2 + 1))
                changed_new.update(range(j1 + 1, max(j2, j1 + 1) + 1))
            fns = functions_of(tb)
            hit = sorted({nm for (a, z, nm) in fns for ln in changed_new if a <= ln <= z})
            outside = sorted(ln for ln in changed_new if not any(a <= ln <= z for a, z, _ in fns))
            flags = []
            if 1 in changed_old or 1 in changed_new:
                flags.append("touches the module's first line (section anchor / wrapper line)")
            hl = hb.get(name, set()) | hp.get(name, set())
            if hl & (changed_old | changed_new):
                flags.append(f"touches a hoisted declaration line {sorted(hl & (changed_old | changed_new))}")
            if io_b.get(name) != io_p.get(name):
                (ib, eb), (ip, ep) = io_b.get(name, ([], [])), io_p.get(name, ([], []))
                flags.append(f"imports +{sorted(set(ip) - set(ib))} -{sorted(set(ib) - set(ip))}, exports "
                             f"+{sorted(set(ep) - set(eb))} -{sorted(set(eb) - set(ep))}")
            pb = next((m.get("peak_alone") for m in mods_b if m["name"] == name), None)
            pp = next((m.get("peak_alone") for m in mods_p if m["name"] == name), None)
            if pb is not None and pp is not None and pp > pb:
                flags.append(f"module peak locals (alone) {pb} -> {pp}")
            if name in watch:
                flags.append("WATCHED module (declared stable / extracted)")
            span = lm["patched"].get(name, (0, 0))
            print(f"MODULE {name} (single-file lines {span[0]}-{span[1]}): {len(hunks)} hunk(s), "
                  f"{len(changed_old)} old / {len(changed_new)} new line(s); functions: {', '.join(hit) or '-'}"
                  + (f"; top-level code lines {outside[:8]}" if outside else ""))
            for f in flags:
                print(f"   NOTE {f}")
        for n in notes:
            print(f"NOTE {n}")
        print(f"# drift diff: {os.path.basename(fix)} touches {touched} module(s)"
              f"{'; ' + str(len(notes)) + ' layout note(s)' if notes else ''}")
        return 0
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    args = sys.argv[1:]
    if len(args) >= 3 and args[0] == "tree":
        sys.exit(tree(args[1:]))
    if len(args) >= 3 and args[0] == "diff" and "--base" in args:
        sys.exit(diff(args[1:]))
    raise SystemExit(__doc__)


if __name__ == "__main__":
    main()
