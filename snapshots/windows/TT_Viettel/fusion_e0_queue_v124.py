"""Run bounded E0 batches, then restore suspended campaigns even on failure."""
import json, os, signal, subprocess, sys, time
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
ROOT=R/'experiments/benchmark_v121/e0_riscvdv_v124'
SCRIPT=R/'experiments/benchmark_v121/implementation_v124/fusion_e0_v124.py'
STATE=ROOT/'queue_state.json'
PIDS={81134:'tools/cva6_benchmark_v121.py',82294:'tools/queue_fusion_e5_v122.py'}
def matching(pid,needle):
    try:return needle in Path(f'/proc/{pid}/cmdline').read_text().replace('\0',' ')
    except FileNotFoundError:return False
def save(x):
    x.update(controller_pid=os.getpid(),updated_unix=time.time());t=STATE.with_suffix('.tmp');t.write_text(json.dumps(x,indent=2));t.replace(STATE)
def terminated(signum,frame):raise SystemExit(128+signum)
signal.signal(signal.SIGTERM,terminated)
signal.signal(signal.SIGINT,terminated)
status='STARTING';child=None
try:
    for tests,seconds in [(100,7200),(500,14400),(1000,14400)]:
        prior=json.loads((ROOT/'results.json').read_text())
        if prior['summary']['wall_seconds']>=seconds:break
        if tests>100:
            tail=prior['rows'][-50:];before=set(b for r in prior['rows'][:-50] for b in r.get('hit_bins',[]));recent=set(b for r in tail for b in r.get('hit_bins',[]))
            if len(recent-before)<2:
                status='PLATEAU_REVIEW_REQUIRED';break
        command=[sys.executable,str(SCRIPT),'--out',str(ROOT),'--tests',str(tests),'--seconds',str(seconds)]
        save(dict(status='RUNNING',command=command,suspended=PIDS,budget_note='100 first; expand to 500/1000 only if >=2 new native bins in latest 50; 4h cumulative measured cap; original campaigns resumed in finally'))
        with (ROOT/f'batch_{tests}.log').open('a') as log:
            child=subprocess.Popen(command,cwd=R,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
            rc=child.wait();child=None
        if rc:raise RuntimeError(f'E0 batch failed: {rc}')
        latest=json.loads((ROOT/'results.json').read_text())
        if latest['rows'][-1].get('error'):raise RuntimeError(latest['rows'][-1]['error'])
        status='BOUNDED_BATCHES_FINISHED'
except BaseException as exc:
    status='STOPPED_WITH_ERROR';save(dict(status=status,error=repr(exc)))
    raise
finally:
    # Do not release paused campaigns while an E0 child still owns shared DUT state.
    if child is not None:
        child.wait()
    resumed=[]
    for pid,needle in PIDS.items():
        if matching(pid,needle):os.kill(pid,signal.SIGCONT);resumed.append(pid)
    save(dict(status=status,resumed_pids=resumed,results=str(ROOT/'results.json')))
