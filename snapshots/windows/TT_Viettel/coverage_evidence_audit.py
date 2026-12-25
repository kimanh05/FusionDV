import pathlib as P, json, csv, hashlib, re, importlib.util, tarfile, datetime, subprocess
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110')
O=R/'reports'/('spike_coverage_audit_'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'))
O.mkdir(); (O/'tool').mkdir()
(O/'tool'/P.Path(__file__).name).write_bytes(P.Path(__file__).read_bytes())
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
inputs={}
def read(p):
 p=P.Path(p); inputs[str(p)]=sha(p); return p.read_text(errors='replace')
def js(p):return json.loads(read(p))
def parse(text,spike=False,tohost=0x80004000):
 rows=[];boundary=None;started=False
 for line in text.splitlines():
  if spike:line=re.sub(r'^core\s+0:\s+','',line)
  m=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
  if not m:continue
  mode,pc,op=(int(x,16) for x in m.groups())
  if not started:
   if pc!=0x80000000:continue
   started=True
  if op&3!=3:op&=65535
  writes={k+str(int(n)):int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([0-9a-f]+)',line) if k!='x' or int(n)!=0}
  rows.append([pc,op,mode,writes])
  stores=re.findall(r'\bmem\s+0x([0-9a-f]+)\s+0x([0-9a-f]+)',line)
  for addr,val in stores:
   if int(addr,16)==tohost:boundary=int(val,16);break
  if boundary is not None:break
 return rows,boundary
# Regression for the historical parser hole: an early FAIL cannot be hidden by a later PASS.
fake='3 0x80000000 (0x00000013) mem 0x80004000 0x3\n3 0x80000004 (0x00000013) mem 0x80004000 0x1'
assert parse(fake)[1]==3 and len(parse(fake)[0])==1
spec=importlib.util.spec_from_file_location('bridge',P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py');b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
stage=js(R/'experiments/manual_directed/branch_a_stage8_audit_20261101/summary.json')
legacy=js(R/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED/summary.json')
table=list(csv.DictReader(read(R/'experiments/manual_directed/branch_a_stage8_audit_20261101/merged_bins.tsv').splitlines(),delimiter='\t'))
universe={r['bin'] for r in table};raw={r['bin'] for r in table if int(r['union_hit'])};base={r['bin'] for r in table if int(r['E1_observed_hit'])}
reports={}
for s in legacy['source_reports']:
 assert sha(P.Path(s['path']))==s['sha256'];d=js(s['path']);reports[P.Path(s['path']).parent]={x['test']:x for x in d['results']}
jobs=[]
for e in stage['evidence']:
 d=P.Path(e['run']);v=js(d/'comparison.json');jobs.append(('A',d,d/'trace_rvfi_hart_00.dasm',d/'spike.log',d/'rtl.log',d/'logs/round1b/coverage_smoke.dat',P.Path(v['elf']),v,e))
for e in legacy['accepted_coverage_files']:
 cov=P.Path(e['coverage']);d=cov.parents[3];v=reports[d.parent][d.name];jobs.append(('E1',d,d/'rtl/trace_rvfi_hart_00.dasm',d/'spike.log',d/'rtl.log',cov,d/(d.name+'.elf'),v,e))
# Also audit preserved failing candidates; never add them to the claimed 1516 union.
e0root=R/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1'
e0results=js(e0root/'results.json')
for v in e0results:
 if v.get('coverage_merge')!='INCLUDED':continue
 checkpoint=js(e0root/'tests'/v['name']/'checkpoint.json')
 d=e0root/'tests'/v['name']/checkpoint['attempt']
 jobs.append(('E0',d,d/'trace_rvfi_hart_00.dasm',d/'spike.log',d/'dut.log',d/'logs/round1b/coverage_smoke.dat',d/'test.elf',v,checkpoint))
included={x[1] for x in jobs}
for f in sorted((R/'experiments/manual_directed').rglob('comparison.json')):
 if f.parent in included:continue
 v=js(f)
 if v.get('status')!='MATCH_SCOPED' and 'elf' in v:
  d=f.parent;jobs.append(('QUARANTINE',d,d/'trace_rvfi_hart_00.dasm',d/'spike.log',d/'rtl.log',d/'logs/round1b/coverage_smoke.dat',P.Path(v['elf']),v,{}))
sets={'A':set(),'E1':set(),'E0':set()};filtered_sets={'A':set(),'E1':set(),'E0':set()};results=[]
e0runner=read(e0root/'code_v1/e0_arch_atomic_replay.py')
assert "x['elf_sha256']=sha(elf)" in e0runner and "'+signature-granularity=4',elf]" in e0runner and "'+debug_disable=1',elf," in e0runner
first_source=js(legacy['source_reports'][0]['path'])
baseline_path=P.Path(first_source['manifest']['e0_baseline_path'])
inputs[str(baseline_path)]=sha(baseline_path)
assert sha(baseline_path)==legacy['baseline']['sha256']
baseline_bins=b.read_covergroups(baseline_path)
reconstructed_raw={k for k,n in baseline_bins.items() if n>0}
for kind,d,rt,sp,log,cov,elf,v,e in jobs:
 errors=[];checks={}
 try:
  checks['elf_exact']=sha(elf)==v['elf_sha256'];inputs[str(elf)]=sha(elf)
  if kind=='A':
   checks['coverage_sha']=sha(cov)==e['coverage_sha256'];checks['comparison_sha']=sha(d/'comparison.json')==e['comparison_sha256'];checks['summary_elf_sha']=sha(elf)==e['elf_sha256']
   checks['both_exit0']=v['return_codes']==[0,0]
   checks['same_elf_commands']=all(str(elf) in cmd for cmd in v['commands'])
  elif kind=='E1':
   checks['coverage_sha']=sha(cov)==e['sha256'];checks['both_exit0']=v['spike_rc']==v['rtl_rc']==0
   checks['same_elf_commands']=all(str(elf) in v[k] for k in ['spike_command','rtl_command'])
  elif kind=='E0':
   checks['both_exit0']=v.get('spike_rc')==v.get('dut_rc')==0
   checks['checkpoint_evidence']=all((d/k).exists() and sha(d/k)==h for k,h in e['evidence'].items())
   checks['signature_equal']=(d/'spike.signature').read_bytes()==(d/'dut.signature').read_bytes()
   checks['same_elf_runner_checkpoint']=checks['checkpoint_evidence'] and checks['elf_exact'] and e['result']['elf_sha256']==v['elf_sha256']
  else:checks['both_exit0']=v.get('return_codes')==[0,0]
  nm=subprocess.run(['riscv64-unknown-elf-nm',str(elf)],capture_output=True,text=True,check=True).stdout
  tohost=int(re.search(r'^([0-9a-f]+)\s+\w\s+tohost$',nm,re.M)[1],16)
  x,xb=parse(read(rt),tohost=tohost);y,yb=parse(read(sp),True,tohost);lt=read(log)
  checks.update(first_tohost_both_pass=xb==yb==1,rtl_success='*** SUCCESS *** (tohost = 0)' in lt,zero_monitors=bool(re.search(r'\[CVA6_COV\]\[DEVIATION\] summary.*: 0 event\(s\)',lt)) and '[CVA6_COV][DEVIATION] DEV_' not in lt,ordered_trace_equal=bool(x) and x==y)
  inputs[str(cov)]=sha(cov);bins=b.read_covergroups(cov);checks['native_2275_bins']=set(bins)==universe;hits={k for k,n in bins.items() if n>0}
  if kind in sets:reconstructed_raw|=hits
  mismatch=next(({'index':i,'rtl':u,'spike':w} for i,(u,w) in enumerate(zip(x,y)) if u!=w),None)
  if mismatch is None and len(x)!=len(y):mismatch={'index':min(len(x),len(y)),'reason':'length'}
  ok=all(checks.values())
  filtered_equal=bool(x) and [r for r in x if r[0]>=0x80000000]==[r for r in y if r[0]>=0x80000000]
  fx=[r for r in x if r[0]>=0x80000000];fy=[r for r in y if r[0]>=0x80000000]
  filtered_mismatch=next(({'index':i,'rtl':u,'spike':w} for i,(u,w) in enumerate(zip(fx,fy)) if u!=w),None)
  filtered_ok=all(val for key,val in checks.items() if key!='ordered_trace_equal') and filtered_equal
  if filtered_ok and kind in filtered_sets:filtered_sets[kind]|=hits
  if ok and kind in sets:sets[kind]|=hits
  row=dict(kind=kind,run=str(d),checks=checks,scoped_pass=ok,rtl_commits=len(x),spike_commits=len(y),rtl_first_tohost=xb,spike_first_tohost=yb,first_mismatch=mismatch,native_hits=len(hits),elf_sha256=sha(elf),parameters=v.get('parameters'),expected='first tohost=1; ordered PC/opcode/privilege/GPR/FPR equal; both exit0; zero monitors',actual='PASS_SCOPED' if ok else 'QUARANTINE_OR_INCOMPLETE',full_accepted=False)
  row.update(historical_pc_filter_pass=filtered_ok,historical_filter_first_mismatch=filtered_mismatch,excluded_rtl_commits=sum(r[0]<0x80000000 for r in x),excluded_spike_commits=sum(r[0]<0x80000000 for r in y),tohost_addr=hex(tohost),trace_only_match=bool(x) and x==y)
 except Exception as ex:row=dict(kind=kind,run=str(d),scoped_pass=False,error=str(ex),full_accepted=False)
 results.append(row)
validated=sets['A']|sets['E1']|sets['E0']
assert reconstructed_raw==raw,'Native evidence does not reproduce claimed raw union'
summary=dict(raw_observed=len(raw),denominator=len(universe),assembly_scoped=len(sets['A']),legacy_E1_newly_scoped=len(sets['E1']),E0_newly_scoped=len(sets['E0']),scoped_unique=len(validated),scoped_in_raw=len(validated&raw),raw_without_scoped=len(raw-validated),A_overlap_E1_legacy=len(sets['A']&base),A_new_vs_legacy=len(sets['A']-base),A_E1_scoped_overlap=len(sets['A']&sets['E1']),historical_filter_A_bins=len(filtered_sets['A']),historical_filter_E1_bins=len(filtered_sets['E1']),historical_filter_union=len(set.union(*filtered_sets.values())),historical_filter_A_new=len(filtered_sets['A']-base),full_accepted=0,accepted_promotion='NOT_PERFORMED',counts={k:{'total':sum(r['kind']==k for r in results),'pass':sum(r['kind']==k and r['scoped_pass'] for r in results),'historical_filter_pass':sum(r['kind']==k and r.get('historical_pc_filter_pass',False) for r in results)} for k in ['A','E1','E0','QUARANTINE']},scope='ordered PC/opcode/privilege/GPR/FPR from entry to FIRST tohost; excludes full CSR/memory/PTE/trap equivalence',parser_first_fail_regression='PASS',native_union_reconstructed=True,E0_provenance='preserved runner uses same ELF for both engines; checkpoint hashes verify ELF, traces, signatures and native coverage; individual CLI arrays not retained')
(O/'results.json').write_text(json.dumps(results,indent=2));(O/'summary.json').write_text(json.dumps(summary,indent=2))
with (O/'bins.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['bin','raw','legacy_observed','A_scoped','E1_scoped','E0_scoped','scoped_union','full_accepted']);w.writerows([k,int(k in raw),int(k in base),int(k in sets['A']),int(k in sets['E1']),int(k in sets['E0']),int(k in validated),0] for k in sorted(universe))
# Preserve a compressed snapshot of every read evidence file and protected baseline metadata.
for p in (R/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED').iterdir():
 if p.is_file():inputs[str(p)]=sha(p)
for p in [R/'tools/branch_a/audit_coverage.py',R/'tools/branch_a/replay_trace_profile.py',R/'experiments/e1_evidence/20261030T060732Z/replay_trace.py']:inputs[str(p)]=sha(p)
(O/'inputs_sha256.json').write_text(json.dumps(inputs,indent=2))
with tarfile.open(O/'evidence_backup.tar.gz','w:gz') as t:
 for p in inputs:t.add(p,arcname=str(P.Path(p)).lstrip('/'))
assert all(sha(P.Path(p))==h for p,h in inputs.items()),'Input changed during audit'
(O/'backup.sha256').write_text(sha(O/'evidence_backup.tar.gz')+'  evidence_backup.tar.gz\n')
print(O);print(json.dumps(summary,indent=2))
