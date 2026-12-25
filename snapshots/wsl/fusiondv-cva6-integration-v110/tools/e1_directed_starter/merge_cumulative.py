"""Idempotent logical union of actual eligible RTL bins. Never writes E0/runs."""
import csv, hashlib, importlib.util, io, json, os, shutil
from collections import defaultdict
from pathlib import Path

ROOT=Path.home()/'fusiondv-cva6-integration-v110/experiments/e1_python_directed'
CVA6=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
OUT=ROOT/'E1_CUMULATIVE_OBSERVED'
BASE=ROOT.parent/'e0_fresh_20261028/E0_arch_atomic_replay_v1/e0_observed_plus_validated_arch.dat'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
spec=importlib.util.spec_from_file_location('bridge',CVA6/'tests/round1e/cva6_verilator_bridge.py')
bridge=importlib.util.module_from_spec(spec);spec.loader.exec_module(bridge)
basehash=sha(BASE);baseline=bridge.read_covergroups(BASE)
assert len(baseline)==2275 and sum(v>0 for v in baseline.values())==856
old=json.loads((OUT/'summary.json').read_text())
assert old['baseline']['sha256']==basehash
for rec in old['accepted_coverage_files']:
 assert sha(Path(rec['coverage']))==rec['sha256'], rec['coverage']
before={r['bin'] for r in csv.DictReader((OUT/'merged_bins.tsv').open(),delimiter='\t') if int(r['merged_hit'])}
hits={k for k,v in baseline.items() if v>0}; sources=defaultdict(set); accepted=[]; reports=[]
for report in sorted(ROOT.glob('E1_*/summary.json')):
 if report.parent==OUT: continue
 data=json.loads(report.read_text())
 if 'results' not in data: continue
 reports.append({'path':str(report),'sha256':sha(report)})
 for result in data['results']:
  if result.get('status')!='DUAL_SELFCHECK_OK_TRACE_DIFF_NOT_RUN' or result.get('deviations'): continue
  assert result['rtl_self_check']=='PASS' and result['spike_self_check']=='PASS_EXIT0'
  for cov in sorted((report.parent/result['test']).rglob('*.dat')):
   bins=bridge.read_covergroups(cov)
   assert bins.keys()==baseline.keys(), cov
   rec={'run':report.parent.name,'test':result['test'],'coverage':str(cov),'sha256':sha(cov),'validation':result['status']}
   accepted.append(rec)
   for k,v in bins.items():
    if v>0: hits.add(k);sources[k].add(rec['run']+'/'+rec['test'])
assert before<=hits, 'Refuse cumulative regression'
groups=defaultdict(lambda:[0,0])
for k in baseline:
 g=k.split('.')[0];groups[g][0]+=int(k in hits);groups[g][1]+=1
def tsv(header,rows):
 f=io.StringIO(newline='');w=csv.writer(f,delimiter='\t');w.writerow(header);w.writerows(rows);return f.getvalue()
payloads={
 'merged_bins.tsv':tsv(['bin','E0_hit','merged_hit','sources'],[(k,int(baseline[k]>0),int(k in hits),';'.join(sorted(sources[k]))) for k in sorted(baseline)]),
 'remaining_bins.tsv':tsv(['group','bin'],[(k.split('.')[0],k) for k in sorted(baseline) if k not in hits]),
 'per_group.tsv':tsv(['group','E0_hit','E1_hit','total','remaining','percentage'],[(g,sum(v>0 for k,v in baseline.items() if k.split('.')[0]==g),h,t,t-h,f'{100*h/t:.2f}') for g,(h,t) in sorted(groups.items())])}
summary={'campaign':'E1 Cumulative Observed Coverage','validation':'DUAL_SELFCHECK_NO_TRACE_DIFF',
 'baseline':{'hit':856,'total':2275,'sha256':basehash},
 'merged':{'hit':len(hits),'total':2275,'new_bins_vs_E0':len(hits)-856,'remaining':2275-len(hits)},
 'accepted_coverage_files':accepted,'source_reports':reports,
 'native_dat_merged':False,'trace_diff_performed':False,
 'method':'Logical boolean union of matching 2275-bin RTL coverage from independent dual selfchecks with no deviations. No double counting. Not feature closure or RVFI-Spike trace validation.'}
payloads['summary.json']=json.dumps(summary,indent=2,ensure_ascii=False)+'\n'
assert sha(BASE)==basehash
assert all(sha(Path(r['path']))==r['sha256'] for r in reports)
assert all(sha(Path(r['coverage']))==r['sha256'] for r in accepted)
changed=any((OUT/n).read_bytes().decode()!=v for n,v in payloads.items())
if changed:
 snap=ROOT/'cumulative_history'/sha(OUT/'summary.json')
 snap.mkdir(parents=True,exist_ok=True)
 for n in payloads:
  if (OUT/n).exists() and not (snap/n).exists(): shutil.copy2(OUT/n,snap/n)
 for n,v in payloads.items():
  tmp=OUT/(n+'.tmp');tmp.write_text(v);os.replace(tmp,OUT/n)
print('UPDATED' if changed else 'UNCHANGED (idempotent)')
print('CUMULATIVE',len(hits),'/2275; incremental',len(hits-before),'; remaining',2275-len(hits),'; files',len(accepted))
for g,(h,t) in sorted(groups.items()):
 if h<t: print(g,h,t,'remaining',t-h)
