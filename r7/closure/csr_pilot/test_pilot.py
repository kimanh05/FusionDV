import unittest
import pilot
class TestPilot(unittest.TestCase):
    def test_allowlist(self):
        for csr in (0x7c0,0x7c1,0x7c2,0x7c3,0x7c4,0x7b0,0x999,True):
            with self.assertRaises(ValueError): pilot.require_csr(csr)
    def test_storage_contract(self):
        s=pilot.assembly()
        self.assertNotIn('0x7c',s)
        self.assertEqual(s.count('bne t0, t1, fail'),4)
        self.assertIn('csrw mtvec, t0',s)
        with self.assertRaises(ValueError): pilot.assembly(0x305)
    def test_no_boolean_waiver(self):
        with self.assertRaises(TypeError): pilot.admission(['x'],{},sampling_review=True)
    def test_missing_evidence(self):
        s=pilot.admission(['x','x'],{'dut_completed':True,'gate':'PASS_SCOPED'})
        self.assertEqual(s['raw'],['x']);self.assertEqual(s['plan_admitted_observed'],[])
        self.assertEqual(pilot.exit_status(s),2)
    def test_negative_cases(self):
        for r in ({'first_tohost':[1,3]}, {'oracle':{'TRAP':{'status':'FAIL'}}},
                  {'gate':'WITHHELD'}, {'dut_completed':False}, {'spike_returncode':1}):
            s=pilot.admission(['x'],r)
            self.assertEqual(s['testcase_status'],'FAIL_OR_INCOMPLETE')
            self.assertEqual(pilot.exit_status(s),2)
    def test_live01_regression(self):
        import json
        r=json.loads((pilot.ROOT/'r7/closure/csr_pilot/live01/summary.json').read_text())['result']
        self.assertEqual(pilot.exit_status(pilot.admission(['x'],r)),2)
if __name__=='__main__': unittest.main()
