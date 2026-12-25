import importlib.util
import json
from pathlib import Path
import tempfile
import unittest
from unittest import mock

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('observed_audit',HERE/'analyze_observed.py')
a=importlib.util.module_from_spec(spec);spec.loader.exec_module(a)

class SetSemantics(unittest.TestCase):
    def test_delta_validated_can_exceed_observed(self):
        r=a.decompose({'old'},{'v'},set(),{'old'})
        self.assertEqual(r['validated_only'],['old'])
        self.assertEqual(r['validated_from_baseline_observed'],['old'])
    def test_raw_observed_is_updated_even_if_run_gate_fails(self):
        obs=set();val=set()
        with mock.patch.object(a.orch.wt,'oracle_tables',return_value=({'g.cp.b':['GPR_RESULT']},{})):
            no,nv,_=a.orch.wt.credit_bins({'g.cp.b'},obs,val,{'g.cp.b':1},False,{})
        self.assertEqual(no,['g.cp.b']);self.assertFalse(nv);self.assertEqual(obs,{'g.cp.b'});self.assertFalse(val)
    def test_later_pass_can_validate_an_already_observed_bin(self):
        obs={'g.cp.b'};val=set()
        with mock.patch.object(a.orch.wt,'oracle_tables',return_value=({'g.cp.b':['GPR_RESULT']},{})):
            no,nv,_=a.orch.wt.credit_bins({'g.cp.b'},obs,val,{'g.cp.b':1},True,{'GPR_RESULT':{'status':'PASS'}})
        self.assertEqual(no,[]);self.assertEqual(nv,['g.cp.b'])
    def test_discovery_handles_workspace_and_benchmark_layouts(self):
        with tempfile.TemporaryDirectory() as td:
            r=Path(td)
            for name in ['runs/a/campaign_config.json','r7/bench/runs/p/R7/gpt/seed1/campaign_config.json']:
                p=r/name;p.parent.mkdir(parents=True);p.write_text('{}')
            self.assertEqual(len(a.campaign_paths(r)),2)

class ArchivedEvidence(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.out=HERE/'results_final'
        cls.s=json.loads((cls.out/'summary.json').read_text())
        cls.c=json.loads((cls.out/'campaigns.json').read_text())
    def test_exact_271_unobserved_ids_and_125_observed_unvalidated(self):
        _,scope,obs,val,_=a.orch.load_checkpoint('R7')
        rows=json.loads((self.out/'unobserved_271.json').read_text())
        self.assertEqual(len(rows),271);self.assertEqual({x['bin_id'] for x in rows},scope-obs)
        older=json.loads((self.out/'observed_unvalidated_125.json').read_text())
        self.assertEqual(len(older),125);self.assertEqual({x['bin_id'] for x in older},obs-val)
    def test_generation_classification_never_uses_missing_oracle_as_hit_block(self):
        rows=json.loads((self.out/'unobserved_271.json').read_text())
        self.assertTrue(all(not x['independent_oracle_absence_is_hit_blocker'] for x in rows))
        self.assertTrue(all(x['primary_gap']!='INDEPENDENT_ORACLE_MISSING' for x in rows))
    def test_seed102_decomposition(self):
        c=next(x for x in self.c if x['seed']==102);d=c['decomposition']
        self.assertEqual((len(c['observed_gain']),len(c['validated_gain'])),(47,48))
        self.assertEqual((len(d['both']),len(d['validated_only']),len(d['observed_only'])),(21,27,26))
        self.assertEqual(d['validated_only'],d['validated_from_baseline_observed'])
        self.assertEqual(sum(len(x['new_observed']) for x in c['attempts']),47)
        self.assertEqual(sum(len(x['new_validated']) for x in c['attempts']),48)
    def test_union_and_attribution(self):
        self.assertEqual((self.s['GPT_observed_union_gain'],self.s['GPT_validated_union_gain']),(49,48))
        self.assertEqual((self.s['GPT_observed_overlap'],self.s['GPT_validated_overlap']),(26,16))
        self.assertEqual((self.s['GPT_new_observed_beyond_R7'],self.s['GPT_validated_beyond_R7']),(0,3))
    def test_scoped_pass_is_not_blanket_all_class_pass(self):
        for c in self.c:
            self.assertTrue(all(x['gate']=='PASS_SCOPED' for x in c['attempts']))
            self.assertTrue(any(x['failing_classes'] for x in c['attempts']))
    def test_all_13_attempts_recomputed_from_existing_artifacts(self):
        self.assertEqual(sum(len(c['attempts']) for c in self.c),13)
        self.assertTrue(all(x['archived_trace_oracles_recomputed'] for c in self.c for x in c['attempts']))
    def test_priority30_unique_and_unobserved(self):
        p=json.loads((self.out/'priority_30.json').read_text());rows=json.loads((self.out/'unobserved_271.json').read_text())
        self.assertEqual(len(p),30);self.assertEqual(len({x['bin_id'] for x in p}),30)
        self.assertTrue({x['bin_id'] for x in p}<={x['bin_id'] for x in rows})
    def test_audit_diagnostics_do_not_replace_frozen_baseline(self):
        self.assertEqual(self.s['R7']['observed'],1664)
        self.assertEqual(self.s['audit_scope_pass_union'],1604)
        self.assertEqual((self.s['observed125_scope_pass'],self.s['observed125_only_void']),(65,60))
        self.assertEqual(len(self.s['raw_audit_new_unobserved']),4)

if __name__=='__main__':unittest.main()
