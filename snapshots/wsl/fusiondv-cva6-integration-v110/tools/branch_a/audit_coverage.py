#!/usr/bin/env python3
"""Read-only coverage input audit. Write a separate logical union; never promote E1."""
import argparse, pathlib, csv, json, hashlib, importlib.util
R=pathlib.Path(__file__).resolve().parents[2];C=pathlib.Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
p=argparse.ArgumentParser();p.add_argument('--run',type=pathlib.Path,action='append',required=True);p.add_argument('--out',type=pathlib.Path,required=True);a=p.parse_args()
a.out.mkdir(parents=True,exist_ok=False)
sha=lambda x:hashlib.sha256(x.read_bytes()).hexdigest()
s=importlib.util.spec_from_file_location('bridge',C/'tests/round1e/cva6_verilator_bridge.py');b=importlib.util.module_from_spec(s);s.loader.exec_module(b)
E=R/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED';summary=json.loads((E/'summary.json').read_text())
for x in summary['accepted_coverage_files']:assert sha(pathlib.Path(x['coverage']))==x['sha256']
for x in summary['source_reports']:assert sha(pathlib.Path(x['path']))==x['sha256']
base={x['bin']:int(x['merged_hit']) for x in csv.DictReader((E/'merged_bins.tsv').open(),delimiter='\t')};assert len(base)==2275
protected={str(x):sha(x) for x in E.iterdir() if x.is_file()};assembly={k:0 for k in base};evidence=[]
for d in a.run:
 d=d.resolve();v=json.loads((d/'comparison.json').read_text());assert v['status']=='MATCH_SCOPED' and v['complete_through_tohost'] and v['return_codes']==[0,0]
 assert sha(pathlib.Path(v['elf']))==v['elf_sha256']
 log=(d/'rtl.log').read_text();assert '0 event(s)' in log and '[CVA6_COV][DEVIATION] DEV_' not in log
 cov=d/'logs/round1b/coverage_smoke.dat';bins=b.read_covergroups(cov);assert bins.keys()==base.keys()
 for k,n in bins.items():assembly[k]|=int(n>0)
 evidence.append(dict(run=str(d),coverage_sha256=sha(cov),comparison_sha256=sha(d/'comparison.json'),elf_sha256=v['elf_sha256']))
new=[k for k in sorted(base) if assembly[k] and not base[k]];hit=sum(base[k] or assembly[k] for k in base)
with (a.out/'merged_bins.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['bin','E1_observed_hit','assembly_hit','union_hit']);w.writerows((k,base[k],assembly[k],int(base[k] or assembly[k])) for k in sorted(base))
result=dict(E1_observed_before=sum(base.values()),observed_union=hit,total=len(base),new_bins=new,percentage=100*hit/len(base),validation='DUAL_SELFCHECK_AND_MATCH_SCOPED',accepted_promotion='NOT_PERFORMED',full_architectural_signoff=False,evidence=evidence,protected_E1_hashes=protected)
assert all(sha(pathlib.Path(k))==v for k,v in protected.items())
(a.out/'summary.json').write_text(json.dumps(result,indent=2));print(json.dumps(result,indent=2))
