from pathlib import Path
import json,csv,hashlib,shutil,sys,collections,datetime,re
R=Path.home()/'fusiondv-cva6-integration-v110'
M=R/'experiments/coverage_campaign_merge_20261028T011248'
A=R/'experiments/atomic_arch_20261027'
O=Path(sys.argv[1]); E=O/'evidence'; E.mkdir(parents=True,exist_ok=True)
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def native(p):
 d={}
 for l in p.read_text().splitlines()[1:]:
  if l:
   meta,n=l.rsplit("' ",1); name=meta.split('\x01h\x02',1)[1]; assert name not in d; d[name]=int(n)
 return d
def rows(p): return list(csv.DictReader(p.open()))
files=['summary.json','official_validated_bins.csv','official_validated_covergroups.csv','bin_source_test_seed.csv','architectural_tests.csv','constrained_random_tests.csv','historical_round1g_bins.csv','historical_round1g_covergroups.csv','e0_all_observational_bins.csv','e0_all_observational_covergroups.csv','round1g_provenance.json','e0_validation_summary.json','model_flags.json','input_preservation.json','native_object_hash_recheck.json','REPORT_VI.md','official_validated_plus_arch.dat','historical_round1g_baseline.dat','historical_round1g_plus_arch.dat','e0_all_observational_baseline.dat','e0_all_observational_plus_arch.dat']
manifest=[]
for f in files:
 p=M/f; shutil.copy2(p,E/f); assert sha(p)==sha(E/f); manifest.append(dict(source=str(p),copy='evidence/'+f,sha256=sha(p),bytes=p.stat().st_size))
for f in ['summary_final.json','results.json','failure_triage.json']:
 shutil.copy2(A/f,E/('atomic_'+f))
validated=native(M/'official_validated_plus_arch.dat'); hist=native(M/'historical_round1g_baseline.dat'); hmerge=native(M/'historical_round1g_plus_arch.dat'); e0=native(M/'e0_all_observational_baseline.dat'); emerge=native(M/'e0_all_observational_plus_arch.dat')
assert all(set(d)==set(validated) for d in [hist,hmerge,e0,emerge]); assert len(validated)==2275
hit=lambda d:{k for k,v in d.items() if v>0}
assert list(map(lambda d:len(hit(d)),[validated,hist,hmerge,e0,emerge]))==[661,506,775,449,718]
assert hit(hmerge)==hit(hist)|hit(validated); assert hit(emerge)==hit(e0)|hit(validated)
res=json.loads((A/'results.json').read_text()); accepted=[x for x in res if x['status']=='PASS' and x['coverage_merge']=='INCLUDED']; assert len(accepted)==201
union=collections.Counter(); checked=0
for x in accepted:
 d=A/'tests'/x['name']
 for f,key in [('test.elf','elf_sha256'),('source.S','source_sha256'),('trace_rvfi_hart_00.dasm','trace_sha256')]: assert sha(d/f)==x[key]
 assert x['signature_match'] and x['dut']['returncode']==x['reference']['returncode']==0
 assert (d/'dut.signature').read_text().split()==(d/'spike.signature').read_text().split()
 assert not re.search(r'\[DEVIATION\].*DEV_\d+', (d/'dut.log').read_text(errors='replace'))
 union.update(native(d/'logs/round1b/coverage_smoke.dat')); checked+=1
assert dict(union)==validated
g=rows(M/'official_validated_covergroups.csv'); assert len(g)==38
for r in g:
 keys=[k for k in validated if k.startswith(r['covergroup']+'.')]; assert len(keys)==int(r['total']); assert sum(validated[k]>0 for k in keys)==int(r['merged_hit'])
fresh=R/'experiments/e0_fresh_20261028'; freshlogs={}
for p in fresh.glob('*.log'):
 freshlogs[p.name]=p.read_text(errors='replace')[-4000:]; shutil.copy2(p,E/('fresh_'+p.name))
check=dict(checked_at=datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat(),pass_tests_rehashed=checked,per_test_native_count_sum_equals_validated=True,universe=2275,covergroups=38,validated_hit=661,validated_miss=1614,historical_hit=506,historical_union=775,historical_overlap=len(hit(hist)&hit(validated)),e0_hit=449,e0_union=718,fresh_logs=freshlogs,source_manifest=manifest)
(O/'verification.json').write_text(json.dumps(check,ensure_ascii=False,indent=2))
print(json.dumps({k:v for k,v in check.items() if k not in ['source_manifest','fresh_logs']},ensure_ascii=False)); print(json.dumps(freshlogs,ensure_ascii=False))
