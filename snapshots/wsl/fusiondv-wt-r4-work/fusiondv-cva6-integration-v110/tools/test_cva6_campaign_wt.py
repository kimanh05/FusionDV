import json
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import cva6_campaign_wt as wt


class CampaignTests(unittest.TestCase):
    def test_checkpoint_and_scope(self):
        for c70, expected in [(False, (2020, 1664, 1612)), (True, (2213, 1554, 1189))]:
            keys, scope, observed, validated = wt.checkpoint(c70)
            self.assertEqual(len(keys), 2219)
            self.assertEqual(tuple(map(len, (scope, observed, validated))), expected)
            self.assertLessEqual(validated, observed)

    def test_observed_and_validated_are_independent(self):
        scope, observed, validated = {"a", "b"}, {"a"}, set()
        hits = {"a", "b", "excluded"}
        self.assertEqual(wt.apply_feedback(scope, observed, validated, hits, False), (["b"], []))
        self.assertEqual(wt.apply_feedback(scope, observed, validated, hits, True), ([], ["a", "b"]))
        self.assertEqual(wt.apply_feedback(scope, observed, validated, hits, True), ([], []))

    def test_gate_fails_closed(self):
        self.assertTrue(wt.gate([1], [1], 1, 1, True, True, False))
        self.assertFalse(wt.gate([1], [2], 1, 1, True, True, False))
        self.assertFalse(wt.gate([1], [1], 1, None, True, True, False))
        self.assertFalse(wt.gate([1], [1], 1, 1, True, True, True))

    def test_model_sees_feedback_and_blocked_state_is_rejected(self):
        scope = {"cg_m_ext.cp.a", "cg_rv64i_ctrl.cp.branch", wt.TARGET}
        history = [dict(round=1, action=wt.DATA, gate="WITHHELD", validated_delta=[])]
        args = SimpleNamespace(mode="campaign", goal="AUTO", top_k=3, llm_timeout=45, agent_retries=1, agent_fallback="stop")


        def choose(context, out, stem, timeout, metrics):
            self.assertEqual(context["recent_outcomes"][0]["action"], wt.DATA)
            self.assertNotIn(wt.STATE, {c["id"] for c in context["candidates"]})
            return dict(action_id=wt.STATE if stem.endswith("0") else wt.SEQUENCE,
                        reason="Try another backend after the previous gate withheld credit.",
                        first_check="Generate one new ELF testcase.")

        with tempfile.TemporaryDirectory() as temp, patch.object(wt.generators, "preflight"), \
             patch.object(wt.state, "preflight", side_effect=ValueError("formal pin mismatch")):
            out = Path(temp)
            plan = wt.plan_round(out, args, scope, set(), set(), history, "round1wt_2", SimpleNamespace(choose=choose))
            self.assertEqual(plan["decision"]["action_id"], wt.SEQUENCE)
            status = json.loads((out / "backend_status.json").read_text())
            self.assertIn("formal pin mismatch", status["actions"][wt.STATE])
            self.assertEqual(json.loads((out / "decision_0_metrics.json").read_text())["status"], "REJECTED")


if __name__ == "__main__":
    unittest.main()

