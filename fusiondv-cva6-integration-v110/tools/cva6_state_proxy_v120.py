"""CVA6 bounded branch-unit proxy generation. No full-core BMC/equivalence claim."""
import json, os, re, subprocess, tempfile, time
from pathlib import Path
import cva6_coverage_plan_v114 as p
from dataclasses import dataclass
from cva6_state_verify_v119 import check_trace
from cva6_fp_cast_formal import FpCastMinWord
from cva6_pmp_formal import PmpAllow, PmpTorLoadReserved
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

@dataclass(frozen=True)
class JalrProperty:
 target: str
 raw_target: int
 category: str = 'indirect-control'

 def harness(self, low, high):
  return HARNESS.read_text().replace('@LOW@', f'{low:x}').replace('@HIGH@', f'{high:x}').replace(
   "cover((base+offset)==64'h80000201", f"cover((base+offset)==64'h{self.raw_target:x}")

 def operands(self, text):
  base, offset = witness_inputs(text)
  if not (0 < offset < 2048 and base + offset == self.raw_target):
   raise ValueError('JALR witness violates registered predicate')
  return base, offset

 pc = 0x8000000c

 def assembly(self, base, offset):
  return assembly(base, offset)

 def testcase(self, base, offset):
  return dict(profile=ID,target=self.target,base=base,immediate=offset,
              raw_target=base+offset,cleared_target=(base+offset)&~1,scope=SCOPE)

 @property
 def predicate(self):
  return f'JALR retire; raw target {self.raw_target:#x}; verify RVFI and native bin'

 def replay(self, trace, testcase):
  base, offset = testcase['base'], testcase['immediate']
  if testcase['target'] != self.target or base + offset != self.raw_target:
   raise ValueError('JALR replay witness does not match registered target')
  return check_trace(trace, base, offset)


def witness_inputs(text):
 ids, values = {}, {}
 for line in text.splitlines():
  fields = line.split()
  if len(fields) > 4 and fields[0] == '$var' and fields[4] in ('base', 'offset'):
   ids[fields[3]] = fields[4]
  if line.startswith('b') and len(fields) == 2 and fields[1] in ids:
   name, value = ids[fields[1]], int(fields[0][1:], 2)
   if name in values and values[name] != value:
    raise ValueError('Unstable JALR witness operand')
   values[name] = value
 if values.keys() != {'base', 'offset'}:
  raise ValueError('Missing JALR witness operands')
 return values["base"], values["offset"]


@dataclass(frozen=True)
class BeqTakenProperty:
 target: str = 'cg_rv64i_ctrl.cross_branch_opcode_taken.BEQ_x_taken'
 category: str = 'conditional-control'
 pc: int = 0x80000008
 predicate: str = 'BEQ taken with equal nonzero operands; verify RVFI and native cross'

 def harness(self, low, high):
  # branch_unit consumes the comparator result from outside the unit.
  # Model only equality here; the full-core replay checks actual execution.
  return (JalrProperty(TARGET, 0x80000201).harness(low, high)
          .replace("f.operation=JALR;f.operand_a=base;f.imm={{52{offset[11]}},offset};",
                   "f.operation=EQ;f.operand_a=base-64'h80000000;"
                   "f.operand_b={52'b0,offset};f.imm=64'h1f8;")
          .replace(".pc_i(64'h8000000c)", ".pc_i(64'h80000008)")
          .replace(".branch_comp_res_i(1'b1)", ".branch_comp_res_i(f.operand_a==f.operand_b)")
          .replace("(base+offset)==64'h80000201", "f.operand_a==f.operand_b")
          .replace("link==64'h80000010", "link==64'h8000000c"))

 def operands(self, text):
  base, rhs = witness_inputs(text)
  if not (0 < rhs < 2048 and base - 0x80000000 == rhs):
   raise ValueError('BEQ witness violates registered predicate')
  return base, rhs

 def assembly(self, base, rhs):
  lhs = base - 0x80000000
  return assembly(base, rhs).replace(
   f" li t0, {base}\n jalr ra, {rhs}(t0)\nreturn_pc:",
   f" addi t0, zero, {lhs}\n addi t2, zero, {rhs}\n beq t0, t2, target"
  ).replace(" la t1, return_pc\n bne ra, t1, fail\n", "")

 def testcase(self, base, rhs):
  return dict(profile=ID,target=self.target,lhs=base-0x80000000,rhs=rhs,
              branch_pc=self.pc,taken_pc=0x80000200,scope=SCOPE)

 def replay(self, trace, testcase):
  expected = self.testcase(0x80000000 + testcase['lhs'], testcase['rhs'])
  if testcase != expected or not 0 < testcase['lhs'] == testcase['rhs'] < 2048:
   raise ValueError('BEQ replay witness does not match registered target')
  regs, matched = {}, False
  for line in trace.splitlines():
   row = re.match(r"3 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)", line)
   if not row:
    continue
   pc, instruction = (int(field, 16) for field in row.groups()[:2])
   if matched:
    if pc != testcase['taken_pc']:
     raise ValueError('BEQ witness retired at wrong target')
    return dict(status='RVFI_OPERANDS_AND_TAKEN_PC_MATCH', pc=hex(self.pc),
                lhs=testcase['lhs'], rhs=testcase['rhs'], next_retired_pc=hex(pc))
   if pc == self.pc:
    imm = 0x80000200 - self.pc
    encoding = (imm >> 5) << 25 | 7 << 20 | 5 << 15 | ((imm >> 1) & 15) << 8 | 0x63
    if instruction != encoding or (regs.get(5), regs.get(7)) != (testcase['lhs'], testcase['rhs']):
     raise ValueError('BEQ instruction or RVFI operands differ from witness')
    matched = True
   for reg, value in re.findall(r"x\s*(\d+) 0x([0-9a-f]+)", row[3]):
    regs[int(reg)] = int(value, 16)
  raise ValueError('BEQ witness or successor missing in RVFI')


