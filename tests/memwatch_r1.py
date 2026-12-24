"""memwatch_r1.py LIMIT_MB CMD... -- run CMD, poll its RSS (ps) every 0.2 s, kill it if RSS exceeds LIMIT_MB.
Replacement for `ulimit -v` on macOS (which cannot enforce address-space limits). Prints the peak RSS on stderr
and exits with CMD's status (137 + message if it was killed for memory)."""
import os, sys, subprocess, time
limit_kb = int(sys.argv[1]) * 1024
samples = open(os.environ["GATE_LANE_RSS"], "w") if "GATE_LANE_RSS" in os.environ else None
p = subprocess.Popen(sys.argv[2:])
peak = 0
while p.poll() is None:
    try:
        rss = int(subprocess.run(["ps", "-o", "rss=", "-p", str(p.pid)], capture_output=True, text=True).stdout or 0)
    except ValueError:
        rss = 0
    if samples:
        print(time.monotonic_ns(), rss, sep="\t", file=samples)
    peak = max(peak, rss)
    if rss > limit_kb:
        p.kill(); p.wait()
        print(f"# MEMWATCH: killed, RSS {rss // 1024} MB > {limit_kb // 1024} MB", file=sys.stderr, flush=True)
        sys.exit(137)
    time.sleep(0.2)
if samples:
    samples.close()
print(f"# MEMWATCH: peak RSS {peak // 1024} MB (limit {limit_kb // 1024} MB), exit {p.returncode}", file=sys.stderr)
sys.exit(p.returncode)
