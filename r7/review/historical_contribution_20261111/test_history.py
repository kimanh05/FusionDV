import unittest,json
from pathlib import Path
P=Path(__file__).resolve().parent
class History(unittest.TestCase):
 def test_timeline_set_accounting(self):
  rows=json.loads((P/'timeline.json').read_text())
  o=v=0
  for r in rows:
   o+=len(r['new_observed_ids'])-len(r['lost_observed'])
   v+=len(r['new_validated_ids'])-len(r['lost_validated'])
   self.assertEqual((o,v),(r['observed_after'],r['validated_after']))
  self.assertEqual((o,v),(1664,1539))
 def test_no_campaign_observed_gain(self):
  rows=json.loads((P/'timeline.json').read_text())
  self.assertTrue(all(r['new_observed']==0 for r in rows if r['stage'] in ('R2','R3','R6','R7')))
if __name__=='__main__':unittest.main()
