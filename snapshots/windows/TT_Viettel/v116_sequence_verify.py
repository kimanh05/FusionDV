from pathlib import Path
T=Path('/home/kiman/fusiondv-cva6-integration-v110/tools')
p=T/'test_cva6_sequence_v116.py'
s=p.read_text();anchor="    def test_sequence_visible_to_qwen(self):"
assert anchor in s
s=s.replace(anchor,r'''    def test_real_sequence_elf_adapter_dry_run(self):
        # Real preflight ELF + current provenance. Live label is fixture data;
        # this test never opts in to DUT execution.
        import shutil,io
        from contextlib import redirect_stdout
        import cva6_dut_adapter_v116 as adapter
        fixture=sorted((o.p.ROOT/'experiments/cva6_closure/sequence_preflight_v116').glob('*/generator/generated/program.elf'))[-1].parent
        reportpath=o.p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json'
        with tempfile.TemporaryDirectory() as d:
            run=Path(d);shutil.copytree(fixture,run/'generated')
            report,plan=o.p.build(reportpath)
            plan.update(generator_interface='v116',executable_generator_actions=list(g.PROFILES),planner='WINDOWS_OLLAMA_QWEN',llm_model=compact.MODEL)
            plan['candidates'].append(g.candidate(report))
            plan['decision']=dict(action_id=g.SEQUENCE,reason='Generate a fresh bounded sequence.',first_check='Generate one NEW ELF for round1j.')
            native=o.p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat'
            plan['resume_binding']=dict(schema='fusiondv.resume.v1.16',round='round1j',baseline_path=str(native),baseline_sha256=o.p.sha(native),model_id=report.model_id,llm_model=compact.MODEL,feedback_sha256=compact.digest(o.latest_feedback(o.p.DEFAULT_CVA6,report)))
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

    def test_sequence_visible_to_qwen(self):''')
p.write_text(s)
print('added real ELF adapter dry-run and timeout tests')
