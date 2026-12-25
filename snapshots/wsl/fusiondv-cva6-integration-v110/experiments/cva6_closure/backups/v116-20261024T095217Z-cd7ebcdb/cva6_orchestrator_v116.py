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
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as runner
import cva6_dut_worker_v115 as worker
import cva6_feedback_plan_v115 as feedback_tool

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
    if bins != {b.id:b.hits for b in report.bins if b.enabled}:
        raise ValueError('native baseline/report mismatch')
    return native

def feasible(plan):
    chosen = runner.checked_plan(plan)
    if chosen['id'] != 'EXPLORE_M_GENERATOR' or chosen['profile'] != 'DRVFUZZ_CVA6_RV64_PROVEN':
        raise ValueError('unsupported/diagnostic/SEQUENCE action; no fallback')
    text = plan['decision']['first_check'].lower()
    if re.search(r'diagnostic|standalone|inspect|disassembl|opcode presence|exact operand|0x7fff', text):
        raise ValueError('stale diagnostic/inspection action; request a new bounded generation round')
    if not re.search(r'generat|round|testcase|elf', text):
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
    return context

def choose(report_path, context, feedback, out, stem, mock, timeout):
    report, plan = p.build(report_path, experience=context)
    plan['verified_previous_round_feedback'] = feedback
    context_data = dict(experience=plan['compact_experience'],
        orchestrator_rules='Choose a NEW bounded generation round. Never repeat diagnostic, source audit, opcode inspection or chase exact operands. Only EXPLORE_M_GENERATOR is connected; SEQUENCE unsupported. No guaranteed hit; no merge.',
        rejected=[])
    for attempt in range(2):
        raw = (dict(action_id='EXPLORE_M_GENERATOR',reason='Explore one new bounded random testcase; coverage remains unmerged.',first_check='Generate one new ELF with the proven profile for this round.') if mock else
               p.windows_ollama_choose(report,plan['candidates'],'qwen3:4b-instruct',timeout,feedback,context_data))
        write(out/(stem+'_response_'+str(attempt)+'.json'),raw)
        try:
            plan['decision'] = p.validate_choice(raw, plan['candidates'])
            plan['planner'] = 'MOCK_NOT_MEASURED' if mock else 'WINDOWS_OLLAMA_QWEN'
            feasible(plan)
        except (ValueError,KeyError,TypeError) as exc:
            context_data['rejected'].append(dict(response=raw,error=str(exc)))
            write(out/(stem+'_rejection_'+str(attempt)+'.json'),context_data['rejected'][-1])
            continue
        # Bind fresh feedback and registry as well as the original planner evidence.
        fbpath = out/(stem+'_feedback_input.json')
        write(fbpath,feedback)
        plan['provenance'].update({str(fbpath):p.sha(fbpath),str(runner.REGISTRY):p.sha(runner.REGISTRY)})
        for source in (Path(__file__).resolve(),p.ROOT/'tools/cva6_dut_adapter_v116.py',Path(worker.__file__),Path(feedback_tool.__file__)):
            plan['provenance'][str(source)] = p.sha(source)
        path = out/(stem+'.json')
        write(path,plan)
        return path
    raise ValueError('planner rejected twice; stopped without fallback')

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    modes = ap.add_mutually_exclusive_group()
    modes.add_argument('--dry-run',action='store_true')
    modes.add_argument('--execute',action='store_true')
    ap.add_argument('--mock-qwen',action='store_true')
    ap.add_argument('--run-id',default=None)
    ap.add_argument('--timeout',type=int,default=120)
    ap.add_argument('--llm-timeout',type=int,default=300)
    ap.add_argument('--max-cycles',type=int,default=30000)
    a = ap.parse_args()
    if a.execute and a.mock_qwen: ap.error('mock cannot execute')
    if not 1<=a.timeout<=180 or not 1<=a.llm_timeout<=300 or not 1<=a.max_cycles<=30000: ap.error('bounds exceeded')
    key = a.run_id or time.strftime('%Y%m%dT%H%M%SZ',time.gmtime())+'-'+uuid.uuid4().hex[:10]
    if not re.fullmatch(r'[A-Za-z0-9_-]{1,80}',key): ap.error('invalid run-id')
    parent = p.ROOT/'experiments/cva6_closure/orchestrator_v116'
    parent.mkdir(exist_ok=True)
    out = parent/key
    # Existing run IDs are never replayed or overwritten, including interrupted runs.
    out.mkdir(exist_ok=False)
    result = dict(status='FAILED',mode='EXECUTE' if a.execute else 'DRY_RUN',output=str(out),
        official_cumulative='506/2275',architectural_equivalence='NOT_CHECKED',
        known_issues='REPORT_ONLY',waiver='NONE',denominator_adjustment='NONE',
        coverage_merge='NOT_RUN',sequence_connector='NOT_INTEGRATED',stages=[])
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
            for completed in sorted(parent.glob('*/result.json'),key=lambda x:x.stat().st_mtime):
                recorded = load(completed)
                if 'ISOLATED_COMPARE_VERIFIED' in recorded.get('stages',[]):
                    entry = load(completed.parent/'feedback.json')
                    # Reverify the native coverage and all evidence, never trust a saved summary alone.
                    evidence = [Path(x).parent for x in entry.get('provenance',{}) if x.endswith('/coverage_isolated.dat')]
                    if len(evidence) != 1: raise ValueError('completed round lacks isolated provenance')
                    prior = feedback_tool.verified_feedback(evidence[0],cva6,report)
            # Append-only memory overlay contains verified v115 outcomes omitted by the legacy collector.
            write(out/'memory_before.json',dict(legacy_context=str(context),verified_round=prior))
            plan = choose(report_path,context,prior,out,'plan',a.mock_qwen,a.llm_timeout)
            feasible(load(plan))
            profile = load(runner.REGISTRY)
            runner.preflight(profile)
            result['stages'] += ['BASELINE_VERIFIED','MEMORY_LOADED','PLAN_VALIDATED','PROFILE_VERIFIED']
            gen = out/'generator'
            gen.mkdir()
            if a.execute:
                cmd = [profile['binary'],'generate','--config',profile['config'],'--riscv-impl','cva6','--isa','rv64','--run-dir',str(gen/'generated')]
                bounded(cmd,out,'generate',a.timeout,Path(profile['binary']).parents[2])
                artifacts = [gen/'generated'/name for name in ('program.S','program.elf','testcase.json')]
                if not all(x.is_file() and not x.is_symlink() and x.stat().st_size for x in artifacts): raise ValueError('generator outputs missing')
                write(gen/'result.json',dict(status='GENERATOR_COMPLETED',action='EXPLORE_M_GENERATOR',
                    plan_path=str(plan),plan_sha256=p.sha(plan),artifacts={str(x):p.sha(x) for x in artifacts},profile_sha256=p.sha(runner.REGISTRY)))
                # Adapter reuses v115 isolation, shared flock, completion and comparison logic.
                cmd = [sys.executable,str(p.ROOT/'tools/cva6_dut_adapter_v116.py'),'--runner',str(gen),'--execute','--timeout',str(a.timeout),'--max-cycles',str(a.max_cycles)]
                bounded(cmd,out,'dut_worker',a.timeout+45)
                summary = json.loads((out/'dut_worker.log').read_text().splitlines()[-1])
                dut = Path(summary['result']).parent
                fb = feedback_tool.verified_feedback(dut,cva6,report)
                result['stages'] += ['GENERATOR_COMPLETED','DUT_COMPLETED','ISOLATED_COMPARE_VERIFIED']
                result['dut_result'] = str(dut/'result.json')
            else:
                bounded([sys.executable,str(p.ROOT/'tools/cva6_execution_runner_v114.py'),'--plan',str(plan),'--round','round1i','--dry-run','--budget','1','--timeout',str(a.timeout)],out,'runner_preflight',a.timeout+30)
                bounded([sys.executable,str(p.ROOT/'tools/cva6_dut_worker_v115.py'),'--dry-run'],out,'existing_worker_preflight',45)
                # Exercise downstream serialization and transitions with explicit synthetic evidence.
                fb = dict(execution='MOCK_DUT_COMPLETED',candidate_new_bins=[],candidate_new_count=0,
                          coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED',architectural_equivalence='NOT_CHECKED',
                          note='Synthetic wiring only. No generator or simulator started.',previous_verified_feedback=prior)
                write(gen/'result.json',dict(status='MOCK_GENERATOR_COMPLETED',elf='SYNTHETIC_NOT_EXECUTABLE',plan_sha256=p.sha(plan)))
                write(out/'mock_worker.json',dict(status='MOCK_DUT_COMPLETED',comparison='MOCK_ZERO_NEW_BINS',coverage_merge='NOT_RUN'))
                result['stages'] += ['MOCK_GENERATOR','MOCK_DUT','MOCK_ISOLATED_COMPARE']
            write(out/'feedback.json',fb)
            after_context = collect(out,cva6,'after')
            write(out/'memory_after.json',dict(legacy_context=str(after_context),previous_verified_round=prior,
                  current_round_feedback=fb,measured=bool(a.execute),official_cumulative='506/2275'))
            next_plan = choose(report_path,after_context,fb,out,'next_plan_only',a.mock_qwen,a.llm_timeout)
            result['stages'] += ['FEEDBACK_SAVED','MEMORY_UPDATED','NEXT_PLAN_ONLY']
            if p.sha(native)!=baseline_sha: raise ValueError('frozen baseline changed')
            result.update(status='ROUND_COMPLETED' if a.execute else 'DRY_RUN_PASS',next_plan=str(next_plan))
    except Exception as exc:
        result['error'] = str(exc)
    write(out/'result.json',result)
    print(json.dumps(result,ensure_ascii=False))
    return 0 if result['status'] in ('ROUND_COMPLETED','DRY_RUN_PASS') else 2

if __name__=='__main__':
    sys.exit(main())
