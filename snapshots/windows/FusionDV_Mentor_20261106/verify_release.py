"""Offline checks and real, bounded generator smoke. Optional isolated DUT smoke."""
import argparse
import json
from pathlib import Path
import shlex
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parent / "fusiondv-cva6-integration-v110"
sys.path.insert(0, str(ROOT / "tools"))
import cva6_generators_v116 as generators
import cva6_orchestrator_v116 as orchestrator
import cva6_qwen_compact_v116 as compact
import cva6_state_proxy_v120 as state

GOALS = {"DATA": generators.DATA, "SEQUENCE": generators.SEQUENCE, "STATE": generators.STATE}

def preflight():
    available = {}
    for goal, action in GOALS.items():
        try:
            registry, _ = generators.preflight(action)
            available[action] = True
            print(f"{goal}: GENERATOR_PREFLIGHT_PASS [{registry.name}]")
        except Exception as exc:
            available[action] = False
            print(f"{goal}: UNAVAILABLE [{exc}]")
    print("STATE target:", state.TARGET)
    return available

class RoutingTests(unittest.TestCase):
    def setUp(self):
        path = orchestrator.p.DEFAULT_CVA6 / "logs/round1g/bridge/round1g_coverage.json"
        self.report, self.plan = orchestrator.p.build(path)
        self.plan["candidates"] += [generators.candidate(self.report), state.candidate(self.report)]
        self.plan["executable_generator_actions"] = list(GOALS.values())

    def test_three_choices_and_schema(self):
        context = compact.retrieval(self.report, self.plan, {}, [])
        self.assertEqual(set(compact.response_schema(context)["properties"]["action_id"]["enum"]),
                         set(GOALS.values()))
        for goal, action in GOALS.items():
            with self.subTest(goal=goal):
                self.plan["requested_goal"] = goal
                context = compact.retrieval(self.report, self.plan, {}, [])
                self.assertEqual([c["id"] for c in context["candidates"]], [action])

    def test_state_unavailable_and_unsupported(self):
        self.plan["executable_generator_actions"].remove(generators.STATE)
        context = compact.retrieval(self.report, self.plan, {}, [])
        self.assertNotIn(generators.STATE, [c["id"] for c in context["candidates"]])
        self.plan["requested_goal"] = "STATE"
        with self.assertRaisesRegex(ValueError, "No actionable"):
            compact.retrieval(self.report, self.plan, {}, [])
        with self.assertRaisesRegex(ValueError, "unsupported"):
            generators.preflight("BMC_FULL_CORE")

    def test_wrong_state_target(self):
        self.plan["decision"] = {"action_id": generators.STATE}
        self.plan["candidates"][-1]["target"] = "cg_arbitrary"
        with self.assertRaisesRegex(ValueError, "target mismatch"):
            state.validate_plan(self.plan)

    def test_state_bad_bridge_hash(self):
        original = state.runtime_path
        with tempfile.TemporaryDirectory() as tmp:
            bridge = Path(tmp) / "bridge.py"
            bridge.write_text("# Drift fixture\n")
            def altered(name):
                return bridge if name.endswith("/cva6_verilator_bridge.py") else original(name)
            with patch.object(state, "runtime_path", side_effect=altered):
                with self.assertRaisesRegex(ValueError, "bridge.py; expected=.*actual="):
                    state.preflight()

def generator_smoke(goal):
    action = GOALS[goal]
    generators.preflight(action)
    with tempfile.TemporaryDirectory(prefix="fusiondv-smoke-") as tmp:
        path = Path(tmp)
        gen = path / "generator"
        gen.mkdir()
        round_name = "round1smoke"
        plan = {"planner": "AUDIT_PREFLIGHT_NOT_AGENT", "decision": {"action_id": action},
                "requested_goal": goal, "resume_binding": {"round": round_name},
                "candidates": [state.candidate(None)] if goal == "STATE" else [],
                "state_binding": dict(profile=state.ID, target=state.TARGET,
                                      profile_sha256=state.PROFILE_SHA, scope=state.SCOPE)}
        plan_path = path / "plan.json"
        plan_path.write_text(json.dumps(plan))
        record = generators.generate(action, gen, plan_path, round_name, 45, execute=True)
        print(json.dumps({k: record[k] for k in ("status", "action", "dut_completion", "coverage_merge")}))
        # Run the exact simulator in the isolated release workspace. No coverage merge.
        cva6 = orchestrator.p.DEFAULT_CVA6
        binary = cva6 / "work-ver-cov/Variane_testharness"
        (path / "logs/round1b").mkdir(parents=True)
        tohost = "80004000" if goal == "SEQUENCE" else "80001000"
        cmd = ["script", "-q", "-e", "-c",
               shlex.join([str(binary), "--max-cycles=30000",
                           str(gen / "generated/program.elf"), f"+tohost_addr=0x{tohost}"]),
               "/dev/null"]
        run = subprocess.run(cmd, cwd=path, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, timeout=45)
        print(run.stdout[-2400:])
        print(f"DUT exit={run.returncode}")
        return 0 if orchestrator.worker.classify(run.returncode, run.stdout) == "DUT_COMPLETED" else 2

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--preflight", action="store_true")
    parser.add_argument("--smoke", choices=GOALS)
    args = parser.parse_args()
    if args.preflight:
        preflight()
    elif args.smoke:
        raise SystemExit(generator_smoke(args.smoke))
    else:
        unittest.main(argv=[sys.argv[0]], verbosity=2)

