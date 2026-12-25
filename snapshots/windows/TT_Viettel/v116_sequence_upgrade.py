"""Run inside WSL; backup before applying reviewed v116 connector changes."""
from pathlib import Path
import json, shutil, hashlib, subprocess, time
ROOT=Path('/home/kiman/fusiondv-cva6-integration-v110')
TOOLS=ROOT/'tools'
BACK=ROOT/'backups'/('sequence-v116-'+time.strftime('%Y%m%dT%H%M%SZ',time.gmtime()))
BACK.mkdir(parents=True,exist_ok=False)
def edit(name, old, new):
    path=TOOLS/name
    text=path.read_text()
    if old not in text: raise RuntimeError('patch anchor missing: '+name+' '+old[:70])
    if not (BACK/name).exists(): shutil.copy2(path,BACK/name)
    path.write_text(text.replace(old,new))
def add(name,text):
    path=TOOLS/name
    if path.exists(): raise RuntimeError('refuse overwrite '+str(path))
    path.write_text(text)
add('cva6_generators_v116.py',r'''"""Pinned DATA/SEQUENCE generation. No DUT or coverage merge in this module."""
import json, os, re, shutil, subprocess
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_execution_runner_v114 as runner
REGISTRY=p.ROOT/'configs/cva6_sequence_pyflow_v116.json'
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
        preflight='Pinned local PyFlow, 300 instructions, seed 12571, gen/gcc_compile only; readelf/nm validation required')

def command(action,directory):
    path,value=preflight(action)
    if action==DATA:
        cmd=[value['binary'],'generate','--config',value['config'],'--riscv-impl','cva6','--isa','rv64','--run-dir',str(directory/'generated')]
        return cmd,Path(value['binary']).parents[2],os.environ.copy()
    env=os.environ.copy()
    env.update(RISCV_GCC=value['gcc'],RISCV_OBJCOPY=value['objcopy'])
    env['PATH']=str(Path(value['python']).parent)+os.pathsep+env['PATH']
    cmd=[value['python'],str(Path(value['root'])/'run.py'),'--simulator','pyflow','--target','rv64imafdc',
        '--testlist',value['testlist'],'--test','riscv_rand_instr_test','--iterations','1','--seed',str(value['seed']),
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
    cmd,cwd,env=command(action,directory)
    registry,_=profile(action)
    info=dict(status='DRY_RUN_VALIDATED',action=action,round=round_name,command=cmd,cwd=str(cwd),
        plan_path=str(plan),plan_sha256=p.sha(plan),profile_sha256=p.sha(registry),registry=str(registry),
        dut_completion='NOT_RUN',coverage_merge='NOT_RUN',agent_gain='NOT_MEASURED')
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
            p.write_new(out/'testcase.json',dict(backend='RISCV-DV PyFlow',seed=12571,source_elf=str(src.with_suffix('.o')),source_sha256=p.sha(src.with_suffix('.o'))))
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
''')
# Pin actual local source and Python dependencies, without modifying RISCV-DV.
dv=Path('/home/kiman/riscv-tools/riscv-dv')
py=Path('/home/kiman/riscv-tools/dvvenv/bin/python3')
testlist=Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0/tests/round1g/pyflow_branch_smoke.yaml')
pins={}
def pin(f):
    f=f.resolve()
    if f.is_file(): pins[str(f)]=hashlib.sha256(f.read_bytes()).hexdigest()
for folder in ('pygen','scripts','target/rv64imafdc','user_extension','yaml'):
    for f in (dv/folder).rglob('*'):
        if '__pycache__' not in f.parts and f.suffix in ('.py','.yaml','.yml','.ld','.h','.S','.sv'): pin(f)
