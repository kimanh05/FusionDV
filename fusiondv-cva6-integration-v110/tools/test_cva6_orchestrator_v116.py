import copy
import json
from pathlib import Path
import tempfile
import unittest
import fcntl
import shutil
import io
from contextlib import redirect_stdout
import cva6_dut_adapter_v116 as adapter
from unittest.mock import patch
import cva6_orchestrator_v116 as o

class Safety(unittest.TestCase):
    def setUp(self):
        self.plan = dict(decision=dict(first_check='Generate one new ELF for this round.'))
        self.chosen = dict(id='EXPLORE_M_GENERATOR',profile='DRVFUZZ_CVA6_RV64_PROVEN')

    def test_feasible(self):
        with patch.object(o.runner,'checked_plan',return_value=self.chosen):
            self.assertEqual(o.feasible(self.plan),self.chosen)

    def test_no_diagnostic_or_inspection_replay(self):
        for text in ('Repeat standalone diagnostic','Inspect assembly opcode presence','Verify exact operand','Generate 0x7fffffffffffffff'):
            with self.subTest(text=text), patch.object(o.runner,'checked_plan',return_value=self.chosen):
                self.plan['decision']['first_check']=text
                with self.assertRaises(ValueError): o.feasible(self.plan)

    def test_sequence_rejected(self):
        with patch.object(o.runner,'checked_plan',return_value=dict(id='SEQ_COMPRESSED_CONTROL',profile=None)):
            with self.assertRaises(ValueError): o.feasible(self.plan)

    def test_stale_evidence_propagates(self):
        with patch.object(o.runner,'checked_plan',side_effect=ValueError('stale')):
            with self.assertRaises(ValueError): o.feasible(self.plan)

    def test_no_overwrite(self):
        with tempfile.TemporaryDirectory() as d:
            target=Path(d)/'a.json'
            o.write(target,{'a':1})
            with self.assertRaises(FileExistsError): o.write(target,{'a':2})
            self.assertEqual(o.load(target),{'a':1})

    def test_failure_and_timeout_stop(self):
        for state in ('TIMEOUT','EXITED'):
            with patch.object(o.runner,'run_bounded',return_value=(1,state)):
                with self.assertRaises(RuntimeError): o.bounded([],Path('/tmp'),'fake',1)

    def test_rejected_live_plan_stops_without_retry(self):
        with tempfile.TemporaryDirectory() as d:
            fake=dict(candidates=[],compact_experience={},provenance={})
            with patch.object(o.generators,'candidate',return_value={}), patch.object(o.generators,'preflight'), patch.object(o.p,'build',return_value=(None,fake)), patch.object(o.compact,'retrieval',return_value={'rejected':[]}), patch.object(o.compact,'live_choose',return_value={}), patch.object(o.p,'validate_choice',side_effect=ValueError('bad')):
                with self.assertRaises(ValueError):o.choose(None,None,{},Path(d),'plan',False,1)
            self.assertTrue((Path(d)/'plan_rejection_0.json').exists())
            self.assertFalse((Path(d)/'plan.json').exists())

    def test_mock_execute_blocked(self):
        with patch('sys.argv',['orchestrator','--execute','--mock-qwen']):
            with self.assertRaises(SystemExit):o.main()

    def test_existing_id_does_not_replay(self):
        with tempfile.TemporaryDirectory() as d, patch.object(o.p,'ROOT',Path(d)):
            parent=Path(d)/'experiments/cva6_closure/orchestrator_v116/same'
            parent.mkdir(parents=True)
            with patch('sys.argv',['orchestrator','--run-id','same','--dry-run','--mock-qwen']),patch.object(o,'collect') as collect:
                with self.assertRaises(FileExistsError):o.main()
                collect.assert_not_called()

    def test_concurrent_round_fails_before_stages(self):
        with tempfile.TemporaryDirectory() as d,patch.object(o.p,'ROOT',Path(d)):
            parent=Path(d)/'experiments/cva6_closure/orchestrator_v116'
            parent.mkdir(parents=True)
            with (parent/'.orchestrator.lock').open('a') as lock:
                fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
                with patch('sys.argv',['orchestrator','--run-id','busy','--mock-qwen']),patch.object(o,'collect') as collect:
                    self.assertEqual(o.main(),2)
                    collect.assert_not_called()
            self.assertEqual(o.load(parent/'busy/result.json')['stages'],[])

    def test_adapter_accepts_manifest_and_rejects_tampering_without_dut(self):
        # Integration fixture: existing ELF, freshly built plan and manifest.
        # A live label is fixture data only; --execute is never supplied.
        old=o.p.ROOT/'experiments/cva6_closure/round1h/runner-20261023T102204-e074a1a18d/generated'
        report=o.p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json'
        with tempfile.TemporaryDirectory() as d:
            run=Path(d)
            (run/'generated').mkdir()
            for name in ('program.elf','program.S','testcase.json'):
                shutil.copy2(old/name,run/'generated'/name)
            _,plan=o.p.build(report)
            plan['planner']=o.compact.LIVE_PLANNER
            plan['resume_binding']={'round':'round1j'}
            plan['decision']=dict(action_id='EXPLORE_M_GENERATOR',reason='Bounded generation exploration.',first_check='Generate one new ELF this round.')
            planpath=run/'plan.json'
            o.write(planpath,plan)
            artifacts={str(x):o.p.sha(x) for x in (run/'generated').iterdir()}
            o.write(run/'result.json',dict(status='GENERATOR_COMPLETED',round='round1j',action='EXPLORE_M_GENERATOR',plan_path=str(planpath),plan_sha256=o.p.sha(planpath),artifacts=artifacts,profile_sha256=o.p.sha(o.runner.REGISTRY)))
            with patch.object(o,'resume'),patch.object(o,'latest_feedback',return_value={}),patch('sys.argv',['adapter','--runner',str(run),'--round','round1j','--dry-run']),patch.object(adapter.subprocess,'Popen',wraps=adapter.subprocess.Popen) as launches:
                with redirect_stdout(io.StringIO()) as output:
                    self.assertEqual(adapter.main(),0)
                self.assertEqual(json.loads(output.getvalue())['status'],'DRY_RUN_VALIDATED')
                with (run/'generated/program.elf').open('ab') as f:f.write(b'tampered')
                with redirect_stdout(io.StringIO()) as output:
                    self.assertEqual(adapter.main(),2)
                self.assertIn('hash mismatch',json.loads(output.getvalue())['error'])
                for call in launches.call_args_list:
                    self.assertNotIn('Variane_testharness',' '.join(map(str,call.args[0])))

if __name__=='__main__':unittest.main()
