import json, tempfile, unittest, subprocess
from pathlib import Path
from types import SimpleNamespace
from datetime import datetime,timezone,timedelta
from unittest.mock import patch
import cva6_qwen_compact_v116 as c
import cva6_orchestrator_v116 as o

class CompactSafety(unittest.TestCase):
    def test_retrieval_omits_bulk_but_retains_relevant_evidence(self):
        report=SimpleNamespace(model_id='model')
        candidate=dict(id='EXPLORE_M_GENERATOR',profile='DRVFUZZ_CVA6_RV64_PROVEN',example_bin_ids=['missing'])
        plan=dict(candidates=[candidate,dict(id='UNSUPPORTED')],coverage={'covered':506,'total':2275},
            compact_experience={},relevant_matrix_rows=[{'Cov ID':'COV-013'},{'Cov ID':'COV-014'}])
        feedback=dict(candidate_new_bins=['x']*10000,absent_baseline_bins=['y']*10000,provenance={'huge':'hash'},candidate_new_count=44,target={'isolated':0})
        context=c.retrieval(report,plan,feedback,[])
        self.assertLess(len(json.dumps(context)),3000)
        self.assertEqual(context['latest_verified_feedback']['candidate_new_count'],44)
        self.assertEqual(context["candidates"][0]["example_bin_ids"],['missing'])
        self.assertEqual(len(context['candidates']),1)
        self.assertEqual(context['matrix_rows'],[{'Cov ID':'COV-013'}])
        self.assertEqual(len(feedback['candidate_new_bins']),10000)
        plan['candidates']=[]
        with self.assertRaises(ValueError):c.retrieval(report,plan,feedback,[])

    def test_resume_binding_age_model_and_live_label(self):
        binding={'round':'round1i','baseline_sha256':'hash','feedback_sha256':'feedback'}
        report=SimpleNamespace(model_id='model',covered=506,total=2275)
        base=dict(resume_binding=binding,model_id='model',coverage={'covered':506,'total':2275},
            llm_model=c.MODEL,created_at_utc=datetime.now(timezone.utc).isoformat(),planner=c.LIVE_PLANNER,decision={'first_check':'Generate one new ELF for round1i.'})
        with tempfile.TemporaryDirectory() as d, patch.object(o,'feasible'):
            path=Path(d)/'plan.json'
            path.write_text(json.dumps(base));o.resume(path,binding,report,True)
            for field,value in [('resume_binding',dict(binding,round='round1j')),('resume_binding',dict(binding,baseline_sha256='new')),('resume_binding',dict(binding,feedback_sha256='new')),('decision',{'first_check':'Generate one ELF for round1h.'}),('model_id','wrong'),('llm_model','wrong'),('planner','MOCK_NOT_MEASURED'),('created_at_utc',(datetime.now(timezone.utc)-timedelta(hours=7)).isoformat()),('created_at_utc',(datetime.now(timezone.utc)+timedelta(hours=1)).isoformat())]:
                with self.subTest(field=field,value=value):
                    path.write_text(json.dumps(dict(base,**{field:value})))
                    with self.assertRaises(ValueError):o.resume(path,binding,report,True)

    def test_bare_historical_round_is_not_a_generation_request(self):
        with patch.object(o.runner,'checked_plan',return_value=dict(id='EXPLORE_M_GENERATOR',profile='DRVFUZZ_CVA6_RV64_PROVEN')):
            with self.assertRaises(ValueError):o.feasible({'decision':{'first_check':'round1h'}})

    def bridge(self, response=None, error=None):
        with tempfile.TemporaryDirectory() as d:
            directory=Path(d);bridge=directory/'bridge';bridge.mkdir()
            if response is not None:(bridge/'response.json').write_text(json.dumps(response))
            calls=0
            def fake(args,**kwargs):
                nonlocal calls
                calls+=1
                if calls==1:return SimpleNamespace(stdout='C:\\Temp')
                if calls==2:return SimpleNamespace(stdout=d)
                if calls==3:return SimpleNamespace(stdout='C:\\Temp\\bridge.ps1')
                if error:raise error
                return SimpleNamespace(returncode=0,stderr='')
            with patch.object(c,"PROVIDER","windows-ollama"),patch.object(c.subprocess,'run',side_effect=fake),patch.object(c.tempfile,'mkdtemp',return_value=str(bridge)):
                try:
                    value=c.live_choose({'candidates':[]},directory,'qwen',30)
                except Exception:
                    value=None
                metrics=json.loads((directory/'qwen_metrics.json').read_text())
                return value,metrics

    def test_bridge_retains_ollama_timings(self):
        response=dict(model=c.MODEL,done=True,done_reason='stop',message={'content':'{"action_id":"x"}'},prompt_eval_count=400,total_duration=12,eval_duration=4)
        value,metrics=self.bridge(response)
        self.assertEqual(value,{'action_id':'x'})
        self.assertEqual(metrics['prompt_eval_count'],400)
        self.assertEqual(metrics['total_duration'],12)
        self.assertGreater(metrics['prompt_bytes'],0)

    def test_truncated_response_never_becomes_plan(self):
        value,metrics=self.bridge(dict(model=c.MODEL,done=True,done_reason='length',message={'content':'{}'}))
        self.assertIsNone(value);self.assertIn('truncated',metrics['error'])

    def test_outer_timeout_recorded_without_retry(self):
        value,metrics=self.bridge(error=subprocess.TimeoutExpired('powershell',50))
        self.assertIsNone(value);self.assertEqual(metrics['error_type'],'TimeoutExpired')
        self.assertEqual(metrics['status'],'FAILED')

    def test_prompt_budget_stops_before_bridge(self):
        with tempfile.TemporaryDirectory() as d,patch.object(c.subprocess,'run') as run:
            with self.assertRaises(ValueError):c.live_choose({'candidates': [], 'bulk':'x'*11000},Path(d),'qwen',30)
            run.assert_not_called()

    def test_no_live_call_in_mock_plan_only_and_no_generator(self):
        # Real baseline/profile and memory exercised by integration dry-run separately.
        with patch('sys.argv',['orchestrator','--execute','--plan-only']):
            with self.assertRaises(SystemExit):o.main()

if __name__=='__main__':unittest.main()
