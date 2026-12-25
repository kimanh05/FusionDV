#!/usr/bin/env python3
"""Tests for FusionDV multi-backend orchestration: the planner's decision must reach the backend.

Unit tests check the registry and validation. Integration tests run the real DRVFuzz, Cascade and
BMC proxy generators, and one orchestrated campaign on the pinned WT DUT with a scripted planner.
"""
import json
import random
import tempfile
import tomllib
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest import mock

import fusiondv_backends as fb
import fusiondv_orchestrate as orch


class Registry(unittest.TestCase):
    def setUp(self):
        self.reg, _ = fb.load_registry()

    def test_unsupported_knobs_are_rejected(self):
        for backend, knobs in ((fb.DRVFUZZ, dict(seed=3)), (fb.DRVFUZZ, dict(opcode_weights={"fdiv.s": 1})),
                               (fb.CASCADE, dict(authorize_privileges=True)), (fb.CASCADE, dict(randseed=5)),
                               (fb.CASCADE, dict(operand_values=[1])), (fb.BMC, dict(depth=10))):
            with self.subTest(backend=backend, knobs=knobs), self.assertRaises(fb.KnobError):
                fb.validate_knobs(backend, knobs, self.reg, ["t"])

    def test_ranges_and_profile_limit(self):
        with self.assertRaises(fb.KnobError):
            fb.validate_knobs(fb.DRVFUZZ, dict(profile="GENERAL", insts_per_extension=40), self.reg)
        fb.validate_knobs(fb.DRVFUZZ, dict(profile="FP_CONVERSIONS", insts_per_extension=90), self.reg)
        with self.assertRaises(fb.KnobError):
            fb.validate_knobs(fb.DRVFUZZ, dict(sdmodel=False, sdmodel_probability=0.3), self.reg)
        with self.assertRaises(fb.KnobError):
            fb.validate_knobs(fb.CASCADE, dict(nmax_bbs=0), self.reg)
        with self.assertRaises(fb.KnobError):
            fb.validate_knobs(fb.BMC, dict(target="cg_x.y"), self.reg, ["cg_a.b"])

    def test_fp_profile_rejects_csr_groups_and_defaults_keep_base(self):
        with self.assertRaises(fb.KnobError):
            fb.validate_knobs(fb.DRVFUZZ, dict(profile="FP_CONVERSIONS", csr_groups=["machine"]), self.reg)
        knobs, _ = fb.resolve_knobs(fb.DRVFUZZ, {}, random.Random(0))
        base = Path(fb.drvfuzz_profile("GENERAL")["config"]).read_text()
        self.assertEqual(tomllib.loads(fb.drvfuzz_toml(base, knobs)), tomllib.loads(base))

    def test_normalized_knobs_reach_cascade_env(self):
        decision = orch.validate_decision(dict(action="RUN", backend="CASCADE", knobs=dict(max_num_instructions=0),
                                               attempts=1, focus_groups=[], no_backend=[], rationale="x"), self.reg, [])
        knobs, _ = fb.resolve_knobs(fb.CASCADE, decision["knobs"], random.Random(0))
        with tempfile.TemporaryDirectory() as td:
            with mock.patch.object(fb, "cascade_profile", return_value=dict(root="/r", python="/p", spike="/s/spike")):
                _, _, env, _ = fb.cascade_command(Path(td), knobs, 5)
        self.assertEqual(env["FUSIONDV_CASCADE_MAX_INSTRUCTIONS"], "")
        capped, _ = fb.resolve_knobs(fb.CASCADE, dict(max_num_instructions=300), random.Random(0))
        self.assertIsNone(capped["nmax_bbs"])  # upstream semantics: the instruction cap binds

    def test_seed_schedule_ignores_planner_text(self):
        a = fb.seed_for(7, fb.CASCADE, 3)
        self.assertEqual(a, fb.seed_for(7, fb.CASCADE, 3))
        self.assertNotEqual(a, fb.seed_for(8, fb.CASCADE, 3))
        self.assertNotEqual(a, fb.seed_for(7, fb.CASCADE, 4))
        # Cascade defaults are drawn from the same schedule, never from a plan hash.
        k1, _ = fb.resolve_knobs(fb.CASCADE, {}, fb.rng_for(7, fb.CASCADE, 3))
        k2, _ = fb.resolve_knobs(fb.CASCADE, {}, fb.rng_for(7, fb.CASCADE, 3))
        self.assertEqual(k1, k2)
        self.assertFalse(k1["authorize_privileges"])
        self.assertTrue(20 <= k1["nmax_bbs"] < 100 and (1 << 15) <= k1["memsize"] < (1 << 20))


