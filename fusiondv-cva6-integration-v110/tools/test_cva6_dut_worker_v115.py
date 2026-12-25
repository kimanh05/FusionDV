import importlib.util
from pathlib import Path
import tempfile
import unittest
import subprocess
import sys
import cva6_dut_worker_v115 as w

class WorkerTests(unittest.TestCase):
    def test_negative_cli(self):
        for args in (['--timeout', '0'], ['--max-cycles', '30001'], ['--execute', '--dry-run'], ['--merge-coverage'], ['--runner', '/tmp/fusiondv-v115-no-such-runner']):
            with self.subTest(args=args):
                r = subprocess.run([sys.executable, str(Path(w.__file__)), *args], capture_output=True, text=True, timeout=20)
                self.assertNotEqual(r.returncode, 0, r.stdout)
    def test_completion(self):
        success = '*** SUCCESS *** (tohost = 0)'
        self.assertEqual(w.classify(0, success), 'DUT_COMPLETED')
        self.assertEqual(w.classify(1, success), 'DUT_ERROR')
        self.assertEqual(w.classify(124, success), 'TIMEOUT')
        self.assertEqual(w.classify(137, ''), 'TIMEOUT')
        self.assertEqual(w.classify(0, 'SUCCESS (tohost = 0)'), 'COMPLETION_UNPROVEN')
        self.assertEqual(w.classify(0, '*** SUCCESS *** (tohost = 1)'), 'COMPLETION_UNPROVEN')

    def test_comparison(self):
        class Bridge:
            def read_covergroups(self, p):
                return {'old': 1, w.TARGET: 0} if p == 'before' else {'old': 0, w.TARGET: 2}
            def fingerprint(self, a):
                return w.UNIVERSE
        b = Bridge()
        r = w.compare(b, 'before', 'after')
        self.assertEqual(r['newly_hit'], [w.TARGET])
        self.assertEqual(r['baseline_hits_absent_in_isolated'], ['old'])
        b.fingerprint = lambda a: 'wrong'
        with self.assertRaises(ValueError):
            w.compare(b, 'before', 'after')

if __name__ == '__main__':
    unittest.main()
