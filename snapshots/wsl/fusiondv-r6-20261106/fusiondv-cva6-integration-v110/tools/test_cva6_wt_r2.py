"""Regression tests for R2 campaign selection and live PMP negative controls."""
import json
import os
import re
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import cva6_agent as agents
import cva6_campaign_wt as wt


class SelectionTests(unittest.TestCase):
    def test_two_zero_delta_rounds_defer_backend_only_when_alternative_exists(self):
        args = SimpleNamespace(mode="campaign", goal="AUTO", top_k=3, llm_timeout=45,
                               agent_retries=0, agent_fallback="stop")
        scope = {"cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_max_in_range", "cg_rv64i_ctrl.cp.branch"}
        history = [dict(round=i, action=wt.SEQUENCE, gate="PASS_SCOPED",
                        observed_delta=[], validated_delta=[]) for i in (1, 2)]
        agent = agents.ProviderAgent("deterministic", "ranked-v1")
        with tempfile.TemporaryDirectory() as temp, patch.object(wt.generators, "preflight"):
            for i, (bins, rows, expected, deferred) in enumerate([
                (scope, history, wt.DATA, [wt.SEQUENCE]),
                (scope - {"cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_max_in_range"}, history, wt.SEQUENCE, []),
                (scope - {"cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_max_in_range"}, [], wt.SEQUENCE, []),
            ]):
                out = Path(temp) / str(i)
                out.mkdir()
                plan = wt.plan_round(out, args, bins, set(), set(), rows, "round1wt_3", agent)
                self.assertEqual(plan["decision"]["action_id"], expected)
                self.assertEqual(json.loads((out / "escalation.json").read_text())["deferred"], deferred)
        history[1]["validated_delta"] = ["cg_rv64i_ctrl.cp.branch"]
        sequence = next(c for c in wt.rank(scope, set(), set(), history) if c["id"] == wt.SEQUENCE)
        self.assertFalse(sequence["stalled"])

    def test_duplicate_json_keys_are_rejected(self):
        with self.assertRaisesRegex(ValueError, "Duplicate"):
            agents.parse_choice('{"action_id":"a","action_id":"b"}')


@unittest.skipUnless(os.environ.get("FUSIONDV_PMP_EVIDENCE"), "live PMP evidence required")
class LivePmpNegativeControls(unittest.TestCase):
    def evidence(self):
        root = Path(os.environ["FUSIONDV_PMP_EVIDENCE"])
        for suffix in ("R_allow_load", "W_allow_store"):
            run = root / f"pmp-{suffix}-r2" / "round1wt_1"
            gen = run / "generator"
            feedback = json.loads((run / "feedback.json").read_text())
            self.assertEqual(feedback["gate"], "PASS_SCOPED")
            self.assertTrue(feedback["state_replay"]["native_target_hit"])
            prop = wt.state.property_for(feedback["state_target"])
            yield prop, run, gen

    def test_corrupted_solver_signal_rejected(self):
        for prop, _, gen in self.evidence():
            bounds = json.loads((gen / "result.json").read_text())["bounds"]
            text = (gen / "witness.vcd").read_text()
            lo, hi = bounds["base_low"], bounds["base_high"]
            wt.state.check_witness(text, lo, hi, prop)
            ident = re.search(r"\$var \S+ 1 (\S+) allow_without_permissions \$end", text)[1]
            mutated, n = re.subn(r"(?m)^b0 " + re.escape(ident) + "$", f"b1 {ident}", text)
            self.assertGreater(n, 0)
            with self.assertRaisesRegex(ValueError, "permission inputs and output"):
                wt.state.check_witness(mutated, lo, hi, prop)

    def test_corrupted_retired_load_rejected(self):
        for prop, run, gen in self.evidence():
            trace = (run / "trace_rvfi_hart_00.dasm").read_text()
            testcase = json.loads((gen / "generated/testcase.json").read_text())
            prop.replay(trace, testcase)
            mutated, n = re.subn(r"(\(0x0002be03\) x\s*28 )0x[0-9a-f]+", r"\g<1>0x0", trace)
            self.assertGreater(n, 0)
            with self.assertRaisesRegex(ValueError, "load value mismatch"):
                prop.replay(mutated, testcase)


if __name__ == "__main__":
    unittest.main()