class DrvFuzzReachesTool(unittest.TestCase):
    def test_knobs_change_argv_toml_and_tool_echo(self):
        reg, _ = fb.load_registry()
        with tempfile.TemporaryDirectory() as td:
            runs = {}
            for name, knobs in (("a", dict(profile="GENERAL", sdmodel=True, sdmodel_probability=0.2, insts_per_extension=12,
                                            csr_groups=["machine"])),
                                ("b", dict(profile="FP_CONVERSIONS", sdmodel=True, sdmodel_probability=0.9,
                                           insts_per_extension=30))):
                full, _ = fb.resolve_knobs(fb.DRVFUZZ, fb.validate_knobs(fb.DRVFUZZ, knobs, reg), random.Random(0))
                runs[name] = (full, fb.generate(fb.DRVFUZZ, Path(td) / name, full, 1, "t", 60))
            (ka, ra), (kb, rb) = runs["a"], runs["b"]
            self.assertNotEqual(ra["applied"]["argv"][0], rb["applied"]["argv"][0])  # different pinned binaries
            self.assertIn("0.2", ra["applied"]["argv"])
            self.assertIn("0.9", rb["applied"]["argv"])
            toml = tomllib.loads((Path(td) / "a/drvfuzz_config.toml").read_text())["testcase_config"]
            self.assertEqual(toml["extension_inst_scaling"], dict(multiplier=1.0, min_insts=12, max_insts=12))
            for knobs, run in ((ka, ra), (kb, rb)):
                echo = run["applied"]["tool_echo"]  # DRVFuzz's own record of the config it used
                self.assertEqual(echo["data_sensitive_probability"], knobs["sdmodel_probability"])
                self.assertEqual(echo["extension_inst_scaling"]["max_insts"], knobs["insts_per_extension"])
                self.assertEqual(echo["csr_groups"], knobs["csr_groups"] or ["floating"])  # None keeps the FP base
                self.assertEqual(echo["fp_conversions_only"], knobs["profile"] == "FP_CONVERSIONS")


class CascadeReachesTool(unittest.TestCase):
    def test_descriptor_reaches_upstream_generator(self):
        reg, _ = fb.load_registry()
        with tempfile.TemporaryDirectory() as td:
            seen = {}
            for bbs in (3, 12):
                knobs, _ = fb.resolve_knobs(fb.CASCADE, fb.validate_knobs(fb.CASCADE, dict(nmax_bbs=bbs, memsize=65536), reg),
                                            random.Random(0))
                result = fb.generate(fb.CASCADE, Path(td) / str(bbs), knobs, fb.seed_for(1, fb.CASCADE, 0), "t", 170)
                echo = result["applied"]["tool_echo"]
                self.assertEqual(result["applied"]["env"]["FUSIONDV_CASCADE_NMAX_BBS"], str(bbs))
                self.assertEqual(echo["basic_block_limit"], bbs)
                self.assertEqual(echo["memory_size"], 65536)
                self.assertLessEqual(echo["generated_basic_blocks"], bbs)
                seen[bbs] = echo["generated_instructions"]
            self.assertGreater(seen[12], seen[3])


class BmcProxy(unittest.TestCase):
    def test_availability_per_checkpoint(self):
        _, scope, _, r7_val, _ = orch.load_checkpoint("R7")
        targets, rejected = fb.bmc_available(scope - r7_val)
        self.assertEqual(targets, [])
        self.assertTrue(all(rejected.values()))
        _, scope, e0_obs, e0_val, meta = orch.load_checkpoint("E0")
        self.assertEqual(meta["counts"], [1935, 812, 621])
        targets, _ = fb.bmc_available(scope - e0_val)
        self.assertEqual(sorted(targets), sorted([
            "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_min_in_range",
            "cg_pmp.cp_pmp_permission_scenario.R_allow_load", "cg_pmp.cp_pmp_permission_scenario.W_allow_store"]))

    def test_target_selects_property_and_plan_has_no_planner_text(self):
        target = "cg_pmp.cp_pmp_permission_scenario.R_allow_load"
        with tempfile.TemporaryDirectory() as td:
            result = fb.generate(fb.BMC, Path(td) / "gen", dict(target=target), 5, "r1a1", 60)
            plan = json.loads((Path(td) / "bmc_plan.json").read_text())
            self.assertEqual(result["applied"]["target"], target)
            self.assertEqual(plan["state_binding"]["target"], target)
            self.assertEqual(set(plan), {"decision", "candidates", "state_binding", "requested_goal", "resume_binding",
                                         "benchmark_seed"})


