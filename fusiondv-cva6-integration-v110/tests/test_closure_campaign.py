from __future__ import annotations
import copy
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from src.coverage.coverage_adapter import CoverageFormatError, parse_report
from src.coverage.closure_campaign import (
    start_campaign, observe_report, next_plan, campaign_summary, _choose_llm,
)

BASE = {
  "schema_version": 1, "run_id": "baseline", "dut": "CVA6",
  "dut_config": "rv64imc", "model_id": "same_model", "origin": "synthetic",
  "aggregation": "cumulative", "test_result": "PASS", "evidence": {},
  "bins": [{"id": "DIV_NORMAL", "hits": 4}, {"id": "DIV_OVERFLOW", "hits": 0},
           {"id": "REM_OVERFLOW", "hits": 0},
           {"id": "LW_ADD_ADJACENT_RAW", "hits": 0}, {"id": "CSR_ACCESS", "hits": 0}],
}


def report(*, run_id="baseline", hits=None, **changed):
    doc = copy.deepcopy(BASE)
    doc.update(changed)
    doc["run_id"] = run_id
    for row in doc["bins"]:
        if hits and row["id"] in hits:
            row["hits"] = hits[row["id"]]
    return parse_report(doc)


class CampaignUnitTests(unittest.TestCase):
    def test_initial_plan_is_explicit_and_not_run(self):
        sess = start_campaign(report())
        self.assertEqual(sess["state"], "AWAITING_REPORT")
        self.assertEqual(sess["pending_plan"]["goal_id"], "DIV_OVERFLOW")
        self.assertEqual(sess["pending_plan"]["execution"], "NOT_RUN")
        self.assertFalse(sess["pending_plan"]["native_backend_executed"])
        self.assertEqual(sess["backend_runs_performed_by_campaign"], 0)

    def test_baseline_must_be_cumulative_and_pass(self):
        for kw in ({"aggregation": "single_run"}, {"test_result": "FAIL"}):
            with self.assertRaises(CoverageFormatError):
                start_campaign(report(**kw))

    def test_must_have_strict_budget(self):
        for budget in (0, 101):
            with self.assertRaises(ValueError):
                start_campaign(report(), budget=budget)

    def test_observe_chooses_new_target_and_records_no_causality(self):
        sess = start_campaign(report(), budget=3)
        obs = observe_report(sess, report(run_id="after1", hits={"DIV_OVERFLOW": 1}))
        self.assertEqual(obs["state"], "DECIDING")
        self.assertEqual(obs["events"][0]["newly_covered_bins"], ["DIV_OVERFLOW"])
        self.assertFalse(obs["events"][0]["backend_execution_verified"])
        s2 = next_plan(obs)
        self.assertEqual(s2["pending_plan"]["goal_id"], "REM_OVERFLOW")
        summary = campaign_summary(s2)
        self.assertEqual(summary["observed_delta_bins"], 1)
        self.assertFalse(summary["agent_improvement_proven"])
        self.assertEqual(summary["manual_review_bins"], ["CSR_ACCESS"])

    def test_no_progress_try_different_goal(self):
        sess = start_campaign(report(), budget=3)
        nohit = observe_report(sess, report(run_id="after1"))
        self.assertFalse(nohit["events"][0]["goal_observed"])
        new = next_plan(nohit)
        self.assertEqual(new["pending_plan"]["goal_id"], "REM_OVERFLOW")

    def test_can_retry_goal_after_every_goal_attempted(self):
        sess = start_campaign(report(), max_per_goal=2)
        nohit = observe_report(sess, report(run_id="after1"))
        self.assertEqual(next_plan(nohit)["pending_plan"]["goal_id"], "REM_OVERFLOW")

    def test_reports_reject_wrong_dut_model_or_config(self):
        s = start_campaign(report())
        for bad in ({"dut":"Rocket"}, {"model_id":"other"}, {"dut_config":"rv32i"}):
            with self.assertRaises(CoverageFormatError):
                observe_report(s, report(run_id="after1", **bad))

    def test_report_reject_same_run_id(self):
        with self.assertRaises(CoverageFormatError):
            observe_report(start_campaign(report()), report())

    def test_report_reject_failed_run(self):
        with self.assertRaises(CoverageFormatError):
            observe_report(start_campaign(report()), report(run_id="after1", test_result="FAIL", hits={"DIV_OVERFLOW":1}))

    def test_report_reject_single_run(self):
        with self.assertRaises(CoverageFormatError):
            observe_report(start_campaign(report()), report(run_id="after1", aggregation="single_run"))

    def test_regression_rejected(self):
        with self.assertRaises(CoverageFormatError):
            observe_report(start_campaign(report()), report(run_id="after1", hits={"DIV_NORMAL":0,"DIV_OVERFLOW":1}))

    def test_cannot_double_observe(self):
        s = observe_report(start_campaign(report()), report(run_id="after1", hits={"DIV_OVERFLOW":1}))
        with self.assertRaises(CoverageFormatError):
            observe_report(s, report(run_id="after2"))

    def test_budget_exhausted_is_terminal(self):
        s = start_campaign(report(), budget=1)
        s = observe_report(s, report(run_id="after1", hits={"DIV_OVERFLOW":1}))
        self.assertEqual(next_plan(s)["state"], "BUDGET_EXHAUSTED")
        with self.assertRaises(CoverageFormatError):
            observe_report(s, report(run_id="after2"))

    def test_unregistered_goal_needs_manual_review(self):
        empty = report(hits={"DIV_OVERFLOW":1, "REM_OVERFLOW":1,"LW_ADD_ADJACENT_RAW":1})
        s = start_campaign(empty)
        self.assertEqual(s["state"], "MANUAL_REVIEW")
        self.assertEqual(campaign_summary(s)["manual_review_bins"], ["CSR_ACCESS"])

    def test_all_covered_no_holes(self):
        full = report(hits={"DIV_OVERFLOW":1,"REM_OVERFLOW":1,"LW_ADD_ADJACENT_RAW":1,"CSR_ACCESS":1})
        self.assertEqual(start_campaign(full)["state"], "NO_HOLES")

    def test_rtl_requires_evidence(self):
        with self.assertRaises(CoverageFormatError):
            report(origin="rtl")

    def test_llm_output_restricted_to_candidates(self):
        class FakeResp:
            def __enter__(self):return self
            def __exit__(self, *args):return False
            def read(self):
                return json.dumps({"message": {"content": json.dumps({"goal_id": "CSR_ACCESS"})}}).encode()
        with patch("src.coverage.closure_campaign.urlopen") as urlopen:
            urlopen.return_value = FakeResp()
            with self.assertRaises(ValueError):
                start_campaign(report(), policy="llm")

    def test_cli_end_to_end_offline(self):
        root = Path(__file__).resolve().parents[1]
        script = root / "tools/closure_cli.py"
        with tempfile.TemporaryDirectory() as d:
            folder=Path(d)
            b=folder/'base.json'; a=folder/'after.json'; sess=folder/'session.json'
            b.write_text(json.dumps(BASE),encoding='utf-8')
            d2 = copy.deepcopy(BASE); d2['run_id']='after'; d2['bins'][1]['hits']=1
            a.write_text(json.dumps(d2),encoding='utf-8')
            def command(*args):
                return subprocess.run([sys.executable,str(script),*args], cwd=root,
                                      capture_output=True,text=True,timeout=15)
            init=command('start','--baseline',str(b),'--session',str(sess),'--budget','2')
            self.assertEqual(init.returncode,0,init.stderr)
            self.assertIn('"goal_id": "DIV_OVERFLOW"',init.stdout)
            progress=command('observe','--session',str(sess),'--report',str(a))
            self.assertEqual(progress.returncode,0,progress.stderr)
            self.assertIn('"goal_id": "REM_OVERFLOW"',progress.stdout)
            same=command('start','--baseline',str(b),'--session',str(sess))
            self.assertNotEqual(same.returncode,0)
            status=command('status','--session',str(sess))
            self.assertEqual(status.returncode,0,status.stderr)

if __name__ == '__main__':unittest.main()
