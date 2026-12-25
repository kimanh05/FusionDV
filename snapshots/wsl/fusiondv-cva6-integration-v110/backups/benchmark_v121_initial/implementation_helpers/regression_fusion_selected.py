from pathlib import Path
import sys,unittest
r=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path[:0]=[str(r),str(r/'tools')]
s=unittest.TestSuite();loader=unittest.TestLoader()
for p in ('test_coverage_adapter.py','test_closure_campaign.py','test_cascade_v117.py'):
 s.addTests(loader.discover(str(r/'tests'),pattern=p))
raise SystemExit(not unittest.TextTestRunner(verbosity=2).run(s).wasSuccessful())