PROPERTIES = {prop.target: prop for prop in (
 JalrProperty(TARGET, 0x80000201),
 JalrProperty(TARGET[:-1] + '0', 0x80000200),
 BeqTakenProperty(),
 PmpAllow(False),
 PmpAllow(True),
 PmpTorLoadReserved(),
 FpCastMinWord(),
)}


def property_for(target):
 if target not in PROPERTIES:
  raise ValueError('UNSUPPORTED_BMC_TARGET: ' + str(target))
 return PROPERTIES[target]


def scope_of(prop):
 return getattr(prop, 'scope', SCOPE)

def binding(target, wt=False):
 result = dict(profile=ID,target=target,profile_sha256=PROFILE_SHA,scope=scope_of(property_for(target)))
 if wt:
  result['coverage_universe'] = 'WT_NATIVE'
 return result


PMP_PINS = {
 'core/pmp/src/pmp.sv': 'c40b924757640e3aef4abb2bf33fdcd50e6b10c39ba9fcc9af75b4f6714b2b53',
 'core/pmp/src/pmp_entry.sv': 'e8660a1f54dec78772b00a190d108bebbecc8338f6fb9832bf0ec24f4b6a507b',
 'vendor/pulp-platform/common_cells/src/lzc.sv': 'c47046cab67cd9e9ff46f9b2a4c055f301eabd0f135d76d96639eb41c9fa3609',
 'vendor/pulp-platform/common_cells/src/cf_math_pkg.sv': 'afc32fcae21f6cbb834c5ee602a1aaee1b518fc436a86d4fe1b97942473d35c8',
 'src/cov/pmp_cov.sv': 'ae8c909ef5879d5b2edf6d1e45735ebcd4324acf1024d52f501a2d929ab91ecc',
}

FP_CAST_PINS = {
 'vendor/pulp-platform/common_cells/src/cf_math_pkg.sv': 'afc32fcae21f6cbb834c5ee602a1aaee1b518fc436a86d4fe1b97942473d35c8',
 'vendor/pulp-platform/common_cells/src/lzc.sv': 'c47046cab67cd9e9ff46f9b2a4c055f301eabd0f135d76d96639eb41c9fa3609',
 'vendor/openhwgroup/cvfpu/src/fpnew_pkg.sv': '6fb37b97f2c03aa99dae1ff971e04a809b219d19dd96a863315a55ba853e0409',
 'vendor/openhwgroup/cvfpu/src/fpnew_classifier.sv': 'cfff43772aea7d918cb0ab3c2e0e996ea34b8740d8edb43f359582ce9978546f',
 'vendor/openhwgroup/cvfpu/src/fpnew_rounding.sv': 'b7ca1dcbe08ccd4eb0da15c4d514f1c23cc35be98d0363e832d518ebf4b3c543',
 'vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv': 'a3bc0a50bf94bf5db43dec015a5f0cf21b9fa4fb31b11b311803436c1b461bb8',
 'vendor/pulp-platform/common_cells/include/common_cells/registers.svh': 'a4e19da894564fd30a4dec4ca8466d181592c9202be2bf124fc4caa82b432d25',
 'src/cov/d_ext_cov.sv': '5848b6e950cce0bde595907c5d5df7f971a6386e33a2d01209b175f43abe474f',
}


