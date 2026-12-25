"""Pinned DATA/SEQUENCE generation. No DUT or coverage merge in this module."""
import json, os, re, shutil, subprocess
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as runner
from fusiondv_release_paths import TOOLS, runtime_profile
WT_DATA_REGISTRY=p.ROOT/'configs/cva6_runner_profiles_wt_fp_r3.json'
REGISTRY=p.ROOT/'configs/cva6_sequence_cascade_v117.json'
AUDITED_REGISTRY_SHA256='9b86419ecedc8e5cef774f0b87b39b4bce43e51418dfdf768b16060e1b04dc3c'
DATA='EXPLORE_M_GENERATOR'
SEQUENCE='EXPLORE_SEQUENCE_CASCADE'
STATE='EXPLORE_STATE_BMC'
PROFILES={STATE:'CVA6_JALR_PROXY_BMC_V120',DATA:'DRVFUZZ_CVA6_RV64_PROVEN',SEQUENCE:'CASCADE_CVA6_HANDOFF_V117'}

def profile(action, wt_data=False):
    if action not in PROFILES: raise ValueError('unsupported generator action')
    if action==STATE:
        import cva6_state_proxy_v120 as state
        return state.preflight()
    path=(WT_DATA_REGISTRY if wt_data else runner.REGISTRY) if action==DATA else REGISTRY
    value=runtime_profile(json.loads(path.read_text()))
    if value['id']!=PROFILES[action]: raise ValueError('profile identity mismatch')
    return path,value

def preflight(action, wt_data=False):
    path,value=profile(action, wt_data)
    if action==STATE: return path,value
    if action==DATA: runner.preflight(value, wt_data)
    else:
        import cva6_cascade_release as cascade
        approved = TOOLS
        for field, expected in (
                ('root', approved/'cascade-meta'),
                ('python', approved/'cascade-venv/bin/python3'),
                ('spike', approved/'install/bin/spike')):
            if Path(value[field]).absolute() != expected:
                raise ValueError('Cascade profile path outside proven installation: '+field)
        if p.sha(path) != AUDITED_REGISTRY_SHA256:
            raise ValueError('Cascade registry pin mismatch')
        if not os.access(value['python'], os.X_OK):
            raise ValueError('Cascade Python launcher unavailable')
        subprocess.run([value['python'], '-c', 'import numpy, filelock'],
                       check=True, capture_output=True, timeout=10)
        cascade.preflight(value)
    return path,value

def candidate(report):
    holes=sorted(b.id for b in report.bins if b.enabled and b.hits==0 and any(x in b.id.lower() for x in ('branch','jump','compressed')))
    return dict(id=SEQUENCE,target='Bounded branch/control sequence exploration; no hit guarantee',backend='Cascade',
        strategy='SEQUENCE',profile=PROFILES[SEQUENCE],capability='GENERATOR_CAPABLE_UNCONSTRAINED',execution_ready=False,
        missing_bin_count=len(holes),example_bin_ids=holes[:8],exact_bin_to_cov={x:None for x in holes[:8]},
        sampling_predicate='Unconstrained generated sequence; no exact bin mapping or hit claim',mapping_status='NOT_VERIFIED',
        preflight='Pinned Cascade handoff, bounded seeds; ELF and patched-ELF Spike completion required')

def command(action,directory,seed=None,wt_data=False):
    path,value=preflight(action, wt_data)
    if action==DATA:
        cmd=[value['binary'],'generate','--config',value['config'],'--riscv-impl','cva6','--isa','rv64','--run-dir',str(directory/'generated')]
        if wt_data:
            cmd.append('--sdmodel')
        return cmd,Path(value['binary']).parents[2],os.environ.copy()
    import cva6_cascade_release as cascade
    return cascade.command(value,directory,seed)

def elf_check(elf,action):
    data=elf.read_bytes()
    if data[:6]!=b'\x7fELF\x02\x01' or int.from_bytes(data[16:18],'little')!=2 or int.from_bytes(data[18:20],'little')!=243:
        raise ValueError('expected executable little-endian ELF64 RISC-V')
    outputs={}
    for tool,opts in [('readelf',['-h','-l']),('nm',[])]:
        exe=shutil.which('riscv64-unknown-elf-'+tool)
        if not exe: raise ValueError('missing ELF validation tool: '+tool)
        outputs[tool]=subprocess.run([exe,*opts,str(elf)],capture_output=True,text=True,check=True,timeout=15).stdout
    entry=int.from_bytes(data[24:32],'little')
    matches=re.findall(r'^([0-9a-fA-F]+)\s+\w\s+tohost$',outputs['nm'],re.M)
    expected=0x80001000 if action in (DATA,STATE) else 0x80004000
    if entry!=0x80000000 or len(matches)!=1 or int(matches[0],16)!=expected or 'LOAD' not in outputs['readelf']:
        raise ValueError('unapproved ELF entry/tohost/load layout')
    return dict(entry=entry,tohost=expected,readelf=outputs['readelf'],nm=outputs['nm'])

