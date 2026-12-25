import unittest
from types import SimpleNamespace
import cva6_feedback_plan_v115 as f
import cva6_pending_coverage_v116 as l
import cva6_qwen_compact_v116 as c

class CandidateStateTests(unittest.TestCase):
    def test_hit_never_auto_verifies(self):
        for hits in (1,2,100000): self.assertEqual(f.observation_state(hits),'HIT_CANDIDATE')
        self.assertEqual(f.observation_state(0),'MISS')
    def test_lesson_follows_observation(self):
        t=dict(id='target',isolated=1)
        self.assertIn('HIT_CANDIDATE',f.measured_lesson('EXPLORE_M_GENERATOR',t))
        self.assertNotIn('did not establish',f.measured_lesson('EXPLORE_M_GENERATOR',t))
        t['isolated']=0
        self.assertIn('MISS',f.measured_lesson('EXPLORE_M_GENERATOR',t))
    def test_later_miss_preserves_prior_candidate(self):
        snapshot=dict(entries=[dict(round='r1',candidate_new_bins=['target']),dict(round='r2',candidate_new_bins=[])])
        bins=l.compact_summary(snapshot,['target','absent'])['bins']
        self.assertEqual(bins[1]['pending_state'],'HIT_CANDIDATE')
        self.assertEqual(bins[1]['recent_candidate_rounds'],['r1'])
        self.assertEqual(bins[0]['pending_state'],'MISS')
        self.assertTrue(all(x['hit_verification']=='NOT_VERIFIED' for x in bins))
    def test_context_retains_deviation_and_both_choices(self):
        choices=[dict(id='EXPLORE_M_GENERATOR',profile='DRVFUZZ_CVA6_RV64_PROVEN',example_bin_ids=['m']),dict(id='EXPLORE_SEQUENCE_CASCADE',profile='CASCADE_CVA6_HANDOFF_V117',example_bin_ids=['s'])]
        plan=dict(candidates=choices,coverage={},relevant_matrix_rows=[],requested_goal='SEQUENCE',pending_coverage_summary={'history':'candidate'})
        fb=dict(deviation_review='REVIEW_REQUIRED',deviation_ids=['DEV_074_EBREAK_TVAL'],hit_verification='NOT_VERIFIED',target={'observation_state':'HIT_CANDIDATE'})
        result=c.retrieval(SimpleNamespace(model_id='model'),plan,fb,[])
        self.assertEqual([x['id'] for x in result['candidates']],['EXPLORE_SEQUENCE_CASCADE'])
        self.assertEqual(result['requested_goal'],'SEQUENCE')
        self.assertEqual(result['latest_verified_feedback']['deviation_ids'],fb['deviation_ids'])
        self.assertEqual(result['pending_coverage'],plan['pending_coverage_summary'])
        self.assertIn('not architectural',result['feedback_label_meaning'])
    def test_reject_false_backend_and_targeting_premises(self):
        import cva6_orchestrator_v116 as o
        plan=dict(executable_generator_actions=['DATA','SEQUENCE'])
        for reason in ['M is the only executable backend', 'M has proven capability for operand targeting']:
            with self.assertRaises(ValueError):o.evidence_claims(dict(reason=reason),plan)
        o.evidence_claims(dict(reason='Exact targeting remains UNPROVEN; both generators can execute.'),plan)
    def test_goal_is_bound_at_resume(self):
        import cva6_orchestrator_v116 as o
        import tempfile,json
        from pathlib import Path
        from unittest.mock import patch
        with tempfile.TemporaryDirectory() as d,patch.object(o,'feasible'):
            p=Path(d)/'plan.json';p.write_text(json.dumps(dict(requested_goal='DATA')))
            with self.assertRaisesRegex(ValueError,'goal binding'):o.resume(p,dict(requested_goal='SEQUENCE'),None)
if __name__=='__main__': unittest.main()
