"""CVA6 bounded branch-unit proxy generation. No full-core BMC/equivalence claim."""
import json, os, re, subprocess, tempfile, time
from pathlib import Path
import cva6_coverage_plan_v114 as p
from cva6_state_jalr_v119 import witness
from cva6_state_verify_v119 import check_trace
from fusiondv_release_paths import TOOLS, runtime_path
ROOT=p.ROOT
C=p.DEFAULT_CVA6
ACTION='EXPLORE_STATE_BMC'
ID='CVA6_JALR_PROXY_BMC_V120'
TARGET='cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_1'
PROFILE=ROOT/'configs/cva6_state_proxy_v120.json'
PROFILE_SHA='f5198d5f9067b3ca970b8e11c4658257e1f71d130aa55795c6a9b70a27f771f6'
OFFICIAL='7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba'
HARNESS=ROOT/'src/backends/state/cva6_jalr_proxy_v120.sv.in'
TOOL=TOOLS/'oss-cad-suite/bin'
SCOPE='RTL_BRANCH_UNIT_PROXY_ONLY; full-core temporal/internal FSM equivalence NOT_CHECKED; not a CVA6 BMCFuzz port'
LINK="OUTPUT_ARCH(riscv)\nENTRY(_start)\nSECTIONS { . = 0x80000000; .text : { *(.text.init) *(.text*) } . = 0x80001000; .tohost : { *(.tohost) } }\n"

def preflight():
 if PROFILE.is_symlink() or p.sha(PROFILE)!=PROFILE_SHA: raise ValueError('STATE profile pin mismatch')
 cfg=json.loads(PROFILE.read_text())
 if cfg['id']!=ID or cfg['targets']!=[TARGET] or cfg['full_core_bmc'] is not False: raise ValueError('STATE capability mismatch')
 for name,digest in cfg['pins'].items():
  q=runtime_path(name)
  actual=p.sha(q) if q.is_file() else 'MISSING'
  if actual!=digest:
   raise ValueError(f'STATE input pin mismatch: {q}; expected={digest}; actual={actual}')
 if p.sha(C/'logs/round1g/coverage_round1g_merged.dat')!=OFFICIAL: raise ValueError('frozen baseline SHA mismatch')
 return PROFILE,cfg

def candidate(report):
 return dict(id=ACTION,target=TARGET,backend='CVA6 branch_unit RTL proxy BMC',strategy='STATE',profile=ID,
  capability='BOUNDED_PROXY_FORMAL_WITNESS_TO_NATIVE_DUT',execution_ready=False,missing_bin_count=1,
  example_bin_ids=[TARGET],exact_bin_to_cov={TARGET:None},mapping_status='PINNED_NATIVE_SAMPLER_REQUIRES_REPLAY',
  sampling_predicate='JALR retired with ops_vld; (opa + signed immediate)[0] == 1; verify RVFI input, target and link plus native bin',
  preflight='Fresh solver witness -> synthesized ELF -> isolated full DUT -> RVFI and native target HIT required. '+SCOPE)

def validate_plan(plan):
 if plan.get('decision',{}).get('action_id')!=ACTION: raise ValueError('STATE action mismatch')
 cs=[x for x in plan.get('candidates',[]) if x.get('id')==ACTION]
 if len(cs)!=1 or cs[0].get('profile')!=ID or cs[0].get('target')!=TARGET: raise ValueError('STATE profile/target mismatch')
 if plan.get('state_binding')!=dict(profile=ID,target=TARGET,profile_sha256=PROFILE_SHA,scope=SCOPE): raise ValueError('STATE target binding missing/mismatch')
 if plan.get('requested_goal') not in ('AUTO','STATE'): raise ValueError('STATE goal mismatch')
 preflight()

def parameters(plan_path,round_name):
 # Change the bounded search domain for every fresh plan; operands come from SMT.
 n=int(p.sha(plan_path)[:8],16)%8
 return 0x80000100+16*n,0x8000010f+16*n

def harness(low,high):
 return HARNESS.read_text().replace('@LOW@',f'{low:x}').replace('@HIGH@',f'{high:x}')

