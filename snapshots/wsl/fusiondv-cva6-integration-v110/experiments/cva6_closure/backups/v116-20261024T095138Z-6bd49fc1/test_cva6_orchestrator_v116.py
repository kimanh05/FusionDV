import copy
import json
from pathlib import Path
import tempfile
import unittest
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

    def test_replan_twice_then_stop(self):
        with tempfile.TemporaryDirectory() as d:
            fake=dict(candidates=[],compact_experience={},provenance={})
            with patch.object(o.p,'build',return_value=(None,fake)), patch.object(o.p,'windows_ollama_choose',return_value={}), patch.object(o.p,'validate_choice',side_effect=ValueError('bad')):
                with self.assertRaises(ValueError):o.choose(None,None,{},Path(d),'plan',False,1)
            self.assertTrue((Path(d)/'plan_rejection_1.json').exists())
            self.assertFalse((Path(d)/'plan.json').exists())

    def test_mock_execute_blocked(self):
        with patch('sys.argv',['orchestrator','--execute','--mock-qwen']):
            with self.assertRaises(SystemExit):o.main()

if __name__=='__main__':unittest.main()
