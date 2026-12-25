import copy
import importlib.util
from pathlib import Path
import unittest

spec = importlib.util.spec_from_file_location('memory', Path(__file__).with_name('fusiondv_experience_memory_v1.py'))
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)


class LinkingTests(unittest.TestCase):
    def test_variants_and_ambiguity(self):
        plans = [{'path': name, 'round': rnd, 'record': {'decision': {'action_id': action}, 'execution': 'NOT_RUN'}}
                 for name, rnd, action in [('old', 'round1g', 'DATA'), ('history', 'round1g', 'SEQ'), ('previous', 'round1f', 'SEQ')]]
        fb = [{'path': 'feedback', 'round': 'round1g', 'record': {'round': 'round1g', 'agent_selected': 'SEQ', 'execution': 'DUT_COMPLETED'}}]
        raw = copy.deepcopy([p['record'] for p in plans])
        m.link_plans(plans, fb)
        self.assertEqual(fb[0]['plan_link']['selected_plan_path'], 'history')
        self.assertEqual(raw, [p['record'] for p in plans])
        self.assertEqual(plans[0]['feedback_paths'], [])
        plans.append(copy.deepcopy(plans[1]))
        plans[-1]['path'] = 'another'
        m.link_plans(plans, fb)
        self.assertEqual(fb[0]['plan_link']['status'], 'AMBIGUOUS')
        self.assertIsNone(fb[0]['plan_link']['selected_plan_path'])
        fb[0]['record']['round'] = 'round1f'
        m.link_plans(plans, fb)
        self.assertEqual(fb[0]['plan_link']['status'], 'ROUND_CONFLICT')
        fb[0]['record'] = {'agent_selected': 'UNKNOWN'}
        m.link_plans(plans, fb)
        self.assertEqual(fb[0]['plan_link']['status'], 'NO_MATCH')

    def test_real_collection(self):
        root = Path('/home/kiman/fusiondv-cva6-integration-v110')
        cva6 = Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
        protected = [cva6/'logs/round1g/coverage_round1g_merged.dat',
                     root/'experiments/cva6_closure/known_issues_v1.json',
                     *sorted((root/'experiments/cva6_closure').glob('qwen_plan*.json')),
                     *sorted((root/'experiments/cva6_closure').glob('round*/coverage_feedback.json'))]
        before = {p: m.sha256(p, 100000000) for p in protected}
        mem = m.collect(cva6, root, Path('/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc'), 10000, 67108864, 4194304)
        self.assertEqual((mem['latest_cumulative']['covered'], mem['latest_cumulative']['total']), (506, 2275))
        self.assertGreaterEqual(len(mem['planner_decisions']), 3)  # append-only history may grow
        for p in mem['planner_decisions']:
            self.assertEqual(p['record'], m.load_json(Path(p['path']), []))
            self.assertEqual(p['provenance']['sha256'], m.sha256(Path(p['path']), 100000000)['sha256'])
        fb = next(f for f in mem['measured_feedback'] if f['round'] == 'round1g')
        self.assertTrue(fb['plan_link']['selected_plan_path'].endswith('qwen_plan_round1g_with_history.json'))
        self.assertEqual(fb['evidence_validation']['status'], 'TRANSITION_AND_TARGET_MATCH')
        self.assertEqual((fb['record']['new_bins'], len(fb['record']['new_target_hits'])), (17, 2))
        issues = mem['known_issue_sources'][0]['record']['issues']
        self.assertEqual(len(issues), 9)
        self.assertEqual(len({c for i in issues for c in i['cov_ids']}), 10)
        self.assertEqual(mem['coverage_matrices'][0]['validation'], '89_UNIQUE_COV_IDS')
        self.assertFalse(mem['coverage_policy']['waivers_applied'])
        self.assertFalse(mem['coverage_policy']['denominator_adjusted'])
        ctx = m.context(mem)
        self.assertEqual(len(ctx['planner_decision_history']), len(mem['planner_decisions']))
        self.assertEqual(ctx['coverage_matrices'][0]['row_count'], 89)
        self.assertEqual(before, {p: m.sha256(p, 100000000) for p in protected})


if __name__ == '__main__':
    unittest.main()
