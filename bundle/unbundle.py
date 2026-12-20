"""unbundle.py -- turn an edited bundle (or any single-file candidate) back into src/ modules.

usage: python bundle/unbundle.py EDITED.luau [--map bundle/out/<bundle>.map.json] [--src DIR] [--label NAME]
  With --map (the map.json written when the bundle was built): the generated wrapper code at the start of each
  module's first line is removed (it must be unchanged), giving the plain concatenation of the modules; then
  bundle/split.py cuts it at the section anchors into DIR (default: a fresh directory bundle/out/src_<label>).
  Without --map the input is taken as an unsplit single file (e.g. an in-flight candidate rebased on v17).
  Then: diff -ru src DIR  -> per-module diff; or copy DIR over src/.
"""
import json, os, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))


def strip(text, mapping):
    if mapping.get("wrap", "function") == "nested":
        return strip_nested(text, mapping)
    lines = text.split("\n")
    for row in mapping["modules"]:
        if row["kind"] == "generated":
            continue
        pre = row.get("prefix") or ""
        if not pre:
            continue
        hits = [i for i, l in enumerate(lines) if l.startswith(pre)]
        if len(hits) != 1:
            raise SystemExit(f"module {row['module']}: generated prefix found {len(hits)} times (edited wrapper line?)")
        lines[hits[0]] = lines[hits[0]][len(pre):]
    return close_generated(lines, mapping)


def close_generated(lines, mapping):
    close = [r for r in mapping["modules"] if r["kind"] == "generated"]
    if close:
        if lines and lines[-1] == "":
            lines.pop()
        if not lines or lines[-1] != close[0]["prefix"]:
            raise SystemExit("bundle does not end with its generated closing line")
        lines.pop()
        lines.append("")
    return "\n".join(lines)


def strip_nested(text, mapping):
    """wrap nested (rev_modsplit R8): every module's prefix is the same `do (function(...) ` and an ORIGINAL line may
    start with the same text, so the wrappers are found by STRUCTURE in the (possibly edited, line-shifted) bundle,
    compiled at O0 g2: module k's wrapper is the anonymous function among the main chunk's (k = 1) / the previous
    wrapper's children that is defined on a line starting with the prefix and whose code reaches furthest -- every
    wrapper ends on the common closing line, any other function defined there ends inside the previous module's text.
    The closings are then removed from the start of that closing line (the footer's first line, or the generated line)."""
    sys.path.insert(0, HERE)
    import luaubc as L
    lines = text.split("\n")
    try:
        ch = L.Chunk(L.compile(text, 0, 2))
    except L.CompileError as e:
        raise SystemExit(f"the bundle does not compile ({str(e)[:200]}); fix it before unbundling (wrap nested finds "
                         f"the module wrappers with the compiler)")

    def last_line(p):
        return max([p.line(pc) for pc, *_ in p.code] + [p.linedefined])
    mods = [r for r in mapping["modules"] if r["kind"] == "module"]
    parent, at, ends = ch.protos[ch.main], [], set()
    for r in mods:
        pre = r["prefix"]
        cands = sorted((ch.protos[c] for c in parent.children if ch.protos[c].debugname is None and
                        1 <= ch.protos[c].linedefined <= len(lines) and
                        lines[ch.protos[c].linedefined - 1].startswith(pre)), key=last_line)
        if not cands:
            raise SystemExit(f"module {r['module']}: no wrapper function on a line starting with its prefix")
        w = cands[-1]
        if len(cands) > 1 and last_line(cands[-2]) == last_line(w):
            raise SystemExit(f"module {r['module']}: two candidate wrappers end on line {last_line(w)}")
        if at and w.linedefined <= at[-1]:
            raise SystemExit(f"module {r['module']}: its wrapper (line {w.linedefined}) is not after the previous one")
        at.append(w.linedefined)
        ends.add(last_line(w))
        parent = w
    if len(ends) > 1:
        raise SystemExit(f"the module wrappers do not end on one line: {sorted(ends)}")
    for r, ln in zip(mods, at):
        lines[ln - 1] = lines[ln - 1][len(r["prefix"]):]
    gen = [r for r in mapping["modules"] if r["kind"] == "generated"]
    if mods and not gen:  # the closings start the first line of the kind-chunk module after the last module
        foot = [r for r in mapping["modules"] if r["kind"] == "chunk" and r["first"] > mods[-1]["first"]]
        pre = foot[0]["prefix"] if foot else ""
        end_line = ends.pop()
        if not pre or not lines[end_line - 1].startswith(pre):
            raise SystemExit(f"line {end_line}, where the wrappers end, does not start with the generated closings")
        lines[end_line - 1] = lines[end_line - 1][len(pre):]
    return close_generated(lines, mapping)


def main():
    args = sys.argv[1:]
    mp = src = label = None
    if "--map" in args:
        i = args.index("--map"); mp = args[i + 1]; del args[i:i + 2]
    if "--src" in args:
        i = args.index("--src"); src = args[i + 1]; del args[i:i + 2]
    if "--label" in args:
        i = args.index("--label"); label = args[i + 1]; del args[i:i + 2]
    if len(args) != 1:
        raise SystemExit(__doc__)
    inp = args[0]
    text = open(inp, newline="").read()
    label = label or os.path.splitext(os.path.basename(inp))[0]
    if mp:
        text = strip(text, json.load(open(mp)))
    flat = os.path.join(HERE, "out", f"unbundled_{label}.luau")
    os.makedirs(os.path.dirname(flat), exist_ok=True)
    with open(flat, "w", newline="") as f:
        f.write(text)
    src = src or os.path.join(HERE, "out", f"src_{label}")
    sys.exit(subprocess.call([sys.executable, os.path.join(HERE, "split.py"), flat, "--src", src, "--label", label]))


if __name__ == "__main__":
    main()
