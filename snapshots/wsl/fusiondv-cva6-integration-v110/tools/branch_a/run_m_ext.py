#!/usr/bin/env python3
"""Bounded Assembly branch A replay; writes only a new evidence directory, never E1/RTL."""
import argparse, subprocess, pathlib, shutil, json, hashlib, fcntl
R=pathlib.Path(__file__).resolve().parents[2]
p=argparse.ArgumentParser();p.add_argument('--out',type=pathlib.Path,required=True);a=p.parse_args()
a.out=a.out.resolve();a.out.mkdir(parents=True,exist_ok=False)
lock=(R/'experiments/manual_directed/.runner.lock').open('w')
fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
commands=[]
for name in ['m_ext_corners','m_ext_semantics','byte_lanes']:
 d=a.out/name;d.mkdir();src=R/('tests/manual_directed/rv64i_mem' if name=='byte_lanes' else 'tests/manual_directed/m_ext')
 for f in [name+'.S','test.ld']:shutil.copy2(src/f,d/f)
 elf=d/(name+'.elf')
 cmd=['riscv64-unknown-elf-gcc','-march=rv64imafdc','-mabi=lp64d','-mcmodel=medany','-fno-pic','-no-pie','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--build-id=none','-T',str(d/'test.ld'),str(d/(name+'.S')),'-o',str(elf)]
 subprocess.run(cmd,check=True);commands.append(cmd)
 cmd=['python3',str(R/'experiments/e1_evidence/20261030T060732Z/replay_trace.py'),'--elf',str(elf),'--out',str(d/'run')]
 subprocess.run(cmd,check=True,timeout=200);commands.append(cmd)
 c=json.loads((d/'run/comparison.json').read_text())
 assert c['status']=='MATCH_SCOPED' and c['complete_through_tohost'], c
 assert (d/'run/logs/round1b/coverage_smoke.dat').is_file()
 log=(d/'run/rtl.log').read_text();assert '0 event(s)' in log and '[CVA6_COV][DEVIATION] DEV_' not in log
(a.out/'commands.json').write_text(json.dumps(commands,indent=2))
(a.out/'sha256.json').write_text(json.dumps({str(x.relative_to(a.out)):hashlib.sha256(x.read_bytes()).hexdigest() for x in a.out.rglob('*') if x.is_file()},indent=2))
print('Three directed tests PASS_SCOPED; use native coverage audit before any promotion.')
