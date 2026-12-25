"""The agent's stimulus must reach the ELF, and a wrong stimulus must not earn credit."""
import json
import os
import shutil
import subprocess
import sys
import tempfile
import types
import unittest
from pathlib import Path

import cva6_campaign_wt as wt
import cva6_execution_runner_v114 as runner
import cva6_generators_v116 as generators
import cva6_wt_directed_fp as directed
import cva6_wt_planner as planner

sys.path.insert(0, str(wt.RELEASE / "evidence/r6"))
from r6_replay_identity import load_image_sha256  # noqa: E402

UINT_MAX = "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range"
S_MIN = "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_min_in_range"


def plan(operand, rm="RNE", frm="RNE", instruction="fcvt.s.wu", boxed=True):
    return dict(instruction=instruction, cases=[dict(operand=operand, boxed=boxed, rm=rm, frm=frm)])


def build(root, target, stimulus):
    directory = Path(root)
    directory.mkdir(parents=True)
    elf, tohost = directed.generate(directory, target, 30, runner, generators, wt.save, stimulus)
    disassembly = subprocess.run(["riscv64-unknown-elf-objdump", "-d", str(elf)], capture_output=True, text=True).stdout
    return load_image_sha256(elf), disassembly, directory


@unittest.skipUnless(shutil.which("riscv64-unknown-elf-gcc"), "RISC-V GCC missing")
class ElfTests(unittest.TestCase):
    def test_operand_changes_the_elf(self):
        with tempfile.TemporaryDirectory() as temp:
            first = build(f"{temp}/a", UINT_MAX, plan("0xffffffff"))
            second = build(f"{temp}/b", UINT_MAX, plan("0xfffffffe"))
        self.assertNotEqual(first[0], second[0])

    def test_rounding_mode_changes_the_encoded_instruction(self):
        with tempfile.TemporaryDirectory() as temp:
            rdn = build(f"{temp}/a", UINT_MAX, plan("0xffffffff", rm="RDN"))
            dyn = build(f"{temp}/b", UINT_MAX, plan("0xffffffff", rm="DYN", frm="RUP"))
        self.assertRegex(rdn[1], r"fcvt\.s\.wu\s+fa4,a7,rdn")
        self.assertNotEqual(rdn[0], dyn[0])

    def test_frm_setup_comes_from_the_stimulus(self):
        with tempfile.TemporaryDirectory() as temp:
            low = build(f"{temp}/a", UINT_MAX, plan("0xffffffff", rm="DYN", frm="RUP"))
            high = build(f"{temp}/b", UINT_MAX, plan("0xffffffff", rm="DYN", frm="RDN"))
        self.assertNotEqual(low[0], high[0])
        table = directed.stimulus_assembly(directed.validate_stimulus(UINT_MAX, plan("0xffffffff", rm="DYN", frm="RUP")))[1]
        self.assertEqual(table[0]["expected_result"], "0xffffffff4f800000")

    def test_boxing_choice_changes_the_move_instruction(self):
        with tempfile.TemporaryDirectory() as temp:
            boxed = build(f"{temp}/a", S_MIN, plan("0xcf000000", instruction="fcvt.w.s"))
            raw = build(f"{temp}/b", S_MIN, plan("0xcf000000", instruction="fcvt.w.s", boxed=False))
        self.assertIn("fmv.w.x", boxed[1])
        self.assertIn("fmv.d.x", raw[1])

    def test_identical_stimulus_gives_identical_image(self):
        with tempfile.TemporaryDirectory() as temp:
            first = build(f"{temp}/a", UINT_MAX, plan("0xffffffff"))
            second = build(f"{temp}/b", UINT_MAX, plan("0xffffffff"))
        self.assertEqual(first[0], second[0])

    def test_pinned_target_uses_its_fixed_program(self):
        key = "cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S"
        with tempfile.TemporaryDirectory() as temp:
            image = build(f"{temp}/a", key, None)
        self.assertNotRegex(image[1].split("Disassembly of section", 1)[1], r"[\s,(]a7\b")


