import json
from pathlib import Path
import tempfile
import unittest
import cva6_feedback_plan_v115 as p

class FeedbackTests(unittest.TestCase):
    def test_reject_uncompleted_run(self):
        with tempfile.TemporaryDirectory() as d:
            run = Path(d)
            (run / 'result.json').write_text(json.dumps(dict(status='TIMEOUT', returncode=124, coverage_merge='NOT_RUN')))
            with self.assertRaisesRegex(ValueError, 'not an isolated completed'):
                p.verified_feedback(run, Path(d), None)

    def test_reject_false_completion(self):
        with tempfile.TemporaryDirectory() as d:
            run = Path(d)
            (run / 'result.json').write_text(json.dumps(dict(status='DUT_COMPLETED', returncode=0, coverage_merge='NOT_RUN')))
            (run / 'dut.log').write_text('no marker')
            with self.assertRaisesRegex(ValueError, 'missing completion'):
                p.verified_feedback(run, run, None)

    def test_reject_stale_provenance(self):
        with tempfile.TemporaryDirectory() as d:
            run = Path(d)
            (run / 'dut.log').write_text('*** SUCCESS *** (tohost = 0)')
            (run / 'result.json').write_text(json.dumps(dict(status='DUT_COMPLETED', returncode=0, coverage_merge='NOT_RUN', inputs={str(run / 'dut.log'): 'wrong'})))
            with self.assertRaisesRegex(ValueError, 'provenance changed'):
                p.verified_feedback(run, run, None)

if __name__ == '__main__':
    unittest.main()
