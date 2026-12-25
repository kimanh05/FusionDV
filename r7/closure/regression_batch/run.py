"""Sequential, resumable 0-model closure batches; no baseline promotion."""
import argparse,fcntl,json,os,signal,subprocess,sys,time,resource
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
def save(p,d):
 t=p.with_suffix('.tmp');t.write_text(json.dumps(d,indent=2));t.replace(p)
def child_limit():
 resource.setrlimit(resource.RLIMIT_AS,(2*1024**3,2*1024**3))
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--arms',nargs='+',choices=['riscv_dv','drvfuzz','cascade'],default=['riscv_dv','drvfuzz','cascade']);ap.add_argument('--out',required=True,type=Path);a=ap.parse_args()
 out=a.out.resolve();out.mkdir(parents=True,exist_ok=True)
 lock=(out/'run.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
 start=time.monotonic();deadline=start+1800
 progress=json.loads((out/'progress.json').read_text()) if (out/'progress.json').exists() else dict(completed=[],raw_new=[],validated_new=[],batches=[],agent_calls=0)
 # Exact per-test resume; unfinished output is preserved and blocks rerun.
 for batch,arm in enumerate(a.arms):
  gain_before=len(progress['raw_new'])
  for i in range(20):
   key=f'{arm}_{i:02d}';case=out/key
   if key in progress['completed']:continue
   mem={s.split(':')[0]:int(s.split()[1]) for s in Path('/proc/meminfo').read_text().splitlines()}
   if mem['MemAvailable']<2097152 or mem['SwapFree']<1048576 or time.monotonic()+130>deadline:
    progress['stop']='RESOURCE_OR_TIME_LIMIT';save(out/'progress.json',progress);return
   if case.exists():
    progress['completed'].append(key);progress.setdefault('interrupted_preserved',[]).append(key);save(out/'progress.json',progress);continue
   cmd=[sys.executable,str(ROOT/'fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py'),'--arm',arm,'--checkpoint','R7','--seed',str(701+batch*100+i),'--seconds','90','--max-attempts','1','--max-gpt-calls','0','--timeout','20','--gen-timeout','30','--riscv-dv-gen-timeout','30','--out',str(case)]
   save(out/'current.json',dict(command=cmd,memory_kib=mem,case=key))
   with (out/(key+'.console.log')).open('w') as log:
    p=subprocess.Popen(cmd,cwd=ROOT,stdout=log,stderr=subprocess.STDOUT,start_new_session=True,preexec_fn=child_limit)
    try:
     while p.poll() is None:
      now_mem={s.split(':')[0]:int(s.split()[1]) for s in Path('/proc/meminfo').read_text().splitlines()}
      if now_mem['MemAvailable']<2097152 or now_mem['SwapFree']<1048576:raise TimeoutError('Memory pressure')
      if time.monotonic()>deadline or time.monotonic()-start>1800:raise TimeoutError()
      time.sleep(.5)
      # Cap current process tree wallclock independently of campaign's internal clock.
      if (time.time()-(out/'current.json').stat().st_mtime)>125:raise TimeoutError()
     rc=p.returncode
    except BaseException:
     os.killpg(p.pid,signal.SIGTERM)
     try:p.wait(timeout=5)
     except subprocess.TimeoutExpired:os.killpg(p.pid,signal.SIGKILL);p.wait()
     progress['stop']='INTERRUPTED_OR_TIMEOUT';save(out/'progress.json',progress);raise
   blocked=any('remote_bitbang failed to make socket' in x.read_text(errors='replace') for x in case.rglob('dut.log'))
   summary=json.loads((case/'summary.json').read_text()) if (case/'summary.json').exists() else {}
   record=dict(case=key,backend=arm,returncode=rc,summary=summary,infrastructure_blocked=blocked)
   save(out/(key+'.result.json'),record)
   progress['completed'].append(key)
   progress['raw_new']=sorted(set(progress['raw_new'])|set(summary.get('new_observed',[])))
   progress['validated_new']=sorted(set(progress['validated_new'])|set(summary.get('new_validated',[])))
   progress.update(recorded_observed_union=1664+len(progress['raw_new']),validated_union=1539+len(progress['validated_new']),denominator=1935,pass_qualified_baseline='UNKNOWN',plan_admitted_new=[],wall_seconds=time.monotonic()-start)
   save(out/'progress.json',progress)
   if blocked or summary.get('crash') or not summary.get('attempts'):
    progress['stop']='INFRASTRUCTURE_BLOCKED' if blocked else 'GENERATOR_OR_FRAMEWORK_BLOCKED';save(out/'progress.json',progress);return
   if summary.get('failed_attempts') and not any(case.rglob('dut.log')):
    progress.setdefault('generation_blocked',[]).append(arm);save(out/'progress.json',progress);break
   if progress['recorded_observed_union']>=1742:
    progress['stop']='RAW_TARGET_REACHED_REQUIRES_ACCEPTANCE_REVIEW';save(out/'progress.json',progress);return
  progress['batches'].append(dict(backend=arm,attempts=20,raw_gain=len(progress['raw_new'])-gain_before));save(out/'progress.json',progress)
 progress['stop']='BOUNDED_THREE_BACKEND_PASS_COMPLETE';save(out/'progress.json',progress)
if __name__=='__main__':main()
