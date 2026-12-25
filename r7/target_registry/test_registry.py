import unittest
import build
class RegistryTest(unittest.TestCase):
 def test_baseline(self):
  d=build.build();r=d['targets']
  self.assertEqual(len({x['bin_id'] for x in r}),1935)
  self.assertEqual(sum(x['observed'] for x in r),1664)
  self.assertEqual(sum(x['validated'] for x in r),1539)
  self.assertEqual(sum(not x['observed'] for x in r),271)
 def test_no_false_capability(self):
  for x in build.build()['targets']:
   self.assertEqual(x['admitted_exact_backends'],[])
   if x['feature_group']=='cg_fence_t':self.assertEqual(x['scope_status'],'HOLD_CUSTOM_SCOPE')
 def test_fresh(self):
  self.assertEqual(len(build.load(build.ROOT/'r7/target_registry/v1/registry.json')['targets']),1935)
if __name__=='__main__':unittest.main()
