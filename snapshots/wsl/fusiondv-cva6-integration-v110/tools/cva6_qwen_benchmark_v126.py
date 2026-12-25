from pathlib import Path
import json, subprocess, time, shutil, tempfile, hashlib

MODEL = 'qwen3:4b-instruct'

def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(',', ':'), ensure_ascii=False).encode()).hexdigest()

def retrieval(report, plan, feedback, rejected):
    allowed = [c for c in plan['candidates'] if (c['id'],c.get('profile')) in [('EXPLORE_M_GENERATOR','DRVFUZZ_CVA6_RV64_PROVEN'),('EXPLORE_SEQUENCE_CASCADE','CASCADE_CVA6_HANDOFF_V117'),('EXPLORE_STATE_BMC','CVA6_JALR_PROXY_BMC_V120')]]
    allowed=[c for c in allowed if c['id'] in plan.get('executable_generator_actions',[x['id'] for x in allowed])]
    goal=plan.get('requested_goal','AUTO')
    if goal!='AUTO':
        action={'DATA':'EXPLORE_M_GENERATOR','SEQUENCE':'EXPLORE_SEQUENCE_CASCADE','STATE':'EXPLORE_STATE_BMC'}.get(goal)
        allowed=[c for c in allowed if c['id']==action]
    if not allowed:
        raise ValueError('No actionable supported candidate; stopped without fallback')
    fields = ('id','target','backend','capability','profile','strategy','example_bin_ids','sampling_predicate','preflight')
    fbkeys = ('round','selected','execution','candidate_new_count','candidate_new_by_group','target','lesson','architectural_equivalence','coverage_merge','evidence_validation','hit_verification','deviation_review','deviation_ids','state_policy')
    memory = plan.get('compact_experience') or {}
    # Keep complete pending history in the pinned plan; prompt needs only counts and bin states.
    pending=dict(plan.get('pending_coverage_summary',{}))
    if 'bins' in pending:
        pending['bins']=[{k:b[k] for k in ('id','pending_state','candidate_run_count') if k in b} for b in pending['bins']]
    state=feedback.get('state_evidence')
    state_summary={k:state[k] for k in ('target','target_hits','observation_state','hit_verification','full_core_bmc') if k in state} if state else None
    return dict(state_proxy_feedback=state_summary,model_id=report.model_id, coverage=plan['coverage'],
        candidates=[{k:c[k] for k in fields if k in c} for c in allowed],
        missing_bins=[b for c in allowed for b in c['example_bin_ids']],
        latest_verified_feedback={k:feedback[k] for k in fbkeys if k in feedback},
        feedback_label_meaning='Legacy key latest_verified_feedback verifies counts/provenance only, not architectural HIT validity.',
        pending_coverage=pending,
        requested_goal=plan.get('requested_goal','AUTO'),
        recent_outcomes=memory.get('recent_measured_outcomes', [])[-2:],
        matrix_rows=[r for r in plan['relevant_matrix_rows'] if r['Cov ID']=='COV-013'],
        known_issues='REPORT_ONLY; unsigned divide overflow cross audit unresolved; no exclusions or waivers.',
        executable_backend_status=plan.get('generator_capabilities',{}),
        capabilities='DATA DRVFuzz bounded random generation connected; exact operand constraints UNPROVEN; SEQUENCE pinned Cascade CVA6 handoff generator connected; exact sequence targeting UNPROVEN; STATE supports bounded branch_unit proxy formal generation for one pinned JALR target, followed by full DUT native coverage and RVFI checks; full-core BMC and internal FSM equivalence NOT_CHECKED.',
        rules='Select a NEW bounded generation round. Do not repeat diagnostic, source inspection or exact-operand chase. No hit guarantee, merge or equivalence claim. Return action_id,reason,first_check only.',
        rejected=rejected[-1:])