class Routing(unittest.TestCase):
    def test_routes_follow_capabilities(self):
        reg, _ = fb.load_registry()
        keys, scope, obs, val, _ = orch.load_checkpoint("E0")
        table, _ = orch.wt.oracle_tables()
        blocked, _ = orch.known_issue_bins(scope)
        import cva6_hole_analysis as analysis
        routes = orch.route(scope - val, reg, table, blocked, set(), analysis.inventory())
        fence_t = [r for b, r in routes.items() if b.startswith("cg_fence_t.")]
        self.assertTrue(fence_t and all(not r["options"] for r in fence_t))
        for b, r in routes.items():
            if b in blocked:
                self.assertEqual(r["options"], [])
                self.assertTrue(r["reason"].startswith("KNOWN_RTL_ISSUE"))
            if "FDIV" in b or "FSQRT" in b:
                self.assertFalse(any(o.startswith("CASCADE") for o in r["options"]), b)
            if "mcountinhibit" in b or ".AMO" in b or "page_fault" in b:
                self.assertFalse(any(o.startswith("DRVFUZZ") for o in r["options"]), b)
            if any(o == "DRVFUZZ:FP_CONVERSIONS" for o in r["options"]):
                self.assertRegex(b, r"_conv\.")


class Signatures(unittest.TestCase):
    def test_known_issue_mapping_and_derived(self):
        with tempfile.TemporaryDirectory() as td:
            out = Path(td)
            (out / "spike.log").write_text("core   0: 0x0000000080000010 (0x00000073) ecall\n"
                                           "core   0: 0x0000000080000020 (0x1ac7f7d3) fdiv.s  fa5, fa5, fa2\n"
                                           "core   0: 0x0000000080000024 (0x00f12023) sw      a5, 0(sp)\n")
            result = dict(dut_completed=True, spike_status="EXITED", spike_returncode=0,
                          deviation=dict(deviation_ids=["DEV_074_ECALL_TVAL"]),
                          oracle=dict(
                              TRAP_TVAL=dict(status="FAIL", first_mismatch=dict(event=0, cause=11, epc="0x80000010")),
                              FPR_RESULT=dict(status="FAIL", first_mismatch=dict(index=4, pc="0x80000020")),
                              STORE_MEM=dict(status="FAIL", first_mismatch=dict(index=5, pc="0x80000024"))))
            sigs = {s["sig"]: s for s in orch.signatures(out, fb.DRVFUZZ, result, None)}
            self.assertEqual(sigs["DEVIATION:DEV_074_ECALL_TVAL"]["ki"], "KI-074")
            self.assertEqual(sigs["TRAP_TVAL:cause11"]["ki"], "KI-074")
            self.assertEqual(sigs["FPR_RESULT:fdiv.s"]["category"], "RTL_CANDIDATE")
            self.assertEqual(sigs["STORE_MEM:sw"]["category"], "DERIVED")


