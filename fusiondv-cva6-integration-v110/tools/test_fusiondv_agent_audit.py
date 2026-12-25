"""Offline audit regressions: exact request provenance, timeout evidence, attempt budget."""
import json
from pathlib import Path
import subprocess
import tempfile
from types import SimpleNamespace
import unittest
from unittest import mock

import fusiondv_codex as codex
import fusiondv_orchestrate as orch


class AgentContextAudit(unittest.TestCase):
    def test_attempt_limit_and_remaining_reach_packet(self):
        registry = orch.fb.load_registry()[0]
        args = SimpleNamespace(seconds=120, max_attempts=12)
        attempt = dict(backend='CASCADE', knobs={}, gate='PASS_SCOPED', status='MEASURED', seconds=2,
                       new_validated=['v'], new_observed=['o'])
        with mock.patch.object(orch, 'route', return_value={}):
            ctx, _ = orch.build_context(2, {'name': 'E0'}, {'hole'}, set(), set(), (0, 0), args,
                30, [attempt], [], [], {}, registry, {}, {}, {}, {'notes': ['known issue']}, 20)
        packet = orch.GPTPlanner('mock', 'medium', 45, registry).packet(ctx)
        self.assertEqual(packet['budget']['attempts_total'], 12)
        self.assertEqual(packet['budget']['attempts_left'], 11)
        self.assertEqual(packet['budget']['seconds_left'], 90)
        self.assertEqual(packet['history']['per_backend']['CASCADE']['new_validated'], 1)
        self.assertEqual(packet['known_issues'], ['known issue'])


class CodexProvenanceAudit(unittest.TestCase):
    def invoke(self, timeout=False, vanished=False, malformed=False):
        metrics = {}
        def launch(argv, **kwargs):
            self.argv, self.kwargs = argv, kwargs
            Path(argv[argv.index('--output-last-message')+1]).write_text('{broken' if malformed or timeout else '"wrong decision type"')
            proc = mock.Mock(pid=123, returncode=-9 if timeout else 0)
            if timeout:
                proc.communicate.side_effect = [subprocess.TimeoutExpired('codex exec', 1),
                    ('{"type":"turn.started"}\n', 'partial CLI diagnostic')]
            else:
                proc.communicate.return_value = ('{"type":"turn.completed","usage":{}}\n', '')
            return proc
        with tempfile.TemporaryDirectory() as td, mock.patch.object(codex.subprocess, 'Popen', side_effect=launch), \
                mock.patch.object(codex.os, 'killpg', side_effect=ProcessLookupError if vanished else None):
            out = Path(td)
            try:
                codex.choose('mock-model', 'medium', 'system', '{"holes":[]}', orch.SCHEMA, out, 'decision', 1, metrics)
            finally:
                self.files = {p.name:p.read_text() for p in out.iterdir()}
                self.metrics = metrics

    def test_exact_request_is_saved_without_environment_credentials(self):
        with self.assertRaises(ValueError):
            self.invoke()
        request = json.loads(self.files['decision.request.json'])
        self.assertEqual(request['argv'], self.argv)
        self.assertEqual(request['stdin'], 'system\nReturn JSON only. Use null for omitted knobs. Do not use tools.\n{"holes":[]}')
        self.assertIn('schema', request)
        self.assertNotIn('env', request)
        self.assertNotIn('OPENAI_API_KEY', self.kwargs['env'])

    def test_timeout_preserves_partial_output_and_metadata(self):
        with self.assertRaises(subprocess.TimeoutExpired):
            self.invoke(timeout=True)
        self.assertEqual(self.files['decision.events.jsonl'], '{"type":"turn.started"}\n')
        self.assertEqual(self.files['decision.stderr.txt'], 'partial CLI diagnostic')
        self.assertEqual(self.files['decision.answer.txt'], '{broken')
        self.assertTrue(self.metrics['timed_out'])
        self.assertEqual(self.metrics['exit_code'], -9)
        self.assertIn('seconds', self.metrics)

    def test_timeout_exit_race_still_records_timeout(self):
        with self.assertRaises(subprocess.TimeoutExpired):
            self.invoke(timeout=True, vanished=True)
        self.assertIn('decision.stderr.txt', self.files)

    def test_invalid_json_answer_is_preserved_before_validation(self):
        with self.assertRaises(ValueError):
            self.invoke(malformed=True)
        self.assertEqual(self.files['decision.answer.txt'], '{broken')
