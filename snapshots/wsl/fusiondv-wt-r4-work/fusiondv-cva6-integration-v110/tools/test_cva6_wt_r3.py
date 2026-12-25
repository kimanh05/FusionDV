"""WT R3 route regressions and negative controls using captured RTL evidence."""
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
from cva6_fp_cast_formal import FpCastMinWord
from cva6_pmp_formal import PmpTorLoadReserved
from cva6_wt_capabilities import data_candidate, sequence_candidate

FP = FpCastMinWord().target
TOR = PmpTorLoadReserved().target
SEQ = "cg_d_ext_conv.cp_d_conv_opcode.FCVT_S_D"


class Routes(unittest.TestCase):
    def test_invalid_fp_sampler_masks_and_trap_bin_are_not_candidates(self):
        for bin_id in (
            "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_just_below_min_or_above_max",
            "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_S_x_zero",
            "cg_d_ext_conv.cross_conv_opcode_boundary.FMV_X_D_x_zero",
            "cg_compressed.cp_c_ctrl_opcode.c_ebreak",
        ):
            self.assertFalse(data_candidate(bin_id))
            self.assertFalse(sequence_candidate(bin_id))
        self.assertTrue(data_candidate(FP))
        self.assertTrue(sequence_candidate(SEQ))
        self.assertFalse(data_candidate(SEQ))

    def test_matched_feedback_and_rejection_of_unsupported_choice(self):
        scope = {FP, TOR, SEQ}
        observed = {FP}
        validated = set()
        args = SimpleNamespace(mode="campaign", goal="AUTO", top_k=3, llm_timeout=45,
                               agent_retries=0, agent_fallback="stop")
        agent = agents.ProviderAgent("deterministic", "ranked-v1")
        feedback = [dict(round=i, action=action, gate="PASS_SCOPED",
                         observed_delta=[], validated_delta=[])
                    for i, action in enumerate((wt.SEQUENCE, wt.SEQUENCE, wt.DATA, wt.DATA), 1)]
        with tempfile.TemporaryDirectory() as temp, patch.object(wt.generators, "preflight"), \
                patch.object(wt.state, "preflight"):
            root = Path(temp)
            for i, (history, action, allowed) in enumerate((
                ([], wt.SEQUENCE, {wt.DATA, wt.SEQUENCE, wt.STATE}),
                (feedback[:2], wt.DATA, {wt.DATA, wt.STATE}),
                (feedback, wt.STATE, {wt.STATE}),
            )):
                out = root / str(i)
                out.mkdir()
                plan = wt.plan_round(out, args, scope, observed, validated, history, "round1wt_5", agent)
                context = json.loads((out / "selector_context.json").read_text())
                self.assertEqual(set(agents.schema(context)["properties"]["action_id"]["enum"]), allowed)
                self.assertEqual(plan["decision"]["action_id"], action)
                if action == wt.STATE:
                    self.assertEqual(plan["state_binding"]["target"], FP)
                self.assertNotIn(TOR, json.dumps(context["candidates"]))

            out = root / "invalid"
            out.mkdir()
            with patch.object(agents.ProviderAgent, "choose", return_value={
                "action_id": wt.SEQUENCE, "reason": "deferred candidate", "first_check": agents.FIRST_CHECK,
            }), self.assertRaises(agents.AgentUnavailable):
                wt.plan_round(out, args, scope, observed, validated, feedback, "round1wt_5", agent)


@unittest.skipUnless(os.environ.get("FUSIONDV_FP_CAST_EVIDENCE"), "captured FP cast replay required")
class FpCastNegativeControls(unittest.TestCase):
    def test_mutated_solver_result_and_rvfi_are_rejected(self):
        run = Path(os.environ["FUSIONDV_FP_CAST_EVIDENCE"])
        gen = run / "generator"
        prop = FpCastMinWord()
        tc = json.loads((gen / "generated/testcase.json").read_text())
        trace = (run / "trace_rvfi_hart_00.dasm").read_text()
        bounds = json.loads((gen / "result.json").read_text())["bounds"]
        witness = (gen / "witness.vcd").read_text()
        lo, hi = bounds["base_low"], bounds["base_high"]
        wt.state.check_witness(witness, lo, hi, prop)
        prop.replay(trace, tc)
        ident = re.search(r"\$var \S+ 64 (\S+) result \$end", witness)[1]
        bad, count = re.subn(r"(?m)^b[01]{64} " + re.escape(ident) + "$", f"b{'0'*64} {ident}", witness)
        self.assertGreater(count, 0)
        with self.assertRaisesRegex(ValueError, "FP cast witness"):
            wt.state.check_witness(bad, lo, hi, prop)
        bad, count = re.subn(r"(\(0xd2028053\) f\s*0 )0x[0-9a-f]+", r"\g<1>0x0", trace)
        self.assertEqual(count, 1)
        with self.assertRaisesRegex(ValueError, "FPR result mismatch"):
            prop.replay(bad, tc)


if __name__ == "__main__":
    unittest.main()
