"""stress_r1.py BUILD [--families a,b] [--configs O,g;O,g] [--modes normal,roblox] -- structural stress tests near
Luau's limits (200 active locals per function, ~1000 nested blocks / expression depth). Every program is a valid
Luau program; its decompilation must compile and behave identically (harness_r3.check). Families exercise output
forms the decompiler chooses itself (tail guards vs continue, scope wrapping, flat and/or chains, elseif chains),
which can exceed limits the source did not. Prints one line per (family, n, config, mode), a SUMMARY and
'# COMPLETE'."""
import sys, time, harness_r3 as H

LOOPS = {
    "for": ("for i = 1, 2 do\n", "end\n"),
    "repeat": ("local i = 0\nrepeat\ni += 1\n", "until i >= 2\n"),
    "while": ("local i = 0\nwhile i < 2 do\ni += 1\n", "end\n"),
}


def guards_locals(kind, n):
    # reviewer case A: sequential guarded do-blocks with captured locals (200 active locals if nested)
    head, tail = LOOPS[kind]
    body = "".join(f"do local x = i + {k}; F[#F+1] = function() return x end; if i == 2 then continue end end\n"
                   for k in range(n))
    return "local F = {}\n" + head + body + tail + "print(#F, F[1](), F[#F]())\n"


def guards_plain(kind, n):
    # reviewer case B: a long run of guard clauses (deep nesting if every guard nests)
    head, tail = LOOPS[kind]
    return "local s = 0\n" + head + "s += 1; if i == 2 then continue end\n" * n + "s += 100\n" + tail + "print(s)\n"


def guards_alternating(kind, n):
    # guard, unrelated if, guard, ... -- nesting grows along one path
    head, tail = LOOPS[kind]
    body = "".join(f"if i == 2 then continue end\nif s % {k % 5 + 2} == 0 then s += {k} end\ns += 1\n" for k in range(n))
    return "local s = 0\n" + head + body + tail + "print(s)\n"


def source_nesting_locals(n):
    # the source itself nests n ifs, one local per level (n < 200 active locals), indented one tab per level as the
    # decompiler prints it, so scale_r3 compares output growth with the source's own (tabs don't change the bytecode)
    out = ["local c, acc = ..., 0", "c = c or 1"]
    for k in range(n):
        out.append("\t" * k + f"local l{k} = c + {k}")
        out.append("\t" * k + f"if l{k} > {-k} then")
    out.append("\t" * n + "acc = l0 + l%d" % (n - 1))
    out += ["\t" * k + "end" for k in reversed(range(n))]
    out.append("print(acc)")
    return "\n".join(out) + "\n"


def do_blocks(n):
    # many short-lived locals in do-blocks at one level (decompiler must re-scope them)
    return "local acc = 0\n" + "".join(f"do local a{k} = acc + {k}; local b{k} = a{k} * 2; acc = acc + b{k} % 7 end\n"
                                       for k in range(n)) + "print(acc)\n"


def do_blocks_nested_if(n):
    # do-block locals at two nesting levels (scope wrapping must count enclosing scopes)
    a = "".join(f"do local a{k} = acc + {k}; acc = acc + a{k} % 5 end\n" for k in range(n))
    b = "".join(f"do local b{k} = acc + {k}; acc = acc + b{k} % 3 end\n" for k in range(n))
    return "local acc, c = 0, ...\nc = c or 1\n" + a + "if c > 0 then\n" + b + "end\nprint(acc)\n"


def wrap_groups_two_levels(n):
    # review case: 180 short-lived outer locals, then dependency groups of 25 locals inside an if
    parts = ["local acc,c=0,...", "c=c or 1"]
    parts += [f"do local a{k}=acc+{k}; acc=(acc+a{k})%10007 end" for k in range(180)]
    parts += ["if c>0 then"]
    for j in range(n):
        names = [f"b{j}_{k}" for k in range(25)]
        parts += ["do"] + [f"local {nm}=acc+{k+1}" for k, nm in enumerate(names)]
        parts += ["acc=(acc+" + "+".join(names) + ")%10007", "end"]
    parts += ["end", "print(acc)"]
    return "\n".join(parts) + "\n"


def nested_loops_two_guards(kind, n):
    # review case: two guards per loop, n nested loops (the per-loop guard cap restarts in every loop)
    if kind == "while":
        head = "while n<1 do\nprint(n); if n==2 then continue end\nprint(n); if n==3 then continue end\n"
        return "local n=0\n" + head * n + "n+=1\n" + "end\n" * n + "print(n)\n"
    head = "repeat\nprint(n); if n==2 then continue end\nprint(n); if n==3 then continue end\n"
    return "local n=0\n" + head * n + "n+=1\n" + "until true\n" * n + "print(n)\n"


def elseif_chain(n):
    out = ["local x = ...", "x = x or 7", "local r = 0", "if x == 0 then r = -1"]
    for k in range(1, n):
        out.append(f"elseif x == {k} then r = {k * 3}")
    out.append("else r = 99 end")
    out.append("print(r)")
    return "\n".join(out) + "\n"


