"""Campaign call limits and real Hybrid scheduling, with no model/generator/DUT calls."""
import contextlib
import copy
import json
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest import mock

import fusiondv_backends as fb
import fusiondv_codex as codex
import fusiondv_orchestrate as orch

PLAN = dict(action='RUN', backend='CASCADE', knobs={'nmax_bbs': 5}, attempts=1,
            focus_groups=[], no_backend=[], rationale='mock: backend generates programs')
BAD = dict(PLAN, knobs={'nmax_bbs': 0})  # schema-valid; capability-invalid


class GPTCallBudget(unittest.TestCase):
    def campaign(self, arm='hybrid_gpt', cap=1, attempts=24, script=None):
        packets, backend_decisions = [], []
        scripted = iter(script) if script is not None else None

        def choose(model, effort, system, user, schema, out, stem, timeout, metrics):
            metrics.update(request_attempts=1, provider='codex_cli', cost_usd_list_price=None)
            packets.append(json.loads(user.split('\nvalidator_feedback:')[0]))
            result = next(scripted) if scripted is not None else PLAN
            if isinstance(result, Exception):
                raise result
            return copy.deepcopy(result)

        def context(round_index, meta, scope, obs, val, base, args, elapsed, history, *unused):
            return dict(checkpoint=meta, budget={}, holes=[], history={}, known_issue_notes=[],
                        round=round_index, bmc_targets=[], bmc_rejected={}), {}

        def attempt(args, decision, j, rdir, round_index, indices, targets, keys, scope, obs, val,
                    remaining, clock, bugs, index):
            backend_decisions.append(copy.deepcopy(decision))
            return dict(index=index, round=round_index, backend=decision['backend'], status='MEASURED',
                        gate='PASS_SCOPED', new_validated=[], new_observed=[], seconds=2,
                        t=clock.now(), cumulative=[len(obs), len(val)])

        with tempfile.TemporaryDirectory() as td, contextlib.ExitStack() as stack:
            for target, value in ((codex, 'preflight'),):
                stack.enter_context(mock.patch.object(target, value, return_value='mock-cli'))
            cli = stack.enter_context(mock.patch.object(codex, 'choose', side_effect=choose))
            stack.enter_context(mock.patch.object(orch, 'load_checkpoint', return_value=([], {'hole'}, set(), set(), {'name': 'E0'})))
            stack.enter_context(mock.patch.object(orch.wt, 'oracle_tables', return_value=({}, {})))
            stack.enter_context(mock.patch.object(orch, 'known_issue_bins', return_value=({}, {})))
            stack.enter_context(mock.patch.object(orch.fb, 'bmc_available', return_value=([], {})))
            stack.enter_context(mock.patch.object(orch, 'sha', return_value='mock-sha'))
            stack.enter_context(mock.patch.object(orch, 'build_context', side_effect=context))
            stack.enter_context(mock.patch.object(orch, 'run_attempt', side_effect=attempt))
            stack.enter_context(mock.patch.object(orch.agents, 'claude_code_choose', side_effect=AssertionError('Claude prohibited')))
            stack.enter_context(mock.patch('fusiondv_openai.choose', side_effect=AssertionError('API prohibited')))
            args = SimpleNamespace(arm=arm, provider='codex_cli', max_gpt_calls=cap, checkpoint='E0', seed=102,
                seconds=120, max_attempts=attempts, max_cycles=200000, timeout=15, gen_timeout=20,
                riscv_dv_gen_timeout=20, model='mock', effort='medium', llm_timeout=45, out=Path(td)/'run')
            summary = orch.run_campaign(args)
            events = [json.loads(line) for line in (args.out/'events.jsonl').read_text().splitlines()]
            config = json.loads((args.out/'campaign_config.json').read_text())
            self.assertLessEqual(cli.call_count, cap)
            self.assertEqual(summary['gpt_calls_used'], cli.call_count)
            self.assertEqual(config['max_gpt_calls'], cap)
            return summary, events, packets, backend_decisions

    def test_natural_trigger_after_ten_no_gain_attempts_then_ucb_at_cap(self):
        summary, events, packets, decisions = self.campaign()
        self.assertEqual(summary['stop'], 'ATTEMPT_BUDGET')
        self.assertEqual(summary['gpt_calls_used'], 1)
        self.assertEqual(summary['agent_request_attempts'], 1)
        self.assertEqual(packets[0]['round'], 11)
        self.assertEqual(packets[0]['invocation']['call_index'], 1)
        self.assertEqual(packets[0]['gpt_call_budget'], dict(limit=1, used=0, remaining=1))
        self.assertTrue(all(d['hybrid_source'] == 'UCB' for d in decisions[:10]))
        self.assertEqual(decisions[10]['hybrid_source'], 'GPT')
        self.assertTrue(all(d['hybrid_source'] == 'UCB' for d in decisions[11:]))
        self.assertEqual(len([e for e in events if e['type'] == 'agent_call_budget']), 1)
        self.assertIsNone(summary['agent_cost_usd_list_price'])

    def test_natural_cooldown_and_backoff(self):
        summary, events, packets, decisions = self.campaign(cap=3, attempts=45)
        self.assertEqual([p['round'] for p in packets], [11, 21, 41])
        self.assertEqual(summary['gpt_calls_used'], 3)
        states = [e['decision']['hybrid_state'] for e in events if e['type'] == 'plan' and e['agent_called']]
        self.assertEqual([s['cooldown'] for s in states], [10, 20, 40])

    def test_zero_cap_hybrid_never_calls_agent(self):
        summary, _, packets, decisions = self.campaign(cap=0)
        self.assertEqual(packets, [])
        self.assertEqual(summary['attempts'], 24)
        self.assertTrue(all(d['hybrid_source'] == 'UCB' for d in decisions))

    def test_zero_cap_gpt_stops_without_backend(self):
        summary, _, packets, decisions = self.campaign(arm='gpt', cap=0)
        self.assertEqual(summary['stop'], 'AGENT_CALL_BUDGET')
        self.assertEqual((packets, decisions), ([], []))

    def test_gpt_stops_at_cap_after_success(self):
        summary, _, packets, decisions = self.campaign(arm='gpt')
        self.assertEqual(summary['stop'], 'AGENT_CALL_BUDGET')
        self.assertEqual(len(decisions), 1)

    def test_retry_consumes_slot_and_blocks_next_gpt_round(self):
        summary, _, packets, decisions = self.campaign(arm='gpt', cap=2, script=[BAD, PLAN])
        self.assertEqual(summary['stop'], 'AGENT_CALL_BUDGET')
        self.assertEqual(summary['validator_rejections'], 1)
        self.assertEqual(summary['gpt_calls_used'], 2)
        self.assertEqual(summary['agent_request_attempts'], 2)
        self.assertEqual(summary['agent_calls'], 1)  # planning rounds differ from adapter invocations
        self.assertEqual(len(decisions), 1)
        self.assertEqual(packets[1]['gpt_call_budget'], dict(limit=2, used=1, remaining=1))

    def test_retry_denied_never_executes_invalid_decision_or_falls_back(self):
        for arm, previous in [('gpt', 0), ('hybrid_gpt', 10)]:
            with self.subTest(arm=arm):
                summary, events, _, decisions = self.campaign(arm=arm, script=[BAD])
                self.assertEqual(summary['stop'], 'AGENT_CALL_BUDGET')
                self.assertEqual(summary['attempts'], previous)
                self.assertEqual(len(decisions), previous)
                self.assertTrue(any(e['type'] == 'plan_error' and e['decision'] is None for e in events))

    def test_quota_timeout_or_malformed_response_stops_not_ucb(self):
        for failure in (RuntimeError('quota exceeded'), ValueError('invalid JSON'),
                        __import__('subprocess').TimeoutExpired('codex exec', 45)):
            with self.subTest(failure=failure):
                summary, _, packets, decisions = self.campaign(script=[failure])
                self.assertEqual(summary['stop'], 'AGENT_UNAVAILABLE')
                self.assertEqual(summary['attempts'], 10)
                self.assertEqual(summary['gpt_calls_used'], 1)

    def test_invalid_limit_fails_before_preflight(self):
        with mock.patch.object(codex, 'preflight', side_effect=AssertionError('preflight must not run')):
            for cap in (-1, True, 1.5):
                with self.subTest(cap=cap), self.assertRaises(ValueError):
                    orch.run_campaign(SimpleNamespace(out=Path('/tmp/unused-gpt-budget'), arm='hybrid_gpt', max_gpt_calls=cap))

    def test_cli_default_cap_and_negative_rejection(self):
        argv = ['fusiondv_orchestrate.py', '--arm', 'hybrid_gpt', '--checkpoint', 'R7',
                '--seed', '102', '--out', '/tmp/unused-gpt-budget-cli']
        with mock.patch.object(orch.sys, 'argv', argv), mock.patch.object(orch, 'run_campaign', return_value={}) as run, \
                mock.patch('builtins.print'):
            orch.main()
            self.assertEqual(run.call_args.args[0].max_gpt_calls, 3)
            self.assertEqual(run.call_args.args[0].provider, 'codex_cli')
        with mock.patch.object(orch.sys, 'argv', argv + ['--max-gpt-calls', '-1']), \
                mock.patch.object(orch, 'run_campaign') as run, mock.patch.object(orch.sys, 'stderr'), \
                self.assertRaises(SystemExit):
            orch.main()
        run.assert_not_called()