class ValidationTests(unittest.TestCase):
    def test_wrong_instruction_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "must use fcvt.s.wu"):
            directed.validate_stimulus(UINT_MAX, plan("0xffffffff", instruction="fcvt.s.w"))

    def test_shell_like_operand_is_rejected(self):
        with self.assertRaises(ValueError):
            directed.validate_stimulus(UINT_MAX, plan("0xffffffff\n ecall"))
        with self.assertRaises(ValueError):
            directed.validate_stimulus(UINT_MAX, plan("0x1ffffffffffffffff"))

    def test_case_count_is_bounded(self):
        with self.assertRaises(ValueError):
            directed.validate_stimulus(UINT_MAX, dict(instruction="fcvt.s.wu", cases=[]))
        with self.assertRaises(ValueError):
            directed.validate_stimulus(UINT_MAX, dict(instruction="fcvt.s.wu",
                                                      cases=plan("0x1")["cases"] * (directed.MAX_CASES + 1)))

    def test_extra_fields_cannot_smuggle_expected_results(self):
        stimulus = plan("0xffffffff")
        stimulus["cases"][0]["expected_result"] = "0x0"
        with self.assertRaises(ValueError):
            directed.validate_stimulus(UINT_MAX, stimulus)

    def test_expected_value_does_not_come_from_the_agent(self):
        table = directed.stimulus_assembly(directed.validate_stimulus(UINT_MAX, plan("0xffffffff", rm="RTZ")))[1]
        self.assertEqual((table[0]["expected_result"], table[0]["expected_flags"]), ("0xffffffff4f7fffff", 1))

    def test_opcode_bins_do_not_accept_stimulus(self):
        self.assertIsNone(directed.stimulus_spec("cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S"))
        self.assertIsNone(directed.stimulus_spec("cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_S_D_x_zero"))

    def plan_fields(self, key, **extra):
        return {"target_id": key, "status": "EXECUTABLE", "backend": "DirectedFP", "oracle": planner.ORACLE,
                "constraints": [], "citations": [key], "stimulus_plan": None, "interpretation": "i", "strategy": "s",
                "stimulus": "t", "expected_hit": "e", "tradeoff": "o", **extra}

    def context(self, key, binding):
        return dict(targets={key: dict(binding=binding, rtl=None, links={})}, history={key: []})

    def test_agent_binding_requires_a_plan(self):
        context = self.context(UINT_MAX, dict(backend="DirectedFP", agent_stimulus=directed.stimulus_spec(UINT_MAX)))
        with self.assertRaises(ValueError):
            planner.validate(self.plan_fields(UINT_MAX), context)
        accepted = planner.validate(self.plan_fields(UINT_MAX, stimulus_plan=plan("0xffffffff")), context)
        self.assertEqual(accepted["stimulus_plan"]["instruction"], "fcvt.s.wu")

    def test_fixed_binding_rejects_a_plan(self):
        key = "cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S"
        context = self.context(key, dict(backend="DirectedFP"))
        with self.assertRaisesRegex(ValueError, "fixed controls"):
            planner.validate(self.plan_fields(key, stimulus_plan=plan("0x1")), context)

    def test_agent_may_decline_an_unreachable_target(self):
        context = self.context(UINT_MAX, dict(backend="DirectedFP", agent_stimulus=directed.stimulus_spec(UINT_MAX)))
        declined = planner.validate(self.plan_fields(UINT_MAX, status="BLOCKED_NEEDS_EXTENSION", backend="UNBOUND"), context)
        self.assertEqual(declined["status"], "BLOCKED_NEEDS_EXTENSION")

    def test_control_arm_stimulus_is_fixed(self):
        self.assertEqual(directed.default_stimulus(UINT_MAX)["cases"][0]["operand"], "0x1")