def live_choose(context, out, stem, timeout, num_ctx=4096, num_predict=160, model=MODEL):
    if not 30 <= timeout <= 900 or not 2048 <= num_ctx <= 8192 or not 80 <= num_predict <= 300:
        raise ValueError('Invalid bounded model limits')
    payload = dict(model=model, stream=False, format='json', keep_alive='5m',
        options=dict(temperature=0,num_ctx=num_ctx,num_predict=num_predict),
        messages=[dict(role='system',content='You are FusionDV coverage planner. Use only supplied evidence. Choose one allowed actionable id. Return a JSON object with exactly two fields: action_id and reason. action_id must be one allowed candidate ID. reason must be a brief, nonempty string. Do not return first_check or other fields. No invented measured results.'),
                  dict(role='user',content=json.dumps(context,ensure_ascii=False,separators=(',',':')))])
    encoded=json.dumps(payload,ensure_ascii=False).encode()
    prompt_bytes=sum(len(m['content'].encode()) for m in payload['messages'])
    if prompt_bytes > 10000: raise ValueError('Compact prompt exceeds 10000-byte budget')
    (out/(stem+'_request.json')).write_bytes(encoded)
    metrics=dict(model=model,options=payload['options'],request_bytes=len(encoded),prompt_bytes=prompt_bytes,
                 timeout_seconds=timeout,status='FAILED',execution='NOT_RUN')
    start=time.monotonic(); bridge=None
    def run(argv, limit=20):
        return subprocess.run(argv,capture_output=True,text=True,encoding='utf-8',timeout=limit,check=True).stdout.strip().lstrip('\ufeff')
    try:
        win_temp=run(['powershell.exe','-NoProfile','-NonInteractive','-Command', '[Console]::OutputEncoding=[System.Text.Encoding]::UTF8; [Console]::Write($env:TEMP)'])
        if not win_temp: raise RuntimeError('Empty Windows TEMP')
        bridge=Path(tempfile.mkdtemp(prefix='fusiondv-plan-',dir=run(['wslpath','-u',win_temp])))
        (bridge/'request.json').write_bytes(encoded)
        script="""$ErrorActionPreference='Stop'
[Console]::OutputEncoding=New-Object System.Text.UTF8Encoding($false)
try {
 $body=[IO.File]::ReadAllBytes((Join-Path $PSScriptRoot 'request.json'))
 $r=Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:11434/api/chat' -Method POST -ContentType 'application/json; charset=utf-8' -Body $body -TimeoutSec TIMEOUT
 [IO.File]::WriteAllText((Join-Path $PSScriptRoot 'response.json'),$r.Content,(New-Object System.Text.UTF8Encoding($false)))
} catch {
 [Console]::Error.WriteLine($_.Exception.ToString())
 [Console]::Error.WriteLine($_.ErrorDetails.Message)
 exit 1
}
""".replace('TIMEOUT',str(timeout))
        (bridge/'bridge.ps1').write_text(script,encoding='utf-8-sig')
        script_win=run(['wslpath','-w',str(bridge/'bridge.ps1')])
        done=subprocess.run(['powershell.exe','-NoProfile','-NonInteractive','-ExecutionPolicy','Bypass','-File',script_win],capture_output=True,text=True,encoding='utf-8',timeout=timeout+20)
        metrics.update(returncode=done.returncode,stderr=done.stderr[-4000:])
        if done.returncode: raise RuntimeError('Windows Ollama call failed: '+done.stderr[-1000:])
        full=json.loads((bridge/'response.json').read_text(encoding='utf-8-sig'))
        (out/(stem+'_ollama.json')).write_text(json.dumps(full,ensure_ascii=False,indent=2))
        metrics.update({k:full.get(k) for k in ('model','done','done_reason','total_duration','load_duration','prompt_eval_count','prompt_eval_duration','eval_count','eval_duration')})
        if full.get('model')!=model or full.get('done') is not True or full.get('done_reason')!='stop':
            raise ValueError('Wrong model or incomplete/truncated model response')
        raw=json.loads(full['message']['content'])
        metrics['status']='RESPONSE_RECEIVED_UNVALIDATED'
        return raw
    except Exception as exc:
        metrics.update(error_type=type(exc).__name__,error=str(exc))
        raise
    finally:
        metrics['wall_seconds']=round(time.monotonic()-start,3)
        (out/(stem+'_metrics.json')).write_text(json.dumps(metrics,ensure_ascii=False,indent=2))
        if bridge: shutil.rmtree(bridge,ignore_errors=True)
