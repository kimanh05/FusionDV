import unittest
import pilot
class FPMin(unittest.TestCase):
 def test_independent_expected(self):
  p=pilot.plan(); result,flags=pilot.template.expected(p,p['cases'][0])
  self.assertEqual(result,0xffffffff80000000);self.assertEqual(flags,1)
 def test_registry(self):
  self.assertFalse(pilot.binding()['observed'])
 def test_source(self):
  s=pilot.assembly();self.assertIn('fcvt.w.d',s);self.assertIn('bne a0, t2, result_mismatch',s)
  self.assertIn('csrw mtvec',s);self.assertNotIn('0x7c',s)
 def test_no_false_pass(self):
  for r in ({},{'gate':'WITHHELD'},{'first_tohost':[1,3]}):
   d=pilot.admission({pilot.TARGET},r);self.assertFalse(d['target_checks_pass'])
   self.assertEqual(pilot.exit_status(d),2)
if __name__=='__main__':unittest.main()

class Diagnostics(unittest.TestCase):
 def test_branches_and_signature(self):
  s=pilot.assembly()
  for label in ('result_mismatch:','fflags_mismatch:','unexpected_trap:','diagnostic_signature:'):
   self.assertIn(label,s)
  for csr in ('mcause','mepc','mtval'): self.assertIn(csr,s)
  self.assertIn('fcvt.w.d a0, fa5, rtz',s)
  self.assertIn('sd s0, 40(t5)',s)
 def test_fail_status(self):
  import tempfile
  from pathlib import Path
  with tempfile.TemporaryDirectory() as d:
   x=pilot.collect_diagnostics(Path(d),dict(dut_status='EXITED',dut_returncode=1))
   self.assertEqual(x['status'],'DUT_FAIL')
 def test_old_trace_flags_branch(self):
  s=(pilot.ROOT/'r7/closure/fp_min_pilot/live01/trace_rvfi_hart_00.dasm').read_text()
  self.assertIn('(0xc2079553) x10 0xffffffff80000000',s)
  self.assertIn('(0x00102e73) x28 0x0000000000000010',s)

class InwardProfiles(unittest.TestCase):
 def test_inward_expected(self):
  import struct
  old=(pilot.OPERAND,pilot.ROUNDING)
  try:
   pilot.OPERAND=struct.unpack('>Q',struct.pack('>d',-2147483647.75))[0]
   for rm in ('RDN','RNE'):
    pilot.ROUNDING=rm
    p=pilot.plan()
    self.assertEqual(pilot.template.expected(p,p['cases'][0]),(0xffffffff80000000,1))
    self.assertIn('fcvt.w.d a0, fa5, '+rm.lower(),pilot.assembly())
  finally: pilot.OPERAND,pilot.ROUNDING=old
