"""Evidence-only, explicitly scoped CVA6 semantic audit. Run under WSL Python 3."""
import pathlib as P, json, hashlib, re, ast, subprocess as S, csv, copy, datetime, importlib.util
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110')
OLD=R/'reports/strict_reaudit_20261101T101727Z'
MASK=(1<<64)-1
IDS=['34_E1_fl_trap_000_scratch_misaligned','36_E1_fl_trap_000_scratch_misaligned','43_E1_fl_vm_001_sfence_mapping']
ELF_ALLOWLIST=dict(zip(IDS,['d497bedefd5df2467c40b8c3a253b9f584a4938e412ca80780765db0b3070819','b0ab672c85701e1d0cb24ef0122392696424327a5b99e0de6b538f04f1c37e74','1146b21b7237156f808623d758b401cd03cec1b20c32288d9dd84d8829618f3b']))
def sha(p): return hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
def dump(p,x): P.Path(p).write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n')
def sx(v,n): return (v&((1<<(n-1))-1))-(v&(1<<(n-1)))
def require(ok,msg):
 if not ok: raise ValueError(msg)
tree=ast.parse((R/'reports/spike_coverage_audit_20261101T094632Z/tool/coverage_evidence_audit.py').read_text())
fn=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='parse')
exec(compile(ast.Module(body=[fn],type_ignores=[]),'audited_parse','exec'))
def parse_mem(txt,iss=False):
 rows,end=parse(txt,iss); mem=[]; started=False
 for line in txt.splitlines():
  if iss: line=re.sub(r'^core\s+0:\s+','',line)
  m=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
  if not m: continue
  if not started:
   if int(m[2],16)!=0x80000000: continue
   started=True
  z=re.search(r'\bmem\s+0x([0-9a-f]+)(?:\s+0x([0-9a-f]+))?',line)
  mem.append(None if not z else [int(z[1],16),None if z[2] is None else int(z[2],16)])
  if len(mem)==len(rows): break
 require(len(mem)==len(rows),'memory parser alignment')
 return rows,end,mem
def instructions(dis):
 return {int(m[1],16):int(m[2],16) for m in re.finditer(r'^\s*([0-9a-f]+):\s+([0-9a-f]{8})\s',dis,re.M)}
def symbols(elf):
 text=S.run(['riscv64-unknown-elf-nm','-n',str(elf)],capture_output=True,text=True,check=True).stdout
 return {m[3]:int(m[1],16) for m in re.finditer(r'^([0-9a-f]+)\s+(\w)\s+(\S+)$',text,re.M)},text
def cycle_check(rows,cycles=None):
 sites=[(0x80000068,0xb00022f3,'x5'),(0x800000ac,0xb0002373,'x6')]; out=[]
 for pc,op,reg in sites:
  found=[(i,r) for i,r in enumerate(rows) if r[0]==pc]
  require(len(found)==1,'counter site count')
  i,r=found[0];require(r[1:3]==[op,3] and set(r[3])=={reg},'counter opcode/privilege/write')
  out.append((i,r[3][reg]))
 i,a=out[0];j,b=out[1];delta=(b-a)&MASK
 require(j-i==17 and all(r[1]==19 and r[2]==3 and not r[3] for r in rows[i+1:j]),'counter sample window')
 require(17<=delta<=200000,'counter modular forward delta outside bounded run')
 require(a<b,'test unsigned bgeu must not take fail, including wrap case')
 # Every user instruction is inspected; unsupported counter writes/inhibit/filter are rejected.
 for r in rows:
  op=r[1]; csr=op>>20
  if op&127==0x73 and (op>>12)&7 and csr in [0x320,0xb00,0xb80,0x321,0x322]:
   require(r[0] in [s[0] for s in sites] and (op>>15)&31==0 and (op>>12)&7==2,'unexpected counter control/write')
 if cycles is not None:
  c=[]
  for pc,op,reg in sites:
   hits=[int(m[1]) for m in re.finditer(r'^\s*(\d+)\s+0x'+format(pc,'x')+r'\s+M\s+\(0x'+format(op,'08x')+r'\)',cycles,re.M)]
   require(len(hits)==1,'independent cycle sample missing');c+=hits
  require(delta==c[1]-c[0],'counter delta disagrees with independent RTL cycle tracer')
 return dict(first=a,second=b,delta_mod64=delta,indexes=[i,j],width=64)
