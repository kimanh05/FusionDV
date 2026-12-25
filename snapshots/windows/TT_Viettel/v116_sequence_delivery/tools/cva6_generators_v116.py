"""Pinned DATA/SEQUENCE generation. No DUT or coverage merge in this module."""
import json, os, re, shutil, subprocess
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as runner
REGISTRY=p.ROOT/'configs/cva6_sequence_pyflow_v116.json'
AUDITED_REGISTRY_SHA256='d8b674074dfa1a8b3c100f6ee47b15f2934961ddce68ec09c9eadf424fff70cc'
DATA='EXPLORE_M_GENERATOR'
SEQUENCE='EXPLORE_SEQUENCE_PYFLOW'
PROFILES={DATA:'DRVFUZZ_CVA6_RV64_PROVEN',SEQUENCE:'RISCV_DV_PYFLOW_RV64_BRANCH_300_V116'}

def profile(action):
    if action not in PROFILES: raise ValueError('unsupported generator action')
    path=runner.REGISTRY if action==DATA else REGISTRY
    value=json.loads(path.read_text())
    if value['id']!=PROFILES[action]: raise ValueError('profile identity mismatch')
    return path,value

def preflight(action):
    path,value=profile(action)
    if action==DATA: runner.preflight(value)
    else:
        if p.sha(REGISTRY)!=AUDITED_REGISTRY_SHA256: raise ValueError('audited PyFlow registry changed; explicit re-audit required')
        if value['root']!='/home/kiman/riscv-tools/riscv-dv': raise ValueError('unsupported source')
        for name,digest in value['pins'].items():
            f=Path(name)
            if not f.is_file() or f.is_symlink() or p.sha(f)!=digest: raise ValueError('PyFlow pin mismatch: '+name)
        if value['seed']!=12571 or value['steps']!='gen,gcc_compile': raise ValueError('unapproved PyFlow options')
    return path,value

def candidate(report):
    holes=sorted(b.id for b in report.bins if b.enabled and b.hits==0 and any(x in b.id.lower() for x in ('branch','jump','compressed')))
    return dict(id=SEQUENCE,target='Bounded branch/control sequence exploration; no hit guarantee',backend='RISCV-DV PyFlow',
        strategy='SEQUENCE',profile=PROFILES[SEQUENCE],capability='GENERATOR_CAPABLE_UNCONSTRAINED',execution_ready=False,
        missing_bin_count=len(holes),example_bin_ids=holes[:8],exact_bin_to_cov={x:None for x in holes[:8]},
        sampling_predicate='Unconstrained generated sequence; no exact bin mapping or hit claim',mapping_status='NOT_VERIFIED',
        preflight='Pinned local PyFlow, 300 instructions, audited smoke seed 12571 and per-run bounded seeds, gen/gcc_compile only; readelf/nm validation required')

def command(action,directory,seed=None):
    path,value=preflight(action)
    if action==DATA:
        cmd=[value['binary'],'generate','--config',value['config'],'--riscv-impl','cva6','--isa','rv64','--run-dir',str(directory/'generated')]
        return cmd,Path(value['binary']).parents[2],os.environ.copy()
    seed=value['seed'] if seed is None else seed
    if not isinstance(seed,int) or not 1<=seed<=2147483647: raise ValueError('invalid PyFlow seed')
    env=os.environ.copy()
    env.update(RISCV_GCC=value['gcc'],RISCV_OBJCOPY=value['objcopy'])
    env['PATH']=str(Path(value['python']).parent)+os.pathsep+env['PATH']
    cmd=[value['python'],str(Path(value['root'])/'run.py'),'--simulator','pyflow','--target','rv64imafdc',
        '--testlist',value['testlist'],'--test','riscv_rand_instr_test','--iterations','1','--seed',str(seed),
        '--steps','gen,gcc_compile','--output',str(directory/'pyflow')]
    return cmd,Path(value['root']),env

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
    expected=0x80001000 if action==DATA else 0x80004000
    if entry!=0x80000000 or len(matches)!=1 or int(matches[0],16)!=expected or 'LOAD' not in outputs['readelf']:
        raise ValueError('unapproved ELF entry/tohost/load layout')
    return dict(entry=entry,tohost=expected,readelf=outputs['readelf'],nm=outputs['nm'])

