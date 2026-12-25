"""Replay standalone ELF into a fresh isolated directory; never modifies upstream RTL."""
from pathlib import Path
import subprocess,fcntl,hashlib,json,time,sys
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
BASE=Path(__file__).resolve().parent
C=Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
sys.path.insert(0,str(R/'tools'))
from cva6_differential_gate import commits,validate
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
def run_stage(cmd,cwd,log,outer_timeout=110):
 stage=dict(command=cmd,cwd=str(cwd),log=str(log),returncode=None,failure_reason=None)
 started=time.monotonic()
 try:
  with log.open('x') as f:
   with subprocess.Popen(cmd,cwd=cwd,stdout=f,stderr=subprocess.STDOUT,start_new_session=True) as proc:
    try: stage['returncode']=proc.wait(timeout=outer_timeout)
    except subprocess.TimeoutExpired:
     import os,signal
     os.killpg(proc.pid,signal.SIGKILL)
     proc.wait()
     stage['returncode']=proc.returncode
     stage['failure_reason']='outer timeout'
  if stage['failure_reason'] is None:
   stage['failure_reason']=classify_rc(stage['returncode'])
 except OSError as exc:
  stage['failure_reason']='launch error: '+str(exc)
 stage['elapsed_seconds']=time.monotonic()-started
 return stage

def classify_rc(rc):
 if rc in (124,137): return 'timeout (GNU timeout returncode '+str(rc)+')'
 if rc != 0: return 'process failed (returncode '+str(rc)+')'
 return None

def require_trace(path):
 if not path.is_file() or path.stat().st_size==0:
  raise RuntimeError('missing or empty DUT RVFI trace: '+str(path))

def main():
 o=BASE/('replay_'+time.strftime('%Y%m%dT%H%M%S',time.gmtime())+f'{time.time_ns()%1000000000:09d}Z');o.mkdir()
 d=o/'dut_sandbox';d.mkdir();(d/'logs/round1b').mkdir(parents=True)
 result=dict(status='FAIL',reproduction_status='FAILED',failure_reason=None,stages=[],returncodes=[],coverage_merge='NOT_RUN',architectural_equivalence='NOT_ESTABLISHED')
 rc=[]
 before=None
 def checkpoint():
  result['returncodes']=rc
  tmp=o/'result.json.tmp'
  tmp.write_text(json.dumps(result,indent=2))
  tmp.replace(o/'result.json')
 checkpoint()
 try:
  elf=BASE/'fp_repro.elf';binary=C/'work-ver-cov/Variane_testharness';spike=Path('/home/kiman/riscv-tools/install/bin/spike')
  baseline=C/'logs/round1g/coverage_round1g_merged.dat';before=sha(baseline)
  inputs={str(p):sha(p) for p in (elf,binary,spike,baseline)}
  expected=json.loads((BASE/'replay_pins.json').read_text())
  result['inputs']=inputs
  checkpoint()
  if inputs!=expected:raise ValueError('replay pin drift')
  commands=[['timeout','-k','5s','20s',str(spike),'-l','--log-commits','--isa=rv64gc','--pc=0x80000000',str(elf)],['timeout','-k','5s','90s',str(binary),'--max-cycles=3000',str(elf),'+tohost_addr=0x80001000']]
  result.update(commands=commands,cwd=str(d),lock_path=str(C/'.fusiondv-dut-worker.lock'))
  checkpoint()
  with (C/'.fusiondv-dut-worker.lock').open('a') as lock:
   fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
   if subprocess.run(['pgrep','-f','^'+str(binary)+'( |$)'],capture_output=True).returncode!=1:raise RuntimeError('DUT busy or process check failed')
   for cmd,name in zip(commands,('spike.log','dut.log')):
    stage=run_stage(cmd,d,o/name)
    result['stages'].append(stage)
    rc.append(stage['returncode'])
    checkpoint()
    if stage['failure_reason']: raise RuntimeError(name+': '+stage['failure_reason'])
   require_trace(d/'trace_rvfi_hart_00.dasm')
   if sha(baseline)!=before:raise RuntimeError('baseline drift')
   dut=(d/'trace_rvfi_hart_00.dasm').read_text();iss=(o/'spike.log').read_text()
   a=commits(dut,False,0x80000000,0x80000076);b=commits(iss,True,0x80000000,0x80000076)
   provenance_ok=all(sha(p)==h for p,h in inputs.items()) and rc==[0,0]
   gate=validate(a,b,provenance_ok=provenance_ok)
   result.update(gate)
   result.update(returncodes=rc,commands=commands,inputs=inputs,baseline_unchanged=True,commit_counts=[len(a),len(b)],differences=[dict(index=i,dut=x,spike=y) for i,(x,y) in enumerate(zip(a,b)) if x!=y])
   checkpoint()

   # This known-bug reproducer succeeds only if both expected differences really recur.
   if not provenance_ok: raise RuntimeError('post-run input pin drift')
   if '*** SUCCESS *** (tohost = 0)' not in (o/'dut.log').read_text():
    raise RuntimeError('missing DUT completion evidence')
   expected_fp=[(8,0x8000001c,'f18',0xffffffff4f2543d5,0xffffffff4f2543d6),(26,0x80000058,'f19',0xffffffff80000000,0xffffffff7fc00000)]
   signature=[(x['index'],x['dut']['pc'],k,v,x['spike']['writes'].get(k)) for x in result['differences'] for k,v in x['dut']['writes'].items()]
   if signature!=expected_fp: raise RuntimeError('unexpected FP difference signature')
   if not (rc==[0,0] and len(a)==len(b)==34 and len(result['differences'])==2 and result['status']=='FAIL'):
    raise RuntimeError('unexpected reproduction signature')
   result['reproduction_status']='REPRODUCED'
 except Exception as exc:
  result.update(status='FAIL',reproduction_status='FAILED',failure_reason=type(exc).__name__+': '+str(exc))
 finally:
  if before is not None:
   try: result['baseline_unchanged']=sha(baseline)==before
   except OSError: result['baseline_unchanged']=False
   if not result['baseline_unchanged']:
    result.update(status='FAIL',reproduction_status='FAILED',failure_reason='baseline drift')
  result['sandbox_files']=[str(p.relative_to(d)) for p in d.rglob('*') if p.is_file()]
  checkpoint()
 print(json.dumps(dict(output=str(o),status=result['status'],reproduction_status=result['reproduction_status'],failure_reason=result['failure_reason'],returncodes=rc)))
 return 0 if result['reproduction_status']=='REPRODUCED' else 1

if __name__=='__main__':
 sys.exit(main())
