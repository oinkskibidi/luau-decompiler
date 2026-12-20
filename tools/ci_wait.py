"""Wait for N free Actions slots plus the three reserved for speed jobs."""
import argparse
import time

from ci_jobs import job_counts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("jobs", type=int, choices=range(1, 18), metavar="N")
    parser.add_argument("--timeout", type=int, default=3600, help="seconds to wait (default 3600)")
    args = parser.parse_args()
    if args.timeout < 0:
        parser.error("--timeout must be non-negative")
    deadline = time.monotonic() + args.timeout
    while True:
        counts = job_counts()
        free = max(0, 20 - counts["in_progress"])
        print(f"free={free}/20 queued={counts['queued']} need={args.jobs}+3 (this repository only)", flush=True)
        if free >= args.jobs + 3:
            return
        remaining = deadline - time.monotonic()
        if remaining <= 0:
            raise SystemExit("Timed out waiting for Actions capacity")
        time.sleep(min(60, remaining))


if __name__ == "__main__":
    main()
