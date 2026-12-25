import unittest,json,hashlib
from pathlib import Path
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
class Audit(unittest.TestCase):
 def test_ids(self):
  r=json.loads((HERE/'backend_mapping_202.json').read_text())
  old=json.loads((ROOT/'r7/review/applicability_202_memory_fence_20261111/review_202.json').read_text())
  self.assertEqual(len(r),202);self.assertEqual({x['bin_id'] for x in r},{x['bin_id'] for x in old})
 def test_no_invented_support(self):
  for x in json.loads((HERE/'backend_mapping_202.json').read_text()):
   for b in ('drvfuzz','cascade','bmc_proxy'):
    self.assertIn(x[b+'_support'],('UNSUPPORTED','UNRESOLVED'))
 def test_no_source_mutations(self):
  for p,d in json.loads((HERE/'input_hashes.json').read_text()).items():
   self.assertEqual(hashlib.sha256((ROOT/p).read_bytes()).hexdigest(),d,p)
if __name__=='__main__':unittest.main()
