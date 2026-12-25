"""Tests are unit/synthetic; require no real WSL or Spike installation."""
import json
from pathlib import Path
from unittest import mock
import tempfile
import unittest

import fusiondv_adaptive_v06 as harness
import fusiondv_directed_worker_v06 as worker


class TestV06(unittest.TestCase):
    def test_v05_history_find_misses(self):
        baseline = {
            "status": "ISS_TRACE_ANALYZED", "run_id": "baseline42",
            "summary": {"goals": {
                "DIV_OVERFLOW": {"iss_condition": "MISS"},
                "DIV_BY_ZERO_NONZERO": {"iss_condition": "HIT"},
                "REM_OVERFLOW": {"iss_condition": "MISS"},
                "REM_BY_ZERO_NEGATIVE": {"iss_condition": "HIT"},
            }, "iss_goal_hits": 2, "iss_goal_misses": 2}}
        with tempfile.TemporaryDirectory() as tmp:
            file = Path(tmp)/"history.jsonl"
            file.write_text(json.dumps({"result": baseline})+"\n", encoding="utf-8")
            self.assertEqual(harness.get_latest_baseline(file)["run_id"], "baseline42")
            self.assertEqual(harness.missing_goals(baseline), ["DIV_OVERFLOW", "REM_OVERFLOW"])

    def test_bad_tool_args_rejected(self):
        with self.assertRaises(ValueError):
            harness.validate_plan("DIV_OVERFLOW", "data_sensitive_tool", {
                "goal_id": "DIV_OVERFLOW", "opcode": "div", "lhs": "evil", "rhs": "minus_one"})
        with self.assertRaises(ValueError):
            harness.validate_plan("DIV_OVERFLOW", "state_reachability_tool", {
                "goal_id": "DIV_OVERFLOW", "opcode": "div", "lhs": "int_min", "rhs": "minus_one"})
        with self.assertRaises(ValueError):
            harness.validate_plan("DIV_OVERFLOW", "data_sensitive_tool", {
                "goal_id": "REM_OVERFLOW", "opcode": "div", "lhs": "int_min", "rhs": "minus_one"})

    def test_rule_baseline_and_worker_validation(self):
        self.assertEqual(harness.rule_plan("DIV_OVERFLOW")["opcode"], "div")
        self.assertEqual(harness.rule_plan("REM_OVERFLOW")["opcode"], "rem")
        worker.validate_request({"goal_id": "DIV_OVERFLOW", "opcode": "div", "lhs": "int_min",
                                 "rhs": "minus_one", "run_id": "20261009T020000_abcdef", "attempt": 1})
        with self.assertRaises(ValueError):
            worker.validate_request({"goal_id": "DIV_OVERFLOW", "opcode": "div;rm -rf /", "lhs": "int_min",
                                     "rhs": "minus_one", "run_id": "20261009T020000_abcdef", "attempt": 1})

    def test_generated_asm_semantics(self):
        program = worker.asm_text("div", worker.LHS["int_min"], worker.RHS["minus_one"])
        self.assertIn("div t2, t0, t1", program)
        self.assertIn("-9223372036854775808", program)
        self.assertIn("tohost", program)

    def test_trace_checker_true_hit_and_miss(self):
        import importlib.util
        checker_file = Path(__file__).resolve().parent.parent / "fusiondv_v04_trace_checker" / "fusiondv_trace_checker.py"
        if not checker_file.exists():
            self.skipTest("Existing v0.4 checker not present in test workspace")
        checker = worker.load_checker(checker_file)
        # Raw binary instruction encoding for div t2,t0,t1, from user's real Spike trace.
        div_insn = "0262c3b3"
        with tempfile.TemporaryDirectory() as tmp:
            log = Path(tmp)/"trace"
            log.write_text(
              "core   0: 0x0000000080000000 (0x00100293) li      t0, 1\n"
              "core   0: 3 0x0000000080000000 (0x00100293) x5  0x8000000000000000\n"
              "core   0: 0x0000000080000004 (0xfff00313) li      t1, -1\n"
              "core   0: 3 0x0000000080000004 (0xfff00313) x6  0xffffffffffffffff\n"
              f"core   0: 0x0000000080000008 (0x{div_insn}) div     t2, t0, t1\n"
              f"core   0: 3 0x0000000080000008 (0x{div_insn}) x7  0x8000000000000000\n", encoding="utf-8")
            data = checker.analyze(log)
            self.assertEqual(data["goals"]["DIV_OVERFLOW"]["iss_goal_condition"], "HIT")
            self.assertEqual(data["goals"]["DIV_OVERFLOW"]["oracle_pass_count"], 1)
            self.assertEqual(data["goals"]["REM_OVERFLOW"]["iss_goal_condition"], "MISS")
            self.assertEqual(data["oracle_failure_count"], 0)

    def test_runner_error_not_converted_to_hit(self):
        with mock.patch("fusiondv_directed_worker_v06.shutil.which", return_value=None):
            with self.assertRaises(FileNotFoundError):
                worker.process({"goal_id": "DIV_OVERFLOW", "opcode": "div", "lhs": "int_min",
                                "rhs": "minus_one", "run_id": "20261009T020000_abcdef", "attempt": 1}, Path("dummy"))


if __name__ == "__main__":
    unittest.main(verbosity=2)
