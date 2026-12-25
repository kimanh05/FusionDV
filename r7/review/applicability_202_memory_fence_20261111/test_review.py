import unittest,json,csv,hashlib
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
class Review(unittest.TestCase):
 def test_set(self):
  rows=json.loads((HERE/'review_202.json').read_text())
  targets=json.loads((ROOT/'r7/target_registry/v1/registry.json').read_text())['targets']
  expected={r['bin_id'] for r in targets if not r['observed'] and r['feature_group'] in ('cg_memory_map','cg_fence_t')}
  self.assertEqual({r['bin_id'] for r in rows},expected);self.assertEqual(len(rows),202)
 def test_no_blanket_exclusion(self):
  rows=json.loads((HERE/'review_202.json').read_text())
  self.assertFalse(any(r['classification']=='OUT_OF_SCOPE_CONFIRMED' for r in rows))
  self.assertTrue(any(r['classification']=='IN_SCOPE_EXECUTABLE' for r in rows))
  self.assertTrue(all(r['classification']=='UNRESOLVED' for r in rows if r['feature_group']=='cg_fence_t'))
 def test_address(self):
  rows={r['bin_id']:r for r in json.loads((HERE/'review_202.json').read_text())}
  self.assertEqual(rows['cg_memory_map.cross_boundary_access.UART_start_x_R']['address'],'0x10020000')
  self.assertEqual(rows['cg_memory_map.cross_boundary_access.PLIC_end_minus_1_x_R']['address'],'0xfffffff')
 def test_inputs_unchanged(self):
  for p,d in json.loads((HERE/'input_hashes.json').read_text()).items():
   self.assertEqual(hashlib.sha256((ROOT/p).read_bytes()).hexdigest(),d,p)
if __name__=='__main__':unittest.main()
