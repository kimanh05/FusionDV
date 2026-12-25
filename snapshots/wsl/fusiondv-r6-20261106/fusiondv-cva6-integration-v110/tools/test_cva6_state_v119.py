import unittest
from pathlib import Path
from cva6_state_verify_v119 import check_trace,verify
from cva6_state_jalr_v119 import witness
import cva6_state_bmc_v118 as b
class StateReplayGuards(unittest.TestCase):
 def trace(self):
  return "3 0x80000008 (0x10128293) x 5 0x80000101\n3 0x8000000c (0x100280e7) x 1 0x80000010\n3 0x80000200 (0x00000317) x 6 0x80000200\n"
 def test_correlated_retirement(self):
  self.assertEqual(check_trace(self.trace(),0x80000101,256)["next_retired_pc"],"0x80000200")
 def test_wrong_input_rejected(self):
  with self.assertRaisesRegex(ValueError,"missing"):check_trace(self.trace(),0x80000103,256)
 def test_wrong_link_rejected(self):
  with self.assertRaisesRegex(ValueError,"link mismatch"):check_trace(self.trace().replace("x 1 0x80000010","x 1 0x80000014"),0x80000101,256)
 def test_wrong_target_rejected(self):
  with self.assertRaisesRegex(ValueError,"target mismatch"):check_trace(self.trace().replace("3 0x80000200","3 0x80000204"),0x80000101,256)
 def test_missing_target_rejected(self):
  with self.assertRaisesRegex(ValueError,"target mismatch"):check_trace("\n".join(self.trace().splitlines()[:2]),0x80000101,256)
 def test_unit_success_cannot_enable_agent(self):
  self.assertFalse(b.preflight()["execution_ready"])
if __name__=="__main__":unittest.main()
