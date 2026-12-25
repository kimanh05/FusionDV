"""Offline tests: all CLI inference and backend execution mocked."""
import copy
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest import mock
from types import SimpleNamespace
import fusiondv_codex as codex
import fusiondv_orchestrate as orch
import fusiondv_backends as fb

PLAN = dict(action='RUN', backend='CASCADE', knobs={'nmax_bbs': 5}, attempts=2,
            focus_groups=[], no_backend=[], rationale='backend generates programs')

class CodexAdapter(unittest.TestCase):
    def call(self, raw=None, events=None, code=0, timeout=False):
        metrics = {}
        wire = copy.deepcopy(PLAN if raw is None else raw)
        if isinstance(wire, dict) and 'knobs' in wire:
            wire['knobs'] = {k: wire['knobs'].get(k) for k in orch.SCHEMA['properties']['knobs']['properties']}
        def launch(argv, **kw):
            self.argv, self.kw = argv, kw
            Path(argv[argv.index('--output-last-message')+1]).write_text(json.dumps(wire))
            proc = mock.Mock(pid=123, returncode=code)
            if timeout:
                proc.communicate.side_effect = [subprocess.TimeoutExpired('codex', 1), ('', '')]
            else:
                proc.communicate.return_value = (events or '{"type":"turn.completed","usage":{"input_tokens":12}}\n', 'quota exceeded' if code else '')
            return proc
        with tempfile.TemporaryDirectory() as td, mock.patch.object(codex.subprocess, 'Popen', side_effect=launch), mock.patch.object(codex.os, 'killpg') as kill:
            try:
                return codex.choose('chosen-model', 'medium', orch.SYSTEM, '{}', orch.SCHEMA, Path(td), 'd', 1, metrics), metrics
            finally:
                self.metrics, self.kill = metrics, kill

    def test_success_usage_auth(self):
        result, metrics = self.call()
        self.assertEqual(result, PLAN)
        self.assertEqual(metrics['usage']['input_tokens'], 12)
        self.assertIsNone(metrics['cost_usd_list_price'])
        self.assertEqual(metrics['request_attempts'], 1)
        self.assertIn('forced_login_method="chatgpt"', self.argv)
        self.assertNotIn('OPENAI_API_KEY', self.kw['env'])
        self.assertTrue(self.kw['start_new_session'])

    def test_bad_json(self):
        with self.assertRaises(ValueError): self.call(events='invalid JSON')
        with self.assertRaises(ValueError): self.call(raw='invalid final response')

    def test_schema(self):
        for change in ({'attempts': True}, {'attempts': 11}, {'instruction': 'add'}, {'action': 'other'}, {'rationale': 3}):
            with self.subTest(change=change), self.assertRaises(ValueError): self.call(raw=dict(PLAN, **change))
        with self.assertRaises(ValueError): self.call(raw={'action': 'RUN'})

    def test_capability(self):
        result, _ = self.call(raw=dict(PLAN, knobs={'nmax_bbs': 0}))
        with self.assertRaises(fb.KnobError): orch.validate_decision(result, fb.load_registry()[0], [])

    def test_timeout(self):
        with self.assertRaises(subprocess.TimeoutExpired): self.call(timeout=True)
        self.kill.assert_called_once()
        self.assertIn('seconds', self.metrics)

    def test_quota_error(self):
        with self.assertRaisesRegex(RuntimeError, 'quota'): self.call(code=1)
        with self.assertRaisesRegex(RuntimeError, 'limit'): self.call(events='{"type":"turn.failed","error":{"message":"usage limit"}}')

    def test_dispatch(self):
        for provider, module in [('codex_cli', 'fusiondv_codex'), ('openai', 'fusiondv_openai')]:
            with mock.patch(module + '.choose', return_value=PLAN) as choose:
                self.assertEqual(orch.GPTPlanner('m', 'low', 10, {}, provider).choose(), PLAN)
                choose.assert_called_once()

    def test_hybrid(self):
        hybrid = orch.HybridPlanner(1, orch.GPTPlanner('m', 'low', 10, {}), plateau=1, cooldown=1)
        self.assertEqual(hybrid.decide({'bmc_targets': []})['hybrid_source'], 'UCB')
        hybrid.observe(dict(new_validated=[], new_observed=[], seconds=1))
        self.assertTrue(hybrid.triggered())
        adopted = hybrid.adopt(PLAN)
        self.assertEqual(adopted['hybrid_source'], 'GPT')
        self.assertIn(adopted['ucb_arm'], hybrid.ucb.presets)

    def test_packet(self):
        ctx = dict(checkpoint='E0', budget={}, holes=['h'], history={}, known_issue_notes=['ki'], round=1, bmc_targets=[], bmc_rejected={})
        packet = orch.GPTPlanner('m', 'low', 10, fb.load_registry()[0]).packet(ctx)
        for key in ('holes', 'history', 'known_issues', 'backends'): self.assertIn(key, packet)

    def test_campaign_failure_no_fallback(self):
        for arm in ('gpt', 'hybrid_gpt'):
            with self.subTest(arm=arm), tempfile.TemporaryDirectory() as td, mock.patch.object(codex, 'preflight', return_value='mock'), mock.patch.object(codex, 'choose', side_effect=RuntimeError('quota exceeded')), mock.patch.object(orch.HybridPlanner, 'triggered', return_value=True), mock.patch.object(orch, 'run_attempt') as run:
                args = SimpleNamespace(arm=arm, provider='codex_cli', checkpoint='E0', seed=11, seconds=120, max_attempts=2, max_cycles=200000, timeout=150, gen_timeout=170, riscv_dv_gen_timeout=900, model='mock', effort='low', llm_timeout=60, out=Path(td)/'run')
                summary = orch.run_campaign(args)
                self.assertEqual(summary['stop'], 'AGENT_UNAVAILABLE')
                self.assertEqual(summary['attempts'], 0)
                self.assertIsNone(summary['agent_cost_usd_list_price'])
                run.assert_not_called()

    def test_legacy_planners_contract(self):
        registry = fb.load_registry()[0]
        for planner in (orch.FixedPlanner(fb.CASCADE), orch.FixedPlanner(fb.DRVFUZZ), orch.RoundRobinPlanner(), orch.UCBPlanner(3)):
            for _ in range(4):
                decision = planner.decide({'bmc_targets': []})
                orch.validate_decision(decision, registry, [])
                planner.observe(dict(new_validated=[], new_observed=[], seconds=1))

    def test_preflight_offline(self):
        def run(argv, **kwargs):
            text = '--output-schema --json --ephemeral --ignore-user-config --output-last-message' if '--help' in argv else ('Logged in using ChatGPT' if 'status' in argv else 'codex-cli mock')
            return SimpleNamespace(stdout=text, stderr='', returncode=0)
        with mock.patch.object(codex.subprocess, 'run', side_effect=run):
            self.assertEqual(codex.preflight(), 'codex-cli mock')
        with mock.patch.object(codex.subprocess, 'run', return_value=SimpleNamespace(stdout='', stderr='', returncode=1)):
            with self.assertRaises(RuntimeError): codex.preflight()
