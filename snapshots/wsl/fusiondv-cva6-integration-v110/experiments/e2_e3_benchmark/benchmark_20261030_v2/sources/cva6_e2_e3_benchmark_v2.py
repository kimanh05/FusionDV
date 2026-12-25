#!/usr/bin/env python3
"""Frozen E0 paired-corpus scheduling benchmark. Legacy orchestrator is untouched."""
import argparse, collections, fcntl, hashlib, importlib.util, json, os, re, shlex, signal, subprocess, sys, time
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import cva6_generators_v116 as gen
import cva6_qwen_compact_v116 as qwen
import cva6_deviation as dev
ROOT=Path.home()/'fusiondv-cva6-integration-v110'
CVA=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
BASE=ROOT/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat'
BASE_SHA='0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836'
SPIKE=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
BINARY=CVA/'work-ver-cov/Variane_testharness'
ACTIONS={'DATA':gen.DATA,'SEQUENCE':gen.SEQUENCE}
ISSUES={'COV-042':'MRET không clear MPRV khi RVH=0.','COV-017/071':'lỗi của LR báo cause 6/7/15 thay vì 4/5/13.','COV-060':'LR bị PMP kiểm như lệnh ghi.','COV-074':'xtval chứa mã lệnh thay vì 0.','COV-082':'EBREAK vào Debug vẫn ghi mepc/mcause.','COV-083':'ghi dcsr.prv=2 vẫn được giữ nguyên.','COV-084':'không có bảo vệ debug region ở normal mode.','COV-044':'stvec vectored không bị căn 256B.','COV-065':'VA non-canonical chỉ gây fault ở phía fetch.'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p,x):
 p.parent.mkdir(parents=True,exist_ok=True)
 p.write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n')
def run(cmd,cwd,log,limit,env=None):
 start=time.monotonic()
 with log.open('x') as f:
  proc=subprocess.Popen(cmd,cwd=cwd,env=env,stdout=f,stderr=subprocess.STDOUT,start_new_session=True)
  try:rc=proc.wait(timeout=limit)
  except BaseException as exc:
   os.killpg(proc.pid,signal.SIGKILL);proc.wait()
   if not isinstance(exc,subprocess.TimeoutExpired):raise
   rc=124
 return dict(command=cmd,returncode=rc,wall_seconds=round(time.monotonic()-start,3),log_sha256=sha(log))
