"""Small hosted checks for the manual workflow helpers."""
from pathlib import Path
import unittest

import fuzz_r4
import harness_r3 as H
from hunt_r1 import collect, partition
from reduce_ci import oracle, reduce_case, source_for
from scale_r3 import FAMILIES, backward_chain, Chunk, verdict


class WorkflowTools(unittest.TestCase):
    def test_scaling_verdict(self):
        def check(times, sizes=(1, 2, 4), name="straight", base_sizes=(1, 2, 4)):
            points = [{"builds": [{"cpu": base, "bytes": ref}, {"cpu": cpu, "bytes": size, "equal": size == ref}]}
                      for base, cpu, size, ref in zip((1, 2, 4), times, sizes, base_sizes)]
            return verdict(points, 1, FAMILIES[name])[:2]

        self.assertEqual(check((1, 2, 4.4)), ("PASS", []))
        self.assertEqual(check((1.2, 2.4, 4.8)), ("FAIL", ["time"]))
        self.assertEqual(check((0.75, 2, 4)), ("PASS", []))
        self.assertEqual(check((0.75, 2, 4.3)), ("FAIL", ["slope"]))
        self.assertEqual(check((1, 2, 4), (1, 4, 16), "dn"), ("FAIL", ["bytes-slope", "bytes"]))
        self.assertEqual(check((1, 2, 4), (1, 4, 16), "dn", (1, 4, 16)), ("XFAIL", ["bytes"]))
        self.assertEqual(check((1, 2, 4), name="dn"), ("XPASS", []))
        self.assertEqual(check((1, 4, 16), name="dn"), ("FAIL", ["slope", "time", "class"]))

    def test_scaling_backward_children(self):
        for config in ((2, 0), (1, 2)):
            seed = H.compile_src(FAMILIES["du"].source(128), *config)
            chunk = Chunk(backward_chain(seed, 128))
            self.assertEqual(chunk.main, 129)
            self.assertEqual([p.children for p in chunk.protos], [[]] + [[i] for i in range(129)])
            for kind, value in chunk.protos[-1].k:
                if kind == "closure":
                    self.assertEqual(value, 128)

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