class HybridRule(unittest.TestCase):
    """Trigger and backoff of the Hybrid planner, without the DUT."""

    def attempt(self, gain):
        return dict(new_validated=["b"] * gain, new_observed=[], seconds=2.0)

    def test_plateau_trigger_backoff_and_reset(self):
        hybrid = orch.HybridPlanner(3, claude=None, plateau=3, cooldown=2, cooldown_max=8)
        ctx = dict(bmc_targets=[])
        self.assertEqual(hybrid.decide(ctx)["hybrid_source"], "UCB")
        for gain in (1, 0, 0):
            self.assertFalse(hybrid.triggered())
            hybrid.observe(self.attempt(gain))
        self.assertFalse(hybrid.triggered())  # two testcases without gain < plateau 3
        hybrid.observe(self.attempt(0))
        self.assertTrue(hybrid.triggered())
        run = dict(action="RUN", backend="CASCADE", knobs=dict(nmax_bbs=7), attempts=2)
        first = hybrid.adopt(run)
        self.assertEqual((first["hybrid_source"], first["ucb_arm"]), ("CLAUDE", "CLAUDE#1:CASCADE"))
        self.assertEqual(hybrid.cooldown, 2)  # first call: no backoff yet
        self.assertFalse(hybrid.triggered())  # batch in progress
        for _ in range(2):
            hybrid.observe(self.attempt(0))
        self.assertTrue(hybrid.ucb.n["CLAUDE#1:CASCADE"] > 0)  # the batch was credited to the agent's arm
        self.assertTrue(hybrid.triggered())  # plateau held and cooldown 2 elapsed
        second = hybrid.adopt(dict(run, attempts=1))
        self.assertEqual(second["hybrid_state"]["cooldown"], 4)  # no gain after call 1: the cooldown doubles
        hybrid.observe(self.attempt(0))
        for _ in range(3):
            self.assertFalse(hybrid.triggered())
            hybrid.observe(self.attempt(0))
        self.assertTrue(hybrid.triggered())
        self.assertEqual(hybrid.adopt(dict(run, attempts=1))["hybrid_state"]["cooldown"], 8)
        hybrid.observe(self.attempt(0))
        self.assertEqual(hybrid.adopt(dict(run, attempts=1))["hybrid_state"]["cooldown"], 8)  # capped
        hybrid.observe(self.attempt(1))  # a validated gain resets the plateau count and the cooldown
        self.assertEqual((hybrid.since_gain, hybrid.cooldown), (0, 2))
        self.assertFalse(hybrid.triggered())


