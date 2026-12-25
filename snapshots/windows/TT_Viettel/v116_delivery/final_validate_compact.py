import sys,json,subprocess,shutil
from pathlib import Path
root=Path('/home/kiman/fusiondv-cva6-integration-v110')
cli=[sys.executable,str(root/'tools/cva6_orchestrator_v116.py'),'--plan-only','--plan-file']
fresh=root/'experiments/cva6_closure/orchestrator_v116/20261024T102154Z-f5cea6c4ae/plan.json'
checks=[]
for name,args,expected in [('mock_plan_resume_without_model',cli+[str(fresh)],0),('wrong_round_rejected',cli+[str(fresh),'--round','round1j'],2),('reviewed_live_plan_rejected',cli+[str(root/'experiments/cva6_closure/orchestrator_v116/20261024T101933Z-203f217123/plan.json')],2)]:
    done=subprocess.run(args,cwd=root,capture_output=True,text=True,timeout=180)
    assert done.returncode==expected,(name,done.stdout,done.stderr)
    result=json.loads(done.stdout.splitlines()[-1]);checks.append(dict(name=name,expected_returncode=expected,result=result))
    out=Path(result['output'])
    assert not (out/'generator').exists()
    assert not list(out.glob('*request.json'))
    assert not list(out.glob('*metrics.json'))
local=Path(__file__).parent
live=root/'experiments/cva6_closure/orchestrator_v116/20261024T101933Z-203f217123'
report=dict(tests='43 PASS; syntax PASS; full mock dry-run PASS',integration_checks=checks,
    real_qwen=dict(calls=1,transport='PASS',wall_seconds=44.26,prompt_bytes=3090,prompt_tokens=827,output_tokens=64,plan='REJECTED: first_check=round1h',
        limitation='Final stricter prompt/validator tested offline; not called live a second time.'),
    dut='NOT_RUN',coverage_merge='NOT_RUN',official_coverage='506/2275',unmerged_round1h_bins=44,architecture_equivalence='NOT_CHECKED')
(local/'validation_compact_v116.json').write_text(json.dumps(report,ensure_ascii=False,indent=2))
for name in ['cva6_orchestrator_v116.py','cva6_qwen_compact_v116.py','test_cva6_orchestrator_v116.py','test_cva6_compact_v116.py','README_cva6_orchestrator_v116.md']:
    shutil.copy2(root/'tools'/name,local/name)
for name in ['plan_0_metrics.json','plan_0_ollama.json','semantic_review.json']:
    shutil.copy2(live/name,local/name)
print(json.dumps(report,ensure_ascii=False))
