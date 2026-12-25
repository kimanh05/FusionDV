import copy,json,sys,tempfile,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as r
ROOT=p.ROOT
C=p.DEFAULT_CVA6
class SafetyTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.report,cls.plan=p.build(C/'logs/round1g/bridge/round1g_coverage.json',ROOT/'experiments/cva6_closure/experience_context_v1.json',ROOT/'experiments/cva6_closure/round1g/coverage_feedback.json')
    def choice(self,id='EXPLORE_M_GENERATOR'):
        return {'action_id':id,'reason':'Bounded random multiply exploration; no exact operand control.','first_check':'Inspect generated assembly for the required multiply condition.'}
    def test_current_coverage(self):self.assertEqual(self.plan['coverage'],{'covered':506,'total':2275})
    def test_mapping(self):
        c=next(x for x in self.plan['candidates'] if x['id']=='DATA_M_MUL_MAX_SIGNED')
        self.assertEqual(c['exact_bin_to_cov'][p.MAX],'COV-013');self.assertIn('ops_vld',c['sampling_predicate'])
    def test_no_stale_divw(self):
        self.assertFalse(any('DIVW_x_divisor_zero' in bid for c in self.plan['candidates'] for bid in c['example_bin_ids']))
    def test_compact(self):
        self.assertLess(len(json.dumps(self.plan['compact_experience'])),len((ROOT/'experiments/cva6_closure/experience_context_v1.json').read_text()))
        self.assertLess(len(self.plan['relevant_matrix_rows']),89)
    def test_choice(self):self.assertEqual(p.validate_choice(self.choice(),self.plan['candidates'])['execution_ready'],False)
    def test_allowlist(self):
        with self.assertRaises(ValueError):p.validate_choice(self.choice('shell'),self.plan['candidates'])
    def test_stale_reason(self):
        x=self.choice();x['reason']='DIVW divisor zero remains missing'
        with self.assertRaises(ValueError):p.validate_choice(x,self.plan['candidates'])
    def test_response_schema(self):
        x=self.choice();x['command']='touch /tmp/oops'
        with self.assertRaises(ValueError):p.validate_choice(x,self.plan['candidates'])
    def test_negative_guarantee(self):
        x=self.choice();x['reason']='This does not guarantee a max_signed operand hit.'
        p.validate_choice(x,self.plan['candidates'])
    def test_unguaranteed(self):
        x=self.choice();x['reason']='Proven profile with unguaranteed exact operand hit.'
        p.validate_choice(x,self.plan['candidates'])
    def test_positive_guarantee(self):
        x=self.choice();x['reason']='This guarantees a max_signed operand hit.'
        with self.assertRaises(ValueError):p.validate_choice(x,self.plan['candidates'])
    def test_bad_type(self):
        x=self.choice();x['reason']=[]
        with self.assertRaises(ValueError):p.validate_choice(x,self.plan['candidates'])
    def test_runner_plan(self):
        x=copy.deepcopy(self.plan);x['decision']=self.choice()
        self.assertEqual(r.checked_plan(x)['profile'],'DRVFUZZ_CVA6_RV64_PROVEN')
    def test_tamper(self):
        x=copy.deepcopy(self.plan);x['decision']=self.choice();x['candidates'][0]['execution_ready']=True
        with self.assertRaises(ValueError):r.checked_plan(x)
    def test_stale_source(self):
        x=copy.deepcopy(self.plan);x['decision']=self.choice();x['provenance'][x['source_report']]='0'*64
        with self.assertRaises(ValueError):r.checked_plan(x)
    def test_no_overwrite(self):
        with tempfile.TemporaryDirectory() as d:
            f=Path(d)/'out.json';p.write_new(f,{})
            with self.assertRaises(FileExistsError):p.write_new(f,{})
    def test_process_failure(self):
        with tempfile.TemporaryDirectory() as d:
            rc,state=r.run_bounded([sys.executable,'-c','raise SystemExit(7)'],Path(d),Path(d)/'log',5)
            self.assertEqual((rc,state),(7,'EXITED'))
    def test_process_timeout(self):
        with tempfile.TemporaryDirectory() as d:
            rc,state=r.run_bounded([sys.executable,'-c','import time;time.sleep(20)'],Path(d),Path(d)/'log',1)
            self.assertEqual(state,'TIMEOUT');self.assertNotEqual(rc,0)
if __name__=='__main__':unittest.main(verbosity=2)
