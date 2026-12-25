import pathlib as P,json,csv,hashlib,importlib.util,ast,collections,re,subprocess
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110'); O=R/'reports/trace_evidence_followup_20261102';O.mkdir(exist_ok=True)
inputs={}
def read(p):
 p=P.Path(p);v=p.read_bytes();inputs[str(p)]=hashlib.sha256(v).hexdigest();return v.decode(errors='replace')
def js(p):return json.loads(read(p))
def tsv(p):return list(csv.DictReader(read(p).splitlines(),delimiter='\t'))
spec=importlib.util.spec_from_file_location('bridge',P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py'));b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
membership=tsv(R/'reports/mentor_coverage_20261102/bin_membership.tsv'); U={x['bin'] for x in membership};missing={x['bin'] for x in membership if x['raw_snapshot']=='1' and x['pass_gated']=='0'};assert len(U)==2275 and len(missing)==120
old=js(R/'reports/spike_coverage_audit_20261101T094632Z/results.json'); strict=js(R/'reports/strict_reaudit_20261101T101727Z/final_results.json');byrun={x['run']:x for x in old}; latest={x['original_run']:x for x in strict}
tree=ast.parse(read(R/'reports/spike_coverage_audit_20261101T094632Z/tool/coverage_evidence_audit.py'));fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse');exec(compile(ast.Module(body=[fn],type_ignores=[]),'parser','exec'))
manifest=js(R/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1/e0_baseline_manifest.json');baseline_sources={x['path']:x['sha256'] for x in manifest['input_files']}
hits=collections.defaultdict(list);runs=[]
for cov in sorted((R/'experiments').rglob('coverage_smoke.dat')):
 try: bins=b.read_covergroups(cov)
 except Exception:continue
 target=missing & {k for k,v in bins.items() if v>0}
 if not target:continue
 read(cov);d=cov.parents[2];d=d.parent if d.name=='rtl' else d
 rt=next((p for p in [d/'trace_rvfi_hart_00.dasm',d/'rtl/trace_rvfi_hart_00.dasm'] if p.exists()),None);sp=d/'spike.log';prior=byrun.get(str(d));new=latest.get(str(d))
 historical=(prior is not None and prior['kind']!='QUARANTINE') or str(cov) in baseline_sources
 if str(cov) in baseline_sources:assert inputs[str(cov)]==baseline_sources[str(cov)]
 seedfile=d/'seed.txt';seed=read(seedfile).strip() if seedfile.exists() else (re.search(r'seed_?(\d+)',str(d)).group(1) if re.search(r'seed_?(\d+)',str(d)) else 'not recorded')
 elfs=list(d.glob('*.elf'))+list(d.glob('generated/asm_test/*.o'));elf=elfs[0] if len(elfs)==1 else None
 tohost=0x80004000
 if elf:
  read(elf);nm=subprocess.run(['riscv64-unknown-elf-nm',str(elf)],capture_output=True,text=True,check=True).stdout;m=re.search(r'^([0-9a-f]+)\s+\w\s+tohost$',nm,re.M)
  if m:tohost=int(m[1],16)
 rec=dict(run=str(d),coverage=str(cov),bins=sorted(target),historical_raw_source=historical,prior_audit=prior,latest_audit=new,trace=str(rt) if rt else '',spike=str(sp) if sp.exists() else '',seed=seed,elf=str(elf) if elf else '',tohost=hex(tohost))
 if (d/'status.txt').exists():rec['original_status']=read(d/'status.txt').strip()
 lp=next((p for p in [d/'rtl.log',d/'rtl/rtl.log',d/'dut.log'] if p.exists()),None)
 if lp:
  lt=read(lp);rec['rtl_deviations']=re.findall(r'\[CVA6_COV\]\[DEVIATION\].*',lt);rec['rtl_success']='*** SUCCESS ***' in lt
 # Directly parse preserved traces, retain every commit through first tohost.
 if rt and sp.exists():
  x,xb=parse(read(rt),tohost=tohost);y,yb=parse(read(sp),True,tohost);mm=next((dict(index=i,rtl=a,spike=z) for i,(a,z) in enumerate(zip(x,y)) if a!=z),None)
  if mm is None and len(x)!=len(y):mm=dict(index=min(len(x),len(y)),reason='length')
  rec.update(first_tohost=[xb,yb],first_mismatch=mm,commits=[len(x),len(y)])
  rec['status']='TRACE_EQUAL_GATE_NOT_RECHECKED' if x and mm is None and xb==yb==1 else 'TRACE_MISMATCH'
  if xb not in (None,1):rec['status']='RTL_FIRST_TOHOST_FAIL'
  elif yb not in (None,1):rec['status']='SPIKE_FIRST_TOHOST_FAIL'
  elif xb is None or yb is None:rec['status']='MISSING_TERMINATION'
  if mm and mm.get('rtl',[0,0,0])[2]==2:rec['cause_candidate']='DEBUG_MODE_FIRST_DIVERGENCE; DTM origin requires command/source evidence'
 else:rec['status']='MISSING_TRACE_EVIDENCE'
 for bn in target:hits[bn].append(len(runs))
 runs.append(rec)
(O/'run_evidence.json').write_text(json.dumps(runs,indent=2));(O/'inputs_sha256.json').write_text(json.dumps(inputs,indent=2));(O/'missing_bins.json').write_text(json.dumps(sorted(missing),indent=2))
print(json.dumps(dict(runs=len(runs),bins_with_any_run=len(hits),bins_without_run=len(missing-set(hits)),status=collections.Counter(x['status'] for x in runs)),indent=2))
for g in ['cg_f_ext_misc','cg_f_ext_arith','cg_f_ext_conv','cg_debug']:
 ids={i for bn in missing if bn.startswith(g+'.') for i in hits[bn]};print(g,len(ids));print('\n'.join(str(i)+' '+runs[i]['status']+' '+runs[i]['run'] for i in sorted(ids)[:25]))