def generate(action,directory,plan,round_name,timeout,execute=False):
    if action==STATE:
        import cva6_state_proxy_v120 as state
        return state.generate(directory,plan,round_name,timeout,execute)
    wt_data = json.loads(plan.read_text()).get("data_mode") == "WT_FP_CONVERSIONS"
    seed=None
    if action==SEQUENCE:
        import hashlib
        record=json.loads(plan.read_text())
        seed=12572 if record.get('planner')=='AUDIT_PREFLIGHT_NOT_AGENT' else 1+int(hashlib.sha256((str(directory.resolve())+p.sha(plan)+round_name).encode()).hexdigest()[:8],16)%2147483647
    cmd,cwd,env=command(action,directory,seed,wt_data)
    registry,_=profile(action,wt_data)
    info=dict(status='DRY_RUN_VALIDATED',action=action,round=round_name,command=cmd,cwd=str(cwd),
        plan_path=str(plan),plan_sha256=p.sha(plan),profile_sha256=p.sha(registry),registry=str(registry),
        dut_completion='NOT_RUN',coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED',seed=seed)
    if execute:
        if any((directory/x).exists() for x in ('generated','cascade')): raise ValueError('output already exists')
        # runner owns the entire process group, including PyFlow child processes.
        with (directory/'generate.log').open('x') as log:
            proc=subprocess.Popen(cmd,cwd=cwd,env=env,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
            try: rc=proc.wait(timeout=timeout)
            except BaseException:
                import signal
                os.killpg(proc.pid,signal.SIGKILL);proc.wait();raise
        if rc: raise ValueError('generator failed rc='+str(rc))
        if action==SEQUENCE:
            import cva6_cascade_release as cascade
            cascade.finish(directory,seed)
        artifacts=[directory/'generated'/x for x in ('program.S','program.elf','testcase.json')]
        if not all(x.is_file() and not x.is_symlink() and x.stat().st_size for x in artifacts): raise ValueError('incomplete outputs')
        validation=elf_check(artifacts[1],action)
        p.write_new(directory/'elf_validation.json',validation)
        preflight(action,wt_data) # reject source/profile drift during generation
        info.update(status='GENERATOR_COMPLETED',artifacts={str(x):p.sha(x) for x in artifacts},elf_validation_sha256=p.sha(directory/'elf_validation.json'))
    p.write_new(directory/'result.json',info)
    return info

def validate_manifest(directory,plan):
    info=json.loads((directory/'result.json').read_text())
    action=plan['decision']['action_id']
    if action==STATE:
        import cva6_state_proxy_v120 as state
        return state.validate_manifest(directory,plan)
    wt_data = plan.get("data_mode") == "WT_FP_CONVERSIONS"
    registry,_=preflight(action,wt_data)
    if info.get('action')!=action or info.get('status')!='GENERATOR_COMPLETED' or info.get('profile_sha256')!=p.sha(registry): raise ValueError('generator provenance mismatch')
    planpath=Path(info['plan_path'])
    if info.get('plan_sha256')!=p.sha(planpath) or json.loads(planpath.read_text())!=plan: raise ValueError('plan provenance mismatch')
    if info.get('round')!=plan.get('resume_binding',{}).get('round'): raise ValueError('round provenance mismatch')
    expected=[directory/'generated'/n for n in ('program.S','program.elf','testcase.json')]
    if set(info.get('artifacts',{}))!={str(x) for x in expected}: raise ValueError('incomplete generation manifest')
    for f in expected:
        if f.is_symlink() or not f.is_file() or p.sha(f)!=info['artifacts'][str(f)]: raise ValueError('generator artifact hash mismatch')
    if action == SEQUENCE:
        import cva6_cascade_release as cascade
        cascade.verify_spike(directory)
    return elf_check(expected[1],action)
