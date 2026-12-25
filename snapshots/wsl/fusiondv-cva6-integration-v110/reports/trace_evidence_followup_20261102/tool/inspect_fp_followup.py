import pathlib as P,json,subprocess as S,re,ast,fractions
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/trace_evidence_followup_20261102';a=json.loads((O/'replay_results.json').read_text());tree=ast.parse((R/'reports/spike_coverage_audit_20261101T094632Z/tool/coverage_evidence_audit.py').read_text());fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse');exec(compile(ast.Module(body=[fn],type_ignores=[]),'parser','exec'))
out=[]
for r in a:
 d=P.Path(r['run']);idx=r['first_mismatch']['index'];pc=r['first_mismatch']['rtl'][0];op=r['first_mismatch']['rtl'][1];dis=S.run(['riscv64-unknown-elf-objdump','-d',r['elf']],capture_output=True,text=True,check=True).stdout;(d/'elf.disasm').write_text(dis)
 line=next(x for x in dis.splitlines() if re.match(r'\s*'+format(pc,'x')+':',x));operands={};contexts={}
 for name,path,sp in [('rtl',d/'trace_rvfi_hart_00.dasm',False),('spike',d/'spike.log',True)]:
  trace,_=parse(path.read_text(),sp,int(r['tohost'],16));state={}
  for row in trace[:idx]:state.update(row[3])
  operands[name]={f'f{n}':hex(state[f'f{n}']) if f'f{n}' in state else 'unwritten' for n in [(op>>15)&31,(op>>20)&31]};contexts[name]=trace[max(0,idx-6):idx+3]
 item=dict(seed=r['seed'],pc=hex(pc),opcode=hex(op),disassembly=line,rm=(op>>12)&7,source_registers=operands,contexts=contexts,first_mismatch_hex={k:{z:hex(v) for z,v in r['first_mismatch'][k][3].items()} for k in ['rtl','spike']})
 # Track explicit CSR writes before first mismatch; frm reset remains a source assumption.
 tr,_=parse((d/'trace_rvfi_hart_00.dasm').read_text(),tohost=int(r['tohost'],16));item['frm_fcsr_access_before_mismatch']=[dict(index=i,pc=hex(z[0]),opcode=hex(z[1])) for i,z in enumerate(tr[:idx]) if z[1]&127==115 and (z[1]>>20)&4095 in (2,3) and (z[1]>>12)&7]
 item['explicit_frm_writes']=[dict(pc=hex(z[0]),value=(z[1]>>15)&31) for z in tr[:idx] if z[1]&127==115 and (z[1]>>20)&4095==2 and (z[1]>>12)&7==5]
 if r['seed']==2026105131:
  def frac(bits):
   exp=(bits>>52)&2047;sig=(bits&((1<<52)-1))+(1<<52 if exp else 0);e=(exp-1023 if exp else -1022)-52;return fractions.Fraction(sig)*(fractions.Fraction(2)**e)
  src=int(operands['rtl']['f12'],16);lo=r['first_mismatch']['rtl'][3]['f1'];hi=r['first_mismatch']['spike'][3]['f1'];value=frac(src);mid=(frac(lo)+frac(hi))/2
  item['exact_rational_check']=dict(adjacent=hi==lo+1,bracket=frac(lo)**2<value<frac(hi)**2,above_midpoint_squared=value>mid**2,nearest_result=hex(hi if value>mid**2 else lo),qualification='Explicit frm=4 (RMM), non-tie above midpoint: expected upper result; independent rational check, not RTL root-cause localization')
 else:item['nanbox_check']=dict(input_upper32=hex(int(next(iter(operands['rtl'].values())),16)>>32),valid_nanbox=False,expected_fsqrt_s='0xffffffff7fc00000',observed='0xffffffff00000000',classification='confirmed trace mismatch; canonical NaN expectation from D/F spec; RTL root cause not localized')
 out.append(item)
(O/'fp_first_mismatch_analysis.json').write_text(json.dumps(out,indent=2));print(json.dumps(out,indent=2))
