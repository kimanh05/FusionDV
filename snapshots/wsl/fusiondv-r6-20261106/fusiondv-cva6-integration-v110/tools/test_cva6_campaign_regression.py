import io,tempfile,unittest,json
from pathlib import Path
from unittest.mock import patch
from contextlib import redirect_stdout
import cva6_campaign_v117 as c
import cva6_orchestrator_v116 as o

class CampaignRegression(unittest.TestCase):
    def run_campaign(self,statuses):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);(root/'experiments/cva6_closure').mkdir(parents=True)
            commands=[]
            def run(cmd,cwd,log,timeout):
                commands.append(cmd)
                index=len(commands)-1
                status,rc,state=statuses[min(index,len(statuses)-1)]
                key=cmd[cmd.index('--run-id')+1]
                out=root/'experiments/cva6_closure/orchestrator_v116'/key
                out.mkdir(parents=True)
                o.write(out/'result.json',dict(status=status,next_plan_status='FAILED',next_plan_error='planner rejected'))
                return rc,state
            with patch.object(c.p,'ROOT',root),patch.object(c.runner,'run_bounded',side_effect=run),patch('sys.argv',['campaign','--budget','3','--mock-qwen']):
                with redirect_stdout(io.StringIO()):rc=c.main()
            result=json.loads(next((root/'experiments/cva6_closure').glob('campaign_*/result.json')).read_text())
            return rc,commands,result

    def test_replans_three_distinct_rounds_after_advisory_failure(self):
        rc,commands,result=self.run_campaign([('DRY_RUN_PASS',0,'EXITED')])
        self.assertEqual(rc,0);self.assertEqual(len(commands),3)
        rounds=[cmd[cmd.index('--round')+1] for cmd in commands]
        self.assertEqual(len(set(rounds)),3)
        for cmd in commands:
            self.assertNotIn('--plan-file',cmd)
            self.assertEqual(cmd[cmd.index('--num-predict')+1],'160')
        self.assertEqual(result['coverage_merge'],'NOT_RUN')

    def test_invalid_feedback_status_stops_even_on_zero_exit(self):
        rc,commands,result=self.run_campaign([('FAILED',0,'EXITED')])
        self.assertEqual(rc,2);self.assertEqual(len(commands),1)

    def test_timeout_never_starts_next_round(self):
        rc,commands,result=self.run_campaign([('ROUND_COMPLETED',0,'TIMEOUT')])
        self.assertEqual(rc,2);self.assertEqual(len(commands),1)
        self.assertEqual(result['rounds'][0]['status'],'ROUND_TIMEOUT')

if __name__=='__main__':unittest.main()
