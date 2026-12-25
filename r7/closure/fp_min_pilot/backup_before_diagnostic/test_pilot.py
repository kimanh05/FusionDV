import unittest
import pilot
class FPMin(unittest.TestCase):
 def test_independent_expected(self):
  p=pilot.plan(); result,flags=pilot.template.expected(p,p['cases'][0])
  self.assertEqual(result,0xffffffff80000000);self.assertEqual(flags,1)
 def test_registry(self):
  self.assertFalse(pilot.binding()['observed'])
 def test_source(self):
  s=pilot.assembly();self.assertIn('fcvt.w.d',s);self.assertIn('bne a0, t2, fail',s)
  self.assertIn('csrw mtvec',s);self.assertNotIn('0x7c',s)
 def test_no_false_pass(self):
  for r in ({},{'gate':'WITHHELD'},{'first_tohost':[1,3]}):
   d=pilot.admission({pilot.TARGET},r);self.assertFalse(d['target_checks_pass'])
   self.assertEqual(pilot.exit_status(d),2)
if __name__=='__main__':unittest.main()