def generate(action,directory,plan,round_name,timeout,execute=False):
    seed=None
    if action==SEQUENCE:
        import hashlib
        record=json.loads(plan.read_text())
        seed=12571 if record.get('planner')=='AUDIT_PREFLIGHT_NOT_AGENT' else 1+int(hashlib.sha256((str(directory.resolve())+p.sha(plan)+round_name).encode()).hexdigest()[:8],16)%2147483647
    cmd,cwd,env=command(action,directory,seed)
    registry,_=profile(action)
    info=dict(status='DRY_RUN_VALIDATED',action=action,round=round_name,command=cmd,cwd=str(cwd),
        plan_path=str(plan),plan_sha256=p.sha(plan),profile_sha256=p.sha(registry),registry=str(registry),
        dut_completion='NOT_RUN',coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED',seed=seed)
    if execute:
        if any((directory/x).exists() for x in ('generated','pyflow')): raise ValueError('output already exists')
        # runner owns the entire process group, including PyFlow child processes.
        with (directory/'generate.log').open('x') as log:
            proc=subprocess.Popen(cmd,cwd=cwd,env=env,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
            try: rc=proc.wait(timeout=timeout)
            except BaseException:
                import signal
                os.killpg(proc.pid,signal.SIGKILL);proc.wait();raise
        if rc: raise ValueError('generator failed rc='+str(rc))
        if action==SEQUENCE:
            src=directory/'pyflow/asm_test/riscv_rand_instr_test_0'
            out=directory/'generated';out.mkdir(exist_ok=False)
            for suffix,name in [('.S','program.S'),('.o','program.elf')]:
                source=src.with_suffix(suffix)
                if not source.is_file() or source.is_symlink(): raise ValueError('missing or symlink PyFlow output')
                shutil.copy2(source,out/name)
            p.write_new(out/'testcase.json',dict(backend='RISCV-DV PyFlow',seed=seed,source_elf=str(src.with_suffix('.o')),source_sha256=p.sha(src.with_suffix('.o'))))
        artifacts=[directory/'generated'/x for x in ('program.S','program.elf','testcase.json')]
        if not all(x.is_file() and not x.is_symlink() and x.stat().st_size for x in artifacts): raise ValueError('incomplete outputs')
        validation=elf_check(artifacts[1],action)
        p.write_new(directory/'elf_validation.json',validation)
        preflight(action) # reject source/profile drift during generation
        info.update(status='GENERATOR_COMPLETED',artifacts={str(x):p.sha(x) for x in artifacts},elf_validation_sha256=p.sha(directory/'elf_validation.json'))
    p.write_new(directory/'result.json',info)
    return info

def validate_manifest(directory,plan):
    info=json.loads((directory/'result.json').read_text())
    action=plan['decision']['action_id']
    registry,_=preflight(action)
    if info.get('action')!=action or info.get('status')!='GENERATOR_COMPLETED' or info.get('profile_sha256')!=p.sha(registry): raise ValueError('generator provenance mismatch')
    planpath=Path(info['plan_path'])
    if info.get('plan_sha256')!=p.sha(planpath) or json.loads(planpath.read_text())!=plan: raise ValueError('plan provenance mismatch')
    if info.get('round')!=plan.get('resume_binding',{}).get('round'): raise ValueError('round provenance mismatch')
    expected=[directory/'generated'/n for n in ('program.S','program.elf','testcase.json')]
    if set(info.get('artifacts',{}))!={str(x) for x in expected}: raise ValueError('incomplete generation manifest')
    for f in expected:
        if f.is_symlink() or not f.is_file() or p.sha(f)!=info['artifacts'][str(f)]: raise ValueError('generator artifact hash mismatch')
    return elf_check(expected[1],action)