def preflight(wt=False, target=TARGET):
 prop = property_for(target)
 if isinstance(prop, PmpAllow):
  if not wt: raise ValueError('PMP properties require the WT native universe')
  for name, digest in PMP_PINS.items():
   path = C / name
   if not path.is_file() or p.sha(path) != digest: raise ValueError(f'PMP source pin mismatch: {path}')
 if isinstance(prop, FpCastMinWord):
  if not wt: raise ValueError('FP cast property requires the WT native universe')
  for name, digest in FP_CAST_PINS.items():
   path = C / name
   if not path.is_file() or p.sha(path) != digest: raise ValueError(f'FP cast source pin mismatch: {path}')
 if PROFILE.is_symlink() or p.sha(PROFILE)!=PROFILE_SHA: raise ValueError('STATE profile pin mismatch')
 cfg=json.loads(PROFILE.read_text())
 if cfg['id']!=ID or cfg['targets']!=[TARGET] or cfg['full_core_bmc'] is not False: raise ValueError('STATE capability mismatch')
 for name,digest in cfg['pins'].items():
  if wt and name.endswith(('/Variane_testharness', '/cva6_verilator_bridge.py')): continue
  q=runtime_path(name)
  actual=p.sha(q) if q.is_file() else 'MISSING'
  if actual!=digest:
   raise ValueError(f'STATE input pin mismatch: {q}; expected={digest}; actual={actual}')
 if not wt and p.sha(C/'logs/round1g/coverage_round1g_merged.dat')!=OFFICIAL: raise ValueError('frozen baseline SHA mismatch')
 return PROFILE,cfg

def candidate(report, target=TARGET):
 prop=property_for(target)
 return dict(id=ACTION,target=target,backend='CVA6 bounded module RTL',strategy='STATE',profile=ID,
  capability='BOUNDED_PROXY_FORMAL_WITNESS_TO_NATIVE_DUT',execution_ready=False,missing_bin_count=1,
  example_bin_ids=[target],exact_bin_to_cov={target:None},mapping_status='PINNED_NATIVE_SAMPLER_REQUIRES_REPLAY',
  sampling_predicate=prop.predicate,
  preflight='Fresh solver witness -> synthesized ELF -> isolated full DUT -> RVFI and native target HIT required. '+scope_of(prop))

def validate_plan(plan):
 if plan.get('decision',{}).get('action_id')!=ACTION: raise ValueError('STATE action mismatch')
 cs=[x for x in plan.get('candidates',[]) if x.get('id')==ACTION]
 state_binding=plan.get('state_binding',{})
 wt=state_binding.get('coverage_universe')=='WT_NATIVE'
 target=state_binding.get('target') if wt else TARGET
 prop=property_for(target)
 if len(cs)!=1 or cs[0].get('profile')!=ID or cs[0].get('target')!=target: raise ValueError('STATE profile/target mismatch')
 if state_binding!=binding(target,wt): raise ValueError('STATE target binding missing/mismatch')
 if plan.get('requested_goal') not in ('AUTO','STATE'): raise ValueError('STATE goal mismatch')
 preflight(wt, target)
 return prop,wt

def parameters(plan_path,round_name,prop=None):
 if hasattr(prop, "search_domain"):
  return prop.search_domain()
 # Change the bounded search domain for every fresh plan; operands come from SMT.
 n=int(p.sha(plan_path)[:8],16)%8
 return 0x80000100+16*n,0x8000010f+16*n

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

