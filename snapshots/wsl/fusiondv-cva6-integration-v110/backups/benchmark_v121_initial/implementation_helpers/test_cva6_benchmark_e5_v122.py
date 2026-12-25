import unittest
import cva6_benchmark_v122 as b
class Gate(unittest.TestCase):
 def test_no_stagnation(self):self.assertEqual(b.bmc_gate([],set(),{}),'SKIP_NOT_STAGNANT')
 def test_hit_in_arm(self):self.assertEqual(b.bmc_gate([],{b.formal.TARGET},{}),'SKIP_SUPPORTED_TARGET_ALREADY_HIT')
 def test_hit_in_baseline(self):self.assertEqual(b.bmc_gate([],set(),{b.formal.TARGET:1}),'SKIP_SUPPORTED_TARGET_ALREADY_HIT')
 def test_eligible(self):self.assertEqual(b.bmc_gate([dict(dut_completed=1,unique_new=0)]*5,set(),{}),'ELIGIBLE_BOUNDED_JALR_PROXY_ONLY')
 def test_error_not_stagnation(self):self.assertEqual(b.bmc_gate([dict(dut_completed=0,unique_new=0)]*5,set(),{}),'SKIP_NOT_STAGNANT')
 def test_recent_bmc_no_repeat(self):self.assertEqual(b.bmc_gate([dict(dut_completed=1,unique_new=0,action=b.g.STATE)]*5,set(),{}),'SKIP_FORMAL_ALREADY_ATTEMPTED_IN_WINDOW')
if __name__=='__main__':unittest.main()