def bridge():
 spec=importlib.util.spec_from_file_location('bridge',CVA/'tests/round1e/cva6_verilator_bridge.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
BR=bridge()
def baseline():
 assert sha(BASE)==BASE_SHA,'E0 SHA changed'
 b=BR.read_covergroups(BASE)
 assert len(b)==2275 and sum(v>0 for v in b.values())==856 and BR.fingerprint(b)=='cva6_cov_8006298144a3ce6c'
 return b

def corpus_item(pool,backend,i,seed,timeout):
 d=pool/f'{i:02d}_{backend}';manifest=d/'manifest.json'
 if manifest.exists():
  m=json.loads(manifest.read_text());assert m['backend']==backend and m['slot']==i and m['seed']==(seed if backend=='SEQUENCE' else None)
  for p,h in m.get('artifacts',{}).items():assert sha(p)==h,'corpus artifact changed'
  return m
 d.mkdir(parents=True,exist_ok=False)
 m=dict(backend=backend,slot=i,seed=seed if backend=='SEQUENCE' else None,status='FAILED',seed_policy='Cascade explicit seed; DRVFuzz has no seed CLI; preserved ELF is replay unit')
 start=time.monotonic()
 try:
  cmd,cwd,env=gen.command(ACTIONS[backend],d,seed if backend=='SEQUENCE' else None)
  m['generation']=run(cmd,cwd,d/'generate.log',timeout,env)
  assert m['generation']['returncode']==0,'generator failed/timeout'
  if backend=='SEQUENCE':
   import cva6_cascade_backend_v117 as cas
   cas.finish(d,seed)
  elf=d/'generated/program.elf';m['validation']=gen.elf_check(elf,ACTIONS[backend]);m['elf']=str(elf)
  m['artifacts']={str(p):sha(p) for p in (elf,d/'generated/program.S',d/'generated/testcase.json')}
  m['status']='READY'
 except Exception as e:m['error']=str(e)
 m['wall_seconds']=round(time.monotonic()-start,3);save(manifest,m);return m

def normalize(file,iss,tohost):
 result=[];ended=False
 if not file.exists():return result,ended
 for line in file.read_text(errors='replace').splitlines():
  if iss:line=re.sub(r'^core\s+0:\s+','',line)
  m=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
  if not m:continue
  mode,pc,op=[int(x,16) for x in m.groups()]
  if pc<0x80000000:continue
  if op&3!=3:op&=65535
  writes={k+str(int(n)):int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([0-9a-f]+)',line) if k!='x' or int(n)!=0}
  result.append(dict(pc=hex(pc),opcode=hex(op),privilege=mode,writes=writes))
  if re.search(r'\bmem\s+0x0*'+format(tohost,'x')+r'\s+0x0*1\b',line):ended=True;break
 return result,ended

def execute(m,d,b,timeout,cycles):
 elf=Path(m['elf']);assert sha(elf)==m['artifacts'][str(elf)]
 env=os.environ.copy();env['LD_LIBRARY_PATH']=str(SPIKE.parent.parent/'lib')+':'+env.get('LD_LIBRARY_PATH','');env['OMP_NUM_THREADS']='1'
 tohost=m['validation']['tohost'];(d/'logs/round1b').mkdir(parents=True)
 s=run([str(SPIKE),'-l','--log-commits','--isa=rv64gc',str(elf)],d,d/'spike.log',timeout,env)
 cmd=[str(BINARY),'--max-cycles='+str(cycles),str(elf),'+tohost_addr=0x'+format(tohost,'x')]
 r=run(['script','-q','-e','-c',shlex.join(cmd),'/dev/null'],d,d/'rtl.log',timeout,env)
 text=(d/'rtl.log').read_text(errors='replace');deviation=dev.parse(text)
 x,xe=normalize(d/'trace_rvfi_hart_00.dasm',False,tohost);y,ye=normalize(d/'spike.log',True,tohost)
 complete=bool(x and y and xe and ye and x[0]['pc']==y[0]['pc']=='0x80000000')
 match=complete and x==y and s['returncode']==r['returncode']==0 and '*** SUCCESS *** (tohost = 0)' in text
 diff=next((dict(index=i,rtl=u,spike=v) for i,(u,v) in enumerate(zip(x,y)) if u!=v),None)
 trace=dict(status='MATCH_SCOPED' if match else 'MISMATCH_OR_INCOMPLETE',rtl_commits=len(x),spike_commits=len(y),complete_through_tohost=complete,first_mismatch=diff,scope='PC/opcode/privilege/GPR/FPR through tohost; excludes full CSR/memory/PTE/trap signoff')
 save(d/'trace_comparison.json',trace)
 cov=d/'logs/round1b/coverage_smoke.dat';hits=set();candidate=[]
 if cov.exists():
  bins=BR.read_covergroups(cov);assert bins.keys()==b.keys() and BR.fingerprint(bins)==BR.fingerprint(b)
  hits={k for k,v in bins.items() if v>0};candidate=sorted(k for k in hits if not b[k])
 clean=match and deviation['deviation_review']=='NO_MATCH_IN_LOG_NOT_ISA_PROOF'
 return dict(spike=s,rtl=r,trace=trace,deviation=deviation,isolated_hit=len(hits),candidate_bins=candidate,accepted_bins=[],eligible_scoped_bins=candidate if clean else [],acceptance='MANUAL_FULL_SIGNOFF_REQUIRED',known_issue_classification={k:'UNCONFIRMED_MAPPING_REVIEW_REQUIRED' for k in deviation['deviation_ids']},coverage_sha256=sha(cov) if cov.exists() else None)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--cycles',type=int,default=3);ap.add_argument('--seed',type=int,default=12572);ap.add_argument('--timeout',type=int,default=120);ap.add_argument('--max-cycles',type=int,default=30000);ap.add_argument('--run-id',required=True);ap.add_argument('--corpus',type=Path);a=ap.parse_args()
 assert 1<=a.cycles<=5 and 1<=a.timeout<=180 and 1<=a.max_cycles<=30000 and 1<=a.seed<=2147483643
 assert re.fullmatch('[A-Za-z0-9_-]{1,80}',a.run_id)
 b=baseline();assert b['cg_m_ext.cp_signed_overflow_case.signed_overflow']==0;out=ROOT/'experiments/e2_e3_benchmark'/a.run_id;out.mkdir(parents=True,exist_ok=False)
 pool=a.corpus.resolve() if a.corpus else out/'corpus'
 snapshots={str(BASE):sha(BASE)}
 for p in (ROOT/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED').glob('*'):
  if p.is_file():snapshots[str(p)]=sha(p)
 save(out/'protected_inputs_before.json',snapshots)
 version_cmds={'gcc':['riscv64-unknown-elf-gcc','--version'],'spike':[str(SPIKE),'--help'],'verilator':[str(Path.home()/'riscv-tools/oss-cad-suite/bin/verilator'),'--version'],'ollama':['powershell.exe','-NoProfile','-Command', 'Invoke-RestMethod http://127.0.0.1:11434/api/version | ConvertTo-Json -Compress']}
 versions={}
 for name,cmd in version_cmds.items():
  try:
   v=subprocess.run(cmd,capture_output=True,text=True,timeout=15);versions[name]=dict(returncode=v.returncode,output=(v.stdout+v.stderr)[:2000])
  except Exception as e:versions[name]=dict(error=str(e))
 save(out/'versions.json',versions)
 save(out/'known_issues.json',dict(source='User/mentor supplied; no waiver, no denominator removal',issues=ISSUES,bin_mapping='UNVERIFIED; no bins annotated automatically',DEV_074_EBREAK_TVAL='Monitor expects xtval==PC, differs from mentor description expected zero; mapping NOT CONFIRMED'))
 tools=[BASE,BINARY,SPIKE,Path(__file__),Path(gen.__file__),Path(qwen.__file__),CVA/'src/cov/exception_cov.sv',CVA/'src/cov/m_ext_cov.sv',ROOT/'experiments/cva6_closure/coverage_matrix_89.tsv',gen.REGISTRY,gen.runner.REGISTRY,ROOT/'tools/cascade_cva6_handoff_v1.py']
 save(out/'configuration.json',dict(baseline=str(BASE),baseline_sha256=BASE_SHA,covered=856,total=2275,allowed_backends=ACTIONS,cycles=a.cycles,seed=a.seed,timeout=a.timeout,max_cycles=a.max_cycles,corpus=str(pool),inputs={str(p):sha(p) for p in tools},python=sys.version,E1_leakage='No E1 tests, outcomes or legacy memory fed to planners',reward='accepted unique bins only; provisional candidates separately',signoff='Manual full review required; scoped trace alone never accepted',cost='Local inference token counts/time; monetary cost not measured',strategy='Shared backend/round corpus, E2 rotation DATA/SEQUENCE, E3 validated Qwen, no fallback; backend seeds do not imply identical distribution'))
 for backend in ACTIONS:gen.preflight(ACTIONS[backend])
 records=[];summaries={}
 for arm in ('E2','E3'):
  memory=[];observed=set();scoped=set();start=time.monotonic();compute=0
  for i in range(a.cycles):
   d=out/arm/f'{i:02d}';d.mkdir(parents=True);t=time.monotonic();r=dict(arm=arm,slot=i,status='FAILED',baseline='856/2275',accepted_bins=[],candidate_bins=[])
   context=dict(coverage=dict(covered=856,total=2275),allowed_actions=list(ACTIONS.values()),candidates=[dict(action_id=ACTIONS[k],backend=k,capability='UNCONSTRAINED_GENERATOR_NO_HIT_GUARANTEE',missing_bin_examples=sorted(x for x,v in b.items() if not v and (('m_ext' in x) if k=='DATA' else any(s in x for s in ('branch','jump','compressed'))))[:6]) for k in ACTIONS],experience=memory,known_issues=ISSUES,feature_list='RV64 M arithmetic and control sequences only; detailed per-bin mapping unverified except named target below',testplan='One new bounded testcase from chosen backend, Spike and CVA6 same ELF, preserve trace and deviations',coverage_matrix=dict(target='cg_m_ext.cp_signed_overflow_case.signed_overflow',cov_id='COV-014',feature_id='FL-015',testplan_id='TP-009',mapping='Local matrix and m_ext_cov.sv signed-overflow sampler verified; random generator cannot guarantee target'),rules='Return action_id,reason,first_check. Choose only allowed action; first_check must request Generate one new ELF/testcase. Use only this arm memory. Failed or known issue test is never PASS.')
   save(d/'planner_context.json',context)
   try:
    if arm=='E2':choice=dict(action_id=list(ACTIONS.values())[i%2],reason='Fixed rotation independent of outcomes',first_check='Generate one new ELF/testcase')
    else:choice=qwen.live_choose(context,d,'qwen',a.timeout,num_predict=240)
    save(d/'decision.json',choice)
    assert set(choice)=={'action_id','reason','first_check'} and all(isinstance(v,str) and v.strip() for v in choice.values()),'invalid planner schema'
    assert choice['action_id'] in ACTIONS.values(),'action outside allowlist'
    assert re.match(r'^generat',choice['first_check'],re.I) and re.search(r'new|testcase',choice['first_check'],re.I),'invalid first_check'
    backend=next(k for k,v in ACTIONS.items() if v==choice['action_id']);r['backend']=backend
    m=corpus_item(pool,backend,i,a.seed+i,a.timeout);save(d/'corpus_binding.json',m);r['corpus_status']=m['status'];r['generation_seconds']=m['wall_seconds'];compute+=m['wall_seconds']
    assert m['status']=='READY',m.get('error','corpus unavailable')
    r.update(execute(m,d,b,a.timeout,a.max_cycles));r['new_unique_candidates']=sorted(set(r['candidate_bins'])-observed);observed.update(r['candidate_bins']);scoped.update(r['eligible_scoped_bins'])
    target='cg_m_ext.cp_signed_overflow_case.signed_overflow';r['target']=dict(id=target,baseline_hit=b[target]>0,candidate_hit=target in r['candidate_bins'],accepted=False)
    r['status']='COMPLETED'
   except Exception as e:r['error']=str(e)
   r['wall_seconds']=round(time.monotonic()-t,3);r['reward']=0;r['memory_before_count']=len(memory);r['lesson']=dict(deviation_ids=r.get('deviation',{}).get('deviation_ids',[]),trace_status=r.get('trace',{}).get('status','NOT_RUN'),acceptance='NO_AUTO_PASS; review deviations and full signoff',targeting='UNCONSTRAINED; target hit is measured only')
   memory.append({k:r.get(k) for k in ('slot','backend','status','error','new_unique_candidates','target','reward','lesson')});save(d/'feedback.json',r);save(d/'memory_after.json',memory);records.append(r)
   print(json.dumps({k:r.get(k) for k in ('arm','slot','backend','status','error','wall_seconds','isolated_hit')},ensure_ascii=False),flush=True)
   baseline()
  wall=time.monotonic()-start
  summaries[arm]=dict(rounds=a.cycles,completed=sum(r['status']=='COMPLETED' for r in records if r['arm']==arm),accepted_unique=0,observed_unique=len(observed),eligible_scoped_unique=len(scoped),wall_seconds=round(wall,3),generation_charge_seconds=round(compute,3),observed_bins=sorted(observed))
 for p,h in snapshots.items():assert sha(p)==h,'Protected E0/E1 changed'
 config=json.loads((out/'configuration.json').read_text())
 for p,h in config['inputs'].items():assert sha(p)==h,'Execution input drift'
 save(out/'protected_inputs_after.json',{p:sha(p) for p in snapshots});save(out/'summary.json',summaries)
 rows=['# E2 / E3 benchmark — actual bounded run','', '| Metric | E2 deterministic | E3 Qwen |','|---|---:|---:|','| Frozen E0 | 856/2275 | 856/2275 |']
 for k in ('rounds','completed','observed_unique','eligible_scoped_unique','accepted_unique','wall_seconds','generation_charge_seconds'):rows.append(f'| {k} | {summaries["E2"][k]} | {summaries["E3"][k]} |')
 rows+=['','Accepted coverage remains 856/2275. Candidates are observed, not signed off. No denominator changes. E1 is separate.','', 'This is a scheduling pilot using a shared, lazily generated backend/round corpus. Cached generation makes arm wall time asymmetric; generation charge is shown separately. Do not claim speed superiority from wall time. DRVFuzz regeneration is not seeded; exact replay requires this preserved corpus. Cascade uses seed+slot.','', 'Scoped matching checks PC/opcode/privilege/GPR/FPR only. Full CSR/memory/PTE/trap review remains required, so accepted reward is zero until manual signoff. External JSON experience is retrieval memory; it does not train Qwen weights. E3 reads only its own earlier feedback.','', 'DEV_074_EBREAK_TVAL tests xtval==PC; mapping to mentor COV-074 expected zero is unconfirmed. All deviations remain quarantined. STATE/BMC JALR excluded equally from both arms. No precise target guarantee from random generators.','', 'No measured Agent superiority can be established by this small run. Inspect per-round feedback, decisions, traces, and Qwen metrics before interpretation.','', '## Reproduce','', '```bash', 'cd ~/fusiondv-cva6-integration-v110', f'~/riscv-tools/dvvenv/bin/python tools/cva6_e2_e3_benchmark_v2.py --run-id replay_$(date -u +%Y%m%dT%H%M%SZ) --cycles {a.cycles} --seed {a.seed} --timeout {a.timeout} --max-cycles {a.max_cycles} --corpus {pool}', '```','', 'Replay preserves testcase bytes; Qwen scheduling may still differ between calls/hardware/runtime. Remove --corpus only to create a new corpus, not an exact regeneration.']
 (out/'comparison.md').write_text('\n'.join(rows)+'\n')
 (out/'daily_status_vi.md').write_text('Ngày 30/10/2026: Đã chạy pilot E2/E3 từ E0 856/2275; giữ nguyên E0/E1 và denominator. Kết quả thật trong comparison.md và feedback từng vòng. Chưa có accepted gain hay bằng chứng Agent tốt hơn. Known issues được lưu đủ, chưa waive. Kinh nghiệm lưu ngoài mô hình, không huấn luyện Qwen.\n')
 print(str(out),flush=True)
if __name__=='__main__':
 with (CVA/'.fusiondv-dut-worker.lock').open('a') as lock:
  fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);main()



