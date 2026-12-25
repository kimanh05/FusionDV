import importlib.util
import json
from pathlib import Path
import tempfile
import unittest

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('gap_audit',HERE/'build_gap_audit.py')
a=importlib.util.module_from_spec(spec);spec.loader.exec_module(a)

class Classification(unittest.TestCase):
    def test_no_route_is_not_unreachable(self):
        self.assertEqual(a.classify({'GPR_RESULT'},False,None,False,False,{}),'STIMULUS_OR_REACHABILITY_UNRESOLVED')
    def test_oracle_block_is_not_no_stimulus(self):
        self.assertEqual(a.classify({'MICROARCH'},False,None,False,True,{}),'INDEPENDENT_ORACLE_MISSING')
    def test_prior_eligible_does_not_change_checkpoint(self):
        self.assertEqual(a.classify({'GPR_RESULT'},True,None,False,True,{}),'EXISTING_VALIDATION_EVIDENCE_NOT_IN_CHECKPOINT')
    def test_sources_not_routes_establish_sampler_conflict(self):
        self.assertEqual(a.classify({'GPR_RESULT'},False,None,True,False,{}),'SAMPLER_CONTRADICTION_REVIEW')
    def test_exact_issue_binding_survives_regex_escaping(self):
        issue={'affected_bins_or_groups':{},'bin_summary':{'bins':[{'id':'cg_a.cp.x'}]}}
        self.assertTrue(a.matches_issue('cg_a.cp.x',issue));self.assertFalse(a.matches_issue('cg_a.cp.y',issue))
    def test_benchmark_phase_checkpoint_arm_seed_depth(self):
        with tempfile.TemporaryDirectory() as td:
            r=Path(td);p=r/'r7/bench/runs/ext1/R7/ucb/seed5/summary.json';p.parent.mkdir(parents=True);p.write_text('{}')
            self.assertIn(p,a.campaign_summary_paths(r))

class CompleteInventory(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=json.loads((HERE/'results_complete/holes_396.json').read_text())
        cls.summary=json.loads((HERE/'results_complete/summary.json').read_text())
    def test_exact_open_set_unique(self):
        _,scope,_,val,_=a.orch.load_checkpoint('R7');ids=[r['bin_id'] for r in self.rows]
        self.assertEqual(len(ids),396);self.assertEqual(set(ids),scope-val);self.assertEqual(len(set(ids)),396)
    def test_bound_and_partition(self):
        self.assertEqual(sum(self.summary['primary_gaps'].values()),396)
        self.assertEqual(sum(bool(r['no_reference_classes']) for r in self.rows),315)
        self.assertEqual(self.summary['current_contract_upper_bound'],1620)
        self.assertLess(1620,1742)
    def test_priority_20_open_and_evidence_present(self):
        priority=json.loads((HERE/'results_complete/priority_20.json').read_text())
        self.assertEqual(len(priority),20);self.assertEqual(len({x['bin_id'] for x in priority}),20)
        for row in priority:
            self.assertIn(row['bin_id'],{x['bin_id'] for x in self.rows})
            self.assertNotEqual(row['primary_gap'],'KNOWN_ISSUE_BLOCKING_CURRENT_CREDIT')
            self.assertTrue(row['trigger']['sample_calls']);self.assertTrue(row['source_sha256'])
            self.assertTrue(row['historical_requested_tests'] or row['audit_runs'] or row['legacy_campaign_history'])
    def test_all_conditions_and_methods_recorded(self):
        for row in self.rows:
            self.assertTrue(row['trigger']['declaration']);self.assertTrue(row['trigger']['sample_calls'])
            self.assertTrue(row['required_oracle_classes']);self.assertEqual(len(row['method_assessments']),6)
            self.assertFalse(row['proposals_are_integrated'])
    def test_benchmark_gains_not_discarded_or_credited(self):
        self.assertEqual(self.summary['campaign_gain_bins'],5)
        self.assertEqual(self.summary['validated'],1539)
    def test_no_reference_not_satisfied_by_fabricated_pass_status(self):
        row=next(r for r in self.rows if r['no_reference_classes'])
        table,boot=a.orch.wt.oracle_tables()
        missing=a.oracle.unmet(row['bin_id'],table,{c:{'status':'PASS'} for c in row['required_oracle_classes']},
                              boot.get(row['bin_id'],0)+1,boot)
        self.assertTrue(set(row['no_reference_classes'])<=set(missing))
    def test_hpm_native_array_offset_resolved(self):
        row=next(r for r in self.rows if r['bin_id']=='cg_perf.cp_hpm_scenario.hpm[0]_x_machine_write')
        self.assertEqual(row['trigger']['array_index_resolution']['hpm_counter'],3)
    def test_no_new_registered_bmc_target(self):
        self.assertFalse(any(row['current_bmc_available'] for row in self.rows))
    def test_pending_and_partial_docs_preserved(self):
        self.assertEqual(sum(r['pending_audit'] for r in self.rows),85)
        self.assertEqual(self.summary['verified_document_crosswalks'],0)

if __name__=='__main__':unittest.main()
