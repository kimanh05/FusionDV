from pathlib import Path
import shutil
R=Path('/home/kiman/fusiondv-cva6-integration-v110'); T=R/'tools'
B=sorted((R/'backups').glob('sequence-v116-*'))[-1]
def edit(name,old,new):
    p=T/name;s=p.read_text()
    if old not in s: raise ValueError((name,old[:60]))
    if not (B/name).exists(): shutil.copy2(p,B/name)
    p.write_text(s.replace(old,new))
def add(name,text):
    p=T/name
    if p.exists(): raise ValueError('already exists')
    p.write_text(text)
edit('cva6_orchestrator_v116.py',"Path(compact.__file__),Path(generators.__file__)","Path(compact.__file__),Path(runner.__file__),Path(generators.__file__)")
edit('cva6_orchestrator_v116.py',"    return context\n\ndef choose", "    # Preserve legacy memory in full; add current executable capabilities as an overlay.\n    capabilities={}\n    for action in generators.PROFILES:\n        try:\n            registry,_=generators.preflight(action)\n            capabilities[action]=dict(status='EXECUTABLE_GENERATOR',registry=str(registry),sha256=p.sha(registry),dut='NOT_RUN',architectural_equivalence='NOT_CHECKED')\n        except Exception as exc: capabilities[action]=dict(status='UNAVAILABLE',error=str(exc))\n    for artifact in (memory,context):\n        value=load(artifact)\n        value['v116_generator_capabilities']=capabilities\n        artifact.write_text(json.dumps(value,indent=2)+'\\n')\n    return context\n\ndef latest_feedback(cva6,report):\n    root=p.ROOT/'experiments/cva6_closure'\n    prior=feedback_tool.verified_feedback(root/'round1h/dut-v115-20261024T092059Z-cf5cb6a95257',cva6,report)\n    for path in sorted((root/'orchestrator_v116').glob('*/result.json'),key=lambda x:x.stat().st_mtime):\n        recorded=load(path)\n        if 'ISOLATED_COMPARE_VERIFIED' in recorded.get('stages',[]):\n            entry=load(path.parent/'feedback.json')\n            evidence=[Path(x).parent for x in entry.get('provenance',{}) if x.endswith('/coverage_isolated.dat')]\n            if len(evidence)!=1: raise ValueError('completed round lacks isolated provenance')\n            prior=feedback_tool.verified_feedback(evidence[0],cva6,report)\n            prior['round']=load(Path(recorded['plan'])).get('resume_binding',{}).get('round',prior['round'])\n    return prior\n\ndef choose")
# Existing feedback verified twice is intentional here: current-round correction
# is applied after the historical evidence loop and before binding.
edit('cva6_orchestrator_v116.py',"            # Append-only memory overlay", "            prior=latest_feedback(cva6,report)\n            # Append-only memory overlay")
edit('cva6_dut_adapter_v116.py',"feedback_sha256=selected.get('resume_binding',{}).get('feedback_sha256')", "feedback_sha256=orchestrator.compact.digest(orchestrator.latest_feedback(cva6,report))")
edit('cva6_dut_adapter_v116.py',"                result['status'] = 'RUNNING'", "                # One generator manifest may start the DUT at most once.\n                with (runner/'.dut_consumed').open('x') as consumed: consumed.write(str(out)+'\\n')\n                result['status'] = 'RUNNING'")
edit('test_cva6_orchestrator_v116.py',"with patch.object(o.p,'build',return_value=(None,fake)),", "with patch.object(o.generators,'candidate',return_value={}), patch.object(o.generators,'preflight'), patch.object(o.p,'build',return_value=(None,fake)),")
edit('test_cva6_orchestrator_v116.py',"plan['planner']='WINDOWS_OLLAMA_QWEN'", "plan['planner']='WINDOWS_OLLAMA_QWEN'\n            plan['resume_binding']={'round':'round1j'}")
edit('test_cva6_orchestrator_v116.py',"dict(status='GENERATOR_COMPLETED',action='EXPLORE_M_GENERATOR',plan_path=str(planpath)","dict(status='GENERATOR_COMPLETED',round='round1j',action='EXPLORE_M_GENERATOR',plan_path=str(planpath)")
edit('test_cva6_orchestrator_v116.py',"['adapter','--runner',str(run),'--dry-run']","['adapter','--runner',str(run),'--round','round1j','--dry-run']")
edit('test_cva6_orchestrator_v116.py',"with patch('sys.argv',['adapter'", "with patch.object(o,'resume'),patch.object(o,'latest_feedback',return_value={}),patch('sys.argv',['adapter'")
add('cva6_sequence_preflight_v116.py',r'''"""Explicit generator-only audit smoke. Never qualifies as agent gain."""
import json,sys,time,uuid
from pathlib import Path
import cva6_generators_v116 as g
import cva6_coverage_plan_v114 as p

def main():
    out=p.ROOT/'experiments/cva6_closure/sequence_preflight_v116'/ (time.strftime('%Y%m%dT%H%M%SZ',time.gmtime())+'-'+uuid.uuid4().hex[:10])
    out.mkdir(parents=True,exist_ok=False)
    plan=out/'preflight_plan.json'
    p.write_new(plan,dict(planner='AUDIT_PREFLIGHT_NOT_AGENT',decision={'action_id':g.SEQUENCE},execution='GENERATOR_ONLY',agent_gain='NOT_MEASURED'))
    run=out/'generator';run.mkdir()
    try:
        r=g.generate(g.SEQUENCE,run,plan,'round1j',120,execute=True)
        r.update(status='GENERATOR_PREFLIGHT_PASS',agent_gain='NOT_MEASURED',dut_completion='NOT_RUN',architectural_equivalence='NOT_CHECKED',coverage_merge='NOT_RUN',output=str(out))
        p.write_new(out/'result.json',r); print(json.dumps(r));return 0
    except Exception as exc:
        p.write_new(out/'result.json',dict(status='GENERATOR_PREFLIGHT_FAILED',error=str(exc),dut_completion='NOT_RUN',coverage_merge='NOT_RUN'))
        print(json.dumps(dict(output=str(out),error=str(exc))));return 2
if __name__=='__main__':sys.exit(main())
''')
add('cva6_dry_run_backends_v116.py',r'''"""One command validates both orchestrator backends without generation/DUT."""
import subprocess,sys
from pathlib import Path
for backend in ('DATA','SEQUENCE'):
    subprocess.run([sys.executable,str(Path(__file__).with_name('cva6_orchestrator_v116.py')),'--dry-run','--mock-qwen','--mock-backend',backend,'--round','round1j'],check=True)
''')
add('test_cva6_sequence_v116.py',r'''import json,tempfile,unittest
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

    def test_command_gen_compile_only_unique_output(self):
        _,profile=g.preflight(g.SEQUENCE)
        cmd,cwd,env=g.command(g.SEQUENCE,Path('/tmp/unique-run'))
        self.assertEqual(cmd[cmd.index('--steps')+1],'gen,gcc_compile')
        self.assertEqual(cmd[cmd.index('--output')+1],'/tmp/unique-run/pyflow')
        self.assertEqual(cmd[cmd.index('--seed')+1],'12571')
        self.assertIn('dvvenv/bin',env['PATH']);self.assertEqual(cwd,Path(profile['root']))

    def test_missing_and_tampered_pin_rejected(self):
        _,profile=g.profile(g.SEQUENCE)
        profile=dict(profile,pins={'/nonexistent.py':'fake'})
        with patch.object(g,'profile',return_value=(Path('/registry'),profile)):
            with self.assertRaises(ValueError):g.preflight(g.SEQUENCE)

    def test_wrong_source_rejected(self):
        _,profile=g.profile(g.SEQUENCE)
        with patch.object(g,'profile',return_value=(Path('/registry'),dict(profile,root='/fake/source'))):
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

    def test_sequence_visible_to_qwen(self):
        report=SimpleNamespace(model_id='m',bins=[])
        candidate=g.candidate(report)
        context=compact.retrieval(report,dict(candidates=[candidate],coverage={},relevant_matrix_rows=[]),{},[])
        self.assertEqual(context['candidates'][0]['id'],g.SEQUENCE)
        self.assertNotIn('NOT_INTEGRATED',context['capabilities'])

if __name__=='__main__':unittest.main()
''')
print('follow-up applied; original backups preserved',B)