def check_witness(text,low,high,prop):
 a,i=prop.operands(text) if hasattr(prop, 'operands') else witness_inputs(text)
 if not low<=a<=high: raise ValueError('STATE witness domain mismatch')
 scope=[];ids={};values={}
 for line in text.splitlines():
  f=line.split()
  if not f: continue
  if f[0]=='$scope': scope.append(f[2])
  elif f[0]=='$upscope': scope.pop()
  elif f[0]=='$var': ids.setdefault(f[3], []).append('.'.join(scope+[f[4]]))
  elif line.startswith('b') and len(f)==2 and f[1] in ids:
   try: v=int(f[0][1:],2)
   except ValueError: raise ValueError('STATE unknown witness bits')
   for name in ids[f[1]]:
    if name in values and name not in ('smt_step','jalr_formal.clk_i','jalr_formal.dut.clk_i') and values[name]!=v: raise ValueError('STATE unstable proxy signal')
    values[name]=v
 if hasattr(prop, 'check'):
  prop.check(values, a, i)
  return a, i
 expected={'jalr_formal.link':prop.pc+4,'jalr_formal.ready':1,'jalr_formal.dut.target_address':0x80000200,'jalr_formal.dut.jump_taken':1,'jalr_formal.dut.pc_i':prop.pc,'jalr_formal.dut.fu_valid_i':1,'jalr_formal.dut.branch_valid_i':1}
 if any(values.get(k)!=v for k,v in expected.items()): raise ValueError('STATE proxy output mismatch')
 if values.get('jalr_formal.ex',1)&1: raise ValueError('STATE proxy exception')
 return a,i

def build_script(directory, prop=None):
 for path in (directory, C):
  if not re.fullmatch(r'[A-Za-z0-9_./-]+',str(path)):
   raise ValueError('STATE requires an absolute Linux path with ASCII letters, digits, dot, underscore or hyphen')
 top = getattr(prop, 'top', 'jalr_formal')
 sources = ' '.join(str(C / source) for source in getattr(prop, 'rtl', ('core/branch_unit.sv',)))
 include = f"-I{C / prop.include} " if getattr(prop, "include", None) else ""
 return f"read_slang {include}--top {top} {directory/'harness.sv'} {sources}; prep -top {top} -flatten; async2sync; dffunmap; write_smt2 -wires model.smt2\n"

def run(cmd,directory,name,deadline):
 import cva6_execution_runner_v114 as runner
 left=deadline-time.monotonic()
 if left<=0: raise ValueError('STATE generation budget exhausted')
 rc,status=runner.run_bounded(cmd,directory,directory/name,left)
 if rc or status!='EXITED': raise ValueError('STATE '+name+' failed: '+status+' rc='+str(rc))

def compile_cmd(directory,output,prop=None):
 return ['/usr/bin/riscv64-unknown-elf-gcc','-march='+getattr(prop, 'march', 'rv64ima_zicsr' if isinstance(prop, PmpAllow) else 'rv64im'),'-mabi=lp64','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--discard-all','-T',str(directory/'link.ld'),str(directory/'program.S'),'-o',str(output)]

