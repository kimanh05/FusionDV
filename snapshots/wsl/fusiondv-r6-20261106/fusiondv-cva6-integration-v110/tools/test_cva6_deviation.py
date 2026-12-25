import unittest
from cva6_deviation import parse, has_differential_failure
P='[CVA6_COV][DEVIATION] '
def summary(n): return P+f'summary (   scenario mode): {n} event(s)'
def event(n): return P+f'DEV_074_EBREAK_TVAL #{n} @123: evidence'
class ParserTests(unittest.TestCase):
 def test_zero(self):
  self.assertEqual(parse(summary(0))['deviation_review'],'NO_MATCH_IN_LOG_NOT_ISA_PROOF')
 def test_events(self):
  for n in (1,3):
   p=parse('\n'.join([event(i+1) for i in range(n)]+[summary(n),P+f'DEV_074_EBREAK_TVAL {n}']))
   self.assertEqual(p['deviation_event_count'],n); self.assertFalse(p['deviation_parse_issues']); self.assertEqual(p['deviation_review'],'REVIEW_REQUIRED')
 def test_malformed(self):
  for line in (P+'summary (scenario mode): zero event(s)',P+'unknown',P+'DEV_074_EBREAK_TVAL 1'):
   self.assertEqual(parse(line)['deviation_review'],'REVIEW_REQUIRED')
 def test_conflict(self):
  for log in (event(1)+'\n'+summary(0),summary(0)+'\n'+summary(1),event(2)+'\n'+summary(1),event(1)+'\n'+P+'DEV_074_EBREAK_TVAL 2'):
   self.assertTrue(parse(log)['deviation_parse_issues'])
 def test_mismatch(self):
  for log in (summary(0)+'\ndifferential mismatch',summary(0)+'\nFATAL failure'):
   self.assertEqual(parse(log)['deviation_review'],'REVIEW_REQUIRED')
  self.assertEqual(parse(summary(0),True)['deviation_review'],'REVIEW_REQUIRED')
 def test_structured_differential(self):
  for r in ({'differential_status':'FAIL'},{'differential_validation':{'status':'MISMATCH'}},{'register_write_differences':[{'pc':1}]}):
   self.assertTrue(has_differential_failure(r))
   self.assertEqual(parse(summary(0),has_differential_failure(r))['deviation_review'],'REVIEW_REQUIRED')
  self.assertFalse(has_differential_failure({'differential_status':'INCONCLUSIVE'}))
 def test_tamper_hash(self):
  self.assertNotEqual(parse(summary(0))['deviation_log_sha256'],parse(summary(1))['deviation_log_sha256'])
if __name__=='__main__': unittest.main()
