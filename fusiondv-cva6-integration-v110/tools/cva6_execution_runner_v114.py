#!/usr/bin/env python3
"""Minimal fail-closed autonomous generator runner. DUT and merge are unsupported."""
from __future__ import annotations
import argparse,json,os,re,signal,subprocess,sys,time,uuid
from pathlib import Path
from datetime import datetime,timezone
import cva6_coverage_plan_v114 as planner
from fusiondv_release_paths import TOOLS, runtime_profile
ROOT=planner.ROOT
REGISTRY=ROOT/'configs/cva6_runner_profiles_v114.json'

def checked_plan(plan):
    if plan.get('schema')!='fusiondv.coverage_plan.v1.14' or plan.get('mode')!='PLAN_ONLY':raise ValueError('Invalid plan schema/mode')
    provenance=plan.get('provenance',{})
    if not provenance:raise ValueError('Missing provenance')
    required=[plan['source_report'],str(Path(planner.__file__).resolve()),str(Path(planner.old.__file__).resolve())]
    if not all(x in provenance for x in required):raise ValueError('Incomplete provenance')
    for path,digest in provenance.items():
        if planner.sha(path)!=digest:raise ValueError('Stale/tampered evidence: '+path)
    report=planner.old.load_report(Path(plan['source_report']))
    candidates=planner.make_candidates(report)
    if plan.get('generator_interface')=='v116':
        import cva6_generators_v116 as generators
        candidates.append(generators.candidate(report))
        import cva6_state_proxy_v120 as state
        candidates.append(state.candidate(report))
    decision=planner.validate_choice({k:plan['decision'][k] for k in ('action_id','reason','first_check')},candidates)
    chosen=next(c for c in candidates if c['id']==decision['action_id'])
    if plan.get('generator_interface')=='v116':
        if chosen['id'] not in plan.get('executable_generator_actions',[]): raise ValueError('action unavailable in planning snapshot')
        generators.preflight(chosen['id'])
    if plan.get('candidates')!=candidates:raise ValueError('Candidate metadata modified')
    return chosen

def preflight(profile, wt_data=False):
    if profile.get('id')!='DRVFUZZ_CVA6_RV64_PROVEN':raise ValueError('Unknown profile')
    profile=runtime_profile(dict(profile))
    expected=TOOLS/'DRVFuzz-cva6-rv64imafdc/DRVFuzz'
    binary = expected / ('target/release/DRVFuzz-wt-fp' if wt_data else 'target/release/DRVFuzz')
    config = expected / ('configs/rv64_fusiondv_wt_fp.toml' if wt_data else 'configs/rv64_fusiondv.toml')
    if Path(profile['binary']).resolve() != binary or Path(profile['config']).resolve() != config:
        raise ValueError('Profile paths outside proven installation')
    for field in ('binary','config','evidence_log'):
        p=Path(profile[field])
        if not p.is_file() or planner.sha(p)!=profile[field+'_sha256']:raise ValueError('Profile hash mismatch: '+field)
    if not os.access(profile['binary'],os.X_OK):raise ValueError('Generator not executable')
    import shutil
    for tool in ('riscv64-unknown-elf-gcc','riscv64-unknown-elf-as','riscv64-unknown-elf-ld','riscv64-unknown-elf-objdump'):
        if not shutil.which(tool):raise ValueError('Toolchain unavailable: '+tool)
    helptext=subprocess.run([profile['binary'],'generate','--help'],capture_output=True,text=True,timeout=10,check=True).stdout
    if not all(x in helptext for x in ('--config','--run-dir','cva6','--isa')):raise ValueError('Generator CLI changed')

