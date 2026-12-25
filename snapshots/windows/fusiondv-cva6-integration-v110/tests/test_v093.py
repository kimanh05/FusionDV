"""Unit tests independent of external DRVFuzz, Spike, Ollama and WSL."""
from __future__ import annotations
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / 'src/core/fusiondv_run_v093.py'
spec = importlib.util.spec_from_file_location('fusiondv_v093_runner_tested', PATH)
assert spec and spec.loader
runner = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = runner
spec.loader.exec_module(runner)


class TestRouting(unittest.TestCase):
    def test_goal_registry(self):
        for g in runner.DATA_GOALS:
            self.assertEqual(runner.goal_strategy(g), 'DATA')
        self.assertEqual(runner.goal_strategy('LW_ADD_ADJACENT_RAW'), 'SEQUENCE')
        with self.assertRaises(ValueError):
            runner.goal_strategy('UNKNOWN_GOAL')

    def test_fixed_and_rule_action(self):
        for i, p in enumerate((.5, .75, 1.), 1):
            self.assertEqual(runner.plan_for_attempt('DIV_OVERFLOW', 'rule', i, 1., 'hazard')['sdmodel_probability'], p)
        self.assertEqual(runner.plan_for_attempt('DIV_OVERFLOW', 'fixed', 2, .25, 'hazard')['sdmodel_probability'], .25)
        self.assertEqual(runner.plan_for_attempt('LW_ADD_ADJACENT_RAW', 'rule', 2, 1., 'hazard')['profile'], 'combined')
        self.assertEqual(runner.plan_for_attempt('LW_ADD_ADJACENT_RAW', 'fixed', 2, 1., 'random')['profile'], 'random')

    def test_dry_run_is_only_planning(self):
        cmd = [sys.executable, str(ROOT/'fusiondv.py'), 'execute', '--goal', 'LW_ADD_ADJACENT_RAW', '--dry-run']
        result = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=15)
        self.assertEqual(result.returncode, 0, result.stderr)
        payload = json.loads(result.stdout)
        self.assertEqual(payload['execution'], 'NOT_RUN')
        self.assertEqual(payload['plans'][0]['backend'], 'RISCV-DV_PyFlow')
        self.assertFalse(payload['dut_coverage_measured'])

    def test_sequence_inspect_synthetic_trace(self):
        from tempfile import TemporaryDirectory
        with TemporaryDirectory() as d:
            trace = Path(d) / 'toy.trace'
            trace.write_text(
                'core   0: 0x0000000080000000 (0x00000083) lw      t0, 0(a0)\n'
                'core   0: 3 0x0000000080000000 (0x00000083) x5  0x0000000000000007\n'
                'core   0: 0x0000000080000004 (0x005283b3) add     t2, t0, t0\n'
                'core   0: 3 0x0000000080000004 (0x005283b3) x7  0x000000000000000e\n',
                encoding='utf-8'
            )
            command = [sys.executable, str(ROOT/'tools/sequence_pipeline_v093.py'),
                       'inspect', '--trace', str(trace)]
            result = subprocess.run(command, capture_output=True, text=True, timeout=15)
            self.assertEqual(result.returncode, 0, result.stderr)
            evidence = json.loads(result.stdout)
            self.assertEqual(evidence['status'], 'HIT')
            self.assertEqual(evidence['trace_consistent_pairs'], 1)
            self.assertFalse(evidence['dut_coverage_measured'])

    def test_sequence_llm_disallowed(self):
        cmd = [sys.executable, str(ROOT/'fusiondv.py'), 'execute', '--goal', 'LW_ADD_ADJACENT_RAW', '--policy', 'llm', '--dry-run']
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=15)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('not implemented', result.stderr)

if __name__ == '__main__':
    unittest.main()
