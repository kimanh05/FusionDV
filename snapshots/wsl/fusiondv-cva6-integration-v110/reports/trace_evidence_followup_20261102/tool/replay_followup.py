import pathlib as P,json,ast,subprocess as S,os,hashlib,re,importlib.util,time
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/trace_evidence_followup_20261102'
tree=ast.parse((R/'reports/spike_coverage_audit_20261101T094632Z/tool/coverage_evidence_audit.py').read_text());fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse');exec(compile(ast.Module(body=[fn],type_ignores=[]),'parser','exec'))
spec=importlib.util.spec_from_file_location('bridge',P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py'));b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
env=os.environ.copy();env['OMP_NUM_THREADS']='1';env['LD_LIBRARY_PATH']='/home/kiman/riscv-tools/install/lib:/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/lib:'+env.get('LD_LIBRARY_PATH','')
out=[]
for seed in [2026105131,2026105132,2026105133]:
 d=R/f'experiments/e0_fresh_20261028/E0_expand_1000x3_v1/riscv_floating_point_arithmetic_test/seed_{seed}';elf=next(d.glob('generated/asm_test/*.o'));expected=(d/'elf.sha256').read_text().split()[0];assert sha(elf)==expected
 nm=S.run(['riscv64-unknown-elf-nm',str(elf)],capture_output=True,text=True,check=True).stdout;tohost=int(re.search(r'^([0-9a-f]+)\s+\w\s+tohost$',nm,re.M)[1],16)
 dest=O/f'replays/fp_seed_{seed}';dest.mkdir(parents=True,exist_ok=False);(dest/'logs/round1b').mkdir(parents=True)
 cmds=[['/home/kiman/riscv-tools/install/bin/spike','-l','--log-commits','--isa=rv64gcb_zbc',str(elf)],['/home/kiman/riscv-tools/cva6-pulp-v1.0.0/work-ver-cov/Variane_testharness','--max-cycles=200000',str(elf),f'+tohost_addr={tohost:x}','+debug_disable=1']];rc=[]
 for cmd,name in zip(cmds,['spike.log','rtl.log']):
  with (dest/name).open('w') as f:
   try:code=S.run(cmd,cwd=dest,env=env,stdout=f,stderr=S.STDOUT,timeout=60).returncode
   except S.TimeoutExpired:code=124
  rc.append(code)
 rt=dest/'trace_rvfi_hart_00.dasm';x,xb=parse(rt.read_text() if rt.exists() else '',tohost=tohost);y,yb=parse((dest/'spike.log').read_text(),True,tohost);lt=(dest/'rtl.log').read_text();cov=dest/'logs/round1b/coverage_smoke.dat';bins=b.read_covergroups(cov) if cov.exists() else {};summaries=re.findall(r'\[CVA6_COV\]\[DEVIATION\] summary[^\n]*?:\s*(\d+) event\(s\)',lt)
 checks=dict(same_elf=sha(elf)==expected,exit0=rc==[0,0],first_tohost=xb==yb==1,ordered=bool(x) and x==y,rtl_success='*** SUCCESS ***' in lt,zero_monitors=bool(summaries) and all(int(n)==0 for n in summaries) and '[CVA6_COV][DEVIATION] DEV_' not in lt,universe=len(bins)==2275)
 mm=next((dict(index=i,rtl=a,spike=z) for i,(a,z) in enumerate(zip(x,y)) if a!=z),None)
 if mm is None and len(x)!=len(y):mm=dict(index=min(len(x),len(y)),reason='length')
 record=dict(seed=seed,original_run=str(d),elf=str(elf),elf_sha256=expected,tohost=hex(tohost),commands=cmds,return_codes=rc,checks=checks,pass_scoped=all(checks.values()),first_tohost=[xb,yb],commits=[len(x),len(y)],first_mismatch=mm,deviations=re.findall(r'\[CVA6_COV\]\[DEVIATION\].*',lt),native_hits=sorted(k for k,v in bins.items() if v>0),sha256={str(p):sha(p) for p in [elf,*[P.Path(c[0]) for c in cmds],*dest.rglob('*')] if p.is_file()},run=str(dest))
 (dest/'result.json').write_text(json.dumps(record,indent=2));out.append(record);(O/'replay_results.json').write_text(json.dumps(out,indent=2));print(seed,checks,mm,flush=True)