for f in (dv/'run.py',dv/'scripts/link.ld',testlist,py): pin(f)
site=Path('/home/kiman/riscv-tools/dvvenv/lib/python3.12/site-packages')
for f in site.rglob('*.py'): pin(f)
gcc=shutil.which('riscv64-unknown-elf-gcc'); objcopy=shutil.which('riscv64-unknown-elf-objcopy')
for x in (gcc,objcopy): pin(Path(x))
profile=dict(id='RISCV_DV_PYFLOW_RV64_BRANCH_300_V116',root=str(dv),python=str(py),testlist=str(testlist),gcc=gcc,objcopy=objcopy,seed=12571,steps='gen,gcc_compile',pins=pins,
    audit='Local run.py PyFlow gen_test routing, gen_opts plus-to-dash conversion, gcc .o executable output and scripts/link.ld reviewed. Generator only; no ISA proof.')
reg=ROOT/'configs/cva6_sequence_pyflow_v116.json'
with reg.open('x') as f: json.dump(profile,f,indent=2)
edit('cva6_execution_runner_v114.py',"candidates=planner.make_candidates(report)","candidates=planner.make_candidates(report)\n    if plan.get('generator_interface')=='v116':\n        import cva6_generators_v116 as generators\n        candidates.append(generators.candidate(report))")
edit('cva6_orchestrator_v116.py','import cva6_qwen_compact_v116 as compact','import cva6_qwen_compact_v116 as compact\nimport cva6_generators_v116 as generators\nimport cva6_pending_coverage_v116 as ledger')
edit('cva6_orchestrator_v116.py',"if chosen['id'] != 'EXPLORE_M_GENERATOR' or chosen['profile'] != 'DRVFUZZ_CVA6_RV64_PROVEN':","if chosen['id'] not in generators.PROFILES or chosen['profile'] != generators.PROFILES[chosen['id']]:")
edit('cva6_orchestrator_v116.py',"report, plan = p.build(report_path, experience=context)","report, plan = p.build(report_path, experience=context)\n    plan['generator_interface']='v116'\n    plan['candidates'].append(generators.candidate(report))\n    for action in generators.PROFILES:\n        generators.preflight(action)")
edit('cva6_orchestrator_v116.py','num_predict=160):\n    report, plan','num_predict=160, mock_action=generators.DATA):\n    report, plan')
edit('cva6_orchestrator_v116.py',"dict(action_id='EXPLORE_M_GENERATOR',reason=","dict(action_id=mock_action,reason=")
edit('cva6_orchestrator_v116.py',"Path(compact.__file__)):","Path(compact.__file__),Path(generators.__file__),Path(ledger.__file__),generators.REGISTRY):")
edit('cva6_orchestrator_v116.py',"ap.add_argument('--round',default='round1i')","ap.add_argument('--round',default='round1j')\n    ap.add_argument('--mock-backend',choices=['DATA','SEQUENCE'],default='DATA')\n    ap.add_argument('--generator-only',action='store_true',help='Generate from live validated plan without DUT')")
edit('cva6_orchestrator_v116.py',"if a.execute and a.mock_qwen:","if a.generator_only and not a.execute: ap.error('generator-only requires execute')\n    if a.execute and a.mock_qwen:")
edit('cva6_orchestrator_v116.py',"sequence_connector='NOT_INTEGRATED'","sequence_connector='INTEGRATED_PINNED_PYFLOW'")
edit('cva6_orchestrator_v116.py',"binding,a.num_ctx,a.num_predict)","binding,a.num_ctx,a.num_predict,generators.DATA if a.mock_backend=='DATA' else generators.SEQUENCE)")
edit('cva6_orchestrator_v116.py',"profile = load(runner.REGISTRY)\n            runner.preflight(profile)","action=load(plan)['decision']['action_id']\n            generators.preflight(action)")
start="                cmd = [profile['binary'],'generate'"
path=TOOLS/'cva6_orchestrator_v116.py';text=path.read_text();i=text.index(start);j=text.index('                # Adapter',i)
path.write_text(text[:i]+"                generators.generate(action,gen,plan,a.round,a.timeout,execute=True)\n                if a.generator_only:\n                    result.update(status='GENERATOR_ONLY_PASS',generator_result=str(gen/'result.json'))\n                    result['stages'].append('GENERATOR_COMPLETED_NO_DUT')\n                    write(out/'result.json',result)\n                    print(json.dumps(result));return 0\n"+text[j:])
edit('cva6_orchestrator_v116.py',"'--runner',str(gen),'--execute'","'--runner',str(gen),'--round',a.round,'--execute'")
path=TOOLS/'cva6_orchestrator_v116.py';text=path.read_text();i=text.index("                bounded([sys.executable,str(p.ROOT/'tools/cva6_execution_runner_v114.py')");j=text.index('                # Exercise downstream',i)
path.write_text(text[:i]+"                generators.generate(action,gen,plan,a.round,a.timeout,execute=False)\n"+text[j:])
edit('cva6_orchestrator_v116.py',"write(gen/'result.json',dict(status='MOCK_GENERATOR_COMPLETED',elf='SYNTHETIC_NOT_EXECUTABLE',plan_sha256=p.sha(plan)))","write(gen/'mock_result.json',dict(status='MOCK_GENERATOR_COMPLETED',elf='SYNTHETIC_NOT_EXECUTABLE',plan_sha256=p.sha(plan)))")
edit('cva6_orchestrator_v116.py',"prior = feedback_tool.verified_feedback(previous,cva6,report)","prior = feedback_tool.verified_feedback(previous,cva6,report)\n            pending=ledger.snapshot(cva6,report)\n            write(out/'pending_coverage_before.json',pending)")
edit('cva6_orchestrator_v116.py',"write(out/'feedback.json',fb)","write(out/'feedback.json',fb)\n            write(out/'pending_coverage_after.json',ledger.snapshot(cva6,report))")
edit('cva6_orchestrator_v116.py',"current_round_feedback=fb,measured=bool(a.execute)","current_round_feedback=fb,pending_coverage=str(out/'pending_coverage_after.json'),backend_capabilities='DATA_AND_SEQUENCE_PINNED_V116',measured=bool(a.execute)")
edit('cva6_qwen_compact_v116.py',"c['id'] == 'EXPLORE_M_GENERATOR' and c['profile'] == 'DRVFUZZ_CVA6_RV64_PROVEN'","(c['id'],c.get('profile')) in [('EXPLORE_M_GENERATOR','DRVFUZZ_CVA6_RV64_PROVEN'),('EXPLORE_SEQUENCE_PYFLOW','RISCV_DV_PYFLOW_RV64_BRANCH_300_V116')]")
edit('cva6_qwen_compact_v116.py','SEQUENCE NOT_INTEGRATED','SEQUENCE RISCV-DV pinned PyFlow branch-300 generator connected; exact sequence targeting UNPROVEN')
edit('cva6_dut_adapter_v116.py',"ap.add_argument('--runner', type=Path)","ap.add_argument('--runner', type=Path, required=True)\n    ap.add_argument('--round', required=True)")
edit('cva6_dut_adapter_v116.py',"fusion, cva6 = args.fusion.resolve(), args.cva6.resolve()","if not re.fullmatch(r'round[0-9]+[a-z][a-z0-9_-]*',args.round): ap.error('invalid round')\n    fusion, cva6 = args.fusion.resolve(), args.cva6.resolve()")
edit('cva6_dut_adapter_v116.py',"out = fusion / 'experiments/cva6_closure/round1h' /","out = fusion / 'experiments/cva6_closure' / args.round /")
edit('cva6_dut_adapter_v116.py',"agent_gain='NOT_MEASURED', output=str(out)","agent_gain='NOT_MEASURED', round=args.round, output=str(out)")
path=TOOLS/'cva6_dut_adapter_v116.py';text=path.read_text();i=text.index('        profile = json.loads(generator.REGISTRY');j=text.index('        spec = importlib.util',i)
path.write_text(text[:i]+"        import cva6_generators_v116 as generators\n        validation=generators.validate_manifest(runner,selected)\n        if provenance['round']!=args.round: raise ValueError('requested round mismatch')\n"+text[j:])
edit('cva6_dut_adapter_v116.py',"int(addresses[0], 16) != 0x80001000","int(addresses[0], 16) != validation['tohost']")
edit('cva6_dut_adapter_v116.py',"orchestrator.feasible(selected)","orchestrator.feasible(selected)\n        report=orchestrator.p.old.load_report(Path(selected['source_report']))\n        binding=dict(schema='fusiondv.resume.v1.16',round=args.round,baseline_path=str(baseline),baseline_sha256=sha(baseline),model_id=report.model_id,llm_model=orchestrator.compact.MODEL,feedback_sha256=selected.get('resume_binding',{}).get('feedback_sha256'))\n        orchestrator.resume(plan,binding,report,True)")
edit('cva6_feedback_plan_v115.py',"round='round1h',\n        selected='EXPLORE_M_GENERATOR'","round=r.get('round','round1h'),\n        selected=r.get('generator_action','EXPLORE_M_GENERATOR')")
edit('cva6_dut_adapter_v116.py',"validation=generators.validate_manifest(runner,selected)","validation=generators.validate_manifest(runner,selected)\n        result['generator_action']=selected['decision']['action_id']")
add('cva6_pending_coverage_v116.py',r'''"""Reverified per-run unmerged coverage ledger, exact bin IDs, immutable history."""
import json
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_feedback_plan_v115 as feedback

def union(entries):
    return sorted({bin_id for entry in entries for bin_id in entry['candidate_new_bins']})

def snapshot(cva6,report):
    root=p.ROOT/'experiments/cva6_closure'
    # The Round 1I file is misfiled under round1h. Bind its logical round from
    # the original orchestrator plan, without editing or moving that artifact.
    logical={}
    for path in (root/'orchestrator_v116').glob('*/result.json'):
        record=json.loads(path.read_text())
        if record.get('dut_result') and record.get('plan'):
            plan=json.loads(Path(record['plan']).read_text())
            logical[str(Path(record['dut_result']).resolve())]=plan.get('resume_binding',{}).get('round')
    entries=[]
    for path in sorted(root.glob('round*/dut-*/result.json')):
        r=json.loads(path.read_text())
        if r.get('status')!='DUT_COMPLETED' or r.get('coverage_merge')!='NOT_RUN': continue
        # Exclude diagnostics and any source lacking a generator-backed manifest.
        inputs=r.get('inputs',{})
        manifests=[Path(x) for x in inputs if x.endswith('/result.json') and ('/generator/' in x or '/runner-' in x)]
        if not manifests: continue
        source=json.loads(manifests[0].read_text())
        if source.get('status')!='GENERATOR_COMPLETED': continue
        fb=feedback.verified_feedback(path.parent,cva6,report)
        fb['round']=logical.get(str(path.resolve())) or r.get('round') or path.parent.parent.name
        entries.append(dict(run=str(path.parent),round=fb['round'],artifact_round=path.parent.parent.name,
            feedback=fb,candidate_new_bins=fb['candidate_new_bins'],candidate_new_count=fb['candidate_new_count'],
            provenance=fb['provenance'],deviation_review=r.get('deviation_review','REVIEW_REQUIRED'),
            architectural_equivalence='NOT_CHECKED',agent_gain='NOT_OFFICIALLY_MERGED'))
    bins=union(entries)
    return dict(schema='fusiondv.pending_coverage.v116',official_cumulative='506/2275',entries=entries,
        distinct_candidate_bins=bins,distinct_candidate_count=len(bins),coverage_merge='NOT_RUN',
        architectural_equivalence='NOT_CHECKED',waiver='NONE',denominator_adjustment='NONE',
        interpretation='Pending hit evidence only; overlap deduplicated by exact bin ID. Deviations require separate architectural review.')
''')
print(json.dumps(dict(backup=str(BACK),pins=len(pins),status='PATCH_APPLIED')))