def scratch(x,y,mx,my,cycles):
 require(len(x)==len(y) and mx==my,'scratch length/memory mismatch')
 a=cycle_check(x,cycles);b=cycle_check(y)
 require(b['delta_mod64']==17,'Spike instruction counter delta')
 permitted={0x80000068:'x5',0x800000ac:'x6'}
 for u,v in zip(x,y):
  require(u[:3]==v[:3],'unexpected PC/opcode/privilege')
  if u[0] in permitted:
   require(set(u[3])==set(v[3])=={permitted[u[0]]},'counter write set')
  else: require(u==v,'unexpected GPR/FPR mismatch at '+hex(u[0]))
 # The only live uses before overwrite are the unsigned branch at b0.
 # The exact norvc code fixes 16 NOPs, two reads, bgeu, then overwrite x5 by minstret.
 for rows in [x,y]:
  i=a['indexes'][1]
  require(rows[i+1][:3]==[0x800000b0,0x1a62f063,3] and not rows[i+1][3],'counter branch')
  require(rows[i+2][0:2]==[0x800000b4,0xb02022f3],'counter overwrite')
  require(rows[i+19][0:2]==[0x800000f8,0xb0202373],'second counter overwrite')
 return dict(rtl=a,spike=b,dependency='x5/x6 used only by verified bgeu, then both overwritten by exact-compared minstret; no GPR wildcard')
