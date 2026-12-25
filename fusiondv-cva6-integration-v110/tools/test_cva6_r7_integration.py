"""End-to-end checks on the real R7 DUT, Spike and campaign driver."""
import json
import os
import re
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

import cva6_campaign_wt as wt

R6_SIM = wt.CVA6 / "work-ver-wt/Variane_native_signature"
ZERO = "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_zero"
QNAN = "cg_f_ext_misc.cp_f32_special_class.qnan"
LINK = "ENTRY(_start)\nSECTIONS {\n  . = 0x80000000;\n  .text : { *(.text.init) *(.text*) }\n  . = ALIGN(0x1000);\n  .tohost : { *(.tohost) }\n}\n"
PROGRAM = """.option norvc
.section .text.init,"ax",@progbits
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
%s
 li t4, 1
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""


def hits(simulator, body, directory):
    directory.mkdir(parents=True)
    (directory / "logs/round1b").mkdir(parents=True)
    (directory / "program.S").write_text(PROGRAM % body)
    (directory / "link.ld").write_text(LINK)
    subprocess.run(["riscv64-unknown-elf-gcc", "-march=rv64imafd_zicsr", "-mabi=lp64", "-nostdlib", "-nostartfiles",
                    "-Wl,--no-relax", "-Wl,--build-id=none", "-T", "link.ld", "program.S", "-o", "program.elf"],
                   cwd=directory, check=True)
    symbols = subprocess.run(["riscv64-unknown-elf-nm", "program.elf"], cwd=directory, capture_output=True, text=True).stdout
    tohost = re.search(r"^([0-9a-f]+)\s+\w\s+tohost$", symbols, re.M)[1]
    subprocess.run([str(simulator), "--seed=20261028", "--max-cycles=30000", "+debug_disable=1",
                    str(directory / "program.elf"), f"+tohost_addr={tohost}", "+time_out=30000"],
                   cwd=directory, capture_output=True, check=True)
    return {b: row[1] for b, row in wt.native((directory / "logs/round1b/coverage_smoke.dat").read_bytes()).items()}


@unittest.skipUnless(wt.SIM.is_file() and R6_SIM.is_file() and shutil.which("riscv64-unknown-elf-gcc"), "DUT missing")
class SamplerRegression(unittest.TestCase):
    UNBOXED = " fmv.d.x ft0, zero\n fcvt.w.s a0, ft0\n"
    BOXED = " fmv.w.x ft0, zero\n fcvt.w.s a0, ft0\n"

    def test_unboxed_zero_was_a_false_hit_and_no_longer_is(self):
        with tempfile.TemporaryDirectory() as temp:
            old = hits(R6_SIM, self.UNBOXED, Path(temp) / "r6")
            new = hits(wt.SIM, self.UNBOXED, Path(temp) / "r7")
        self.assertGreater(old[ZERO], 0, "the R6 sampler reports the false hit")
        self.assertEqual(new[ZERO], 0, "the R7 sampler must not")

    def test_boxed_zero_still_hits(self):
        with tempfile.TemporaryDirectory() as temp:
            self.assertGreater(hits(wt.SIM, self.BOXED, Path(temp) / "r7")[ZERO], 0)

    def test_unboxed_operand_now_counts_as_qnan(self):
        body = " fmv.d.x ft0, zero\n fmv.d.x ft1, zero\n feq.s a0, ft0, ft1\n"
        with tempfile.TemporaryDirectory() as temp:
            old = hits(R6_SIM, body, Path(temp) / "r6")
            new = hits(wt.SIM, body, Path(temp) / "r7")
        self.assertEqual(old.get(QNAN, 0), 0)
        self.assertGreater(new[QNAN], 0)

    def test_native_keys_are_unchanged(self):
        with tempfile.TemporaryDirectory() as temp:
            keys = {b: row[0] for b, row in wt.native(_run_cov(self, Path(temp))).items()}
        self.assertEqual(keys, wt.checkpoint(False)[0])


def _run_cov(case, directory):
    hits(wt.SIM, case.BOXED, directory / "r7")
    return (directory / "r7/logs/round1b/coverage_smoke.dat").read_bytes()


@unittest.skipUnless(wt.SIM.is_file() and shutil.which("riscv64-unknown-elf-gcc"), "DUT missing")
class CampaignRegression(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        cls.out = Path(cls.temp.name) / "arm"
        cls.flags = ["--post-r3", "--wt-evidence", str(wt.RELEASE / "wt_evidence.json"), "--rounds", "1", "--plateau", "0",
                     "--timeout", "90", "--seconds", "300", "--provider", "deterministic"]
        cls.run_cli(cls.out)

    @classmethod
    def tearDownClass(cls):
        cls.temp.cleanup()

    @classmethod
    def run_cli(cls, out, *extra):
        env = {**os.environ, "PYTHONDONTWRITEBYTECODE": "1"}
        return subprocess.run(["python3", str(Path(wt.__file__)), "campaign", *cls.flags, "--out", str(out), *extra],
                              capture_output=True, text=True, env=env, timeout=240)

    def test_round_records_per_class_oracle_and_credit(self):
        row = json.loads((self.out / "round1wt_1/feedback.json").read_text())
        self.assertEqual(row["gate"], "PASS_SCOPED")
        self.assertEqual(row["gate_blockers"], [])
        self.assertEqual(row["oracle"]["FFLAGS"]["status"], "PASS")
        self.assertEqual(row["validated_delta"], ["cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S"])
        stored = json.loads((self.out / "round1wt_1/native_bins.json").read_text())
        self.assertGreater(stored["counts"]["cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S"], 0)

    def test_resume_recomputes_the_gate_from_traces(self):
        copy = Path(self.temp.name) / "ok"
        shutil.copytree(self.out, copy)
        done = self.run_cli(copy, "--resume")
        self.assertEqual(done.returncode, 0, done.stderr[-400:])

    def test_forged_feedback_is_rejected_on_resume(self):
        copy = Path(self.temp.name) / "forged"
        shutil.copytree(self.out, copy)
        feedback = copy / "round1wt_1/feedback.json"
        row = json.loads(feedback.read_text())
        row["gate"] = "WITHHELD"
        feedback.write_text(json.dumps(row))
        done = self.run_cli(copy, "--resume")
        self.assertNotEqual(done.returncode, 0)
        self.assertIn("Resume gate differs from stored traces", done.stderr)

    def test_tampered_trace_is_rejected_on_resume(self):
        copy = Path(self.temp.name) / "trace"
        shutil.copytree(self.out, copy)
        with (copy / "round1wt_1/spike.log").open("a") as log:
            log.write("\n")
        done = self.run_cli(copy, "--resume")
        self.assertIn("Resume evidence mismatch", done.stderr)


class CheckpointTests(unittest.TestCase):
    def test_r6_checkpoint_is_loadable_and_exact(self):
        import cva6_hole_analysis as analysis
        _, scope, observed, validated = analysis.baseline_r6()
        self.assertEqual((len(scope), len(observed), len(validated)), (2020, 1664, 1623))
        self.assertIn("cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S", validated)
        self.assertEqual(len(analysis.baseline()[3]), 1621, "the R3 baseline must stay untouched")

    def test_r7_start_plans_over_indexed_holes_and_keeps_pending_open(self):
        import cva6_hole_analysis as analysis
        _, scope, _, validated = analysis.baseline_r7()
        pending = scope - validated - set(analysis.inventory())
        self.assertTrue(pending, "audited-pending bins outside the R3 inventory exist")
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp) / "arm"
            env = {**os.environ, "PYTHONDONTWRITEBYTECODE": "1"}
            done = subprocess.run(["python3", str(Path(wt.__file__)), "campaign", "--post-r7", "--wt-evidence",
                                   str(wt.RELEASE / "wt_evidence.json"), "--rounds", "1", "--plateau", "0", "--timeout",
                                   "90", "--seconds", "300", "--provider", "deterministic", "--out", str(out)],
                                  capture_output=True, text=True, env=env, timeout=240)
            summary = json.loads((out / "summary.json").read_text())
            context = json.loads((out / "round1wt_1/selector_context.json").read_text())
        self.assertEqual(summary["scope"], "WT_R7_AUDITED")
        self.assertEqual(summary["baseline"], [1664, len(validated)])
        self.assertNotEqual(summary["rounds"][0]["status"], "FAILED", summary["rounds"][0].get("error"))
        self.assertEqual(context["checkpoint"], "WT_R7_AUDITED")
        self.assertEqual(context["open_without_plan_evidence"], len(pending))
        self.assertFalse(set(context["targets"]) & pending)
        excluded = set(analysis.r7_exclusions())
        self.assertEqual(summary["denominator"], 1935)
        self.assertEqual(context["coverage"]["total"], 1935)
        self.assertFalse(set(context["targets"]) & excluded, "excluded bins must never be offered")
        import cva6_wt_planner as planner
        record, digest = planner.load_knowledge()
        self.assertEqual(context["dut_knowledge"]["sha256"], digest)
        for key, target in context["targets"].items():
            self.assertEqual(target["known_issues"], planner.known_issues(record, key))
        sent = planner.model_packet(context)
        self.assertIn("dut_knowledge", sent)
        self.assertLessEqual(len(json.dumps(sent, ensure_ascii=False, separators=(",", ":")).encode()), 16500)

    def test_r6_start_cannot_reclaim_r6_bins(self):
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp) / "arm"
            env = {**os.environ, "PYTHONDONTWRITEBYTECODE": "1"}
            subprocess.run(["python3", str(Path(wt.__file__)), "campaign", "--post-r6", "--wt-evidence",
                            str(wt.RELEASE / "wt_evidence.json"), "--rounds", "1", "--plateau", "0", "--timeout", "90",
                            "--seconds", "300", "--provider", "deterministic", "--out", str(out)],
                           capture_output=True, text=True, env=env, timeout=240)
            summary = json.loads((out / "summary.json").read_text())
        self.assertEqual(summary["scope"], "WT_R6_FINAL")
        self.assertEqual(summary["baseline"], [1664, 1623])
        self.assertEqual(summary["validated_delta_total"], 0)


class ScopeR7Tests(unittest.TestCase):
    """The R7 scope removes only bins proven IGNORE or N/A; R6 numbers stay as released."""

    def test_r7_scope_counts_and_r6_unchanged(self):
        import cva6_hole_analysis as analysis
        _, scope6, obs6, val6 = analysis.baseline_r6()
        self.assertEqual((len(scope6), len(obs6), len(val6)), (2020, 1664, 1623))
        _, scope, obs, val = analysis.baseline_r7()
        excluded = set(analysis.r7_exclusions())
        self.assertEqual(len(excluded), 85)
        self.assertEqual((len(scope), len(obs), len(val)), (1935, 1664, 1539))
        self.assertEqual(scope, scope6 - excluded)
        self.assertFalse(excluded & (obs6 | val6), "no excluded bin was observed or validated")

    def test_excluded_bins_come_from_the_99_with_a_proven_category(self):
        import cva6_hole_analysis as analysis
        record = json.loads(analysis.R7_SCOPE.read_text())
        notes = json.loads((wt.ROOT.parent / "r7/provenance/oracle_classes_notes.json").read_text())
        ignored = set(notes["source_ignored_policy_included"]["bins"])
        self.assertEqual(len(ignored), 99)
        excluded, review = set(record["excluded"]), set(record["kept_for_review"])
        self.assertEqual(excluded | review, ignored)
        self.assertFalse(excluded & review)
        self.assertEqual(set(record["excludable_categories"]), {"CONFIRMED_IGNORE", "CONFIRMED_NA"})
        for name, row in record["excluded"].items():
            self.assertIn(row["category"], record["excludable_categories"], name)
            self.assertTrue(row["reason"] and row["evidence"], name)
        for name, row in record["kept_for_review"].items():
            self.assertNotIn(row["category"], record["excludable_categories"], name)

    def test_scope_with_an_unproven_category_is_rejected(self):
        import cva6_hole_analysis as analysis
        record = json.loads(analysis.R7_SCOPE.read_text())
        name = next(iter(record["excluded"]))
        record["excluded"][name]["category"] = "PENDING_REVIEW"
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "scope.json"
            path.write_text(json.dumps(record))
            saved, analysis.R7_SCOPE = analysis.R7_SCOPE, path
            try:
                with self.assertRaises(ValueError):
                    analysis.baseline_r7()
            finally:
                analysis.R7_SCOPE = saved

    def test_excluded_bin_cannot_gain_credit(self):
        import cva6_hole_analysis as analysis
        _, scope, obs, val = analysis.baseline_r7()
        name = next(iter(analysis.r7_exclusions()))
        new_obs, new_val, _ = wt.credit_bins(scope, set(obs), set(val), {name: 1}, True, {})
        self.assertEqual((new_obs, new_val), ([], []))


class KnowledgeTests(unittest.TestCase):
    def test_knowledge_matches_its_sources_and_labels_status(self):
        import hashlib
        import cva6_wt_planner as planner
        record, _ = planner.load_knowledge()
        root = wt.ROOT.parent
        for name, source in record["sources"].items():
            self.assertEqual(hashlib.sha256((root / source["path"]).read_bytes()).hexdigest(), source["sha256"],
                             f"{name} changed; rebuild with r7/knowledge/build_agent_knowledge.py")
        issues = {row["id"]: row for row in json.loads((root / "r7/knowledge/known_issues.json").read_text())["entries"]}
        for rule in record["rules"]:
            self.assertEqual(issues[rule["id"]]["status"], "VERIFIED", rule["id"])
        statuses = {"VERIFIED", "DOCUMENTED_ONLY", "UNVERIFIED"}
        for row in record["issues"]:
            self.assertIn(row["status"], statuses)
            source = issues.get(row["id"].split(":")[0])
            self.assertIsNotNone(source, row["id"])
            if source["status"] != "VERIFIED":
                self.assertNotEqual(row["status"], "VERIFIED", "an unverified source must not become a fact")

    def test_target_known_issues_keep_status(self):
        import cva6_wt_planner as planner
        record, _ = planner.load_knowledge()
        found = planner.known_issues(record, "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_min_in_range")
        self.assertTrue(found["KI-FCVT-NV"].startswith("VERIFIED: "))
        self.assertTrue(found["SN-FCVT-REACH:reachable_candidate"].startswith("UNVERIFIED"))
        found = planner.known_issues(record, "cg_extra_isa.cp_zbb_opcode.ZEXT_H")
        self.assertIn("KI-ZEXTH", found)


if __name__ == "__main__":
    unittest.main()
