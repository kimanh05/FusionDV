from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
(R/'tools/test_cva6_candidate_state.py').write_text('''import unittest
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
        self.assertEqual(len(result['candidates']),2)
        self.assertEqual(result['requested_goal'],'SEQUENCE')
        self.assertEqual(result['latest_verified_feedback']['deviation_ids'],fb['deviation_ids'])
        self.assertEqual(result['pending_coverage'],plan['pending_coverage_summary'])
        self.assertIn('not architectural',result['feedback_label_meaning'])
if __name__=='__main__': unittest.main()
''')
