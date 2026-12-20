"""decompile_batch.py BUILD INPUT... [-o OUTDIR] [-j N] [--ext .luac,.bin] [--opts 'k=v, k=v'] [--timeout S]
                     [--fixed] [--no-check] [-v]
Decompile many Luau bytecode files in parallel with the decompiler BUILD (e.g. builds/LuauDecompiler_v16j_verified.luau).
Each file is independent, so N worker processes each decompile one file at a time. N comes from a system resource
check before starting (tests/resources_r1.py: free cores, free memory, battery temperature); -j N is the maximum;
every worker loads the decompiler once and reuses it. The decompiler itself is unchanged: every output is exactly
what Decompiler.decompile returns for that file alone.

INPUT     files and/or directories (directories are searched recursively). In directories every regular file is
          taken except hidden files and our own outputs (*.lua, *.error.txt); --ext .luac,.bin restricts this.
-o OUTDIR write the results under OUTDIR, keeping the relative paths (default: next to each input).
          FILE -> FILE.lua ; on failure FILE.error.txt with the error message.
--opts    decompiler options as Lua table fields, e.g. --opts 'header = false, opcodeKey = 227'
--timeout CPU seconds per file (default 120); a file that takes longer is reported as a timeout.
--fixed   use exactly -j N workers (skip the resource check), e.g. when you know the machine is otherwise idle.
--no-check  skip the syntax check (by default every output is compiled once with Luau's compiler; only a syntax
          check -- Roblox bytecode cannot be executed here).
Writes OUTDIR/_summary.csv (or ./decompile_batch_summary.csv) and prints a summary (wall time, total decompile CPU
time, average number of busy workers).
Worker processes are ordinary python processes of this script, so the battery controller (thermal_monitor2.py) can
pause and resume them like any test process."""
import os, sys, time, csv, multiprocessing as mp
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tests"))
import resources_r1

args = sys.argv[1:]
def opt(name, default=None):
    if name in args:
        i = args.index(name); v = args[i + 1]; del args[i:i + 2]; return v
    return default
def flag(name):
    if name in args:
        args.remove(name); return True
    return False
outdir = opt("-o")
jobs = int(opt("-j", str(os.cpu_count() or 4)))  # maximum; the resource check decides the actual number
exts = [e if e.startswith(".") else "." + e for e in opt("--ext", "").split(",") if e]
luaopts = opt("--opts", "")
timeout = float(opt("--timeout", "120"))
no_check, verbose, fixed = flag("--no-check"), flag("-v"), flag("--fixed")
if len(args) < 2:
    sys.exit(__doc__)
build, inputs = os.path.abspath(args[0]), args[1:]


def collect():
    files = []  # (absolute path, path relative to its input root)
    for inp in inputs:
        inp = os.path.abspath(inp)
        if os.path.isfile(inp):
            files.append((inp, os.path.basename(inp)))
            continue
        for root, dirs, names in os.walk(inp):
            dirs[:] = [d for d in dirs if not d.startswith(".")]
            for n in names:
                if n.startswith(".") or n.endswith(".lua") or n.endswith(".error.txt") or n == "_summary.csv":
                    continue
                if exts and not any(n.endswith(e) for e in exts):
                    continue
                p = os.path.join(root, n)
                files.append((p, os.path.relpath(p, inp)))
    return files


# ---- worker side (one decompiler VM per process) ----------------------------------------------------------------
W = {}


def _vm():
    import pluau
    L = pluau.Lua()
    deadline = [0.0, 0.0]  # [wall, cpu]; 0 = no limit (while loading the decompiler)

    # CPU-time limit, checked cheaply (same scheme as tests/harness_r3.py r3.1): CPU time used can never exceed wall
    # time elapsed, so CPU time is only read once the wall deadline has passed. Raising from the interrupt crashes
    # pluau 0.1.2, so the decompile runs in a coroutine that the interrupt yields.
    def intr(*_):
        if deadline[0] and time.monotonic() > deadline[0]:
            left = deadline[1] - time.process_time()
            if left <= 0:
                return pluau.VmState.Yield
            deadline[0] = time.monotonic() + left
        return pluau.VmState.Continue
    L.set_interrupt(intr)
    L.globals().set("DEC", L.load_chunk(open(W["build"]).read(), name="=dec")()[0])
    run = L.load_chunk("local bc = ... local ok, r = pcall(DEC.decompile, bc, {%s}) return ok, tostring(r)" % W["opts"])
    return L, run, deadline


def init(build_path, opts, limit):
    W.update(build=build_path, opts=opts, limit=limit)
    W["vm"] = _vm()


