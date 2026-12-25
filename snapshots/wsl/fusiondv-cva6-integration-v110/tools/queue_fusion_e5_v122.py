from pathlib import Path
import fcntl,subprocess,sys,time,json
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
lock=(R/'experiments/cva6_closure/.benchmark_v121.lock').open('a')
print('WAITING_FOR_MAIN_CAMPAIGN_RESOURCE_LOCK',flush=True)
fcntl.flock(lock,fcntl.LOCK_EX)
fcntl.flock(lock,fcntl.LOCK_UN);lock.close()
cmd=[sys.executable,str(R/'tools/cva6_benchmark_v122.py'),'--out',str(R/'experiments/benchmark_v121/e5_20261026'),'--arms','E5','--tests','30','--seconds','1800','--trials','1']
print(json.dumps(dict(status='STARTING',command=cmd)),flush=True)
raise SystemExit(subprocess.call(cmd,cwd=R))