class UCBSemantics(unittest.TestCase):
    def test_rate_observed_bonus_discount_and_normalization(self):
        planner = orch.UCBPlanner(1)
        a, b = 'CASCADE:small', 'DRVFUZZ:GENERAL'
        planner.last = a
        planner.observe(dict(new_validated=['v'], new_observed=['o1', 'o2'], seconds=2))
        self.assertAlmostEqual(planner.max_rate, .7)
        self.assertAlmostEqual(planner.reward[a], 1)
        planner.last = b
        planner.observe(dict(new_validated=[], new_observed=['o'], seconds=2))
        self.assertAlmostEqual(planner.n[a], .9)
        self.assertAlmostEqual(planner.reward[a], .9)
        self.assertAlmostEqual(planner.reward[b], .1/.7)
        planner.observe(dict(new_validated=[], new_observed=[], seconds=0))
        self.assertAlmostEqual(planner.n[b], 1.9)
        self.assertAlmostEqual(planner.reward[b], .9 * .1/.7)

    def test_ucb_index_and_bmc_eligibility(self):
        planner = orch.UCBPlanner(7)
        ctx = dict(bmc_targets=[])
        usable = [a for a in planner.order if planner.presets[a][0] != fb.BMC]
        for a in usable:
            planner.n[a], planner.reward[a] = 2, .5
        winner = usable[-1]
        planner.reward[winner] = 1.5
        self.assertEqual(planner.decide(ctx)['ucb_arm'], winner)
        self.assertTrue(all(row['arm'] != 'BMC_PROXY' or row['discounted_pulls'] == 0 for row in planner.stats()))
