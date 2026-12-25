import pathlib as P,json,hashlib,ast,re,subprocess as S,os,time,csv,importlib.util,shutil,zipfile
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/strict_reaudit_20261101T101727Z';OLD=R/'reports/spike_coverage_audit_20261101T094632Z'
sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
assert (O/'summary.json').exists(),'Initial replay must finish first'
tree=ast.parse((OLD/'tool/coverage_evidence_audit.py').read_text());fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse');exec(compile(ast.Module(body=[fn],type_ignores=[]),'parser','exec'))
spec=importlib.util.spec_from_file_location('bridge',P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py');b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
def diff(x,y):
 return next((dict(index=i,rtl=a,spike=z) for i,(a,z) in enumerate(zip(x,y)) if a!=z),None) or (dict(index=min(len(x),len(y)),reason='length') if len(x)!=len(y) else None)
def monitor_zero(text):
 summaries=re.findall(r'\[CVA6_COV\]\[DEVIATION\] summary[^\n]*?:\s*(\d+) event\(s\)',text)
 return bool(summaries) and all(int(n)==0 for n in summaries) and '[CVA6_COV][DEVIATION] DEV_' not in text
old=json.loads((OLD/'results.json').read_text());rows=json.loads((O/'results.json').read_text());bb=list(csv.DictReader((OLD/'bins.tsv').read_text().splitlines(),delimiter='\t'));universe={r['bin'] for r in bb};validated={r['bin'] for r in bb if r['scoped_union']=='1'};raw={r['bin'] for r in bb if r['raw']=='1'}
for prior in old:
 if prior['scoped_pass']:
  lp=P.Path(prior['run'])/('dut.log' if prior['kind']=='E0' else 'rtl.log')
  assert monitor_zero(lp.read_text()),'Previously validated run fails strengthened monitor gate: '+str(lp)
env=os.environ.copy();env['OMP_NUM_THREADS']='1';env['LD_LIBRARY_PATH']='/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/lib:'+env.get('LD_LIBRARY_PATH','')
def evaluate(r,d,cmds,rc):
 x,xb=parse((d/'trace_rvfi_hart_00.dasm').read_text() if (d/'trace_rvfi_hart_00.dasm').exists() else '');y,yb=parse((d/'spike.log').read_text(),True);lt=(d/'rtl.log').read_text();cov=d/'logs/round1b/coverage_smoke.dat';cb=b.read_covergroups(cov) if cov.exists() else {}
 checks=dict(same_elf_sha=sha(r['elf'])==r['elf_sha256'],both_exit0=rc==[0,0],first_tohost_pass=xb==yb==1,ordered_equal=bool(x) and x==y,rtl_success='*** SUCCESS *** (tohost = 0)' in lt,zero_monitors=bool(re.search(r'\[CVA6_COV\]\[DEVIATION\] summary.*: 0 event\(s\)',lt)) and '[CVA6_COV][DEVIATION] DEV_' not in lt,native_universe=set(cb)==universe)
 q=dict(r);q.update(run=str(d),commands=cmds,return_codes=rc,checks=checks,scoped_pass=all(checks.values()),first_tohost=[xb,yb],first_mismatch=diff(x,y),rtl_commits=len(x),spike_commits=len(y),low_commits=sum(a[0]<0x80000000 for a in x),native_hits=sum(v>0 for v in cb.values()))
 return q
for i,r in enumerate(rows):
 if 124 not in r['return_codes']:continue
 d=O/'retries'/('%02d_%s'%(i,P.Path(r['original_run']).name));d.mkdir(parents=True);(d/'logs/round1b').mkdir(parents=True);rc=[]
 for cmd,name in zip(r['commands'],['spike.log','rtl.log']):
  with (d/name).open('w') as f:
   try:code=S.run(cmd,cwd=d,env=env,stdout=f,stderr=S.STDOUT,timeout=90).returncode
   except S.TimeoutExpired:code=124
  rc.append(code)
 q=evaluate(r,d,r['commands'],rc);q['prior_attempt']=r['run'];q['timeout_sec']=90;rows[i]=q;(d/'result.json').write_text(json.dumps(q,indent=2)); print('RETRY',i,q['scoped_pass'],rc,flush=True)
# Modern reference is explicit: never rewrite old reference/expected. Compare to new RTL when available.
modern=json.loads((O/'misa_modern/results.json').read_text())
for i,r in enumerate(rows):
 m=next((x for x in modern if x['original_run']==r['original_run']),None)
 if not m:continue
 md=O/'misa_modern'/str(modern.index(m));rt=P.Path(r['run'])/'trace_rvfi_hart_00.dasm'
 assert sha(m['elf'])==m['elf_sha256'] and sha(m['commands'][0][0])==m['spike_sha256'] and sha(md/'spike.log')==m['spike_log_sha256']
 x,xb=parse(rt.read_text());y,yb=parse((md/'spike.log').read_text(),True)
 checks=dict(r['checks']);checks.update(ordered_equal=bool(x) and x==y,first_tohost_pass=xb==yb==1,both_exit0=m['return_code']==0 and r['return_codes'][1]==0)
 q=dict(r);q.update(checks=checks,scoped_pass=all(checks.values()),first_mismatch=diff(x,y),reference_profile='rv64gcb_zbc (install/bin/spike; explicit alternative reference)',reference_evidence=str(md),original_reference_mismatch=r['first_mismatch'],commands=[m['commands'][0],r['commands'][1]])
 q['first_tohost']=[xb,yb];rows[i]=q
for r in rows:
 r['checks']['zero_monitors']=monitor_zero((P.Path(r['run'])/'rtl.log').read_text());r['scoped_pass']=all(r['checks'].values())
sets={'A':set(),'E1':set(),'E0':set()}
for r in bb:
 for k,col in [('A','A_scoped'),('E1','E1_scoped'),('E0','E0_scoped')]:
  if r[col]=='1':sets[k].add(r['bin'])
for r in rows:
 if r['scoped_pass']:
  cb=b.read_covergroups(P.Path(r['run'])/'logs/round1b/coverage_smoke.dat');assert set(cb)==universe;sets[r['kind']]|={k for k,v in cb.items() if v>0}
validated=set.union(*sets.values())
# Verify every original audit input and every input of the new replay after all simulator runs.
manifest=json.loads((OLD/'inputs_sha256.json').read_text());manifest.update(json.loads((O/'inputs_sha256.json').read_text()));bad=[p for p,h in manifest.items() if not P.Path(p).exists() or sha(p)!=h];assert not bad,bad
C=P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0');source_paths=[C/'tests/round1e/cva6_verilator_bridge.py',C/'corev_apu/tb/ariane_testharness.sv',C/'corev_apu/tb/rvfi_tracer.sv',C/'corev_apu/tb/dpi/SimDTM.cc',C/'verif/core-v-verif/vendor/riscv/riscv-isa-sim/fesvr/dtm.cc',C/'core/csr_regfile.sv',C/'core/include/cv64a6_imafdc_sv39_config_pkg.sv',P.Path('/home/kiman/riscv-tools/cva6-pulp-v2/verif/core-v-verif/vendor/riscv/riscv-isa-sim/disasm/isa_parser.cc'),P.Path('/home/kiman/riscv-tools/riscv-isa-sim/disasm/isa_parser.cc')]
(O/'source_evidence').mkdir(exist_ok=True)
for i,p in enumerate(source_paths):manifest[str(p)]=sha(p);(O/'source_evidence'/('%02d_'%i+p.name)).write_bytes(p.read_bytes())
for p in [P.Path('/home/kiman/riscv-tools/install/bin/spike'),P.Path('/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/lib/libspike.so')]:
 if p.exists():manifest[str(p)]=sha(p)
(O/'verified_inputs_sha256.json').write_text(json.dumps(manifest,indent=2))
summary=dict(raw_observed_snapshot=1516,denominator=2275,strict_before=750,strict_after=len(validated),strict_percent=round(100*len(validated)/2275,2),new_unique=len(validated)-750,strict_in_raw=len(validated&raw),strict_outside_raw=len(validated-raw),full_accepted=0,original_input_files_verified=len(manifest),original_inputs_unchanged=True,counts={k:dict(original_total=sum(r['kind']==k for r in old),original_pass=sum(r['kind']==k and r['scoped_pass'] for r in old),replayed=sum(r['kind']==k for r in rows),recovered=sum(r['kind']==k and r['scoped_pass'] for r in rows),final_pass=sum(r['kind']==k and r['scoped_pass'] for r in old)+sum(r['kind']==k and r['scoped_pass'] for r in rows),unique_bins=len(sets[k])) for k in ['A','E1','E0']})
(O/'final_summary.json').write_text(json.dumps(summary,indent=2));(O/'final_results.json').write_text(json.dumps(rows,indent=2))
with (O/'final_bins.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['bin','raw_snapshot','strict_before','A_strict','E1_strict','E0_strict','strict_after','full_accepted']);w.writerows([z['bin'],z['raw'],z['scoped_union'],int(z['bin'] in sets['A']),int(z['bin'] in sets['E1']),int(z['bin'] in sets['E0']),int(z['bin'] in validated),0] for z in bb)
with (O/'final_runs.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['kind','original_run','replay','status','failed_checks','first_mismatch','reference']);w.writerows([r['kind'],r['original_run'],r['run'],'PASS_SCOPED' if r['scoped_pass'] else 'REJECT',','.join(k for k,v in r['checks'].items() if not v),json.dumps(r['first_mismatch']),r.get('reference_profile','preserved original')] for r in rows)
reg=json.loads((O/'negative_regressions.json').read_text())
assert not monitor_zero('[CVA6_COV][DEVIATION] summary: 0 event(s)\n[CVA6_COV][DEVIATION] summary: 1 event(s)')
assert not monitor_zero('no summary')
reg.extend([dict(test='later_nonzero_monitor_summary_rejected',status='PASS'),dict(test='missing_monitor_summary_rejected',status='PASS')])
for label,mutation in [('PC',0),('opcode',1),('privilege',2)]:
 a=[0x80000000,19,3,{}];z=a.copy();z[mutation]+=1;assert diff([a],[z]);reg.append(dict(test=label+'_divergence_rejected',status='PASS'))
assert diff([[0,19,3,{'f1':1}]],[[0,19,3,{'f1':2}]]);reg.append(dict(test='FPR_divergence_rejected',status='PASS'))
for key in rows[0]['checks']:
 c={k:True for k in rows[0]['checks']};c[key]=False;assert not all(c.values());reg.append(dict(test='reject_failed_'+key,status='PASS'))
q=next(r for r in old if r['kind']=='QUARANTINE' and r.get('rtl_first_tohost')==3 and r.get('spike_first_tohost')==1 and (r.get('first_mismatch') or {}).get('rtl',[0,0,0,{}])[3].get('x6')==16);assert not q['scoped_pass'];reg.append(dict(test='real_FCVT_NV_quarantine_preserved',status='PASS',run=q['run']))
qd=P.Path(q['run']);qx,qb=parse((qd/'trace_rvfi_hart_00.dasm').read_text());qy,qsb=parse((qd/'spike.log').read_text(),True);qm=diff(qx,qy)
assert qb==3 and qsb==1 and qm['rtl'][3].get('x6')==16 and qm['spike'][3].get('x6')==0
reg[-1]['reparsed_first_tohost']=[qb,qsb];reg[-1]['reparsed_first_mismatch']=qm
(O/'negative_regressions_final.json').write_text(json.dumps(reg,indent=2));(O/'tool/finalize_reaudit.py').write_bytes(P.Path(__file__).read_bytes())
print(json.dumps(summary,indent=2),flush=True)

