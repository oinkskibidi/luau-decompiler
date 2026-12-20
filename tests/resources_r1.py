"""resources_r1.py -- system resource check that decides how many decompiler tests run in parallel.
Used by tier_r1.py, gate_r1.py and tools/decompile_batch.py. Run it directly to see the current check:
    python resources_r1.py [MAX_JOBS]

The check (cheap, ~50 ms):
  free cores   = CPU cores - 1 (left for the system and the agents' own work) - 1-minute load average
  free memory  = free + inactive + speculative pages (vm_stat); every parallel test process needs ~PER_JOB_MB
  heat         = battery temperature (max of the pack sensor and the gauge's VirtualTemperature, like the battery
                 controller) and macOS thermal pressure: warm (>= 33.3 C) halves the parallelism, hot (>= 34.3 C or
                 pressure >= 2) allows one test process; when the controller is already pausing test processes or a
                 quiet window (speed measurement) is active, nothing new is started beyond one
Parallel jobs = min(MAX_JOBS, own running + free cores, own running + free memory / PER_JOB_MB, heat limit), >= 1.
run_adaptive() repeats the check every few seconds while a run is in progress, so a long run (the gate) starts more
tests when the machine frees up and fewer when other work or heat takes the room. Running tests are never stopped
by this (heat control stays with the battery controller)."""
import os, re, sys, subprocess, threading, time

PER_JOB_MB = 400
QUIET = os.environ.get("DECOMPILER_QUIET_FILE", os.path.join(os.path.dirname(os.path.abspath(__file__)), ".quiet"))
WARM_C, HOT_C = 33.3, 34.3


def _run(cmd):
    try:
        return subprocess.run(cmd, capture_output=True, text=True, timeout=5).stdout
    except Exception:
        return ""


def free_mem_mb():
    out = _run(["vm_stat"])
    m = re.search(r"page size of (\d+) bytes", out)
    if not m:
        try:
            with open("/proc/meminfo") as info:
                for line in info:
                    if line.startswith("MemAvailable:"):
                        return int(line.split()[1]) / 1024
        except (OSError, ValueError, IndexError):
            pass
        return None
    page = int(m.group(1))
    tot = 0
    for key in ("Pages free", "Pages inactive", "Pages speculative"):
        k = re.search(key + r":\s+(\d+)", out)
        tot += int(k.group(1)) if k else 0
    return tot * page / 2 ** 20


def battery_c():
    out = _run(["ioreg", "-rn", "AppleSmartBattery"])
    vals = [int(v) / 100 for k, v in re.findall(r'"(Temperature|VirtualTemperature)" = (\d+)', out)]
    return max(vals) if vals else None


def pressure():
    out = _run(["notifyutil", "-g", "com.apple.system.thermalpressurelevel"])
    try:
        return int(out.split()[-1])
    except (ValueError, IndexError):
        return 0


def paused_workers():
    """python test processes currently stopped (state T) -- by the battery controller (heat) or a quiet window"""
    out = _run(["ps", "-eo", "stat=,args="])
    n = 0
    for line in out.splitlines():
        st, _, cmd = line.strip().partition(" ")
        if st.startswith("T") and "ython" in cmd and ".py" in cmd:
            n += 1
    return n


def check(max_jobs=None, own=0, ignore_quiet=False):
    """-> (jobs, info). own = this run's test processes already running (they are part of the load average).
    ignore_quiet: for work that quiet windows do not pause (the user's batch decompiling): a quiet window and the
    tests it paused do not limit it; heat still does."""
    cores = os.cpu_count() or 4
    max_jobs = max_jobs or (cores - 1)
    load = os.getloadavg()[0]
    free_cpu = cores - 1 - load
    j_cpu = own + int(free_cpu + 0.5) if free_cpu > 0 else own
    mem = free_mem_mb()
    j_mem = own + int(mem // PER_JOB_MB) if mem is not None else max_jobs
    t, p = battery_c(), pressure()
    paused = paused_workers()
    quiet = os.path.exists(QUIET)
    throttled = (paused or quiet) if not ignore_quiet else (paused and not quiet)
    if (t is not None and t >= HOT_C) or p >= 2 or throttled:
        j_heat = max(1, own)  # start nothing new (beyond a first test) while hot, throttled, or in a quiet window
    elif t is not None and t >= WARM_C:
        j_heat = max(1, (own + int(max(free_cpu, 0) + 0.5)) // 2)
    else:
        j_heat = max_jobs
    jobs = max(1, min(max_jobs, j_cpu, j_mem, j_heat))
    info = {"cores": cores, "load1": round(load, 1), "free_cores": round(free_cpu, 1),
            "free_mem_mb": None if mem is None else int(mem), "battery_c": t, "pressure": p,
            "paused_tests": paused, "quiet_window": quiet, "own": own, "max": max_jobs, "jobs": jobs}
    return jobs, info


def describe(info):
    return (f"resources: {info['cores']} cores, load {info['load1']} (free ~{max(info['free_cores'], 0):g}), "
            f"free mem {info['free_mem_mb']} MB, battery {info['battery_c']} C, pressure {info['pressure']}, "
            f"paused tests {info['paused_tests']}{', QUIET WINDOW' if info['quiet_window'] else ''}"
            f" -> {info['jobs']} parallel (max {info['max']})")


def run_adaptive(items, fn, max_jobs=None, poll=5.0, log=None, check_fn=None):
    """Run fn(item) for every item (in order of the list) in threads; how many run at once follows check() (repeated
    every `poll` seconds, never fewer than 1, never more than max_jobs). Returns the list of fn results in completion
    order. check_fn (for tests) replaces check()."""
    check_fn = check_fn or check
    pending = list(items)
    running = []
    results = []
    lock = threading.Lock()
    peak = [0]

    def wrap(it):
        r = fn(it)
        with lock:
            results.append(r)

    allowed, info = check_fn(max_jobs, 0)
    if log:
        log(describe(info) if "cores" in info else f"resources: {info}")
    last = time.time()
    while pending or running:
        running = [t for t in running if t.is_alive()]
        if time.time() - last >= poll:
            new, info = check_fn(max_jobs, len(running))
            if log and new != allowed:
                log(describe(info) if "cores" in info else f"resources: {info}")
            allowed, last = new, time.time()
        while pending and len(running) < max(1, allowed):
            t = threading.Thread(target=wrap, args=(pending.pop(0),), daemon=True)
            t.start()
            running.append(t)
        peak[0] = max(peak[0], len(running))
        time.sleep(0.2)
    run_adaptive.peak = peak[0]
    return results


if __name__ == "__main__":
    mx = int(sys.argv[1]) if len(sys.argv) > 1 else None
    print(describe(check(mx)[1]))
