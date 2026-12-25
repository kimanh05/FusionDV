import sys
import tempfile
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).parent))
from fusiondv_pipeline_worker import summarize, resolve_run_dir, pick_assembly


class PipelineUnitTests(unittest.TestCase):
    def test_summarize_observable_and_not_observable(self):
        goals = {}
        for name in ("DIV_OVERFLOW", "DIV_BY_ZERO_NONZERO", "REM_OVERFLOW", "REM_BY_ZERO_NEGATIVE"):
            goals[name] = {"iss_goal_condition": "MISS", "matching_retired_instructions": 0, "oracle_pass_count": 0}
        goals["DIV_BY_ZERO_NONZERO"] = {"iss_goal_condition": "HIT", "matching_retired_instructions": 20, "oracle_pass_count": 14}
        goals["REM_BY_ZERO_NEGATIVE"] = {"iss_goal_condition": "HIT", "matching_retired_instructions": 7, "oracle_pass_count": 6}
        result = summarize({"goals": goals, "oracle_checked_instructions": 328, "oracle_failure_count": 0,
                            "unknown_operand_events": 0, "instruction_log_lines": 12678,
                            "retired_div_rem_counts": {"div": 119, "divu": 126, "rem": 131}})
        self.assertEqual(result["iss_goal_hits"], 2)
        self.assertEqual(result["goals"]["DIV_BY_ZERO_NONZERO"]["not_verified_events"], 6)
        self.assertEqual(result["goals"]["REM_BY_ZERO_NEGATIVE"]["not_verified_events"], 1)

    def test_reject_invalid_verified_count(self):
        goals = {name: {"iss_goal_condition": "MISS", "matching_retired_instructions": 0, "oracle_pass_count": 0}
                 for name in ("DIV_OVERFLOW", "DIV_BY_ZERO_NONZERO", "REM_OVERFLOW", "REM_BY_ZERO_NEGATIVE")}
        goals["DIV_OVERFLOW"]["oracle_pass_count"] = 1
        with self.assertRaises(ValueError):
            summarize({"goals": goals})

    def test_find_input_assembly(self):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / "20261009T023718_5352de3a"
            (p / "asm_test").mkdir(parents=True)
            (p / "asm_test" / "test_0.S").write_text("addi x1,x0,1", encoding="utf-8")
            self.assertEqual(pick_assembly(p).name, "test_0.S")
            self.assertEqual(resolve_run_dir(Path(d), p.name), p)

    def test_reject_run_directory_traversal(self):
        with tempfile.TemporaryDirectory() as d:
            with self.assertRaises(ValueError):
                resolve_run_dir(Path(d), "../../etc")


if __name__ == "__main__":
    unittest.main()
