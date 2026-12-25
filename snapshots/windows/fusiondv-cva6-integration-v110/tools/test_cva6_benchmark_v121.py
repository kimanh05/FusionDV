import json,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
import cva6_benchmark_v121 as b
class Contract(unittest.TestCase):
 def plan(self):return dict(schema='fusiondv.benchmark.v121',round='round1bench_test',decision=dict(action_id=b.g.DATA),planner='DETERMINISTIC_BENCHMARK',provenance={})
 def test_valid_and_baseline(self):
  with patch.object(b.p,'sha',return_value=b.OFFICIAL):b.validate_plan(self.plan(),'round1bench_test')
 def test_wrong_round(self):
  with self.assertRaises(ValueError):b.validate_plan(self.plan(),'round1bench_other')
 def test_no_mock(self):
  p=self.plan();p['planner']='MOCK'
  with self.assertRaises(ValueError):b.validate_plan(p,p['round'])
 def test_no_state_shortcut(self):
  p=self.plan();p['decision']['action_id']=b.g.STATE
  with self.assertRaises(ValueError):b.validate_plan(p,p['round'])
 def test_baseline_tamper(self):
  with patch.object(b.p,'sha',return_value='bad'),self.assertRaises(ValueError):b.validate_plan(self.plan(),'round1bench_test')
 def test_source_tamper(self):
  p=self.plan();p['provenance']={'source':'expected'}
  with patch.object(b.p,'sha',return_value='bad'),self.assertRaises(ValueError):b.validate_plan(p,p['round'])
 def test_empty_exports(self):
  with tempfile.TemporaryDirectory() as d:
   p=Path(d);b.summarize(p,{},[]);self.assertEqual(json.loads((p/'overlap.json').read_text()),{});self.assertTrue((p/'results.csv').is_file())
 def test_exact_overlap_and_arm_isolation(self):
  rows=[]
  for arm,bins in [('E1',['a','b']),('E2',['b','c'])]:
   rows.append(dict(arm=arm,trial=0,attempt=1,generated=1,valid=1,dut_completed=1,new_hit_test=1,new_bins=bins,cumulative_hit=508,elapsed_seconds=1))
  with tempfile.TemporaryDirectory() as d:
   b.summarize(Path(d),{},rows);o=json.loads((Path(d)/'overlap.json').read_text());self.assertEqual(o['E1:0']['E2:0'],1);self.assertEqual(o['E1:0']['E1:0'],2)
if __name__=='__main__':unittest.main()
