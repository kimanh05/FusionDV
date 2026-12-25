import unittest
from cva6_differential_gate import validate,commits
class GateTests(unittest.TestCase):
 def test_policy(self):
  a=[dict(pc=1,raw=2,writes={'f1':3})]
  self.assertEqual(validate(a,a,traps_dut=[],traps_spike=[],provenance_ok=True)['status'],'PASS_SCOPED')
  self.assertEqual(validate(a,a,provenance_ok=True)['status'],'INCONCLUSIVE')
  for b in ([],a+a,[dict(pc=1,raw=2,writes={'f1':4})]):
   self.assertEqual(validate(a,b,provenance_ok=True)['status'],'FAIL')
  self.assertEqual(validate(a,a)['status'],'FAIL')
  self.assertEqual(validate(a,a,traps_dut=[{'pc':1,'cause':3,'tval':1}],traps_spike=[],provenance_ok=True)['status'],'FAIL')
 def test_parse(self):
  self.assertEqual(commits('core   0: 3 0x80000000 (0x53) f18 0xffffffff4f2543d6',True,0x80000000,0x80001000)[0]['writes']['f18'],0xffffffff4f2543d6)
if __name__=='__main__': unittest.main()
