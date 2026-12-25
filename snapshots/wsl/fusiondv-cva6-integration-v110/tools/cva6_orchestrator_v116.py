#!/usr/bin/env python3
"""Bounded FusionDV round; no merge, no implicit DUT execution."""
import argparse
import fcntl
import importlib.util
import json
import re
import sys
import time
import uuid
from datetime import datetime, timezone
import cva6_qwen_compact_v116 as compact
import cva6_generators_v116 as generators
import cva6_pending_coverage_v116 as ledger
import cva6_state_proxy_v120 as state
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as runner
import cva6_dut_worker_v115 as worker
import cva6_feedback_plan_v115 as feedback_tool

class PlannerRejected(ValueError):
    pass

class PlannerUnavailable(RuntimeError):
    pass

def write(path, value):
    p.write_new(path, value)

def load(path):
    return json.loads(Path(path).read_text())

def bridge_at(cva6):
    spec = importlib.util.spec_from_file_location('v116_bridge', cva6/'tests/round1e/cva6_verilator_bridge.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module

def baseline_check(cva6, report):
    native = cva6/'logs/round1g/coverage_round1g_merged.dat'
    bridge = bridge_at(cva6)
    bins = bridge.read_covergroups(native)
    if (len(bins), sum(v > 0 for v in bins.values()), len({k.split('.')[0] for k in bins}), bridge.fingerprint(bins)) != (2275,506,38,worker.UNIVERSE):
        raise ValueError('official baseline changed')
    if p.sha(native)!=state.OFFICIAL: raise ValueError('official baseline SHA mismatch')
    if bins != {b.id:b.hits for b in report.bins if b.enabled}:
        raise ValueError('native baseline/report mismatch')
    return native

def feasible(plan):
    chosen = runner.checked_plan(plan)
    if chosen['id'] not in generators.PROFILES or chosen['profile'] != generators.PROFILES[chosen['id']]:
        raise ValueError('unsupported/diagnostic/SEQUENCE action; no fallback')
    goal=plan.get('requested_goal','AUTO')
    if goal not in ('AUTO','DATA','SEQUENCE','STATE'): raise ValueError('invalid goal')
    if goal!='AUTO' and chosen['id']!={'DATA':generators.DATA,'SEQUENCE':generators.SEQUENCE,'STATE':generators.STATE}[goal]: raise ValueError('requested goal/action mismatch')
    if chosen['id']==generators.STATE: state.validate_plan(plan)
    text = plan['decision']['first_check'].lower().strip()
    # Remove only complete, narrowly scoped history disclaimers. Never erase
    # following instructions, including adversarial inspection clauses.
    activity = r'(?:prior\s+)?(?:diagnostics?|inspection|exact[- ]operand\s+chas(?:e|ing)|operand\s+chas(?:e|ing))(?:\s+steps)?'
    activities = activity + r'(?:\s+(?:or|and)\s+' + activity + r')*'
    history = (
        r'ensuring no prior execution or inspection has been performed',
        r'ensuring no repeat of ' + activities,
        r'without repeating ' + activities,
        r'ensuring no ' + activities + r' (?:is|are) repeated',
    )
    for disclaimer in history:
        text = re.sub(r'(?:,\s*)?' + disclaimer + r'(?=\s*(?:[.;]|$))', '', text)
    if re.search(r'diagnostic|standalone|inspect|disassembl|opcode presence|exact[- ]operand|operand chase', text):
        raise ValueError('stale diagnostic/inspection action; request a new bounded generation round')
    # An ELF mention alone does not establish a new generation request.
    if not re.match(r'^(?:generate|generating)\b', text) or not re.search(
            r'\bnew\s+(?:elf(?:/testcase)?|testcase)\b', text):
        raise ValueError('action does not request new generation')
    return chosen

def bounded(cmd, out, name, timeout, cwd=None):
    rc, state = runner.run_bounded(cmd, cwd or p.ROOT, out/(name+'.log'), timeout)
    if rc or state != 'EXITED':
        raise RuntimeError(name+' failed: '+state+' rc='+str(rc))

def collect(out, cva6, prefix):
    memory, context = out/(prefix+'_memory.json'), out/(prefix+'_context.json')
    bounded([sys.executable,str(p.ROOT/'tools/fusiondv_experience_memory_v1.py'),'collect',
             '--cva6-root',str(cva6),'--fusion-root',str(p.ROOT),
             '--drv-root','/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc',
             '--out',str(memory),'--context-out',str(context)],out,prefix+'_collect',180)
    # Preserve legacy memory in full; add current executable capabilities as an overlay.
    capabilities={}
    for action in generators.PROFILES:
        try:
            registry,_=generators.preflight(action)
            capabilities[action]=dict(status='EXECUTABLE_GENERATOR',registry=str(registry),sha256=p.sha(registry),dut='NOT_RUN',architectural_equivalence='NOT_CHECKED')
        except Exception as exc: capabilities[action]=dict(status='UNAVAILABLE',error=str(exc))
    for artifact in (memory,context):
        value=load(artifact)
        value['v116_generator_capabilities']=capabilities
        artifact.write_text(json.dumps(value,indent=2)+'\n')
    return context

def latest_feedback(cva6,report):
    root=p.ROOT/'experiments/cva6_closure'
    prior=feedback_tool.verified_feedback(root/'round1h/dut-v115-20261024T092059Z-cf5cb6a95257',cva6,report)
    for path in sorted((root/'orchestrator_v116').glob('*/result.json'),key=lambda x:x.stat().st_mtime):
        recorded=load(path)
        if 'ISOLATED_COMPARE_VERIFIED' in recorded.get('stages',[]):
            entry=load(path.parent/'feedback.json')
            evidence=[Path(x).parent for x in entry.get('provenance',{}) if x.endswith('/coverage_isolated.dat')]
            if len(evidence)!=1: raise ValueError('completed round lacks isolated provenance')
            prior=feedback_tool.verified_feedback(evidence[0],cva6,report)
            prior['round']=load(Path(recorded['plan'])).get('resume_binding',{}).get('round',prior['round'])
    return prior

def evidence_claims(raw, plan):
    text = raw['reason'].lower()
    if len(plan.get('executable_generator_actions', [])) > 1 and re.search(r'only executable (?:backend|generator)', text):
        raise ValueError('False capability premise: multiple generators are executable; follow supplied status')
    if re.search(r'(?:proven|verified) capability for (?:exact )?operand targeting', text):
        raise ValueError('Exact operand targeting is UNPROVEN; candidate hit does not verify generator targeting')


def choose(report_path, context, feedback, out, stem, mock, timeout, binding=None, num_ctx=4096, num_predict=160, mock_action=generators.DATA, pending=None, requested_goal='AUTO'):
    report, plan = p.build(report_path, experience=context)
    plan['generator_interface']='v116'
    plan['candidates'].append(generators.candidate(report))
    plan['candidates'].append(state.candidate(report))
    plan['state_binding']=dict(profile=state.ID,target=state.TARGET,profile_sha256=state.PROFILE_SHA,scope=state.SCOPE)
    plan['executable_generator_actions']=[]
    plan['generator_capabilities']={}
    for action in generators.PROFILES:
        try:
            generators.preflight(action)
            if action==generators.STATE and requested_goal=='AUTO' and pending is not None and state.TARGET in pending['distinct_candidate_bins']:
                raise ValueError('supported STATE target already observed; add independently validated targets before AUTO reuse')
            plan['executable_generator_actions'].append(action)
            plan['generator_capabilities'][action]='EXECUTABLE_GENERATOR'
        except Exception as exc:
            plan['generator_capabilities'][action]='UNAVAILABLE: '+str(exc)
    plan['requested_goal'] = requested_goal
    if pending is not None:
        pending_path = out/(stem+'_pending_input.json')
        write(pending_path,pending)
        plan['provenance'][str(pending_path)] = p.sha(pending_path)
        plan['pending_coverage_summary'] = ledger.compact_summary(pending,
            [b for c in plan['candidates'] for b in c.get('example_bin_ids',[])])
    plan['verified_previous_round_feedback'] = feedback
    context_data = compact.retrieval(report, plan, feedback, [])
    context_data['goal_policy'] = 'Requested goal is a user exploration preference, not measured success. Use only supplied actionable actions and obey the requested goal; AUTO may choose among all actionable actions; do not invent targeting support or claim an automatic policy choice in a goal-directed test.'
    context_data['requested_round'] = (binding or {}).get('round','NEXT_PLAN_ONLY_NOT_BOUND')
    context_data['first_check_requirement'] = 'A concrete sentence requesting generation of one NEW ELF/testcase for requested_round. Never return a previous round name or a diagnostic/inspection step.'
    for attempt in range(2):
        if mock:
            raw = dict(action_id=mock_action,reason='Explore one new bounded random testcase; coverage remains unmerged.',first_check='Generate one new ELF with the proven profile for this round.')
        else:
            try:
                raw = compact.live_choose(context_data,out,stem+'_'+str(attempt),timeout,num_ctx,num_predict)
            except Exception as exc:
                raise PlannerUnavailable(str(exc)) from exc
        write(out/(stem+'_response_'+str(attempt)+'.json'),raw)
        try:
            evidence_claims(raw, plan)
            plan['decision'] = p.validate_choice(raw, plan['candidates'])
            plan['planner'] = 'MOCK_NOT_MEASURED' if mock else 'WINDOWS_OLLAMA_QWEN'
            feasible(plan)
            if raw['action_id'] not in [c['id'] for c in context_data['candidates']]: raise ValueError('action outside actionable goal-filtered candidates')
        except (ValueError,KeyError,TypeError) as exc:
            context_data['rejected'].append(dict(response=raw,error=str(exc)))
            write(out/(stem+'_rejection_'+str(attempt)+'.json'),context_data['rejected'][-1])
            continue
        # Bind fresh feedback and registry as well as the original planner evidence.
        fbpath = out/(stem+'_feedback_input.json')
        write(fbpath,feedback)
        plan['provenance'].update({str(fbpath):p.sha(fbpath),str(runner.REGISTRY):p.sha(runner.REGISTRY)})
        for source in (Path(__file__).resolve(),p.ROOT/'tools/cva6_dut_adapter_v116.py',Path(worker.__file__),Path(feedback_tool.__file__),Path(compact.__file__),Path(runner.__file__),Path(generators.__file__),Path(ledger.__file__),generators.REGISTRY,Path(state.__file__),state.PROFILE,state.HARNESS):
            plan['provenance'][str(source)] = p.sha(source)
        if binding is not None: plan['resume_binding'] = binding
        plan['llm_model'] = compact.MODEL
        plan['provenance'].update(feedback.get('provenance',{}))
        plan['provenance'][str(out/(stem+'_request.json'))] = p.sha(out/(stem+'_request.json')) if (out/(stem+'_request.json')).exists() else ''
        if not (out/(stem+'_request.json')).exists(): plan['provenance'].pop(str(out/(stem+'_request.json')))
        path = out/(stem+'.json')
        write(path,plan)
        return path
    raise PlannerRejected('planner rejected; stopped without fallback')

def resume(path, binding, report, execute=False):
    plan = load(path)
    feasible(plan)
    if 'requested_goal' in binding and (binding['requested_goal'] not in ('AUTO','DATA','SEQUENCE','STATE') or plan.get('requested_goal') != binding['requested_goal']):
        raise ValueError('Requested goal binding mismatch')
    if plan.get('resume_binding') != binding:
        raise ValueError('Stale plan: round/baseline/model/latest feedback binding mismatch')
    if plan.get('model_id') != report.model_id or plan.get('coverage') != dict(covered=report.covered,total=report.total):
        raise ValueError('Stale coverage model or counts')
    if plan.get('llm_model') != compact.MODEL:
        raise ValueError('Wrong LLM model')
    mentioned = re.findall(r'\bround[0-9]+[a-z][a-z0-9_-]*\b',plan['decision']['first_check'].lower())
    if any(x != binding['round'] for x in mentioned): raise ValueError('Stale first_check refers to another round')
    created = datetime.fromisoformat(plan['created_at_utc'])
    age = (datetime.now(timezone.utc)-created).total_seconds()
    if not 0 <= age <= 21600: raise ValueError('Plan expired/future timestamp (max age 6 hours)')
    if execute and plan.get('planner') != 'WINDOWS_OLLAMA_QWEN':
        raise ValueError('Execution requires live validated Qwen plan')
    return plan

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    modes = ap.add_mutually_exclusive_group()
    modes.add_argument('--dry-run',action='store_true')
    modes.add_argument('--execute',action='store_true')
    modes.add_argument('--plan-only',action='store_true')
    ap.add_argument('--plan-file',type=Path)
    ap.add_argument('--round',default='round1j')
    ap.add_argument('--goal',choices=['AUTO','DATA','SEQUENCE','STATE'],default='AUTO')
    ap.add_argument('--mock-backend',choices=['DATA','SEQUENCE','STATE'],default='DATA')
    ap.add_argument('--generator-only',action='store_true',help='Generate from live validated plan without DUT')
    ap.add_argument('--num-ctx',type=int,default=4096)
    ap.add_argument('--num-predict',type=int,default=160)
    ap.add_argument('--mock-qwen',action='store_true')
    ap.add_argument('--run-id',default=None)
    ap.add_argument('--timeout',type=int,default=120)
    ap.add_argument('--llm-timeout',type=int,default=300)
    ap.add_argument('--max-cycles',type=int,default=30000)
    a = ap.parse_args()
    if a.generator_only and not a.execute: ap.error('generator-only requires execute')
    if a.execute and a.mock_qwen: ap.error('mock cannot execute')
    if a.plan_file and a.mock_qwen: ap.error('plan-file cannot request mock')
    if not re.fullmatch(r'round[0-9]+[a-z][a-z0-9_-]*',a.round): ap.error('invalid round')
    if not 2048<=a.num_ctx<=8192 or not 80<=a.num_predict<=300: ap.error('invalid model limits')
    if not 1<=a.timeout<=180 or not 30<=a.llm_timeout<=900 or not 1<=a.max_cycles<=30000: ap.error('bounds exceeded')
    key = a.run_id or time.strftime('%Y%m%dT%H%M%SZ',time.gmtime())+'-'+uuid.uuid4().hex[:10]
    if not re.fullmatch(r'[A-Za-z0-9_-]{1,80}',key): ap.error('invalid run-id')
    parent = p.ROOT/'experiments/cva6_closure/orchestrator_v116'
    parent.mkdir(exist_ok=True)
    out = parent/key
    # Existing run IDs are never replayed or overwritten, including interrupted runs.
    out.mkdir(exist_ok=False)
    result = dict(status='FAILED',mode='EXECUTE' if a.execute else ('PLAN_ONLY' if a.plan_only else 'DRY_RUN'),output=str(out),
        official_cumulative='506/2275',architectural_equivalence='NOT_CHECKED',
        known_issues='REPORT_ONLY',waiver='NONE',denominator_adjustment='NONE',
        coverage_merge='NOT_RUN',sequence_connector='INTEGRATED_PINNED_CASCADE',stages=[])
    cva6 = p.DEFAULT_CVA6
    try:
        with (parent/'.orchestrator.lock').open('a') as lock:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            report_path = cva6/'logs/round1g/bridge/round1g_coverage.json'
            report = p.old.load_report(report_path)
            native = baseline_check(cva6, report)
            baseline_sha = p.sha(native)
            write(out/'baseline.json',dict(path=str(native),sha256=baseline_sha,covered=506,total=2275,groups=38))
            context = collect(out,cva6,'before')
            previous = p.ROOT/'experiments/cva6_closure/round1h/dut-v115-20261024T092059Z-cf5cb6a95257'
            prior = feedback_tool.verified_feedback(previous,cva6,report)
            pending=ledger.snapshot(cva6,report)
            write(out/'pending_coverage_before.json',pending)
            for completed in sorted(parent.glob('*/result.json'),key=lambda x:x.stat().st_mtime):
                recorded = load(completed)
                if 'ISOLATED_COMPARE_VERIFIED' in recorded.get('stages',[]):
                    entry = load(completed.parent/'feedback.json')
                    # Reverify the native coverage and all evidence, never trust a saved summary alone.
                    evidence = [Path(x).parent for x in entry.get('provenance',{}) if x.endswith('/coverage_isolated.dat')]
                    if len(evidence) != 1: raise ValueError('completed round lacks isolated provenance')
                    prior = feedback_tool.verified_feedback(evidence[0],cva6,report)
            prior=latest_feedback(cva6,report)
            # Append-only memory overlay contains verified v115 outcomes omitted by the legacy collector.
            write(out/'memory_before.json',dict(legacy_context=str(context),verified_round=prior))
            binding = dict(schema='fusiondv.resume.v1.16',round=a.round,baseline_path=str(native),
                baseline_sha256=baseline_sha,model_id=report.model_id,llm_model=compact.MODEL,
                feedback_sha256=compact.digest(prior),requested_goal=a.goal)
            result['stages'] += ['BASELINE_VERIFIED','MEMORY_LOADED']
            if a.plan_file:
                supplied = a.plan_file.resolve()
                resume(supplied,binding,report,a.execute)
                plan = out/'plan.json'
                write(plan,load(supplied))
                result['resumed_from'] = str(supplied)
            else:
                plan = choose(report_path,context,prior,out,'plan',a.mock_qwen,a.llm_timeout,binding,a.num_ctx,a.num_predict,{'DATA':generators.DATA,'SEQUENCE':generators.SEQUENCE,'STATE':generators.STATE}[a.mock_backend],pending=pending,requested_goal=a.goal)
            resume(plan,binding,report,a.execute)
            feasible(load(plan))
            action=load(plan)['decision']['action_id']
            generators.preflight(action)
            result['stages'] += ['PLAN_VALIDATED','PROFILE_VERIFIED']
            result['plan'] = str(plan)
            if a.plan_only:
                if p.sha(native)!=baseline_sha: raise ValueError('frozen baseline changed')
                result['status']='PLAN_ONLY_PASS'
                write(out/'result.json',result)
                print(json.dumps(result,ensure_ascii=False))
                return 0
            gen = out/'generator'
            gen.mkdir()
            if a.execute:
                # Reserve before generation. Interrupted/failed executions are never replayed.
                used=parent/'used_plans'
                used.mkdir(exist_ok=True)
                write(used/(compact.digest(load(plan))+'.json'),dict(plan=str(plan),round=a.round,output=str(out)))
                generators.generate(action,gen,plan,a.round,a.timeout,execute=True)
                if a.generator_only:
                    result.update(status='GENERATOR_ONLY_PASS',generator_result=str(gen/'result.json'))
                    result['stages'].append('GENERATOR_COMPLETED_NO_DUT')
                    write(out/'result.json',result)
                    print(json.dumps(result));return 0
                # Adapter reuses v115 isolation, shared flock, completion and comparison logic.
                cmd = [sys.executable,str(p.ROOT/'tools/cva6_dut_adapter_v116.py'),'--runner',str(gen),'--round',a.round,'--execute','--timeout',str(a.timeout),'--max-cycles',str(a.max_cycles)]
                bounded(cmd,out,'dut_worker',a.timeout+45)
                summary = json.loads((out/'dut_worker.log').read_text().splitlines()[-1])
                dut = Path(summary['result']).parent
                fb = feedback_tool.verified_feedback(dut,cva6,report)
                result['stages'] += ['GENERATOR_COMPLETED','DUT_COMPLETED','ISOLATED_COMPARE_VERIFIED']
                result['dut_result'] = str(dut/'result.json')
            else:
                generators.generate(action,gen,plan,a.round,a.timeout,execute=False)
                # Exercise downstream serialization and transitions with explicit synthetic evidence.
                fb = dict(execution='MOCK_DUT_COMPLETED',candidate_new_bins=[],candidate_new_count=0,
                          coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED',architectural_equivalence='NOT_CHECKED',
                          note='Synthetic wiring only. No generator or simulator started.',previous_verified_feedback=prior)
                write(gen/'mock_result.json',dict(status='MOCK_GENERATOR_COMPLETED',elf='SYNTHETIC_NOT_EXECUTABLE',plan_sha256=p.sha(plan)))
                write(out/'mock_worker.json',dict(status='MOCK_DUT_COMPLETED',comparison='MOCK_ZERO_NEW_BINS',coverage_merge='NOT_RUN'))
                result['stages'] += ['MOCK_GENERATOR','MOCK_DUT','MOCK_ISOLATED_COMPARE']
            write(out/'feedback.json',fb)
            write(out/'pending_coverage_after.json',ledger.snapshot(cva6,report))
            after_context = collect(out,cva6,'after')
            write(out/'memory_after.json',dict(legacy_context=str(after_context),previous_verified_round=prior,
                  current_round_feedback=fb,pending_coverage=str(out/'pending_coverage_after.json'),backend_capabilities='DATA_SEQUENCE_AND_BOUNDED_STATE_PROXY_V120',measured=bool(a.execute),official_cumulative='506/2275'))
            result['stages'] += ['FEEDBACK_SAVED','MEMORY_UPDATED']
            # Execution/feedback/baseline failures stay fatal. Only an advisory
            # planner failure is separated from the completed round.
            if a.execute:
                if feedback_tool.verified_feedback(dut,cva6,report) != fb:
                    raise ValueError('DUT feedback changed before next planning')
            if p.sha(native)!=baseline_sha: raise ValueError('frozen baseline changed')
            result['round_status'] = 'ROUND_COMPLETED' if a.execute else 'DRY_RUN_PASS'
            try:
                next_plan = choose(report_path,after_context,fb,out,'next_plan_only',a.mock_qwen,a.llm_timeout,None,a.num_ctx,a.num_predict,pending=load(out/'pending_coverage_after.json'),requested_goal='AUTO')
            except (PlannerRejected, PlannerUnavailable) as exc:
                result.update(next_plan_status='FAILED',next_plan_error=str(exc))
                write(out/'next_plan_only_error.json',dict(status='FAILED',error=str(exc),execution='NOT_RUN'))
            else:
                result.update(next_plan_status='VALIDATED_ADVISORY_ONLY',next_plan=str(next_plan))
                result['stages'].append('NEXT_PLAN_ONLY')
            if p.sha(native)!=baseline_sha: raise ValueError('frozen baseline changed')
            result['status'] = result['round_status']

    except Exception as exc:
        result['error'] = str(exc)
    write(out/'result.json',result)
    print(json.dumps(result,ensure_ascii=False))
    return 0 if result['status'] in ('ROUND_COMPLETED','DRY_RUN_PASS') else 2

if __name__=='__main__':
    sys.exit(main())