def run_bounded(cmd,cwd,log,timeout):
    with log.open('x') as f:
        proc=subprocess.Popen(cmd,cwd=cwd,stdout=f,stderr=subprocess.STDOUT,start_new_session=True)
        try:return proc.wait(timeout=timeout),'EXITED'
        except subprocess.TimeoutExpired:
            os.killpg(proc.pid,signal.SIGTERM)
            try:proc.wait(timeout=3)
            except subprocess.TimeoutExpired:os.killpg(proc.pid,signal.SIGKILL);proc.wait()
            return proc.returncode,'TIMEOUT'

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--plan',required=True,type=Path);p.add_argument('--round',required=True)
    p.add_argument('--execute',action='store_true',help='Explicitly opt in to generation only')
    p.add_argument('--dry-run',action='store_true');p.add_argument('--merge-coverage',action='store_true')
    p.add_argument('--budget',type=int,default=1);p.add_argument('--timeout',type=int,default=60)
    a=p.parse_args()
    if not re.fullmatch(r'round[0-9]+[a-z][a-z0-9_-]*',a.round):p.error('Invalid round name')
    if a.budget!=1 or not 1<=a.timeout<=300 or (a.execute and a.dry_run):p.error('Budget is exactly 1; timeout 1..300; mutually exclusive modes')
    directory=ROOT/'experiments/cva6_closure'/a.round/('runner-'+datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S')+'-'+uuid.uuid4().hex[:10])
    directory.mkdir(parents=True,exist_ok=False)
    result={'schema':'fusiondv.runner.v1.14','mode':'EXECUTE_GENERATOR' if a.execute else 'DRY_RUN','budget':1,'timeout_seconds':a.timeout,
            'plan_path':str(a.plan.resolve()),'plan_sha256':planner.sha(a.plan),'status':'PREFLIGHT_FAILED','dut_completion':'NOT_RUN','architectural_equivalence':'NOT_CHECKED','coverage_merge':'NOT_RUN','agent_gain':'NOT_MEASURED'}
    code=1
    try:
        if a.merge_coverage:raise ValueError('Merge unsupported: requires separate validated DUT completion and explicit merge workflow; diagnostic forbidden')
        plan=json.loads(a.plan.read_text());chosen=checked_plan(plan)
        if a.execute and plan.get('planner')!='WINDOWS_OLLAMA_QWEN':raise ValueError('Execution requires validated live planner selection; mock/candidates-only plans are dry-run only')
        if chosen['profile']!='DRVFUZZ_CVA6_RV64_PROVEN':raise ValueError('Action unsupported for autonomous generation: '+chosen['id'])
        profile=json.loads(REGISTRY.read_text());preflight(profile)
        cmd=[profile['binary'],'generate','--config',profile['config'],'--riscv-impl','cva6','--isa','rv64','--run-dir',str(directory/'generated')]
        result.update(action=chosen['id'],command=cmd,profile_sha256=planner.sha(REGISTRY),registry=profile)
        planner.write_new(directory/'plan_snapshot.json',plan)
        if not a.execute:result['status']='DRY_RUN_VALIDATED';code=0
        else:
            result['status']='RUNNING';planner.write_new(directory/'started.json',result)
            rc,state=run_bounded(cmd,Path(profile['binary']).parents[2],directory/'generate.log',a.timeout)
            result.update(returncode=rc,process_state=state)
            expected=[directory/'generated'/n for n in ('program.S','program.elf','testcase.json')]
            if state=='EXITED' and rc==0 and all(x.is_file() and x.stat().st_size for x in expected):
                result['status']='GENERATOR_COMPLETED';result['artifacts']={str(x):planner.sha(x) for x in expected};code=0
            else:result['status']='GENERATOR_FAILED' if state!='TIMEOUT' else 'TIMEOUT'
    except (ValueError,KeyError,TypeError,OSError,subprocess.SubprocessError) as e:result['error']=str(e)
    finally:
        planner.write_new(directory/'result.json',result)
        print(json.dumps({'result':str(directory/'result.json'),'status':result['status'],'error':result.get('error')}))
    return code
if __name__=='__main__':sys.exit(main())
