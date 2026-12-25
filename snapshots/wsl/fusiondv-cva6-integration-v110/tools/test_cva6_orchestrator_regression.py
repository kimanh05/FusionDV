import io,json,tempfile,unittest
from pathlib import Path
from types import SimpleNamespace
from contextlib import ExitStack,redirect_stdout
from unittest.mock import patch
import cva6_orchestrator_v116 as o

class Regression(unittest.TestCase):
    def test_generation_and_bounded_negations(self):
        texts=[
            'Generate one NEW ELF testcase using bounded random CVA6 generation with pinned proven profile, targeting M instruction operands with max_signed corner, ensuring no repeat of diagnostic or operand chase.',
            'Generate one NEW ELF, ensuring no prior execution or inspection has been performed.',
            'Generate one NEW ELF, ensuring no repeat of prior diagnostic or inspection steps.',
            'Generate one NEW testcase using pinned Cascade CVA6 handoff.',
            'Generate one NEW ELF, ensuring no repeat of prior diagnostic or operand chase steps.',
            'Generate one NEW ELF, without repeating prior diagnostics or exact-operand chase.',
            'Generate one NEW ELF, ensuring no prior inspection or exact-operand chase is repeated.',
        ]
        for action,profile in [(a,p) for a,p in o.generators.PROFILES.items() if a!=o.generators.STATE]:
            for text in texts:
                with self.subTest(action=action,text=text),patch.object(o.runner,'checked_plan',return_value=dict(id=action,profile=profile)):
                    self.assertEqual(o.feasible(dict(decision=dict(first_check=text)))['id'],action)

    def test_dangerous_and_ambiguous_requests(self):
        texts=[
            'Inspect assembly for a new ELF testcase',
            'Generate one NEW ELF then inspect opcode presence',
            'Generate one NEW ELF, ensuring no repeat of diagnostic or operand chase; inspect assembly.',
            'Generate one NEW ELF, ensuring no repeat of diagnostic or operand chase and inspect assembly',
            'Generate one NEW ELF with exact-operand constraints',
            'Generate one NEW ELF with exact operand constraints',
            'Generate one NEW ELF then run standalone diagnostic',
            'Do not generate one NEW ELF; inspect the old one',
            'Generation of an ELF', 'ELF testcase', 'Generate an existing ELF',
            'Generate one NEW ELF then disassemble the output',
            'Generate one NEW ELF, without repeating prior diagnostics or exact-operand chase; inspect assembly.',
            'Generate one NEW ELF, without repeating prior diagnostics or exact-operand chase and inspect assembly',
            'Generate one NEW ELF, ensuring no inspection is repeated; run a standalone diagnostic.',
        ]
        for text in texts:
            with self.subTest(text=text),patch.object(o.runner,'checked_plan',return_value=dict(id=o.generators.DATA,profile=o.generators.PROFILES[o.generators.DATA])):
                with self.assertRaises(ValueError):o.feasible(dict(decision=dict(first_check=text)))
        for action,profile in [('fake',None),(o.generators.DATA,'CASCADE_CVA6_HANDOFF_V117'),(o.generators.SEQUENCE,'DRVFUZZ_CVA6_RV64_PROVEN')]:
            with patch.object(o.runner,'checked_plan',return_value=dict(id=action,profile=profile)):
                with self.assertRaises(ValueError):o.feasible(dict(decision=dict(first_check='Generate one NEW ELF.')))

    def test_without_guarantee_retains_positive_claim_guard(self):
        candidates=[dict(id=o.generators.DATA)]
        for reason in ('Bounded exploration without guaranteed exact operand values.',
                       'Bounded exploration without any guarantee of target hits.'):
            raw=dict(action_id=o.generators.DATA,reason=reason,first_check='Generate one NEW ELF.')
            self.assertEqual(o.p.validate_choice(raw,candidates)['action_id'],o.generators.DATA)
            raw['reason'] += ' Guaranteed target hit.'
            with self.assertRaises(ValueError):o.p.validate_choice(raw,candidates)
        for reason in ('Guaranteed exact operand hits.', 'Equivalence proven.', 'Closure achieved.'):
            with self.assertRaises(ValueError):
                o.p.validate_choice(dict(action_id=o.generators.DATA,reason=reason,first_check='Generate one NEW ELF.'),candidates)

    def run_main(self,root,next_error=None,feedback_error=None,baseline_drift=False,late_feedback_error=False):
        native=root/'baseline.dat';native.write_text('frozen')
        report=SimpleNamespace(model_id='model')
        fb=dict(execution='DUT_COMPLETED',provenance={})
        count=[0]
        def choose(reportpath,context,feedback,out,stem,*args,pending=None,requested_goal="AUTO"):
            count[0]+=1
            if stem=='next_plan_only':
                if baseline_drift:native.write_text('drift')
                if next_error:raise next_error
            path=out/(stem+'.json')
            o.write(path,dict(decision=dict(action_id=o.generators.DATA)))
            return path
        def bounded(cmd,out,*args):
            dut=root/'dut';dut.mkdir()
            (out/'dut_worker.log').write_text(json.dumps(dict(result=str(dut/'result.json')))+'\n')
        verifications=[0]
        def verified(*args):
            verifications[0]+=1
            if late_feedback_error and verifications[0]==3:raise ValueError('feedback changed after memory update')
            if count[0] and feedback_error:raise feedback_error
            return fb
        with ExitStack() as stack:
            for obj,name,value in [
                (o.p,'ROOT',root),(o.p.old,'load_report',lambda _:report),
                (o,'baseline_check',lambda *a:native),(o,'collect',lambda *a:root/'context'),
                (o,'latest_feedback',lambda *a:fb),(o.ledger,'snapshot',lambda *a:{}),
                (o.feedback_tool,'verified_feedback',verified),(o,'choose',choose),
                (o,'resume',lambda *a:None),(o,'feasible',lambda *a:None),
                (o.generators,'preflight',lambda *a:None),(o.generators,'generate',lambda *a,**kw:None),
                (o,'bounded',bounded)]:
                stack.enter_context(patch.object(obj,name,value))
            stack.enter_context(patch('sys.argv',['o','--execute','--run-id','test','--round','round1test']))
            with redirect_stdout(io.StringIO()): rc=o.main()
        return rc,o.load(root/'experiments/cva6_closure/orchestrator_v116/test/result.json')

    def test_advisory_rejection_and_transport_do_not_fail_completed_round(self):
        for error in [o.PlannerRejected('rejected'),o.PlannerUnavailable('timeout')]:
            with tempfile.TemporaryDirectory() as d:
                root=Path(d);(root/'experiments/cva6_closure').mkdir(parents=True)
                rc,result=self.run_main(root,next_error=error)
                self.assertEqual(rc,0);self.assertEqual(result['status'],'ROUND_COMPLETED')
                self.assertEqual(result['next_plan_status'],'FAILED')
                self.assertNotIn('next_plan',result)
                self.assertIn('MEMORY_UPDATED',result['stages'])

    def test_bad_feedback_blocks_advisory_and_campaign(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);(root/'experiments/cva6_closure').mkdir(parents=True)
            rc,result=self.run_main(root,feedback_error=ValueError('input provenance changed'))
            self.assertEqual(rc,2);self.assertEqual(result['status'],'FAILED')
            self.assertNotIn('next_plan_status',result)

    def test_feedback_reverified_after_memory_before_next_plan(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);(root/'experiments/cva6_closure').mkdir(parents=True)
            rc,result=self.run_main(root,late_feedback_error=True)
            self.assertEqual(rc,2);self.assertEqual(result['status'],'FAILED')
            self.assertIn('MEMORY_UPDATED',result['stages'])
            self.assertNotIn('next_plan_status',result)
            self.assertIn('feedback changed',result['error'])

    def test_baseline_drift_is_fatal_even_after_advisory_failure(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);(root/'experiments/cva6_closure').mkdir(parents=True)
            rc,result=self.run_main(root,next_error=o.PlannerRejected('rejected'),baseline_drift=True)
            self.assertEqual(rc,2);self.assertEqual(result['status'],'FAILED')
            self.assertIn('baseline changed',result['error'])

    def test_nonplanner_error_not_hidden(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);(root/'experiments/cva6_closure').mkdir(parents=True)
            rc,result=self.run_main(root,next_error=OSError('disk failure'))
            self.assertEqual(rc,2);self.assertEqual(result['status'],'FAILED')

if __name__=='__main__':unittest.main()
