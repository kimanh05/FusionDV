import unittest
import pilot
class TestPilot(unittest.TestCase):
    def test_patterns(self):
        source = pilot.assembly()
        self.assertEqual(source.count('csrw 0x7c3'), 5)
        self.assertEqual(source.count('bne t0, t1, fail'), 5)
        self.assertIn('csrw mtvec, t0', source)
        self.assertIn('srli t1, t1, 33', source)
    def test_completion_is_not_admission(self):
        result = pilot.admission(['a'], {'dut_completed': True, 'gate':'PASS_SCOPED'})
        self.assertEqual(result['run_gate_observed'], ['a'])
        self.assertEqual(result['plan_admitted_observed'], [])
    def test_mismatch_remains_raw(self):
        result = pilot.admission(['a','a'], {'gate':'WITHHELD'})
        self.assertEqual(result['raw'], ['a'])
        self.assertEqual(result['run_gate_observed'], [])
    def test_failed_selfcheck(self):
        result = pilot.admission(['a'], {'dut_completed':False}, sampling_review=True,
                                 selfcheck_review=True, mismatch_review=True)
        self.assertEqual(result['plan_admitted_observed'], [])
    def test_review_required(self):
        for omitted in ('sampling_review','selfcheck_review','mismatch_review'):
            flags = dict(sampling_review=True,selfcheck_review=True,mismatch_review=True)
            flags[omitted] = False
            self.assertFalse(pilot.admission(['a'], {'dut_completed':True}, **flags)['plan_admitted_observed'])
if __name__ == '__main__': unittest.main()
