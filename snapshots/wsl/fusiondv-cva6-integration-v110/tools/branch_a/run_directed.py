#!/usr/bin/env python3
"""Compile and replay selected directed Assembly; persist mismatch evidence, never change E1."""
import argparse, pathlib, subprocess, shutil, json, hashlib, fcntl, sys
R=pathlib.Path(__file__).resolve().parents[2];recipes=json.loads((pathlib.Path(__file__).parent/'directed_recipes.json').read_text())
p=argparse.ArgumentParser();p.add_argument('--case',choices=sorted(recipes),action='append',required=True);p.add_argument('--out',type=pathlib.Path,required=True);a=p.parse_args()
a.out=a.out.resolve();a.out.mkdir(parents=True,exist_ok=False)
lock=(R/'experiments/manual_directed/.runner.lock').open('w');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
sha=lambda x:hashlib.sha256(x.read_bytes()).hexdigest()
E=R/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED';protected={str(x):sha(x) for x in E.iterdir() if x.is_file()};results=[]
for name in a.case:
 d=a.out/name;d.mkdir();src=R/'tests/manual_directed'/recipes[name]['directory']
 for f in [name+'.S','test.ld']:shutil.copy2(src/f,d/f)
 elf=d/(name+'.elf');cmd=['riscv64-unknown-elf-gcc','-march='+recipes[name].get('march','rv64imafdc_zicsr_zifencei'),'-mabi=lp64d','-mcmodel=medany','-fno-pic','-no-pie','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--build-id=none','-T',str(d/'test.ld'),str(d/(name+'.S')),'-o',str(elf)]
 (d/'compile_command.json').write_text(json.dumps(cmd,indent=2));subprocess.run(cmd,check=True)
 helper=R/('tools/branch_a/replay_trace_profile.py' if recipes[name].get('spike_profile') else 'experiments/e1_evidence/20261030T060732Z/replay_trace.py')
 cmd=['python3',str(helper),'--elf',str(elf),'--out',str(d/'run')]
 if recipes[name].get('spike_profile'):cmd += ['--spike-profile',str(R/recipes[name]['spike_profile'])]
 subprocess.run(cmd,check=True,timeout=200)
 v=json.loads((d/'run/comparison.json').read_text());log=(d/'run/rtl.log').read_text()
 ok=v['status']=='MATCH_SCOPED' and v['complete_through_tohost'] and v['return_codes']==[0,0] and '0 event(s)' in log and '[CVA6_COV][DEVIATION] DEV_' not in log
 results.append(dict(case=name,pass_scoped=ok,quarantined=recipes[name]['policy'].startswith('QUARANTINED'),comparison=v,elf_sha256=sha(elf)))
assert all(sha(pathlib.Path(k))==v for k,v in protected.items())
(a.out/'results.json').write_text(json.dumps(dict(results=results,protected_E1=protected,accepted_promotion='NOT_PERFORMED'),indent=2))
(a.out/'sha256.json').write_text(json.dumps({str(x.relative_to(a.out)):sha(x) for x in a.out.rglob('*') if x.is_file()},indent=2))
sys.exit(0 if all(x['pass_scoped'] and not x['quarantined'] for x in results) else 2)
