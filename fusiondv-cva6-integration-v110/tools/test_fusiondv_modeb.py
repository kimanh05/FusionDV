#!/usr/bin/env python3
"""Tests for FusionDV Mode B (DRVFuzz native diff-spike on the pinned WT DUT).

Unit tests check the WT -> DRVFuzz trace adapter. The integration test runs DRVFuzz's own loop for a short budget
through the shim and checks that (1) DRVFuzz parses the adapted traces (no initialization mismatch), (2) a native
DUT run equals a common-runner DUT run of the same ELF (same trace, coverage and oracle verdict), and (3) the
conversion credits the native runs on the checkpoint's coverage universe.
"""
import gzip
import json
import shutil
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace

import fusiondv_modeb as mb


class Adapter(unittest.TestCase):
    def test_store_widths_and_lanes(self):
        cases = {0x006281a3: 1, 0x00629323: 2, 0x0062a623: 4, 0x0062b823: 8, 0x0012ae27: 4, 0x0212b027: 8,
                 0xe088: 8, 0xc43e: 4, 0x0000: None}  # 0x0000 is not a store (c.illegal)
        for insn, width in cases.items():
            if width is None:
                with self.assertRaises(mb.AdapterError):
                    mb.store_width(insn)
            else:
                self.assertEqual(mb.store_width(insn), width, hex(insn))
        line = "3 0x0000000080000046 (0x00629323) mem 0x0000000080002006 0x1122334455667788"
        self.assertEqual(mb.store_record(line), line + " 0xc0 [6]0x88@0x0000000080002006 [7]0x77@0x0000000080002007")
        self.assertIsNone(mb.store_record("3 0x0000000080000030 (0x11b68693) x13 0x0000a5a71693311b"))
        with self.assertRaises(mb.AdapterError):  # a mem record on a non-store encoding is not translated silently
            mb.store_record("3 0x0000000080000030 (0x11b68693) mem 0x0000000080002006 0x1")

    def test_exceptions_annotated_and_second_port_dropped(self):
        trace = "\n".join([
            "core   0: 0x0000000080000302 (0x0000c43e) DASM(0000c43e)",
            "3 0x0000000080000302 (0xc43e) mem 0x000000008fffffb8 0x307a6e8150f644f4",
            "ILLEGAL_INSTR exception @ 0x0000000080000304",
            "ILLEGAL_INSTR exception @ 0x0000000080000308",
            "core   0: 0x0000000080000688 (0x341022f3) DASM(341022f3)",
            "3 0x0000000080000688 (0x341022f3) x 5 0x0000000080000304",
            "LD_ADDR_MISALIGNED exception @ 0x0000000080000316"])
        enc = {0x80000304: "a2fa5a53", 0x80000308: "001028f3", 0x80000316: "00d5d983"}
        text, stats = mb.adapt_trace(trace, enc)
        lines = text.splitlines()
        self.assertEqual(stats, dict(stores_with_lanes=1, exceptions_annotated=2, dropped_second_port_exception=1))
        self.assertIn("ILLEGAL_INSTR exception @ 0x0000000080000304 (0xa2fa5a53)", lines)
        self.assertNotIn("0x0000000080000308 (0x001028f3)", text.replace("core", ""))
        self.assertTrue(lines[1].endswith("[0]0xf4@0x000000008fffffb8 [1]0x44@0x000000008fffffb9 "
                                          "[2]0xf6@0x000000008fffffba [3]0x50@0x000000008fffffbb"))
        with self.assertRaises(mb.AdapterError):
            mb.adapt_trace("ILLEGAL_INSTR exception @ 0x0000000080000400", {})


class NativeCampaign(unittest.TestCase):
    def test_native_loop_equals_common_runner_and_converts(self):
        import cva6_campaign_wt as wt
        import fusiondv_orchestrate as orch
        with tempfile.TemporaryDirectory() as td:
            out = Path(td) / "mb"
            args = SimpleNamespace(out=out, checkpoint="E0", seed=1, seconds=25, timeout=120, sdmodel_probability=0.5,
                                   guided=False)
            summary = mb.run_drvfuzz_native(args)
            self.assertEqual(summary["stop"], "WALL_BUDGET")
            log = (out / "drvfuzz.log").read_text(errors="replace")
            self.assertIn("diff-analysis runner", log)
            self.assertNotIn("initialization mismatch", log)  # the adapted trace is parsed by DRVFuzz's checker
            runs = mb.native_runs(out)
            self.assertGreater(len(runs), 0)
            self.assertTrue(all(r["adapter"]["status"] == "OK" for r in runs))
            # Same ELF through the common runner (fresh DUT run) and through the archive: identical verdicts.
            keys, scope, _, _, _ = orch.load_checkpoint("E0")
            run = runs[0]
            fresh = Path(td) / "fresh"
            fresh.mkdir()
            elf = fresh / "program.elf"
            shutil.copy2(run["dir"] / "program.elf", elf)
            res_a, hits_a, counts_a = wt.replay(fresh, elf, int(run["tohost"], 16),
                                                SimpleNamespace(max_cycles=200000, timeout=150), keys, "DATA")
            arch = Path(td) / "arch"
            arch.mkdir()
            res_b, hits_b, counts_b = mb.replay_from_archive(arch, run, keys)
            for name in ("trace_rvfi_hart_00.dasm", "cov_commit_hart_0.log", "logs/round1b/coverage_smoke.dat"):
                self.assertEqual(mb.sha(fresh / name), mb.sha(arch / name), name)
            self.assertEqual((hits_a, counts_a), (hits_b, counts_b))
            for key in ("gate", "gate_blockers", "commits", "dut_completed"):
                self.assertEqual(res_a.get(key), res_b.get(key), key)
            self.assertEqual({k: v["status"] for k, v in res_a["oracle"].items()},
                             {k: v["status"] for k, v in res_b["oracle"].items()})
            report = mb.validate(out, "E0")
            self.assertEqual(report["validation_errors"], 0)
            self.assertEqual(report["final"][1] - report["start"][1], len(report["new_validated"]))
            self.assertTrue(set(report["new_validated"]) <= scope)


if __name__ == "__main__":
    unittest.main()