def vm_oracle(rows,mem,code,sym):
 """Small fail-closed RV64 interpreter for this one ELF; no generic load waiver."""
 reg=[None]*32;reg[0]=0;csr={0x300:0,0x180:0};memory={};pc=0x80000000;history=set();fences=[];loads=[];stores=[]
 a,b=sym['vm_page_a'],sym['vm_page_b'];root,l1,l0=[sym[n] for n in ['vm_root','vm_l1','vm_l0']]
 before={sym['before_fence_'+str(n)] for n in range(4)}
 old={sym['old_'+str(n)] for n in range(4)};new={sym['new_'+str(n)] for n in range(4)}
 def get(n): require(reg[n] is not None,'undefined register x'+str(n));return reg[n]
 def pte():
  satp=csr[0x180];require(satp>>60==8 and (satp>>44)&65535==0x1234 and (satp&((1<<44)-1))<<12==root,'satp mode/asid/root')
  require(memory.get(root+8)==((l1>>12)<<10)|1,'root PTE')
  require(memory.get(l1)==((l0>>12)<<10)|1,'l1 PTE')
  leaf=memory.get(l0,0);require(leaf&1023==199 and not leaf&32,'leaf V/R/W/A/D and non-global')
  page=(leaf>>10)<<12;require(page in [a,b],'unexpected leaf physical page');return page
 for idx,(row,mm) in enumerate(zip(rows,mem)):
  p,op,mode,writes=row;require(p==pc and code.get(p)==op and mode==3,'VM flow/opcode/privilege at '+hex(p))
  oc=op&127;rd=(op>>7)&31;f=(op>>12)&7;rs=(op>>15)&31;rt=(op>>20)&31;imm=sx(op>>20,12)
  val=None;dest=None;nxt=p+4;expected_mem=None
  if oc==0x37: val=sx(op&0xfffff000,32);dest=rd
  elif oc==0x17: val=p+sx(op&0xfffff000,32);dest=rd
  elif oc in [0x13,0x1b]:
   q=get(rs)
   if f==0: val=q+imm
   elif f==1 and oc==0x13: val=q<<((op>>20)&63)
   elif f==5 and oc==0x13 and op>>26==0: val=q>>((op>>20)&63)
   elif f==6 and oc==0x13: val=q| (imm&MASK)
   elif f==7 and oc==0x13: val=q& (imm&MASK)
   else: raise ValueError('unsupported immediate opcode')
   if oc==0x1b:val=sx(val&0xffffffff,32)
   dest=rd
  elif oc==0x33 and f==6 and op>>25==0:val=get(rs)|get(rt);dest=rd
  elif oc==0x63:
   q,t=get(rs),get(rt);off=sx(((op>>31)<<12)|(((op>>7)&1)<<11)|(((op>>25)&63)<<5)|(((op>>8)&15)<<1),13)
   require(f in [0,1],'unsupported branch');take=(q==t) if f==0 else (q!=t)
   if take:nxt=p+off
  elif oc==0x6f:
   off=sx(((op>>31)<<20)|(((op>>12)&255)<<12)|(((op>>20)&1)<<11)|(((op>>21)&1023)<<1),21);val=p+4;dest=rd;nxt=p+off
  elif oc==0x73:
   if op&0xfe007fff==0x12000073:
    va=0 if rs==0 else get(rs);asid=0 if rt==0 else get(rt)
    require(rs==0 or va==0x40000000,'fence VA');require(rt==0 or asid==0x1234,'fence ASID')
    if csr[0x180]>>60==8:history={pte()}
    else:history=set()
    fences.append(dict(pc=hex(p),opcode=hex(op),va_register=rs,asid_register=rt,va=va,asid=asid))
   else:
    c=op>>20;require(c in [0x304,0x302,0x300,0x180,0x3a0,0x3b0,0x305] and f in [1,2,3],'unsupported CSR')
    q=get(rs);prev=csr.get(c,0)
    if rd: require(c==0x180,'unexpected CSR read');val=prev;dest=rd
    if f==1:csr[c]=q
    elif rs:csr[c]=(prev|q) if f==2 else (prev&~q)
  elif oc==0x0f:require(op==0x0330000f,'unexpected memory fence')
  elif oc in [3,0x23]:
   require(f==3,'only LD/SD allowed');offset=imm if oc==3 else sx(((op>>25)<<5)|((op>>7)&31),12)
   addr=(get(rs)+offset)&MASK;physical=addr
   if 0x40000000<=addr<0x40001000:
    require(csr[0x300]&0x21800==0x20800,'MPRV=1 and MPP=S required')
    require(csr.get(0x3a0)==15 and csr.get(0x3b0)==0x24000000,'PMP setup')
    current=pte();history.add(current)
    if oc==3:
     require(p in old|new|before,'load not explicitly allowlisted')
     choices=history if p in before else {a} if p in old else {b}
     require(choices<=history,'mapping not valid in current fence epoch')
     require(set(writes)=={'x7'},'VM load destination')
     value=writes['x7'];matching=[page for page in choices if memory.get(page)==value]
     require(len(matching)==1,'load not from permitted mapping');physical=matching[0]+addr-0x40000000
     loads.append(dict(pc=hex(p),phase='before' if p in before else 'old' if p in old else 'new',value=hex(value),permitted_pages=[hex(v) for v in sorted(choices)]))
    else:
     require(history=={b} and current==b,'post-fence store translation must be B');physical=b+addr-0x40000000
   else:require(not csr[0x300]&0x20000,'physical access with unexpected MPRV')
   if oc==3:
    require(physical in memory,'load from unmodelled memory');val=memory[physical];dest=rd;expected_mem=[addr,None]
   else:
    q=get(rt);memory[physical]=q;expected_mem=[addr,q];stores.append(dict(pc=hex(p),virtual=hex(addr),physical=hex(physical),value=hex(q)))
  else:raise ValueError('unsupported opcode '+hex(op))
  expected={} if dest in [None,0] else {'x'+str(dest):val&MASK}
  require(writes==expected,'VM GPR/FPR at '+hex(p)+': expected '+str(expected)+' got '+str(writes))
  require(mm==expected_mem,'VM memory event at '+hex(p))
  if dest not in [None,0]:reg[dest]=val&MASK
  pc=nxt
 require(len(loads)==12 and sum(v['phase']=='new' for v in loads)==4,'missing mapping load')
 require(len(fences)==9,'missing or extra SFENCE')
 require(memory.get(sym['tohost'])==1,'oracle first tohost')
 return dict(loads=loads,fences=fences,stores=stores,final_memory={hex(k):hex(v) for k,v in memory.items()})
