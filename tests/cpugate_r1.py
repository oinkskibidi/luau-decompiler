"""Compare decompilers within one process. Only paired ratios are comparable."""
import argparse
import hashlib
from importlib.metadata import version
import json
import math
import os
from pathlib import Path
import platform
import random
import statistics
import subprocess
import sys

import pluau
import fuzz_r1
import harness_r3
import scale_r2
from suite_files import suite_parts


def cpu_model():
    if platform.system() == "Darwin":
        return subprocess.check_output(["sysctl", "-n", "machdep.cpu.brand_string"], text=True).strip()
    if Path("/proc/cpuinfo").is_file():
        for line in Path("/proc/cpuinfo").read_text().splitlines():
            if line.startswith("model name"):
                return line.partition(":")[2].strip()
    return platform.processor() or platform.machine()


def make_corpus(directory, fuzz):
    chunks = [harness_r3.compile_src(scale_r2.program(32), o, g) for o, g in ((2, 0), (1, 2))]
    for _, text in suite_parts(directory):
        for _, source in harness_r3.parse_cases(text):
            for o, g in ((2, 2), (0, 0)):
                bc = harness_r3.compile_src(source, o, g)
                if bc[:1] != b"\x00":
                    chunks.append(bc)
    chunks.extend(harness_r3.compile_src(fuzz_r1.gen(seed), 2, 0) for seed in range(fuzz))
    digest = hashlib.sha256()
    for bc in chunks:
        digest.update(len(bc).to_bytes(8, "big"))
        digest.update(bc)
    return chunks, digest.hexdigest()


class Runner:
    def __init__(self, source, corpus):
        self.vm = pluau.Lua()
        self.vm.globals().set("DEC", self.vm.load_chunk(source.decode(), name="=dec")()[0])
        self.chunks = self.vm.create_table()
        for index, bytecode in enumerate(corpus, 1):
            self.chunks.set(index, self.vm.create_string(bytecode))
        self.measure = self.vm.load_chunk("""
            local chunks = ...
            collectgarbage("collect")
            local start = os.clock()
            for i = 1, #chunks do
                DEC.decompile(chunks[i], {header = false})
            end
            return os.clock() - start
        """)

    def run(self):
        return self.measure(self.chunks)[0]


def bootstrap(ratios):
    rng = random.Random(0)
    samples = [statistics.median(rng.choices(ratios, k=len(ratios))) for _ in range(10_000)]
    percentiles = statistics.quantiles(samples, n=1000, method="inclusive")
    return {"ratios": ratios, "median": statistics.median(ratios),
            "ci95": [percentiles[24], percentiles[974]]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("candidates", nargs="+", type=Path)
    parser.add_argument("--rounds", type=int, default=45)
    parser.add_argument("--aa", action="store_true")
    parser.add_argument("--frozen", type=Path, default=Path(__file__).resolve().parent / "frozen/v16j3_suite")
    parser.add_argument("--fuzz", type=int, default=40)
    parser.add_argument("--json", type=Path)
    args = parser.parse_args()
    if args.rounds < 1 or args.fuzz < 0:
        parser.error("rounds must be positive and fuzz must be non-negative")

    corpus, digest = make_corpus(args.frozen, args.fuzz)
    environment = {"cpu_model": cpu_model(), "cpu_count": os.cpu_count(),
                   "python": platform.python_version(), "pluau": version("pluau")}
    report = {"environment": environment, "rounds": args.rounds, "aa": args.aa,
              "frozen": str(args.frozen), "fuzz": args.fuzz, "chunks": len(corpus),
              "corpus_sha256": digest, "builds": [], "bootstrap_resamples": 10_000,
              "bootstrap_seed": 0, "round_order": []}
    print("CPUGATE", json.dumps(environment))
    print(f"CPUGATE chunks={len(corpus)} corpus_sha256={digest} rounds={args.rounds} "
          f"aa={args.aa} frozen={args.frozen} fuzz={args.fuzz}", flush=True)
    builds = [("base", args.base)]
    if args.aa:
        builds.append(("copy", args.base))
    builds.extend((f"candidate{i}", path) for i, path in enumerate(args.candidates, 1))
    runners = []
    for role, path in builds:
        source = path.read_bytes()
        sha = hashlib.sha256(source).hexdigest()
        print(f"CPUGATE {role} {path} sha256={sha}", flush=True)
        report["builds"].append({"role": role, "path": str(path), "sha256": sha, "seconds": []})
        runners.append(Runner(source, corpus))

    environment["load_before"] = os.getloadavg()
    for runner in runners:
        runner.run()
    indices = list(range(len(runners)))
    for k in range(args.rounds):
        offset = k % len(indices)
        order = indices[offset:] + indices[:offset]
        if k % 2:
            order.reverse()
        report["round_order"].append(order)
        for i in order:
            report["builds"][i]["seconds"].append(runners[i].run())
    environment["load_after"] = os.getloadavg()
    # pluau 0.1.2 prints a native shutdown line to fd 1 for each VM.
    # Close the VMs outside the measurement, keeping stdout machine-readable.
    sys.stdout.flush()
    saved = os.dup(1)
    try:
        with open(os.devnull, "w") as sink:
            os.dup2(sink.fileno(), 1)
            del runner
            runners.clear()
    finally:
        os.dup2(saved, 1)
        os.close(saved)
    print(f"CPUGATE load_before={environment['load_before']} load_after={environment['load_after']}")

    base = report["builds"][0]["seconds"]
    reference = base
    if args.aa:
        copy = report["builds"][1]["seconds"]
        reference = [math.sqrt(a * b) for a, b in zip(base, copy)]
    print("CPUGATE comparison                   median      95% bootstrap CI       interpretation")
    for build in report["builds"][1:]:
        is_copy = build["role"] == "copy"
        denominator = base if is_copy else reference
        stats = bootstrap([t / ref for t, ref in zip(build["seconds"], denominator)])
        low, high = stats["ci95"]
        if is_copy:
            label = "copy/base"
            verdict = "A/A valid" if low <= 1 <= high else "A/A INVALID: extend the run"
        else:
            label = build["role"] + ("/sqrt(base*copy)" if args.aa else "/base")
            verdict = "no measurable regression" if low <= 1 else "measurable regression"
        build.update(stats, comparison=label, interpretation=verdict)
        print(f"CPUGATE {label:28} {stats['median']:8.4f}   [{low:.4f}, {high:.4f}]       {verdict}")
    if args.json:
        args.json.write_text(json.dumps(report, indent=2) + "\n")
    print("# COMPLETE")


if __name__ == "__main__":
    main()