def and_chain(n):
    names = [f"t.a{k}" for k in range(n)]
    return ("local t = setmetatable({}, {__index = function(_, k) return k end})\n"
            f"local v = {' and '.join(names)}\nlocal w = {' or '.join(names)}\nprint(v, w)\n")


def deep_loops(n):
    out = ["local s = 0"]
    for k in range(n):
        out.append(f"for i{k} = 1, 1 do")
    out.append("s += 1")
    out += ["end"] * n
    out.append("print(s)")
    return "\n".join(out) + "\n"


def many_closures(n):
    out = ["local F = {}"]
    for k in range(n):
        out.append(f"for i = 1, 2 do local c{k} = i * {k} F[#F + 1] = function() c{k} += 1 return c{k} end end")
    out.append("local s = 0 for _, f in F do s += f() end print(s)")
    return "\n".join(out) + "\n"


FAMILIES = {}
for kind in LOOPS:
    FAMILIES[f"guards_locals_{kind}"] = (lambda n, kind=kind: guards_locals(kind, n), [50, 200])
    FAMILIES[f"guards_plain_{kind}"] = (lambda n, kind=kind: guards_plain(kind, n), [3, 6, 1000])
    FAMILIES[f"guards_alternating_{kind}"] = (lambda n, kind=kind: guards_alternating(kind, n), [10, 400])
FAMILIES.update({
    "source_nesting_locals": (source_nesting_locals, [50, 118, 119, 120, 190]),
    "do_blocks": (do_blocks, [100, 400]),
    "do_blocks_nested_if": (do_blocks_nested_if, [110, 150]),
    "elseif_chain": (elseif_chain, [300, 900]),
    "wrap_groups_two_levels": (wrap_groups_two_levels, [12]),
    "nested_loops_two_guards_while": (lambda n: nested_loops_two_guards("while", n), [350]),
    "nested_loops_two_guards_repeat": (lambda n: nested_loops_two_guards("repeat", n), [300]),
    "and_chain": (and_chain, [100, 400, 512]),
    "deep_loops": (deep_loops, [60, 80]),
    "many_closures": (many_closures, [150]),
})


def main():
    args = sys.argv[1:]
    fams = cfgs = None
    modes = ["normal"]
    if "--families" in args:
        i = args.index("--families"); fams = args[i + 1].split(","); del args[i:i + 2]
    if "--configs" in args:
        i = args.index("--configs"); cfgs = [tuple(map(int, c.split(","))) for c in args[i + 1].split(";")]; del args[i:i + 2]
    if "--modes" in args:
        i = args.index("--modes"); modes = args[i + 1].split(","); del args[i:i + 2]
    build = args[0]
    defaults = [(0, 0), (1, 1), (2, 2), (2, 0), (0, 2)]
    decs = {m: H.Decompiler(build, ", forceDispatch=true" if m == "forced" else "") for m in modes}
    if "roblox" in modes:
        _keep, offs = H.code_offsets(open(build).read())
    tally = {}
    t0 = time.time()
    config_label = cfgs or f"{defaults} (source_nesting_locals: +O1g2)"
    print(f"# stress_r1 build={build} configs={config_label} modes={modes}", flush=True)
    for fam, (gen, sizes) in FAMILIES.items():
        if fams and fam not in fams:
            continue
        configs = cfgs or (defaults + [(1, 2)] if gen is source_nesting_locals else defaults)
        for n in sizes:
            src = gen(n)
            for O, g in configs:
                bc = H.compile_src(src, O, g)
                if bc[:1] == b"\x00":
                    tally["badtest"] = tally.get("badtest", 0) + 1
                    print(f"BADTEST {fam} n={n} O{O}g{g}: {bc[1:120]}", flush=True)
                    continue
                for m, d in decs.items():
                    t1 = time.time()
                    inp = H.roblox_encode(bc, offs(bc)) if m == "roblox" else None
                    st, det, text = H.check(d, src, O, g, bc=bc, decomp_input=inp)
                    if st == "pass" and gen is source_nesting_locals and (O, g) == (1, 2) and m == "normal":
                        lines = [line.strip() for line in text.splitlines()]
                        if "do" in lines or sum(line.startswith("if ") for line in lines) != n:
                            st, det = "shape", f"expected {n} nested ifs without extra do blocks"
                    tally[st] = tally.get(st, 0) + 1
                    fb = " state-machine" if text and "state machine" in text else ""
                    print(f"{'ok  ' if st == 'pass' else 'FAIL'} [{m}] {fam} n={n} O{O}g{g} {st}{fb} "
                          f"{time.time() - t1:.1f}s {det[:160] if st != 'pass' else ''}", flush=True)
    print(f"SUMMARY {dict(sorted(tally.items()))} elapsed={time.time() - t0:.0f}s", flush=True)
    print("# COMPLETE", flush=True)


if __name__ == "__main__":
    main()
