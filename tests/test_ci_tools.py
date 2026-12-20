"""Small hosted checks for the manual workflow helpers."""
import argparse
from pathlib import Path
import unittest

import fuzz_r4
import harness_r3 as H
from hunt_r1 import collect, partition
from reduce_ci import optional_seed, oracle, reduce_case, repo_file, source_for


class WorkflowTools(unittest.TestCase):
    def test_r4_reference(self):
        seeds = range(10 * len(fuzz_r4.FAMILIES))
        for seed in seeds:
            src = source_for("", "", "fuzz_r4", seed)
            self.assertEqual(src, fuzz_r4.gen(seed))
            for o, g in H.CONFIGS:
                with self.subTest(seed=seed, O=o, g=g):
                    ok, trace, _ = H.run_program(src, o, g)
                    self.assertTrue(ok, trace)
                    self.assertIn("\n=> RET ", trace)
                    self.assertFalse(trace.startswith("\n=>"), trace)
        print(f"fuzz_r4 reference: {len(seeds)} seeds x {len(H.CONFIGS)} configs")

    def test_hunt_ranges_and_findings(self):
        groups = partition("5000:5", 2)
        self.assertEqual([n for item in groups for n in range(item["start"], item["start"] + item["count"])],
                         list(range(5000, 5005)))
        with self.assertRaises(ValueError):
            partition("5000:5", 9)
        directory = Path(".scratch/hunt")
        directory.mkdir(parents=True, exist_ok=True)
        (directory / "hunt-0.txt").write_text(
            "FAIL [forced] seed=5000 O1g1 mismatch: details\n"
            "FAIL [normal] seed=5001 O0g0 badtest: TIMEOUT\n# COMPLETE\n")
        (directory / "hunt-1.txt").write_text("FAIL [normal] seed=5004 O2g0 timeout: details\n# COMPLETE\n")
        known = {"fuzz_r1 [forced] 5000 O1g1 mismatch"}
        self.assertEqual(collect(directory, "fuzz_r1", groups, known), (["fuzz_r1 [normal] 5004 O2g0 timeout"], []))
        (directory / "hunt-1.txt").unlink()
        self.assertTrue(collect(directory, "fuzz_r1", groups, known)[1])

    def test_reduce_inputs(self):
        self.assertIsNone(optional_seed(""))
        self.assertEqual(optional_seed("0"), 0)
        for seed in ("-1", "1_000", " 2"):
            with self.assertRaises(argparse.ArgumentTypeError):
                optional_seed(seed)
        self.assertEqual(repo_file("tests/hand_r1.luau"), Path("tests/hand_r1.luau").resolve())
        for path in ("tests", "../outside.luau", str(Path("tests/hand_r1.luau").resolve())):
            with self.assertRaises(argparse.ArgumentTypeError):
                repo_file(path)
        with self.assertRaises(ValueError):
            source_for("tests/hand_r1.luau", "basic_arith", "fuzz_r1", 0)

    def test_reduce_reproduces_requested_kind(self):
        build = Path(".scratch/mutant.luau")
        build.parent.mkdir(exist_ok=True)
        original = Path("builds/LuauDecompiler_v16j_verified.luau").read_text()
        build.write_text(original.replace('[OP.MUL] = "*"', '[OP.MUL] = "+"', 1))
        src = source_for("tests/hand_r1.luau", "basic_arith", "", None)
        status = oracle(build, "O0g0", "normal", "mismatch")
        reduced = reduce_case(src, status, "mismatch")
        self.assertLess(len(reduced), len(src))
        self.assertEqual(status(reduced), "mismatch")
        with self.assertRaises(ValueError):
            reduce_case(src, status, "recompile")
        self.assertTrue(source_for("", "", "fuzz_r1", 0))


if __name__ == "__main__":
    unittest.main()
