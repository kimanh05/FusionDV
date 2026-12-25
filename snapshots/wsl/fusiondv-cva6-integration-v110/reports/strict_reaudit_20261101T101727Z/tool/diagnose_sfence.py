import pathlib as P,subprocess as S,json,ast,re,hashlib
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/strict_reaudit_20261101T101727Z';OLD=R/'reports/spike_coverage_audit_20261101T094632Z';r=next(x for x in json.loads((OLD/'results.json').read_text()) if x['kind']=='E1' and P.Path(x['run']).name=='fl_vm_001_sfence_mapping');d=P.Path(r['run']);elf=d/(d.name+'.elf')
tree=ast.parse((OLD/'tool/coverage_evidence_audit.py').read_text());fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse');exec(compile(ast.Module(body=[fn],type_ignores=[]),'parser','exec'))
nm=S.run(['riscv64-unknown-elf-nm','-n',str(elf)],capture_output=True,text=True,check=True).stdout;(O/'sfence_symbols.txt').write_text(nm)
x,_=parse((d/'rtl/trace_rvfi_hart_00.dasm').read_text());y,_=parse((d/'spike.log').read_text(),True);items=[]
for line in nm.splitlines():
 a=line.split()
 if len(a)!=3 or not re.fullmatch(r'(old|before_fence|new)_[0-3]',a[2]):continue
 pc=int(a[0],16);rtl=[z for z in x if z[0]==pc];spike=[z for z in y if z[0]==pc];expected=0x1122334455667788 if a[2].startswith('old_') else 0x6677889911223344 if a[2].startswith('new_') else None
 items.append(dict(label=a[2],pc=hex(pc),rtl=rtl,spike=spike,expected=None if expected is None else hex(expected),expected_both=all(z[3].get('x7')==expected for z in rtl+spike) and bool(rtl) and bool(spike) if expected is not None else None))
sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
result=dict(original_run=str(d),elf_sha256=sha(elf),traces_sha256={str(p):sha(p) for p in [d/'rtl/trace_rvfi_hart_00.dasm',d/'spike.log']},loads=items,all_post_fence_new_loads_expected=all(z['expected_both'] for z in items if z['label'].startswith('new_')),strict_status='REJECT; diagnostic does not remove pre-fence divergence or promote coverage')
(O/'sfence_diagnostic.json').write_text(json.dumps(result,indent=2));(O/'tool/diagnose_sfence.py').write_bytes(P.Path(__file__).read_bytes());print(json.dumps(result,indent=2))
