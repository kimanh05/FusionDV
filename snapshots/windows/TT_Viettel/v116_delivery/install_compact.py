from pathlib import Path
import shutil, hashlib, json, time
root=Path('/home/kiman/fusiondv-cva6-integration-v110')
backup=root/'experiments/cva6_closure/backups'/('v116-compact-'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()))
backup.mkdir(parents=True)
names=['cva6_orchestrator_v116.py','test_cva6_orchestrator_v116.py','README_cva6_orchestrator_v116.md']
manifest={}
for name in names:
    src=root/'tools'/name
    shutil.copy2(src,backup/name)
    manifest[name]=hashlib.sha256(src.read_bytes()).hexdigest()
(backup/'manifest.json').write_text(json.dumps(manifest,indent=2))
shutil.copy2(Path(__file__).parent/'cva6_qwen_compact_v116.py',root/'tools/cva6_qwen_compact_v116.py')
f=root/'tools/cva6_orchestrator_v116.py'
s=f.read_text().replace('import uuid','import uuid\nfrom datetime import datetime, timezone\nimport cva6_qwen_compact_v116 as compact')
s=s.replace('def choose(report_path, context, feedback, out, stem, mock, timeout):','def choose(report_path, context, feedback, out, stem, mock, timeout, binding=None, num_ctx=4096, num_predict=160):')
a=s.index('    context_data = dict(experience=')
b=s.index('    for attempt in range(2):',a)
s=s[:a]+"    context_data = compact.retrieval(report, plan, feedback, [])\n"+s[b:]
s=s.replace('for attempt in range(2):','for attempt in range(2 if mock else 1):')
s=s.replace("p.windows_ollama_choose(report,plan['candidates'],'qwen3:4b-instruct',timeout,feedback,context_data)","compact.live_choose(context_data,out,stem+'_'+str(attempt),timeout,num_ctx,num_predict)")
s=s.replace("Path(feedback_tool.__file__)):","Path(feedback_tool.__file__),Path(compact.__file__)):")
s=s.replace("        path = out/(stem+'.json')","        if binding is not None: plan['resume_binding'] = binding\n        plan['llm_model'] = compact.MODEL\n        plan['provenance'].update(feedback.get('provenance',{}))\n        plan['provenance'][str(out/(stem+'_request.json'))] = p.sha(out/(stem+'_request.json')) if (out/(stem+'_request.json')).exists() else ''\n        if not (out/(stem+'_request.json')).exists(): plan['provenance'].pop(str(out/(stem+'_request.json')))\n        path = out/(stem+'.json')")
s=s.replace("    raise ValueError('planner rejected twice; stopped without fallback')","    raise ValueError('planner rejected; stopped without fallback')")
a=s.index('def main():')
s=s[:a]+'''def resume(path, binding, report, execute=False):
    plan = load(path)
    feasible(plan)
    if plan.get('resume_binding') != binding:
        raise ValueError('Stale plan: round/baseline/model/latest feedback binding mismatch')
    if plan.get('model_id') != report.model_id or plan.get('coverage') != dict(covered=report.covered,total=report.total):
        raise ValueError('Stale coverage model or counts')
    if plan.get('llm_model') != compact.MODEL:
        raise ValueError('Wrong LLM model')
    created = datetime.fromisoformat(plan['created_at_utc'])
    age = (datetime.now(timezone.utc)-created).total_seconds()
    if not 0 <= age <= 21600: raise ValueError('Plan expired/future timestamp (max age 6 hours)')
    if execute and plan.get('planner') != 'WINDOWS_OLLAMA_QWEN':
        raise ValueError('Execution requires live validated Qwen plan')
    return plan

'''+s[a:]
s=s.replace("    modes.add_argument('--execute',action='store_true')","    modes.add_argument('--execute',action='store_true')\n    modes.add_argument('--plan-only',action='store_true')\n    ap.add_argument('--plan-file',type=Path)\n    ap.add_argument('--round',default='round1i')\n    ap.add_argument('--num-ctx',type=int,default=4096)\n    ap.add_argument('--num-predict',type=int,default=160)")
s=s.replace("    if a.execute and a.mock_qwen: ap.error('mock cannot execute')","    if a.execute and a.mock_qwen: ap.error('mock cannot execute')\n    if a.plan_file and a.mock_qwen: ap.error('plan-file cannot request mock')\n    if not re.fullmatch(r'round[0-9]+[a-z][a-z0-9_-]*',a.round): ap.error('invalid round')\n    if not 2048<=a.num_ctx<=8192 or not 80<=a.num_predict<=300: ap.error('invalid model limits')")
s=s.replace('not 1<=a.llm_timeout<=300','not 30<=a.llm_timeout<=900')
s=s.replace("mode='EXECUTE' if a.execute else 'DRY_RUN'","mode='EXECUTE' if a.execute else ('PLAN_ONLY' if a.plan_only else 'DRY_RUN')")
s=s.replace("            plan = choose(report_path,context,prior,out,'plan',a.mock_qwen,a.llm_timeout)","""            binding = dict(schema='fusiondv.resume.v1.16',round=a.round,baseline_path=str(native),
                baseline_sha256=baseline_sha,model_id=report.model_id,llm_model=compact.MODEL,
                feedback_sha256=compact.digest(prior))
            result['stages'] += ['BASELINE_VERIFIED','MEMORY_LOADED']
            if a.plan_file:
                supplied = a.plan_file.resolve()
                resume(supplied,binding,report,a.execute)
                plan = out/'plan.json'
                write(plan,load(supplied))
                result['resumed_from'] = str(supplied)
            else:
                plan = choose(report_path,context,prior,out,'plan',a.mock_qwen,a.llm_timeout,binding,a.num_ctx,a.num_predict)
            resume(plan,binding,report,a.execute)""")
s=s.replace("result['stages'] += ['BASELINE_VERIFIED','MEMORY_LOADED','PLAN_VALIDATED','PROFILE_VERIFIED']","""result['stages'] += ['PLAN_VALIDATED','PROFILE_VERIFIED']
            result['plan'] = str(plan)
            if a.plan_only:
                if p.sha(native)!=baseline_sha: raise ValueError('frozen baseline changed')
                result['status']='PLAN_ONLY_PASS'
                write(out/'result.json',result)
                print(json.dumps(result,ensure_ascii=False))
                return 0""")
s=s.replace("            if a.execute:\n                cmd =", """            if a.execute:
                # Reserve before generation. Interrupted/failed executions are never replayed.
                used=parent/'used_plans'
                used.mkdir(exist_ok=True)
                write(used/(compact.digest(load(plan))+'.json'),dict(plan=str(plan),round=a.round,output=str(out)))
                cmd =""")
s=s.replace("'--round','round1i'","'--round',a.round")
s=s.replace("next_plan = choose(report_path,after_context,fb,out,'next_plan_only',a.mock_qwen,a.llm_timeout)","next_plan = choose(report_path,after_context,fb,out,'next_plan_only',a.mock_qwen,a.llm_timeout,None,a.num_ctx,a.num_predict)")
f.write_text(s)
print('Backup:',backup)
