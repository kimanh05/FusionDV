import pathlib as P, json, re, hashlib, subprocess as S, os, datetime, csv, ast, importlib.util, shlex, time
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110'); OLD=R/'reports/spike_coverage_audit_20261101T094632Z'
O=R/'reports'/('strict_reaudit_'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ')); O.mkdir(); (O/'tool').mkdir()
(O/'tool/strict_reaudit.py').write_bytes(P.Path(__file__).read_bytes())
sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
inputs={}
def read(p):
 p=P.Path(p); inputs[str(p)]=sha(p); return p.read_text(errors='replace')
def js(p): return json.loads(read(p))
# Preserve the audited parser exactly; import only its function, never its top-level audit.
tree=ast.parse(read(OLD/'tool/coverage_evidence_audit.py')); fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse'); exec(compile(ast.Module(body=[fn],type_ignores=[]),'original_parse','exec'))
def diff(x,y):
 for i,(a,b) in enumerate(zip(x,y)):
  if a!=b:return dict(index=i,rtl=a,spike=b)
 if len(x)!=len(y):return dict(index=min(len(x),len(y)),reason='length',rtl_len=len(x),spike_len=len(y))
 return None
reg=[]
base='3 0x80000000 (0x00000013)\n'
for name,txt,expected in [('fail_then_pass',base+'3 0x80000004 (0x00003023) mem 0x80004000 0x3\n3 0x80000008 (0x00003023) mem 0x80004000 0x1',3),('zero_then_pass',base+'3 0x80000004 (0x00003023) mem 0x80004000 0x0\n3 0x80000008 (0x00003023) mem 0x80004000 0x1',0),('missing_boundary',base,None)]:
 assert parse(txt)[1]==expected; reg.append(dict(test=name,status='PASS'))
x,_=parse(base+'2 0x800 (0x00c0006f)\n'); y,_=parse(base); assert diff(x,y); reg.append(dict(test='debug_commit_rejected',status='PASS'))
assert diff([[0,19,3,{'x1':1}]],[[0,19,3,{'x1':2}]]);reg.append(dict(test='gpr_mismatch_rejected',status='PASS'))
(O/'negative_regressions.json').write_text(json.dumps(reg,indent=2))
old=js(OLD/'results.json'); bins=list(csv.DictReader(read(OLD/'bins.tsv').splitlines(),delimiter='\t')); universe={b['bin'] for b in bins}; validated={b['bin'] for b in bins if b['scoped_union']=='1'}; raw={b['bin'] for b in bins if b['raw']=='1'}
spec=importlib.util.spec_from_file_location('bridge',P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py'); bridge=importlib.util.module_from_spec(spec);spec.loader.exec_module(bridge)
legacy=js(R/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED/summary.json'); receipts={}
for src in legacy['source_reports']:
 for v in js(src['path'])['results']:receipts[str(P.Path(src['path']).parent/v['test'])]=v
env=os.environ.copy();env['OMP_NUM_THREADS']='1';env['LD_LIBRARY_PATH']=str(P.Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/lib')+':'+env.get('LD_LIBRARY_PATH','')
results=[]; print('OUTPUT',O,flush=True)
for n,row in enumerate(r for r in old if r['kind'] in ['A','E1'] and not r['scoped_pass']):
 d=P.Path(row['run']); kind=row['kind']; out=O/'replays'/('%02d_%s_%s'%(n,kind,d.name));out.mkdir(parents=True);(out/'logs/round1b').mkdir(parents=True)
 v=js(d/'comparison.json') if kind=='A' else receipts[str(d)]
 cmds=[list(c) for c in v['commands']] if kind=='A' else [shlex.split(v['spike_command']) if isinstance(v['spike_command'],str) else list(v['spike_command']),shlex.split(v['rtl_command']) if isinstance(v['rtl_command'],str) else list(v['rtl_command'])]
 elf=P.Path(v['elf']) if kind=='A' else d/(d.name+'.elf'); assert sha(elf)==row['elf_sha256'];inputs[str(elf)]=sha(elf)
 for cmd in cmds: assert str(elf) in cmd
 # Only harness change: suppress the unmatched host DTM external halt request.
 cmds[1]=[a for a in cmds[1] if not a.startswith('+debug_disable')]+['+debug_disable=1']
 orig_rt=d/('trace_rvfi_hart_00.dasm' if kind=='A' else 'rtl/trace_rvfi_hart_00.dasm');orig_sp=d/'spike.log'
 rt=read(orig_rt);sp=read(orig_sp);x,xb=parse(rt,tohost=int(row['tohost_addr'],16));y,yb=parse(sp,True,int(row['tohost_addr'],16));low=[a for a in x if a[0]<0x80000000]
 first=diff(x,y); idx=first.get('index',0) if first else 0
 original=dict(first_mismatch=first,first_rtl_low=next((i for i,a in enumerate(x) if a[0]<0x80000000),None),low_commits=len(low),rtl_context=x[max(0,idx-2):idx+4],spike_context=y[max(0,idx-2):idx+4],first_tohost=[xb,yb])
 (out/'original_context.json').write_text(json.dumps(original,indent=2))
 for src in d.glob('*.S'): (out/'source.S').write_text(read(src))
 S.run(['riscv64-unknown-elf-objdump','-d',str(elf)],stdout=(out/'elf.disasm').open('w'),check=True)
 rc=[];dur=[]
 for cmd,name in zip(cmds,['spike.log','rtl.log']):
  inputs[cmd[0]]=sha(cmd[0]);start=time.monotonic()
  with (out/name).open('w') as f:
   try:code=S.run(cmd,cwd=out,env=env,stdout=f,stderr=S.STDOUT,timeout=45).returncode
   except S.TimeoutExpired:code=124
  rc.append(code);dur.append(time.monotonic()-start)
 rr=out/'trace_rvfi_hart_00.dasm';x,xb=parse(rr.read_text() if rr.exists() else '',tohost=int(row['tohost_addr'],16)); y,yb=parse((out/'spike.log').read_text(),True,int(row['tohost_addr'],16));log=(out/'rtl.log').read_text();cov=out/'logs/round1b/coverage_smoke.dat'
 cb=bridge.read_covergroups(cov) if cov.exists() else {};hits={k for k,vv in cb.items() if vv>0}
 checks=dict(same_elf_sha=sha(elf)==row['elf_sha256'],both_exit0=rc==[0,0],first_tohost_pass=xb==yb==1,ordered_equal=bool(x) and x==y,rtl_success='*** SUCCESS *** (tohost = 0)' in log,zero_monitors=bool(re.search(r'\[CVA6_COV\]\[DEVIATION\] summary.*: 0 event\(s\)',log)) and '[CVA6_COV][DEVIATION] DEV_' not in log,native_universe=set(cb)==universe)
 passed=all(checks.values()); gained=hits-validated if passed else set()
 if passed:validated|=hits
 result=dict(kind=kind,original_run=str(d),run=str(out),elf=str(elf),elf_sha256=sha(elf),commands=cmds,return_codes=rc,durations_sec=dur,checks=checks,scoped_pass=passed,first_tohost=[xb,yb],rtl_commits=len(x),spike_commits=len(y),low_commits=sum(a[0]<0x80000000 for a in x),first_mismatch=diff(x,y),original=original,native_hits=len(hits),new_unique_bins=len(gained),full_accepted=False)
 (out/'result.json').write_text(json.dumps(result,indent=2));result['output_sha256']={str(p.relative_to(out)):sha(p) for p in out.rglob('*') if p.is_file()};results.append(result)
 (O/'results.json').write_text(json.dumps(results,indent=2)); print(n,kind,d.name,'PASS' if passed else 'REJECT',rc,'bins',len(validated),flush=True)
summary=dict(raw_observed_snapshot=1516,denominator=2275,strict_before=750,strict_after=len(validated),strict_in_raw=len(validated&raw),strict_outside_raw=len(validated-raw),new_unique=len(validated)-750,full_accepted=0,counts={k:dict(replayed=sum(r['kind']==k for r in results),passed=sum(r['kind']==k and r['scoped_pass'] for r in results)) for k in ['A','E1']},input_unchanged=all(sha(p)==h for p,h in inputs.items()))
assert summary['input_unchanged'];(O/'summary.json').write_text(json.dumps(summary,indent=2));(O/'inputs_sha256.json').write_text(json.dumps(inputs,indent=2))
with (O/'bins.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['bin','raw_snapshot','strict_before','strict_after']);w.writerows([b['bin'],b['raw'],b['scoped_union'],int(b['bin'] in validated)] for b in bins)
with (O/'runs.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['kind','original_run','replay','pass','failed_checks','first_mismatch']);w.writerows([r['kind'],r['original_run'],r['run'],r['scoped_pass'],','.join(k for k,v in r['checks'].items() if not v),json.dumps(r['first_mismatch'])] for r in results)
print(json.dumps(summary,indent=2),flush=True)
