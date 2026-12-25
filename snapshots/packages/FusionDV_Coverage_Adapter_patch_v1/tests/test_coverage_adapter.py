import copy
import unittest

from src.coverage.coverage_adapter import (CoverageFormatError, compare_reports,
                                           parse_report, plan_uncovered, summarize)


BASE = {
    "schema_version": 1,
    "run_id": "before", "dut": "CVA6", "dut_config": "rv64imc",
    "model_id": "model_v1", "origin": "synthetic", "aggregation": "cumulative",
    "test_result": "PASS", "evidence": {},
    "bins": [{"id": "DIV_NORMAL", "hits": 3}, {"id": "DIV_OVERFLOW", "hits": 0},
             {"id": "LW_ADD_ADJACENT_RAW", "hits": 0}]
}


def make(**changes):
    d = copy.deepcopy(BASE)
    d.update(changes)
    return parse_report(d)


class AdapterTests(unittest.TestCase):
    def test_baseline(self):
        s = summarize(make())
        self.assertEqual((s["covered_bins"], s["total_bins"]), (1, 3))
        self.assertEqual(s["measurement_claim"], "SYNTHETIC_EXAMPLE_ONLY")

    def test_comparison_pp(self):
        bins = copy.deepcopy(BASE["bins"])
        bins[1]["hits"] = 1
        r = compare_reports(make(), make(run_id="after", bins=bins))
        self.assertEqual(r["delta_bins"], 1)
        self.assertAlmostEqual(r["delta_percentage_points"], 100 / 3, places=3)
        self.assertFalse(r["eligible_as_rtl_coverage_improvement"])

    def test_goal_plan(self):
        p = plan_uncovered(make())
        self.assertEqual(p["execution"], "NOT_RUN")
        self.assertEqual([x["strategy"] for x in p["items"]], ["DATA", "SEQUENCE"])

    def test_reject_different_model(self):
        with self.assertRaises(CoverageFormatError):
            compare_reports(make(), make(run_id="after", model_id="other"))

    def test_reject_single_run_as_cumulative(self):
        with self.assertRaises(CoverageFormatError):
            compare_reports(make(), make(run_id="after", aggregation="single_run"))

    def test_reject_duplicate_bin(self):
        bins = copy.deepcopy(BASE["bins"]) + [copy.deepcopy(BASE["bins"][0])]
        with self.assertRaises(CoverageFormatError):
            make(bins=bins)

    def test_reject_negative(self):
        bins = copy.deepcopy(BASE["bins"])
        bins[0]["hits"] = -1
        with self.assertRaises(CoverageFormatError):
            make(bins=bins)

    def test_reject_fake_rtl_without_evidence(self):
        with self.assertRaises(CoverageFormatError):
            make(origin="rtl")

    def test_reject_bin_universe_change(self):
        bins = copy.deepcopy(BASE["bins"][:-1])
        with self.assertRaises(CoverageFormatError):
            compare_reports(make(), make(run_id="after", bins=bins))

    def test_report_nonmonotonic(self):
        bins = copy.deepcopy(BASE["bins"])
        bins[0]["hits"] = 0
        r = compare_reports(make(), make(run_id="after", bins=bins))
        self.assertFalse(r["coverage_monotonic"])
        self.assertIn("DIV_NORMAL", r["lost_covered_bins"])

    def test_fail_not_closure(self):
        bins = copy.deepcopy(BASE["bins"])
        bins[1]["hits"] = 3
        r = compare_reports(make(), make(run_id="after", test_result="FAIL", bins=bins))
        self.assertFalse(r["eligible_as_rtl_coverage_improvement"])


if __name__ == "__main__":
    unittest.main()
