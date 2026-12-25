import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import cva6_agent as agent
import cva6_campaign_wt as wt


class ProviderTests(unittest.TestCase):
    def test_claude_request_response_and_schema(self):
        expected = dict(action_id="sequence", reason="Try remaining sequence holes.",
                        first_check=agent.FIRST_CHECK)
        context = {"candidates": [{"id": "sequence"}]}

        def transport(url, headers, body, timeout):
            self.assertEqual(url, "https://api.anthropic.com/v1/messages")
            self.assertEqual(headers["x-api-key"], "fixture-api-key")
            self.assertEqual(headers["anthropic-version"], agent.API_VERSION)
            self.assertNotIn("fixture-api-key", json.dumps(body))
            self.assertEqual(body["model"], "claude-test")
            self.assertEqual(body["output_config"]["format"]["schema"]["properties"]["action_id"]["enum"],
                             ["sequence"])
            self.assertEqual(json.loads(body["messages"][0]["content"]), context)
            self.assertEqual(timeout, 30)
            return dict(model="claude-test-20261101", stop_reason="end_turn", id="fixture",
                        usage=dict(input_tokens=20, output_tokens=11),
                        content=[dict(type="text", text=json.dumps(expected))])

        with tempfile.TemporaryDirectory() as tmp, patch.dict("os.environ", {"ANTHROPIC_API_KEY": "fixture-api-key"}),              patch.object(agent, "post", side_effect=transport):
            path = Path(tmp)
            result, provider = agent.select(agent.ProviderAgent("claude", "claude-test"), context,
                                            path, 30, 0, "stop", lambda raw: raw, wt.save)
            self.assertEqual((result, provider), (expected, "claude"))
            metrics = json.loads((path / "decision_0_metrics.json").read_text())
            self.assertEqual(metrics["usage"], {"input_tokens": 20, "output_tokens": 11})
            self.assertNotIn("fixture-api-key", json.dumps(metrics))

    def test_retry_then_explicit_fallback(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "post", side_effect=TimeoutError) as post:
            result, selected_by = agent.select(agent.ProviderAgent("ollama", "test"),
                                               {"candidates": [{"id": "data"}]}, Path(tmp),
                                               30, 1, "ranked", lambda raw: raw, wt.save)
            self.assertEqual(post.call_count, 2)
            self.assertEqual(selected_by, "ranked-fallback")
            self.assertEqual(result["action_id"], "data")

    def test_conditional_bmc_rejects_wrong_operands_or_successor(self):
        prop = wt.state.property_for("cg_rv64i_ctrl.cross_branch_opcode_taken.BEQ_x_taken")
        testcase = prop.testcase(0x80000100, 256)
        trace = (
            "3 0x80000000 (0x10000293) x5 0x100\n"
            "3 0x80000004 (0x10000393) x7 0x100\n"
            "3 0x80000008 (0x1e728c63)\n"
            "3 0x80000200 (0x00100e93)\n"
        )
        self.assertEqual(prop.replay(trace, testcase)["next_retired_pc"], "0x80000200")
        with self.assertRaisesRegex(ValueError, "wrong target"):
            prop.replay(trace.replace("0x80000200", "0x8000000c"), testcase)
        with self.assertRaisesRegex(ValueError, "differ from witness"):
            prop.replay(trace.replace("x7 0x100", "x7 0x101"), testcase)

    def test_unregistered_bmc_target(self):
        with self.assertRaisesRegex(ValueError, "UNSUPPORTED_BMC_TARGET"):
            wt.state.property_for("cg_pmp.unmapped")


if __name__ == "__main__":
    unittest.main()