class OrchestratedCampaign(unittest.TestCase):
    """End to end on the pinned DUT with a scripted planner standing in for Claude."""

    def run_with(self, decisions, seconds=120, arm="claude", checkpoint="E0", max_attempts=6):
        script = iter(decisions)
        def fake_choose(model, effort, system, user, schema, out, stem, timeout, metrics):
            packet = json.loads(user.split("\nvalidator_feedback: ")[0])
            self.packets.append(packet)
            metrics.update(cost_usd_list_price=0.0, usage={})
            return next(script)
        self.packets = []
        with tempfile.TemporaryDirectory() as td, mock.patch.object(orch.agents, "claude_code_choose", fake_choose):
            args = SimpleNamespace(arm=arm, checkpoint=checkpoint, seed=11, seconds=seconds, max_attempts=max_attempts,
                                   max_cycles=200000, timeout=150, gen_timeout=170, riscv_dv_gen_timeout=900, model="scripted", effort="low",
                                   llm_timeout=60, out=Path(td) / "run")
            summary = orch.run_campaign(args)
            attempts = [json.loads(p.read_text()) for p in sorted((Path(td) / "run").glob("round_*/attempt_*/attempt.json"))]
            events = [json.loads(l) for l in (Path(td) / "run/events.jsonl").read_text().splitlines()]
        return summary, attempts, events

    def test_planning_cut_by_budget_is_wall_budget_not_agent_unavailable(self):
        import subprocess
        for timeout, expected in ((5, "WALL_BUDGET"), (60, "AGENT_UNAVAILABLE")):  # llm_timeout is 60 in run_with
            def fake_choose(*args, timeout_=timeout, **kwargs):
                raise subprocess.TimeoutExpired(["claude", "-p"], timeout_)
            with self.subTest(timeout=timeout), tempfile.TemporaryDirectory() as td, \
                    mock.patch.object(orch.agents, "claude_code_choose", fake_choose):
                args = SimpleNamespace(arm="claude", checkpoint="E0", seed=11, seconds=120, max_attempts=2, max_cycles=200000,
                                       timeout=150, gen_timeout=170, riscv_dv_gen_timeout=900, model="scripted",
                                       effort="low", llm_timeout=60, out=Path(td) / "run")
                self.assertEqual(orch.run_campaign(args)["stop"], expected)

    def test_hybrid_calls_agent_only_on_plateau(self):
        # Small thresholds so a short R7 campaign (gains are rare there) reaches the plateau quickly.
        run = dict(action="RUN", backend="CASCADE", knobs=dict(nmax_bbs=7, memsize=65536), attempts=2,
                   focus_groups=[], no_backend=[], rationale="scripted")
        drv = dict(action="RUN", backend="DRVFUZZ", knobs=dict(profile="FP_CONVERSIONS"), attempts=1,
                   focus_groups=[], no_backend=[], rationale="scripted")
        with mock.patch.object(orch.HybridPlanner.__init__, "__defaults__", (1, 2, 4)):
            summary, attempts, events = self.run_with([run, drv, drv, drv], arm="hybrid", checkpoint="R7", max_attempts=6)
        plans = [e for e in events if e["type"] == "plan"]
        self.assertFalse(plans[0]["agent_called"])  # UCB runs first
        self.assertEqual(attempts[0]["hybrid_source"], "UCB")
        called = [p for p in plans if p["agent_called"]]
        self.assertTrue(called)
        self.assertEqual(summary["agent_calls"], len(called))
        self.assertLess(summary["agent_calls"], summary["rounds"])
        for p in called:  # the recorded reason carries the counters the rule fired on
            self.assertRegex(p["trigger"], r"^plateau: (\d+) consecutive .*threshold 1\); (\d+) testcases since")
            self.assertEqual(p["decision"]["hybrid_source"], "CLAUDE")
        self.assertEqual(len(self.packets), len(called))
        self.assertEqual(self.packets[0]["invocation"]["mode"], "HYBRID")
        self.assertIn("scheduler_arms", self.packets[0]["invocation"])
        claude_cascade = [a for a in attempts if a["hybrid_source"] == "CLAUDE" and a["backend"] == "CASCADE"]
        self.assertTrue(claude_cascade)
        self.assertEqual(claude_cascade[0]["applied"]["tool_echo"]["basic_block_limit"], 7)
        self.assertEqual(claude_cascade[0]["ucb_arm"], "CLAUDE#1:CASCADE")
        if len(self.packets) > 1:  # later calls see the agent's earlier configuration as a scheduler arm
            arms = [a["arm"] for a in self.packets[1]["invocation"]["scheduler_arms"]]
            self.assertIn("CLAUDE#1:CASCADE", arms)

    def test_decision_reaches_backend_and_stop_is_no_backend(self):
        run = dict(action="RUN", backend="CASCADE", knobs=dict(nmax_bbs=5, memsize=65536), attempts=1,
                   focus_groups=["cg_f_ext_arith"], no_backend=[], rationale="scripted")
        drv = dict(action="RUN", backend="DRVFUZZ", knobs=dict(profile="FP_CONVERSIONS", sdmodel_probability=0.7),
                   attempts=1, focus_groups=[], no_backend=[], rationale="scripted")
        stop = dict(action="STOP", backend="NONE", knobs={}, attempts=1, focus_groups=[],
                    no_backend=[dict(group="cg_fence_t", reason="no backend emits fence.t")], rationale="scripted")
        summary, attempts, events = self.run_with([run, drv, stop])
        self.assertEqual(summary["stop"], "NO_BACKEND_SUPPORTS_TARGET")
        self.assertEqual([a["backend"] for a in attempts], ["CASCADE", "DRVFUZZ"])
        cascade, drvfuzz = attempts
        self.assertEqual(cascade["applied"]["tool_echo"]["basic_block_limit"], 5)
        self.assertEqual(cascade["applied"]["env"]["FUSIONDV_CASCADE_NMAX_BBS"], "5")
        self.assertEqual(cascade["seed"], fb.seed_for(11, fb.CASCADE, 0))
        self.assertTrue(drvfuzz["applied"]["tool_echo"]["fp_conversions_only"])
        self.assertEqual(drvfuzz["applied"]["tool_echo"]["data_sensitive_probability"], 0.7)
        self.assertIn(cascade["gate"], ("PASS_SCOPED", "WITHHELD"))
        # The second packet carries the measured feedback of the first round.
        self.assertEqual(self.packets[1]["history"]["per_backend"]["CASCADE"]["attempts"], 1)
        self.assertEqual(summary["final"][1] - summary["start"][1], len(summary["new_validated"]))

    def test_invalid_knob_gets_one_retry_then_stops_without_fallback(self):
        bad = dict(action="RUN", backend="CASCADE", knobs=dict(authorize_privileges=True), attempts=1,
                   focus_groups=[], no_backend=[], rationale="scripted")
        summary, attempts, events = self.run_with([bad, bad])
        self.assertEqual(summary["stop"], "AGENT_UNAVAILABLE")
        self.assertEqual(attempts, [])
        error = next(e for e in events if e["type"] == "plan_error")
        self.assertIn("does not support knob", error["error"])
        self.assertEqual(len(error["rejected"]), 2)  # first answer and the retry are both recorded


if __name__ == "__main__":
    unittest.main()
