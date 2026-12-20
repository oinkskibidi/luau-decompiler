"""Small hosted checks for the manual workflow helpers."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

import fuzz_r4
import harness_r3 as H
from hunt_r1 import collect, partition
from reduce_ci import oracle, reduce_case, source_for
from suite_files import suite_text


class WorkflowTools(unittest.TestCase):
    def test_suite_assembly(self):
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            files = ("hand_r1.luau", "hand_r2.luau", "regress.luau")
            for name in files:
                (root / name).write_bytes((Path(__file__).parent / name).read_bytes())
            legacy = b"".join((root / name).read_bytes() for name in files)
            self.assertEqual(suite_text(root).encode(), legacy)
            extra = root / "regress.d"
            extra.mkdir()
            self.assertEqual(suite_text(root).encode(), legacy)
            (extra / "002.luau").write_text("--== second_extra\nreturn 2\n")
            (extra / "001.luau").write_text("--== first_extra\nreturn 1")
            suffix = "--== first_extra\nreturn 1\n--== second_extra\nreturn 2\n"
            self.assertEqual(suite_text(root), legacy.decode() + suffix)
            self.assertEqual(suite_text(root, regress_only=True), (root / files[-1]).read_text() + suffix)
            (extra / "003.luau").write_text("--== basic_arith  \nreturn 3\n")
            with self.assertRaisesRegex(ValueError, "basic_arith.*hand_r1.*003"):
                suite_text(root)

    def test_r4_reference(self):
        start = fuzz_r4.EXTENDED_START
        seeds = [*range(60), *range(start, start + 10 * len(fuzz_r4.FAMILIES))]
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

    def test_r4_detects_wrong_addition(self):
        build = Path("builds/LuauDecompiler_v17_wip.luau")
        changed = Path(".scratch/r4-wrong-addition.luau")
        changed.parent.mkdir(exist_ok=True)
        text = build.read_text()
        for op in ("ADD", "ADDK"):
            text = text.replace(f'[OP.{op}] = "+"', f'[OP.{op}] = "-"', 1)
        changed.write_text(text)
        original = H.Decompiler(build)
        control = H.Decompiler(changed)
        for seed in (500001, 500002, 500003):
            src = fuzz_r4.gen(seed)
            with self.subTest(seed=seed):
                status, detail, _ = H.check(original, src, 0, 2)
                self.assertEqual(status, "pass", detail)
                status, detail, _ = H.check(control, src, 0, 2)
                self.assertEqual(status, "mismatch", detail)
                print(f"fuzz_r4 {seed} {fuzz_r4.family_for(seed).__name__} O0g2: pass -> {status}")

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