def generate(directory,plan_path,round_name,timeout,execute):
 plan=json.loads(plan_path.read_text());prop,wt=validate_plan(plan)
 registry=PROFILE
 if plan.get('resume_binding',{}).get('round')!=round_name: raise ValueError('STATE round binding mismatch')
 low,high=parameters(plan_path,round_name,prop)
 info=dict(status='DRY_RUN_VALIDATED',action=ACTION,round=round_name,plan_path=str(plan_path.resolve()),plan_sha256=p.sha(plan_path),
  registry=str(registry),profile_sha256=p.sha(registry),target=prop.target,scope=scope_of(prop),full_core_bmc=False,
  architectural_equivalence='NOT_CHECKED',internal_fsm_equivalence='NOT_CHECKED',coverage_merge='NOT_RUN',dut_completion='NOT_RUN',
  bounds=dict(steps=2,base_low=low,base_high=high),seed=None)
 if execute:
  deadline=time.monotonic()+timeout
  gen=directory/'generated';gen.mkdir()
  (directory/'harness.sv').write_text(prop.harness(low,high))
  (directory/'build.ys').write_text(build_script(directory, prop))
  # Yosys wrapper selects its bundled runtime; solver must also be on PATH.
  prior=os.environ.get('PATH','');os.environ['PATH']=str(TOOL)+':'+prior
  try:
   run([str(TOOL/'yosys'),'-m','slang','-s','build.ys'],directory,'elaborate.log',deadline)
   run([str(TOOL/'yosys-smtbmc'),'-s','z3','-c','-t','2','--dump-vcd','witness.vcd','--dump-yw','witness.yw','model.smt2'],directory,'cover.log',deadline)
  finally: os.environ['PATH']=prior
  if 'Status: PASSED' not in (directory/'cover.log').read_text(): raise ValueError('STATE cover not reached')
  a,i=check_witness((directory/'witness.vcd').read_text(),low,high,prop)
  if not low<=a<=high: raise ValueError('STATE witness outside fresh search domain')
  (gen/'program.S').write_text(prop.assembly(a,i));(gen/'link.ld').write_text(LINK)
  run(compile_cmd(gen,gen/'program.elf',prop),directory,'compile.log',deadline)
  testcase=prop.testcase(a,i)
  p.write_new(gen/'testcase.json',testcase)
  from cva6_generators_v116 import elf_check
  p.write_new(directory/'elf_validation.json',elf_check(gen/'program.elf',ACTION))
  preflight(wt, prop.target)
  names=['harness.sv','build.ys','elaborate.log','model.smt2','cover.log','witness.vcd','witness.yw','compile.log','generated/link.ld','generated/program.S','generated/program.elf','generated/testcase.json','elf_validation.json']
  info.update(status='GENERATOR_COMPLETED',formal_status='RTL_PROXY_COVER_REACHED',
   artifacts={str(directory/x):p.sha(directory/x) for x in names})
 p.write_new(directory/'result.json',info)
 return info

def validate_manifest(directory,plan):
 prop,_=validate_plan(plan)
 result_path=directory/'result.json'
 if not result_path.is_file(): raise ValueError('STATE generation manifest missing')
 r=json.loads(result_path.read_text());q=Path(r['plan_path'])
 if r.get('action')!=ACTION or r.get('status')!='GENERATOR_COMPLETED' or r.get('profile_sha256')!=PROFILE_SHA or r.get('target')!=prop.target or r.get('full_core_bmc') is not False or r.get('scope')!=scope_of(prop): raise ValueError('STATE generator provenance mismatch')
 if p.sha(q)!=r['plan_sha256'] or json.loads(q.read_text())!=plan or r['round']!=plan['resume_binding']['round']: raise ValueError('STATE plan provenance mismatch')
 names=['harness.sv','build.ys','elaborate.log','model.smt2','cover.log','witness.vcd','witness.yw','compile.log','generated/link.ld','generated/program.S','generated/program.elf','generated/testcase.json','elf_validation.json']
 if set(r.get('artifacts',{}))!={str(directory/n) for n in names}: raise ValueError('STATE incomplete manifest')
 for name,digest in r['artifacts'].items():
  f=Path(name)
  if f.is_symlink() or not f.resolve().is_relative_to(directory.resolve()) or p.sha(f)!=digest: raise ValueError('STATE artifact hash mismatch: '+name)
 low,high=parameters(q,r['round'],prop)
 if r['bounds']!=dict(steps=2,base_low=low,base_high=high) or (directory/'harness.sv').read_text()!=prop.harness(low,high) or (directory/'build.ys').read_text()!=build_script(directory, prop): raise ValueError('STATE formal bounds/source mismatch')
 if 'Status: PASSED' not in (directory/'cover.log').read_text(): raise ValueError('STATE cover log missing')
 a,i=check_witness((directory/'witness.vcd').read_text(),low,high,prop)
 if not low<=a<=high: raise ValueError('STATE witness domain mismatch')
 gen=directory/'generated';tc=json.loads((gen/'testcase.json').read_text())
 if tc!=prop.testcase(a,i): raise ValueError('STATE witness testcase mismatch')
 if (gen/'program.S').read_text()!=prop.assembly(a,i) or (gen/'link.ld').read_text()!=LINK: raise ValueError('STATE witness assembly mismatch')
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
  subprocess.run(compile_cmd(gen,elf,prop),capture_output=True,check=True,timeout=20)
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