class ConversionCoverage(unittest.TestCase):
    def test_every_conversion_assembles_in_every_rounding_mode(self):
        pairs = [(f"FCVT_{d}_{s}", d, s) for d in ("S", "D") for s in directed.INT_KINDS]
        pairs += [(f"FCVT_{d}_{s}", d, s) for d in directed.INT_KINDS for s in ("S", "D")]
        with tempfile.TemporaryDirectory() as temp:
            for index, (name, dst, src) in enumerate(pairs):
                group = "f" if "S" in (dst, src) else "d"
                target = f"cg_{group}_ext_conv.cross_conv_opcode_boundary.{name}_x_zero"
                cases = [dict(operand="0x0", boxed=True, rm=rm, frm="RDN") for rm in directed.ROUNDING]
                stimulus = dict(instruction=directed.stimulus_spec(target)["instruction"], cases=cases[:directed.MAX_CASES])
                build(f"{temp}/{index}", target, stimulus)

    def test_boxed_flag_is_ignored_for_integer_sources(self):
        canonical = directed.validate_stimulus(UINT_MAX, plan("0xffffffff", boxed=False))
        self.assertTrue(canonical["cases"][0]["boxed"])


class Scripted:
    """An agent whose stimulus is scripted, so the test exercises only the execution path."""

    def __init__(self, stimulus):
        self.stimulus = stimulus

    def choose(self, context, out, stem, timeout, metrics):
        metrics.update(provider="scripted")
        target = next(key for key, item in context["targets"].items()
                      if (item["binding"] or {}).get("agent_stimulus") and key == UINT_MAX)
        item = context["targets"][target]
        citations = [target, item["rtl"], *(i for cov, row in item["links"].items() for i in (cov, *row["linked"])),
                     *(row["run_id"] for row in context["history"][target])]
        return dict(target_id=target, status="EXECUTABLE", backend="DirectedFP", oracle=planner.ORACLE, constraints=[],
                    citations=list(dict.fromkeys(citations)), stimulus_plan=self.stimulus, interpretation="i",
                    strategy="s", stimulus="t", expected_hit="e", tradeoff="o")


@unittest.skipUnless(wt.SIM.is_file() and shutil.which("riscv64-unknown-elf-gcc"), "DUT missing")
class EndToEnd(unittest.TestCase):
    def run_arm(self, stimulus, out):
        args = types.SimpleNamespace(
            mode="campaign", out=out, resume=False, post_r3=True, post_r6=True, post_r2=False, rounds=1, plateau=0,
            timeout=90, seconds=300, max_cycles=30000, llm_timeout=60, agent_retries=0, agent_fallback="stop",
            provider="scripted", model="scripted", ollama_url="", agent_effort="high", top_k=8, goal="AUTO",
            wt_evidence=str(wt.RELEASE / "wt_evidence.json"), state_target=wt.TARGET,
            wt_evidence_sha256=wt.sha(wt.RELEASE / "wt_evidence.json"), conventional=None)
        return wt.trial(args, out, agent=Scripted(stimulus))

    def test_right_operand_hits_and_validates(self):
        with tempfile.TemporaryDirectory() as temp:
            summary = self.run_arm(plan("0xffffffff"), Path(temp) / "arm")
        row = summary["rounds"][0]
        self.assertEqual((row["gate"], row["validated_delta"]), ("PASS_SCOPED", [UINT_MAX]))
        self.assertEqual(summary["final"], [1664, 1624])

    def test_wrong_operand_earns_nothing_for_the_target(self):
        with tempfile.TemporaryDirectory() as temp:
            summary = self.run_arm(plan("0xfffffffe"), Path(temp) / "arm")
        row = summary["rounds"][0]
        self.assertEqual(row["gate"], "WITHHELD")
        self.assertIn("TARGET_NOT_HIT", row["gate_blockers"])
        self.assertEqual(row["validated_delta"], [])


if __name__ == "__main__":
    unittest.main()
