"""PROBE BRANCH ONLY: attribute equiv differences (ref 10829c1 vs PR build), 4 equiv shards per triage shard."""
import subprocess, sys
from pathlib import Path
if __name__ == "__main__":
    here = Path(__file__).parent
    subprocess.run([sys.executable, str(here / "suite_files.py")], stdout=open(here / "all.luau", "w"), check=True)
    K = int(sys.argv[3].split("/")[0])
    procs = []
    for k in range(K * 4, K * 4 + 4):
        out = open(f"attr-{k}.txt", "w")
        procs.append((k, out, subprocess.Popen([sys.executable, "-u", str(here / "probe_attr.py"), "builds/ref_bt8.luau", sys.argv[1],
            str(here / "all.luau"), "--fuzz", "300", "--fuzz2", "100", "--fuzz3", "100", "--malformed", "30", "--shard", f"{k}/8"],
            stdout=out, stderr=subprocess.STDOUT)))
    for k, out, p in procs:
        p.wait(); out.close()
        print(open(f"attr-{k}.txt").read(), flush=True)
    print("# TRIAGE COMPLETE")
