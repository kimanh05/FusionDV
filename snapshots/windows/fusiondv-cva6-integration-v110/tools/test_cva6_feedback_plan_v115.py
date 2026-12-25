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

    def test_reject_tampered_log_digest(self):
        import cva6_deviation
        with tempfile.TemporaryDirectory() as d:
            run = Path(d)
            log = '*** SUCCESS *** (tohost = 0)'
            (run / 'dut.log').write_text(log + '\nchanged')
            (run / 'result.json').write_text(json.dumps(dict(status='DUT_COMPLETED', returncode=0, coverage_merge='NOT_RUN', deviation_log_sha256=cva6_deviation.parse(log)['deviation_log_sha256'])))
            with self.assertRaisesRegex(ValueError, 'DUT log provenance changed'):
                p.verified_feedback(run, run, None)

    def test_reject_legacy_event_removed(self):
        with tempfile.TemporaryDirectory() as d:
            run = Path(d)
            (run / 'dut.log').write_text('*** SUCCESS *** (tohost = 0)\n[CVA6_COV][DEVIATION] summary (scenario mode): 0 event(s)')
            (run / 'result.json').write_text(json.dumps(dict(status='DUT_COMPLETED', returncode=0, coverage_merge='NOT_RUN', deviation_lines=['[CVA6_COV][DEVIATION] DEV_074_EBREAK_TVAL #1 @1: evidence'])))
            with self.assertRaisesRegex(ValueError, 'recorded diagnostic evidence changed'):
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