def work(task):
    path, rel, out_base = task
    L, run, deadline = W["vm"]
    data = open(path, "rb").read()
    t0 = time.process_time()
    deadline[0], deadline[1] = time.monotonic() + W["limit"], time.process_time() + W["limit"]
    status, text = "ok", ""
    try:
        th = L.create_thread(run)
        res = th.resume(L.create_string(data))
        if str(th.status).endswith("Resumable") or not res:
            status, text = "timeout", f"decompile took more than {W['limit']:g} CPU seconds"
            W["vm"] = _vm()  # the abandoned coroutine may have left the decompiler mid-run: start a fresh VM
        else:
            ok, r = res[0], res[1]
            text = r.as_bytes().decode("utf-8", errors="surrogateescape") if hasattr(r, "as_bytes") else str(r)
            if not ok:
                status = "error"
    except Exception as e:  # pluau-level failure: report it, keep the batch going
        status, text = "error", f"internal: {e}"
        W["vm"] = _vm()
    finally:
        deadline[0] = 0.0
    ms = (time.process_time() - t0) * 1000
    os.makedirs(os.path.dirname(out_base) or ".", exist_ok=True)
    recompiles = ""
    if status == "ok":
        with open(out_base + ".lua", "w", encoding="utf-8", errors="surrogateescape") as f:
            f.write(text)
        if not no_check:
            import pluau
            try:
                pluau.Compiler(1, 1, 0, 0).compile(text)
                recompiles = "yes"
            except Exception as e:
                recompiles = "NO: " + str(e)[:200].replace("\n", " ")
        if os.path.exists(out_base + ".error.txt"):
            os.remove(out_base + ".error.txt")
    else:
        with open(out_base + ".error.txt", "w") as f:
            f.write(text + "\n")
    return rel, status, round(ms, 1), len(data), text.count("\n") if status == "ok" else 0, recompiles, \
        (text[:200].replace("\n", " ") if status != "ok" else "")


def main():
    files = collect()
    if not files:
        sys.exit("no input files")
    tasks = []
    for path, rel in files:
        out_base = os.path.join(os.path.abspath(outdir), rel) if outdir else path
        tasks.append((path, rel, out_base))
    # largest first: the long ones start early, so the workers finish at about the same time
    tasks.sort(key=lambda t: -os.path.getsize(t[0]))
    n = jobs
    if not fixed:
        n, info = resources_r1.check(jobs, ignore_quiet=True)
        print("# " + resources_r1.describe(info), flush=True)
    n = max(1, min(n, len(tasks)))
    print(f"# decompile_batch build={os.path.basename(build)} files={len(tasks)} workers={n} "
          f"opts={{{luaopts}}} timeout={timeout:g}s", flush=True)
    t0 = time.time()
    # fork: workers keep this script's command line (the battery controller recognizes them), and they are created
    # before the pool starts any threads
    with mp.get_context("fork").Pool(n, initializer=init, initargs=(build, luaopts, timeout)) as pool:
        rows = []
        for row in pool.imap_unordered(work, tasks):
            rows.append(row)
            if verbose or row[1] != "ok" or (row[5] and row[5] != "yes"):
                print(f"  {row[1]:8s} {row[2]:9.1f} ms  {row[0]}" + (f"  recompiles={row[5]}" if row[5] and row[5] != "yes" else "")
                      + (f"  {row[6]}" if row[6] else ""), flush=True)
    wall = time.time() - t0
    rows.sort()
    summ = os.path.join(os.path.abspath(outdir), "_summary.csv") if outdir else os.path.abspath("decompile_batch_summary.csv")
    os.makedirs(os.path.dirname(summ), exist_ok=True)
    with open(summ, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["file", "status", "cpu_ms", "bytes", "lines", "recompiles", "error"])
        w.writerows(rows)
    cnt = {}
    for r in rows:
        cnt[r[1]] = cnt.get(r[1], 0) + 1
    bad_syntax = sum(1 for r in rows if r[5] and r[5] != "yes")
    cpu = sum(r[2] for r in rows) / 1000
    print(f"SUMMARY files={len(rows)} " + " ".join(f"{k}={v}" for k, v in sorted(cnt.items()))
          + (f" syntax_errors={bad_syntax}" if not no_check else "")
          + f" wall={wall:.1f}s decompile_cpu={cpu:.1f}s avg_busy_workers={cpu / wall if wall else 0:.2f} summary={summ}", flush=True)
    sys.exit(0 if cnt.get("ok", 0) == len(rows) else 1)


if __name__ == "__main__":
    main()
