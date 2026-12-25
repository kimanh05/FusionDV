import pathlib as P,json,subprocess as S,os,hashlib,ast,re
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110'); O=R/'reports/strict_reaudit_20261101T101727Z'; OLD=R/'reports/spike_coverage_audit_20261101T094632Z'
tree=ast.parse((OLD/'tool/coverage_evidence_audit.py').read_text());fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse');exec(compile(ast.Module(body=[fn],type_ignores=[]),'parser','exec'))
sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
env=os.environ.copy();env['LD_LIBRARY_PATH']='/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/lib:'+env.get('LD_LIBRARY_PATH','')
spike='/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/bin/spike';results=[]
for i,r in enumerate(x for x in json.loads((OLD/'results.json').read_text()) if x['kind']=='E1' and P.Path(x['run']).name=='csr_000_csrrw'):
 d=P.Path(r['run']);elf=d/(d.name+'.elf');assert sha(elf)==r['elf_sha256'];out=O/'misa_profiles'/str(i);out.mkdir(parents=True)
 cmd=[spike,'-l','--log-commits','--isa=rv64gcb_zbc',str(elf)]
 with (out/'spike.log').open('w') as f:
  try:rc=S.run(cmd,env=env,cwd=out,stdout=f,stderr=S.STDOUT,timeout=30).returncode
  except S.TimeoutExpired:rc=124
 x,xb=parse((d/'rtl/trace_rvfi_hart_00.dasm').read_text());y,yb=parse((out/'spike.log').read_text(),True)
 result=dict(original_run=str(d),commands=[cmd],elf=str(elf),elf_sha256=sha(elf),spike_sha256=sha(spike),spike_log_sha256=sha(out/'spike.log'),rtl_trace_sha256=sha(d/'rtl/trace_rvfi_hart_00.dasm'),return_code=rc,ordered_equal=bool(x) and x==y,first_tohost=[xb,yb],misa_rtl=[a for a in x if a[1]==0x30102ff3],misa_spike=[a for a in y if a[1]==0x30102ff3],scope='Explicit new B+Zbc profile, justified by CVA6 RVB=1 and CSR IsaCode bit1. Original logs unchanged. No full ISA-profile signoff.')
 (out/'result.json').write_text(json.dumps(result,indent=2));results.append(result);print(i,rc,result['ordered_equal'],result['misa_spike'],flush=True)
(O/'misa_profiles/results.json').write_text(json.dumps(results,indent=2));(O/'tool/misa_probe.py').write_bytes(P.Path(__file__).read_bytes())
