import json,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
from types import SimpleNamespace
import cva6_generators_v116 as g
import cva6_pending_coverage_v116 as ledger
import cva6_orchestrator_v116 as o
import cva6_qwen_compact_v116 as compact

class Sequence(unittest.TestCase):
    def test_sequence_accepted_and_unknown_rejected(self):
        plan={'decision':{'first_check':'Generate one NEW ELF for round1j.'}}
        with patch.object(o.runner,'checked_plan',return_value={'id':g.SEQUENCE,'profile':g.PROFILES[g.SEQUENCE]}): self.assertEqual(o.feasible(plan)['id'],g.SEQUENCE)
        for action in ('fake','SEQ_COMPRESSED_CONTROL','diagnostic'):
            with patch.object(o.runner,'checked_plan',return_value={'id':action,'profile':None}):
                with self.assertRaises(ValueError):o.feasible(plan)

    def test_exact_union(self):
        self.assertEqual(ledger.union([{'candidate_new_bins':['a','b']},{'candidate_new_bins':['b','c']}]),['a','b','c'])

    def test_no_generator_in_dry_run(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);plan=root/'plan.json';plan.write_text('{}');out=root/'gen';out.mkdir()
            with patch.object(g,'command',return_value=(['python','run.py'],root,{})),patch.object(g,'profile',return_value=(plan,{})),patch.object(g.subprocess,'Popen') as proc:
                result=g.generate(g.SEQUENCE,out,plan,'round1j',10,False)
                self.assertEqual(result['status'],'DRY_RUN_VALIDATED');proc.assert_not_called()

    def test_command_cascade_pinned_source_unique_output(self):
        _,profile=g.preflight(g.SEQUENCE)
        cmd,cwd,env=g.command(g.SEQUENCE,Path('/tmp/unique-run'),seed=12572)
        self.assertEqual(cmd,[profile['python'],str(o.p.ROOT/'tools/cascade_cva6_handoff_v1.py')])
        self.assertEqual(env['CASCADE_DATADIR'],'/tmp/unique-run/cascade')
        self.assertEqual(env['FUSIONDV_CASCADE_SEED'],'12572')
        self.assertEqual(cwd,Path(profile['root']))
        self.assertEqual(env['PYTHONPATH'],str(cwd/'fuzzer'))

    def test_missing_and_tampered_pin_rejected(self):
        _,profile=g.profile(g.SEQUENCE)
        profile=dict(profile,pins={'/nonexistent.py':'fake'})
        with tempfile.TemporaryDirectory() as d:
            registry=Path(d)/'registry.json';registry.write_text('{}')
            with patch.object(g,'profile',return_value=(registry,profile)):
                with self.assertRaises(ValueError):g.preflight(g.SEQUENCE)
        real,_=g.profile(g.SEQUENCE)
        with patch.object(g,'profile',return_value=(real,profile)):
            with self.assertRaises(ValueError):g.preflight(g.SEQUENCE)

    def test_wrong_source_rejected(self):
        _,profile=g.profile(g.SEQUENCE)
        for field in ('root','python','spike'):
            altered=dict(profile);altered[field]='/fake/source'
            with self.subTest(field=field),patch.object(g,'profile',return_value=(Path('/registry'),altered)):
                with self.assertRaises(ValueError):g.preflight(g.SEQUENCE)

    def test_fake_elf_rejected(self):
        with tempfile.TemporaryDirectory() as d:
            elf=Path(d)/'fake.o';elf.write_text('not ELF')
            with self.assertRaises(ValueError):g.elf_check(elf,g.SEQUENCE)

    def test_success_returncode_missing_outputs_is_failure(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);plan=root/'plan';plan.write_text('{}')
            fake=SimpleNamespace(wait=lambda timeout:0)
            with patch.object(g,'command',return_value=(['fake'],root,{})),patch.object(g,'profile',return_value=(plan,{})),patch.object(g.subprocess,'Popen',return_value=fake):
                with self.assertRaises(ValueError):g.generate(g.SEQUENCE,root,plan,'round1j',1,True)
            self.assertFalse((root/'result.json').exists())

    def test_real_sequence_elf_adapter_dry_run(self):
        # Real preflight ELF + current provenance. Live label is fixture data;
        # this test never opts in to DUT execution.
        import shutil,io
        from contextlib import redirect_stdout
        import cva6_dut_adapter_v116 as adapter
        fixture=max((o.p.ROOT/'experiments/cva6_closure').glob('cascade_smoke_*/spike_validation.json'),key=lambda x:x.stat().st_mtime).parent/'generated'
        reportpath=o.p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json'
        with tempfile.TemporaryDirectory() as d:
            run=Path(d);shutil.copytree(fixture,run/'generated')
            for name in ('spike.log','spike_validation.json'):
                shutil.copy2(fixture.parent/name,run/name)
            report,plan=o.p.build(reportpath)
            plan.update(generator_interface='v116',executable_generator_actions=list(g.PROFILES),planner=o.compact.LIVE_PLANNER,llm_model=compact.MODEL,requested_goal='SEQUENCE')
            plan['candidates'].append(g.candidate(report))
            import cva6_state_proxy_v120 as state
            plan['candidates'].append(state.candidate(report))
            plan['decision']=dict(action_id=g.SEQUENCE,reason='Generate a fresh bounded sequence.',first_check='Generate one NEW ELF for round1j.')
            native=o.p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat'
            plan['resume_binding']=dict(schema='fusiondv.resume.v1.16',round='round1j',baseline_path=str(native),baseline_sha256=o.p.sha(native),model_id=report.model_id,llm_model=compact.MODEL,feedback_sha256=compact.digest(o.latest_feedback(o.p.DEFAULT_CVA6,report)),requested_goal='SEQUENCE')
            planpath=run/'plan.json';o.write(planpath,plan)
            o.write(run/'result.json',dict(status='GENERATOR_COMPLETED',round='round1j',action=g.SEQUENCE,plan_path=str(planpath),plan_sha256=o.p.sha(planpath),profile_sha256=o.p.sha(g.REGISTRY),artifacts={str(x):o.p.sha(x) for x in (run/'generated').iterdir()}))
            with patch('sys.argv',['adapter','--runner',str(run),'--round','round1j','--dry-run']),patch.object(adapter.subprocess,'Popen',wraps=adapter.subprocess.Popen) as proc:
                with redirect_stdout(io.StringIO()) as output:self.assertEqual(adapter.main(),0)
                summary=json.loads(output.getvalue());result=json.loads(Path(summary['result']).read_text())
                self.assertEqual(result['round'],'round1j');self.assertIn('/round1j/',summary['result'])
                self.assertIn('80004000',' '.join(result['command']))
                self.assertFalse((run/'.dut_consumed').exists())
                for call in proc.call_args_list:self.assertNotIn('Variane_testharness',' '.join(map(str,call.args[0])))
            with (run/'generated/program.elf').open('ab') as f:f.write(b'tamper')
            with self.assertRaises(ValueError):g.validate_manifest(run,plan)

    def test_timeout_kills_generator_group(self):
        import subprocess
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);plan=root/'plan';plan.write_text('{}')
            fake=SimpleNamespace(pid=123,wait=lambda **kw: (_ for _ in ()).throw(subprocess.TimeoutExpired('fake',1)) if kw else 0)
            with patch.object(g,'command',return_value=(['fake'],root,{})),patch.object(g,'profile',return_value=(plan,{})),patch.object(g.subprocess,'Popen',return_value=fake),patch.object(g.os,'killpg') as kill:
                with self.assertRaises(subprocess.TimeoutExpired):g.generate(g.SEQUENCE,root,plan,'round1j',1,True)
                kill.assert_called_once()
            self.assertFalse((root/'result.json').exists())

    def test_round_seed_freshness_and_audit_seed(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);plan=root/'plan';plan.write_text('{}');seen=[]
            def command(action,directory,seed=None,wt_data=False):
                seen.append(seed);return ['fake'],root,{}
            with patch.object(g,'command',side_effect=command),patch.object(g,'profile',return_value=(plan,{})):
                for name in ('one','two'):
                    out=root/name;out.mkdir();g.generate(g.SEQUENCE,out,plan,'round1j',1,False)
                plan.write_text('{"planner":"AUDIT_PREFLIGHT_NOT_AGENT"}')
                out=root/'audit';out.mkdir();g.generate(g.SEQUENCE,out,plan,'round1j',1,False)
            self.assertNotEqual(seen[0],seen[1]);self.assertEqual(seen[2],12572)
            self.assertTrue(all(1<=x<=2147483647 for x in seen))

    def test_sequence_visible_to_qwen(self):
        report=SimpleNamespace(model_id='m',bins=[])
        candidate=g.candidate(report)
        context=compact.retrieval(report,dict(candidates=[candidate],coverage={},relevant_matrix_rows=[]),{},[])
        self.assertEqual(context['candidates'][0]['id'],g.SEQUENCE)
        self.assertNotIn('NOT_INTEGRATED',context['capabilities'])

if __name__=='__main__':unittest.main()