def semantic(kind,x,y,mx,my,code,sym,cycles):
 require(x and y and all(r[2]!=2 for r in x+y),'empty/debug contamination')
 require(len(x)==len(mx) and len(y)==len(my),'memory alignment length')
 require(all(code.get(r[0])==r[1] for r in x+y),'trace opcode not in exact ELF')
 if kind=='scratch':return scratch(x,y,mx,my,cycles)
 result={'rtl':vm_oracle(x,mx,code,sym),'spike':vm_oracle(y,my,code,sym)}
 # Relational ordered comparison retains every entry. Exactly four optional B-path
 # BNEs are separately executed and checked by each interpreter before alignment.
 before={sym['before_fence_'+str(n)] for n in range(4)}
 optional={p+16 for p in before}
 def align(rows):
  out=[]
  for row in rows:
   r=copy.deepcopy(row)
   if r[0] in optional:continue
   if r[0] in before:r[3]={'x7':'legal_old_or_new'}
   out.append(r)
  return out
 require(align(x)==align(y),'unexpected relational trace difference')
 return result
def main():
 O=R/'reports'/('semantic_scoped_'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'));O.mkdir();(O/'tool').mkdir();(O/'evidence').mkdir()
 (O/'tool/semantic_scoped_audit.py').write_bytes(P.Path(__file__).read_bytes())
 inputs={};results=[];manifests=[];negative=[]
 def track(p):inputs[str(p)]=sha(p);return P.Path(p).read_text(errors='replace')
 # Verify all preserved audit input hashes, including baseline/sampler/RTL/test sources.
 verified=json.loads(track(OLD/'verified_inputs_sha256.json'))
 prior_outputs=json.loads(track(OLD/'output_sha256.json'))
 for name,h in prior_outputs.items():require(sha(OLD/name)==h,'preserved audit output changed '+name)
 if isinstance(verified,dict):
  for p,h in verified.items():
   if isinstance(h,str) and len(h)==64: require(sha(p)==h,'prior input changed '+p)
 for ident in IDS:
  d=OLD/'replays'/ident;receipt=json.loads(track(d/'result.json'));elf=P.Path(receipt['elf']);source=P.Path(receipt['original_run'])/(elf.stem+'.S');track(source);track(elf)
  require(sha(elf)==receipt['elf_sha256']==ELF_ALLOWLIST[ident],'ELF SHA not explicitly allowlisted')
  require(source.read_bytes()==(d/'source.S').read_bytes(),'source not exact preserved replay source')
  require(all(str(elf) in cmd for cmd in receipt['commands']) and '+debug_disable=1' in receipt['commands'][1],'same ELF / debug_disable receipt')
  for cmd in receipt['commands']:track(cmd[0])
  dis=S.run(['riscv64-unknown-elf-objdump','-d',str(elf)],capture_output=True,text=True,check=True).stdout;code=instructions(dis);sym,nm=symbols(elf)
  (O/'evidence'/(ident+'.disasm')).write_text(dis);(O/'evidence'/(ident+'.symbols')).write_text(nm)
  track(d/'elf.disasm');require(dis==(d/'elf.disasm').read_text(),'ELF disassembly differs from preserved replay')
  xt=track(d/'trace_rvfi_hart_00.dasm');yt=track(d/'spike.log');log=track(d/'rtl.log');cycles=track(d/'trace_hart_0.dasm')
  x,xb,mx=parse_mem(xt);y,yb,my=parse_mem(yt,True)
  kind='scratch' if ident in IDS[:2] else 'sfence'
  controls=P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv');track(controls)
  require('mcountinhibit_q  <= \'0;' in controls.read_text() and 'cycle_q                <= 64\'b0;' in controls.read_text(),'counter reset source')
  spike_source=P.Path('/home/kiman/riscv-tools/cva6-pulp-v2/verif/core-v-verif/vendor/riscv/riscv-isa-sim/riscv/execute.cc');track(spike_source)
  require('state.mcycle->bump(instret);' in spike_source.read_text(),'Spike CPI1 source')
  preamble=xt.split('3 0x0000000080000000',1)[0]
  require(' (0x320' not in preamble and not re.search(r'^2 0x',preamble,re.M),'boot counter control or debug')
  checks=dict(same_elf=True,both_exit0=receipt['return_codes']==[0,0],first_tohost_pass=xb==yb==1,rtl_success='*** SUCCESS *** (tohost = 0)' in log,zero_deviations=bool(re.findall(r'\[CVA6_COV\]\[DEVIATION\] summary[^\n]*:\s*(\d+) event\(s\)',log)) and all(int(z)==0 for z in re.findall(r'\[CVA6_COV\]\[DEVIATION\] summary[^\n]*:\s*(\d+) event\(s\)',log)) and '[CVA6_COV][DEVIATION] DEV_' not in log,no_debug=all(r[2]!=2 for r in x+y),entry=x[0][0]==y[0][0]==0x80000000)
  manifest=dict(test_id=ident,original_run=receipt['original_run'],elf=str(elf),elf_sha256=sha(elf),source=str(source),source_sha256=sha(source),kind=kind,scope='semantic-scoped only, never exact strict or full architectural signoff',counter_width=64,counter_control='reset CY=0, no counter/inhibit/filter writes in program, M-mode samples; mcounteren/scounteren do not restrict M access',allowlist=[])
  if kind=='scratch':
   manifest['allowlist']=[dict(pc=hex(p),opcode=hex(op),privilege=3,destination=r,expected='independent modular delta >=17 <=200000, RTL delta equals cycle tracer; Spike delta17; unsigned branch not taken') for p,op,r in [(0x80000068,0xb00022f3,'x5'),(0x800000ac,0xb0002373,'x6')]]
  else:
   for n in range(4):
    p=sym['before_fence_'+str(n)];manifest['allowlist'].append(dict(label='before_fence_'+str(n),pc=hex(p),opcode=hex(code[p]),privilege=3,destination='x7',expected=[hex(0x1122334455667788),hex(0x6677889911223344)],branch_pc=hex(p+12),optional_bne_pc=hex(p+16),optional_bne_opcode=hex(code[p+16]),after_fence_pc=hex(sym['new_'+str(n)]),after_fence_expected=hex(0x6677889911223344)))
  manifests.append(manifest)
  detail=semantic(kind,x,y,mx,my,code,sym,cycles);checks['semantic_oracle']=True
  cov=d/'logs/round1b/coverage_smoke.dat';track(cov)
  spec=importlib.util.spec_from_file_location('bridge',P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0/tests/round1e/cva6_verilator_bridge.py');bridge=importlib.util.module_from_spec(spec);spec.loader.exec_module(bridge);cb=bridge.read_covergroups(cov)
  universe={z['bin'] for z in csv.DictReader(track(OLD/'final_bins.tsv').splitlines(),delimiter='\t')};checks['native_universe']=set(cb)==universe
  passed=all(checks.values());result=dict(test_id=ident,status='PASS_SEMANTIC_SCOPED' if passed else 'REJECT',checks=checks,first_tohost=[xb,yb],rtl_commits=len(x),spike_commits=len(y),exact_strict=False,full_accepted=False,detail=detail,native_hits=sorted(k for k,v in cb.items() if v>0),reused_debug_disabled_replay=str(d),replayed_now=False)
  results.append(result);dump(O/'evidence'/(ident+'.json'),result)
  def reject(name,xx=None,yy=None,mm=None,nn=None):
   try:semantic(kind,xx if xx is not None else x,yy if yy is not None else y,mm if mm is not None else mx,nn if nn is not None else my,code,sym,cycles)
   except (ValueError,KeyError,TypeError) as e:negative.append(dict(test_id=ident,test=name,status='PASS_REJECTED',reason=str(e)));return
   raise AssertionError('mutation wrongly accepted: '+name)
  for name,field in [('unexpected_pc',0),('unexpected_opcode',1),('unexpected_privilege',2)]:
   xx=copy.deepcopy(x);xx[1][field]^=4 if field!=2 else 1;reject(name,xx=xx)
  xx=copy.deepcopy(x);i=next(i for i,r in enumerate(xx) if r[3] and r[0] not in [int(v['pc'],16) for v in manifest['allowlist']]);k=next(iter(xx[i][3]));xx[i][3][k]^=1;reject('unexpected_GPR',xx=xx)
  xx=copy.deepcopy(x);xx[1][3]['f0']=1;reject('unexpected_FPR',xx=xx)
  reject('missing_commit',xx=x[:-1],mm=mx[:-1])
  if kind=='scratch':
   for name,val in [('counter_stuck',detail['rtl']['first']),('counter_backwards',detail['rtl']['first']-1),('counter_perturb',detail['rtl']['second']+1)]:
    xx=copy.deepcopy(x);xx[detail['rtl']['indexes'][1]][3]['x6']=val;reject(name,xx=xx)
   xx=copy.deepcopy(x);xx[detail['rtl']['indexes'][0]+1][3]={'x8':123};reject('unexpected_counter_downstream_write',xx=xx)
  else:
   for label,val in [(f'before_fence_{n}',0xdead) for n in range(4)]+[(f'new_{n}',0x1122334455667788) for n in range(4)]:
    xx=copy.deepcopy(x);i=next(i for i,r in enumerate(xx) if r[0]==sym[label]);xx[i][3]['x7']=val;reject(label+'_wrong_mapping',xx=xx)
   mm=copy.deepcopy(mx);i=next(i for i,m in enumerate(mm) if m and m[0]==sym['vm_l0'] and m[1]);mm[i][1]^=32;reject('PTE_global_perturbed',mm=mm)
   xx=copy.deepcopy(x);i=next(i for i,r in enumerate(xx) if r[0]==sym['before_fence_0']+12);xx.insert(i+1,[sym['before_fence_0']+16,code[sym['before_fence_0']+16],3,{}]);mm=copy.deepcopy(mx);mm.insert(i+1,None);reject('incorrect_optional_branch_path',xx=xx,mm=mm)
   xx=copy.deepcopy(x);i=next(i for i,r in enumerate(xx) if r[1]==0x12000073);xx[i][1]=19;reject('missing_SFENCE',xx=xx)
 for name,txt,expected in [('fail_then_pass',3,3),('zero_then_pass',0,0)]:
  text='3 0x80000000 (0x00000013)\n3 0x80000004 (0x00003023) mem 0x80004000 0x'+format(txt,'x')+'\n3 0x80000008 (0x00003023) mem 0x80004000 0x1\n'
  rows,end=parse(text);require(end==expected and end!=1 and len(rows)==2,'first tohost regression');negative.append(dict(test=name,status='PASS_REJECTED'))
 for name,change in [('failed_selfcheck',{'first_tohost_pass':False}),('nonzero_deviation',{'zero_deviations':False}),('failed_exit',{'both_exit0':False}),('debug_contamination',{'no_debug':False})]:
  c=results[0]['checks'].copy();c.update(change);require(not all(c.values()),name);negative.append(dict(test=name,status='PASS_REJECTED'))
 require(((3-(MASK-2))&MASK)==6,'modulo arithmetic');negative.append(dict(test='mod64_wrap_arithmetic',status='PASS',note='wrap arithmetic supported; this exact test bgeu forbids wrapping interval'))
 rows=list(csv.DictReader((OLD/'final_bins.tsv').read_text().splitlines(),delimiter='\t'));strict={r['bin'] for r in rows if r['strict_after']=='1'};sem=set().union(*(set(r['native_hits']) for r in results if r['status']=='PASS_SEMANTIC_SCOPED'));union=strict|sem
 with (O/'bins.tsv').open('w') as f:
  w=csv.writer(f,delimiter='\t');w.writerow(['bin','strict_only','semantic_scoped','combined_union','semantic_new','full_accepted']);w.writerows([r['bin'],int(r['bin'] in strict),int(r['bin'] in sem),int(r['bin'] in union),int(r['bin'] in sem-strict),0] for r in rows)
 summary=dict(strict_only=len(strict),semantic_scoped_unique=len(sem),combined_union_unique=len(union),semantic_added_unique=len(sem-strict),denominator=len(rows),strict_percent=round(100*len(strict)/len(rows),2),combined_percent=round(100*len(union)/len(rows),2),raw_snapshot=1516,full_accepted=0,E0_strict='201/201',Assembly_strict='36/36',E1_strict='29/32',E1_semantic_additional=sum(r['status']=='PASS_SEMANTIC_SCOPED' for r in results),negative_checks=len(negative),prior_verified_input_entries=len(verified),inputs_unchanged=all(sha(p)==h for p,h in inputs.items()))
 require(summary['inputs_unchanged'],'input changed');dump(O/'manifest.json',manifests);dump(O/'results.json',results);dump(O/'negative_regressions.json',negative);dump(O/'summary.json',summary);dump(O/'inputs_sha256.json',inputs)
 manual=sorted((R/'tests/manual_directed').rglob('*.S'));recipes=json.loads((R/'tools/branch_a/directed_recipes.json').read_text());dump(O/'assembly_inventory.json',[dict(source=str(p),group=p.parent.name,runner_recipe=recipes.get(p.stem),linker=str(p.parent/'test.ld'),sha256=sha(p)) for p in manual])
 guide=P.Path(__file__).with_name('HUONG_DAN_DOC_ASSEMBLY_VI.md')
 if guide.exists():(O/guide.name).write_bytes(guide.read_bytes())
 (O/'REPORT_VI.md').write_text('# Semantic-scoped CVA6–Spike\n\n'+json.dumps(summary,indent=2,ensure_ascii=False)+'\n\nBa ca dùng lại nguyên bằng chứng replay debug_disable của audit 01/11; không chạy mô phỏng mới. Mỗi trace được parse lại toàn bộ theo thứ tự từ entry đến FIRST write tohost; opcode lấy từ disassembly ELF SHA exact. Strict vẫn REJECT cả ba; PASS_SEMANTIC_SCOPED chỉ cho gate mới. Không sửa baseline, sampler, RTL hoặc test. FCVT NV quarantine không có trong allowlist và không được cộng.\n\nCounter: hai điểm mcycle M-mode, 16 NOP; delta modulo64 hữu hạn theo maxcycles, đối chiếu delta RTL với tracer chu kỳ độc lập, Spike với mô hình increment theo retire. Không compare tuyệt đối giữa CPU. Branch bgeu được kiểm, x5/x6 bị ghi đè bởi minstret trước các sử dụng sau. minstret và mọi GPR/FPR khác vẫn so exact. Không có counter/inhibit write trong program; reset mcountinhibit=0 theo nguồn RTL. Không tuyên bố kiểm chứng mọi trạng thái inhibit hoặc counter privilege filtering không được test này kích thích.\n\nSFENCE: interpreter fail-closed chạy riêng từng trace, kiểm toàn bộ PC/opcode/privilege/ALU/GPR/branch, sự kiện store/data/address, PTE ba tầng, payload A/B, satp Sv39 ASID0x1234, MPRV/MPP=S, PMP, PTE V/R/W/A/D và G=0. PTE leaf đổi A sang B là store64 aligned; trước fence chỉ cho lịch sử mapping của epoch hiện tại. Bốn fence 00/VA0/0ASID/VAASID phải subsume mapping; sau fence load/store B, readback store B. Chỉ bốn BNE trên đường B có thể thêm, phải được interpreter chứng minh, không xóa tùy ý trace.\n\nGiới hạn: mô hình suy ra tác dụng CSR write và PTE từ instruction/store commit; không có RVFI CSR side-effect hoặc bus/page-walk dump để chứng minh mọi phần cứng ẩn. Trap/memory toàn hệ chưa signoff. Full accepted=0. Counter chỉ chứng minh hai sample và use trong test, không chứng minh liên tục mọi cycle.\n\nNguồn ISA đã đọc: [Machine 20240411](https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/machine.html), [Supervisor 20240411](https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/supervisor.html). SFENCE cho phép mapping đã hợp lệ từ fence subsuming gần nhất; fence mới phải bỏ mapping cũ trong phạm vi VA/ASID. mcycle là counter64 phụ thuộc chu kỳ, mcountinhibit.CY điều khiển tăng; mcounteren không cấm M-mode đọc mcycle.\n\nXem manifest.json (allowlist per test/PC/opcode), evidence/*.json (mọi load/fence/store và delta), negative_regressions.json, bins.tsv (membership union không cộng trùng), inputs_sha256.json, assembly_inventory.json.\n',encoding='utf-8')
 dump(O/'output_sha256.json',{str(p.relative_to(O)):sha(p) for p in O.rglob('*') if p.is_file()})
 print(str(O));print(json.dumps(summary,indent=2))
if __name__=='__main__':main()
