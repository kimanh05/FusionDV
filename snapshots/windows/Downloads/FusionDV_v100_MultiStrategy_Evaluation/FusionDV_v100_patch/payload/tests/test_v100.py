"""Fast, deterministic tests. Do NOT call external DRVFuzz, Spike or Ollama."""
from __future__ import annotations
import json
from pathlib import Path
import subprocess
import sys
import unittest
from unittest.mock import patch

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT))
from src.core import fusiondv_agent_v100 as ag
from tools import benchmark_router_v100 as br
from tools import benchmark_iss_v100 as bi

class TestV100(unittest.TestCase):
    def test_goal_mapping_all(self):
        for goal in ag.DATA_GOALS:
            self.assertEqual(ag.goal_strategy(goal),'DATA')
        for goal in ag.SEQUENCE_GOALS:
            self.assertEqual(ag.goal_strategy(goal),'SEQUENCE')
        with self.assertRaises(ValueError):ag.goal_strategy('GHOST')

    def test_registry(self):
        x=ag.registry_plan('DIV_OVERFLOW',1,'registry')
        self.assertTrue(x['capability_match'])
        self.assertEqual(x['sdmodel_probability'],1)
        x=ag.registry_plan('LW_ADD_ADJACENT_RAW',1,'registry')
        self.assertEqual(x['strategy'],'SEQUENCE')
        self.assertTrue(x['capability_match'])
        self.assertEqual(ag.registry_plan('DIV_OVERFLOW',1,'rule')['sdmodel_probability'],.5)
        self.assertEqual(ag.registry_plan('DIV_OVERFLOW',2,'rule')['sdmodel_probability'],.75)

    def test_wrong_route_rejected(self):
        x=ag.registry_plan('LW_ADD_ADJACENT_RAW',1,'always_data')
        self.assertFalse(x['capability_match'])
        with self.assertRaises(ag.PlanError):
            ag.execute_backend('LW_ADD_ADJACENT_RAW',x,None,'run',1)

    def test_strict_values(self):
        valid={'strategy':'DATA','probability':.5,'profile':'hazard','reason':'corner'}
        self.assertTrue(ag.validate_plan(valid,'DIV_OVERFLOW')['capability_match'])
        for p in [.501,'0.5',True,1.2]:
            with self.subTest(p=p),self.assertRaises(ag.PlanError):
                ag.validate_plan({**valid,'probability':p},'DIV_OVERFLOW')
        with self.assertRaises(ag.PlanError):
            ag.validate_plan({**valid,'strategy':'SimFuzz'},'DIV_OVERFLOW')

    def test_json_decode_and_bad_input(self):
        obj=ag._decode_response('```json\n{"strategy":"SEQUENCE"}\n```')
        self.assertEqual(obj['strategy'],'SEQUENCE')
        with self.assertRaises(ValueError):ag._decode_response('not json')

    def test_llm_mock_request(self):
        class Response:
            def __enter__(self):return self
            def __exit__(self,*a):pass
            def read(self):
                reply={'message':{'content':json.dumps({'strategy':'DATA','probability':1.0,'profile':'hazard','reason':'numeric goal'})}}
                return json.dumps(reply).encode('utf-8')
        with patch.object(ag,'urlopen',return_value=Response()) as mocked:
            p=ag.llm_plan('DIV_OVERFLOW',None,model='test-mock',url='http://127.0.0.1:11434/api/chat')
            self.assertEqual(p['strategy'],'DATA')
            self.assertTrue(p['capability_match'])
            mocked.assert_called_once()

    def test_metrics(self):
        rows=[{'policy':'registry','valid_plan':True,'capability_match':True,'planning_seconds':0.1,'error':'', 'expected_strategy':'DATA','strategy':'DATA'},
              {'policy':'registry','valid_plan':True,'capability_match':False,'planning_seconds':0.2,'error':'', 'expected_strategy':'SEQUENCE','strategy':'DATA'}]
        s=br.summarize(rows,['registry'])['registry']
        self.assertEqual(s['route_accuracy'],.5)
        self.assertEqual(s['per_strategy']['SEQUENCE']['correct'],0)
        self.assertEqual(bi.extract_result('hello\nRESULT_JSON=C:\\x\\result.json\n'),'C:\\x\\result.json')

    def test_real_backend_wiring_with_mock_only(self):
        from types import SimpleNamespace
        class Executor:
            def execute_data(self,goal,planned,opts,prior):
                self_data.append((goal,planned["sdmodel_probability"],opts.policy))
                return {"status":"MISS","feedback":{"fake":True}}
            def execute_sequence(self,goal,planned,opts,run_id,attempt):
                self_seq.append((goal,planned["profile"],opts.seed))
                return {"status":"MISS","feedback":{"fake":True}}
        self_data=[];self_seq=[]
        opts=SimpleNamespace(model="mock",ollama_url="local",distro="Ubuntu",
                             wsl_timeout=1,spike_timeout=1,seed=43,instr_cnt=300,
                             hazard_ratio=4,loadstore_ratio=4,gen_timeout=60,gcc_timeout=60)
        with patch.object(ag,"load_v093",return_value=Executor()):
            r=ag.execute_backend('DIV_OVERFLOW',ag.registry_plan('DIV_OVERFLOW',1),opts,'id',1)
            self.assertEqual(r['status'],'MISS')
            r=ag.execute_backend('LW_ADD_ADJACENT_RAW',ag.registry_plan('LW_ADD_ADJACENT_RAW',1),opts,'id',1)
            self.assertEqual(r['status'],'MISS')
        self.assertEqual(self_data,[('DIV_OVERFLOW',1.0,'fixed')])
        self.assertEqual(self_seq,[('LW_ADD_ADJACENT_RAW','hazard',43)])

    def test_legacy_interface_present(self):
        source=(ROOT/'src/core/fusiondv_run_v093.py').read_text('utf-8')
        for needle in ['def execute_data(', 'def execute_sequence(', 'def load_agent(']:
            self.assertIn(needle,source)

    def test_launcher_dry_run(self):
        p=subprocess.run([sys.executable,str(ROOT/'fusiondv.py'),'agent-v1','--goal','DIV_OVERFLOW','--policy','registry','--plan-only'],
                         cwd=ROOT,capture_output=True,text=True,timeout=20)
        self.assertEqual(p.returncode,0,p.stderr)
        self.assertIn('capability_match=True',p.stdout)
        self.assertIn('NOT_RUN',p.stdout)

if __name__=='__main__':unittest.main()
