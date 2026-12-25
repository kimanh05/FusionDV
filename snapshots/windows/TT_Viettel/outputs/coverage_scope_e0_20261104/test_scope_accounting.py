import tempfile
import unittest
from pathlib import Path
import cva6_verilator_bridge as b

class ScopeAccountingTest(unittest.TestCase):
    def load(self, records):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'coverage.dat'
            p.write_text('# SystemC::Coverage-3\n'+records)
            return b.read_covergroups(p)
    def rec(self, bid='cg_test.cp.hit', hits=0, kind='', suffix=''):
        return "C '\x01t\x02covergroup\x01h\x02"+bid+("\x01bin_type\x02"+kind if kind else '')+suffix+"' "+str(hits)+"\n"
    def test_metadata_after_h_and_ignored_hit_keeps_raw(self):
        x=self.load(self.rec(hits=7,kind='ignore',suffix='\x01n\x0219'))
        self.assertEqual(x['cg_test.cp.hit'],7)
        self.assertEqual(b.accounting(b.scope_rows(x)),dict(raw_total=1,raw_hit=1,applicable_total=0,applicable_hit=0,excluded_total=1))
    def test_legacy_mapping_and_unknown_exclusion(self):
        x=self.load(self.rec(hits=2));self.assertEqual(x,{'cg_test.cp.hit':2})
        with self.assertRaises(ValueError):b.scope_rows(x,{'cg_missing.cp.x':'reason'})
    def test_mixed_model_rejected_even_with_same_ids(self):
        x=self.load(self.rec());y=self.load(self.rec(kind='ignore'))
        self.assertEqual(b.fingerprint(x),b.fingerprint(y))
        with self.assertRaises(ValueError):b.merge_covergroups([x,y])
        z=self.load(self.rec(bid='cg_other.cp.hit'))
        with self.assertRaises(ValueError):b.merge_covergroups([x,z])
    def test_merge_sum_and_count_independent_fingerprint(self):
        x=self.load(self.rec(hits=2));y=self.load(self.rec(hits=5))
        self.assertEqual(b.model_fingerprint(x),b.model_fingerprint(y))
        self.assertEqual(b.merge_covergroups([x,y])['cg_test.cp.hit'],7)
    def test_original_fusiondv_adapter_and_report_traceability(self):
        import sys
        sys.path.insert(0,str(Path.home()/'fusiondv-cva6-integration-v110'))
        from src.coverage.coverage_adapter import parse_report, compare_reports
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'native.dat'
            p.write_text('# SystemC::Coverage-3\n'+self.rec(hits=1)+self.rec('cg_test.cp.ignored',hits=4,kind='ignore'))
            bins=b.read_covergroups(p)
            report=b.make_report(bins=bins,path=p,run_id='before',config='cfg',model_id=b.fingerprint(bins),result='UNKNOWN')
            parsed=parse_report(report)
            self.assertEqual((parsed.covered,parsed.total),(1,1))
            self.assertEqual(report['accounting']['raw_hit'],2)
            self.assertEqual(len(report['evidence']['coverage_sha256']),64)
            after={**report,'run_id':'after'}
            self.assertEqual(compare_reports(parsed,parse_report(after))['delta_bins'],0)
            other=b.make_report(bins=bins,path=p,run_id='other',config='cfg',model_id=b.fingerprint(bins),result='UNKNOWN',exclusions={'cg_test.cp.hit':'reviewed scope'})
            self.assertNotEqual(report['model_id'],other['model_id'])

    def test_bad_records_and_duplicate_rejected(self):
        for records in [self.rec()+self.rec(),"C 'bad' -1\n",self.rec(suffix='\x01h\x02cg_other.cp.hit')]:
            with self.assertRaises(ValueError):self.load(records)

if __name__=='__main__':unittest.main()