def assembly(a,i):
 return f""".option norvc
.section .text.init
.globl _start
_start:
 li t0, {a}
 jalr ra, {i}(t0)
return_pc:
 j fail
.org 0x200
target:
 la t1, return_pc
 bne ra, t1, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""

def check_witness(text,low,high):
 a,i=witness(text)
 if not low<=a<=high: raise ValueError('STATE witness domain mismatch')
 scope=[];ids={};values={}
 for line in text.splitlines():
  f=line.split()
  if not f: continue
  if f[0]=='$scope': scope.append(f[2])
  elif f[0]=='$upscope': scope.pop()
  elif f[0]=='$var': ids[f[3]]='.'.join(scope+[f[4]])
  elif line.startswith('b') and len(f)==2 and f[1] in ids:
   try: v=int(f[0][1:],2)
   except ValueError: raise ValueError('STATE unknown witness bits')
   name=ids[f[1]]
   if name in values and name not in ('smt_step','jalr_formal.clk_i','jalr_formal.dut.clk_i') and values[name]!=v: raise ValueError('STATE unstable proxy signal')
   values[name]=v
 expected={'jalr_formal.link':0x80000010,'jalr_formal.ready':1,'jalr_formal.dut.target_address':0x80000200,'jalr_formal.dut.jump_taken':1,'jalr_formal.dut.pc_i':0x8000000c,'jalr_formal.dut.fu_valid_i':1,'jalr_formal.dut.branch_valid_i':1}
 if any(values.get(k)!=v for k,v in expected.items()): raise ValueError('STATE proxy output mismatch')
 if values.get('jalr_formal.ex',1)&1: raise ValueError('STATE proxy exception')
 return a,i

def build_script(directory):
 return f"""read_slang --top jalr_formal "{directory/'harness.sv'}" "{C/'core/branch_unit.sv'}"; prep -top jalr_formal -flatten; async2sync; dffunmap; write_smt2 -wires model.smt2\n"""

def run(cmd,directory,name,deadline):
 import cva6_execution_runner_v114 as runner
 left=deadline-time.monotonic()
 if left<=0: raise ValueError('STATE generation budget exhausted')
 rc,status=runner.run_bounded(cmd,directory,directory/name,left)
 if rc or status!='EXITED': raise ValueError('STATE '+name+' failed: '+status+' rc='+str(rc))

def compile_cmd(directory,output):
 return ['/usr/bin/riscv64-unknown-elf-gcc','-march=rv64im','-mabi=lp64','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--discard-all','-T',str(directory/'link.ld'),str(directory/'program.S'),'-o',str(output)]

def generate(directory,plan_path,round_name,timeout,execute):
 registry,_=preflight();plan=json.loads(plan_path.read_text());validate_plan(plan)
 if plan.get('resume_binding',{}).get('round')!=round_name: raise ValueError('STATE round binding mismatch')
 low,high=parameters(plan_path,round_name)
 info=dict(status='DRY_RUN_VALIDATED',action=ACTION,round=round_name,plan_path=str(plan_path.resolve()),plan_sha256=p.sha(plan_path),
  registry=str(registry),profile_sha256=p.sha(registry),target=TARGET,scope=SCOPE,full_core_bmc=False,
  architectural_equivalence='NOT_CHECKED',internal_fsm_equivalence='NOT_CHECKED',coverage_merge='NOT_RUN',dut_completion='NOT_RUN',
  bounds=dict(steps=2,base_low=low,base_high=high),seed=None)
 if execute:
  deadline=time.monotonic()+timeout
  gen=directory/'generated';gen.mkdir()
  (directory/'harness.sv').write_text(harness(low,high))
  (directory/'build.ys').write_text(build_script(directory))
  # Yosys wrapper selects its bundled runtime; solver must also be on PATH.
  prior=os.environ.get('PATH','');os.environ['PATH']=str(TOOL)+':'+prior
  try:
   run([str(TOOL/'yosys'),'-m','slang','-s','build.ys'],directory,'elaborate.log',deadline)
   run([str(TOOL/'yosys-smtbmc'),'-s','z3','-c','-t','2','--dump-vcd','witness.vcd','--dump-yw','witness.yw','model.smt2'],directory,'cover.log',deadline)
  finally: os.environ['PATH']=prior
  if 'Status: PASSED' not in (directory/'cover.log').read_text(): raise ValueError('STATE cover not reached')
  a,i=check_witness((directory/'witness.vcd').read_text(),low,high)
  if not low<=a<=high: raise ValueError('STATE witness outside fresh search domain')
  (gen/'program.S').write_text(assembly(a,i));(gen/'link.ld').write_text(LINK)
  run(compile_cmd(gen,gen/'program.elf'),directory,'compile.log',deadline)
  testcase=dict(profile=ID,target=TARGET,base=a,immediate=i,raw_target=a+i,cleared_target=(a+i)&~1,scope=SCOPE)
  p.write_new(gen/'testcase.json',testcase)
  from cva6_generators_v116 import elf_check
  p.write_new(directory/'elf_validation.json',elf_check(gen/'program.elf',ACTION))
  preflight()
  names=['harness.sv','build.ys','elaborate.log','model.smt2','cover.log','witness.vcd','witness.yw','compile.log','generated/link.ld','generated/program.S','generated/program.elf','generated/testcase.json','elf_validation.json']
  info.update(status='GENERATOR_COMPLETED',formal_status='RTL_PROXY_COVER_REACHED',
   artifacts={str(directory/x):p.sha(directory/x) for x in names})
 p.write_new(directory/'result.json',info)
 return info

def validate_manifest(directory,plan):
 validate_plan(plan)
 r=json.loads((directory/'result.json').read_text());q=Path(r['plan_path'])
 if r.get('action')!=ACTION or r.get('status')!='GENERATOR_COMPLETED' or r.get('profile_sha256')!=PROFILE_SHA or r.get('target')!=TARGET or r.get('full_core_bmc') is not False or r.get('scope')!=SCOPE: raise ValueError('STATE generator provenance mismatch')
 if p.sha(q)!=r['plan_sha256'] or json.loads(q.read_text())!=plan or r['round']!=plan['resume_binding']['round']: raise ValueError('STATE plan provenance mismatch')
 names=['harness.sv','build.ys','elaborate.log','model.smt2','cover.log','witness.vcd','witness.yw','compile.log','generated/link.ld','generated/program.S','generated/program.elf','generated/testcase.json','elf_validation.json']
 if set(r.get('artifacts',{}))!={str(directory/n) for n in names}: raise ValueError('STATE incomplete manifest')
 for name,digest in r['artifacts'].items():
  f=Path(name)
  if f.is_symlink() or not f.resolve().is_relative_to(directory.resolve()) or p.sha(f)!=digest: raise ValueError('STATE artifact hash mismatch: '+name)
 low,high=parameters(q,r['round'])
 if r['bounds']!=dict(steps=2,base_low=low,base_high=high) or (directory/'harness.sv').read_text()!=harness(low,high) or (directory/'build.ys').read_text()!=build_script(directory): raise ValueError('STATE formal bounds/source mismatch')
 if 'Status: PASSED' not in (directory/'cover.log').read_text(): raise ValueError('STATE cover log missing')
 a,i=check_witness((directory/'witness.vcd').read_text(),low,high)
 if not low<=a<=high: raise ValueError('STATE witness domain mismatch')
 gen=directory/'generated';tc=json.loads((gen/'testcase.json').read_text())
 if tc!=dict(profile=ID,target=TARGET,base=a,immediate=i,raw_target=a+i,cleared_target=(a+i)&~1,scope=SCOPE): raise ValueError('STATE witness testcase mismatch')
 if (gen/'program.S').read_text()!=assembly(a,i) or (gen/'link.ld').read_text()!=LINK: raise ValueError('STATE witness assembly mismatch')
 # Independently regenerate the formal model from pinned actual RTL and shims.
 # Use identical source paths, so source annotations remain comparable.
 with tempfile.TemporaryDirectory(prefix='cva6-model-verify-') as td:
  tmp=Path(td);env=os.environ.copy();env['PATH']=str(TOOL)+':'+env.get('PATH','')
  with (tmp/'elaborate.log').open('w') as log:
   subprocess.run([str(TOOL/'yosys'),'-m','slang','-s',str(directory/'build.ys')],cwd=tmp,env=env,stdout=log,stderr=subprocess.STDOUT,check=True,timeout=30)
  regenerated=(tmp/'model.smt2').read_text().replace(os.path.relpath(directory/'harness.sv',tmp),'harness.sv')
  if regenerated!=(directory/'model.smt2').read_text(): raise ValueError('STATE regenerated formal model mismatch')
 # Independently rebuild to bind the actual executable to solver operands.
 with tempfile.TemporaryDirectory(prefix='cva6-state-verify-') as td:
  elf=Path(td)/'program.elf'
  subprocess.run(compile_cmd(gen,elf),capture_output=True,check=True,timeout=20)
  if elf.read_bytes()!=(gen/'program.elf').read_bytes(): raise ValueError('STATE witness ELF mismatch')
 from cva6_generators_v116 import elf_check
 return elf_check(gen/'program.elf',ACTION)

def validate_dut(run):
 r=json.loads((run/'result.json').read_text())
 import cva6_dut_worker_v115 as worker
 if r.get('status')!='DUT_COMPLETED' or r.get('returncode')!=0 or r.get('coverage_merge')!='NOT_RUN' or worker.classify(r['returncode'],(run/'dut.log').read_text())!='DUT_COMPLETED': raise ValueError('STATE DUT completion missing')
 for name,digest in r.get('inputs',{}).items():
  if p.sha(name)!=digest: raise ValueError('STATE DUT input provenance mismatch: '+name)
 if p.sha(run/'coverage_isolated.dat')!=r.get('coverage_sha256'): raise ValueError('STATE native coverage hash mismatch')
 sources=[Path(x).parent for x in r.get('inputs',{}) if x.endswith('/generator/result.json')]
 if len(sources)!=1: raise ValueError('STATE missing generator manifest')
 directory=sources[0];g=json.loads((directory/'result.json').read_text());plan=json.loads(Path(g['plan_path']).read_text())
 import cva6_execution_runner_v114 as runner
 runner.checked_plan(plan)
 validate_manifest(directory,plan)
 tc=json.loads((directory/'generated/testcase.json').read_text())
 trace=run/'trace_rvfi_hart_00.dasm'
 if trace.is_symlink() or not trace.is_file(): raise ValueError('STATE missing RVFI')
 if r.get('state_trace_sha256')!=p.sha(trace): raise ValueError('STATE RVFI hash mismatch')
 rvfi=check_trace(trace.read_text(),tc['base'],tc['immediate'])
 from cva6_orchestrator_v116 import bridge_at
 br=bridge_at(C);old=br.read_covergroups(C/'logs/round1g/coverage_round1g_merged.dat');new=br.read_covergroups(run/'coverage_isolated.dat')
 if old.keys()!=new.keys() or br.fingerprint(new)!='cva6_cov_8006298144a3ce6c' or old[TARGET]!=0 or new[TARGET]<=0: raise ValueError('STATE native target missing/universe mismatch')
 return dict(target=TARGET,target_hits=new[TARGET],observation_state='HIT_CANDIDATE',hit_verification='NOT_VERIFIED',rvfi=rvfi,scope=SCOPE,full_core_bmc=False,coverage_merge='NOT_RUN')

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser(description=__doc__)
 ap.add_argument('--verify-dut',type=Path)
 args=ap.parse_args()
 if args.verify_dut:
  print(json.dumps(validate_dut(args.verify_dut.resolve()),indent=2))
 else:
  path,cfg=preflight();print(json.dumps(dict(status='PREFLIGHT_PASS',profile=str(path),target=TARGET,scope=SCOPE,execution_ready='GENERATOR_ONLY_REPLAY_REQUIRED'),indent=2))
