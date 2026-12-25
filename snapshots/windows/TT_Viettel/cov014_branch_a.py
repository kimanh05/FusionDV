"""Isolated COV-014 directed test and Spike/RTL/coverage evidence (run in WSL)."""
from pathlib import Path
import subprocess, hashlib, json, re, os, importlib.util, datetime

R = Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
E = Path('/home/kiman/fusiondv-cva6-integration-v110')
O = Path(__file__).resolve().parent / ('COV014_A_' + datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).strftime('%Y%m%dT%H%M%S'))
O.mkdir()
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(n, x): (O/n).write_text(json.dumps(x, indent=2)+'\n')
protected = [p for root in [R/'tests', R/'src/cov', E/'E1_FL_verified', E/'experiments/e1_python_directed', E/'experiments/e1_evidence'] if root.exists() for p in root.rglob('*') if p.is_file() and '__pycache__' not in str(p)]
protected += [R/'work-ver-cov/Variane_testharness']
before = {str(p):sha(p) for p in protected}
save('protected_before.json', before)
ops = ['div','divu','rem','remu','divw','divuw','remw','remuw']
cases=[]
for op in ops:
    cases.append((op,100,7,14 if op.startswith('div') else 2,'normal'))
    cases.append((op,-15,0,-1 if op.startswith('div') else -15,'zero'))
for op in ['div','rem','divw','remw']:
    value = -(1 << (31 if op.endswith('w') else 63))
    cases.append((op,value,-1,value if op.startswith('div') else 0,'overflow'))
# W forms must ignore the upper half of BOTH operands, and sign extend results.
for op in ops[4:]:
    cases.append((op,0x1234567880000001,0x1234567800000000,-1 if op.startswith('div') else -2147483647,'w_low32_zero'))
for op in ['divw','remw']:
    cases.append((op,0x1234567880000000,0x12345678ffffffff,-2147483648 if op=='divw' else 0,'w_low32_overflow'))
asm=['.option norvc','.option norelax','.section .text.init,"ax",@progbits','.globl _start','_start:']
for i,(op,a,b,v,kind) in enumerate(cases,1):
    asm += [f'# case {i}: {op} {kind}',f'li gp, {i}',f'li t0, {a}',f'li t1, {b}',f'{op} t2, t0, t1',f'li t3, {v}','bne t2,t3,fail']
asm += ['li gp,0','la t0,tohost','li t1,1','sd t1,0(t0)','1: j 1b','fail:','slli gp,gp,1','ori gp,gp,1','la t0,tohost','sd gp,0(t0)','2: j 2b','.section .tohost,"aw",@progbits','.balign 64','.globl tohost','tohost: .dword 0','.globl fromhost','fromhost: .dword 0']
(O/'cov014.S').write_text('\n'.join(asm)+'\n')
save('cases.json',cases)
link=E/'tools/e1_directed_starter/e1_directed/linker.ld'
(O/'test.ld').write_bytes(link.read_bytes())
env=os.environ.copy(); spike=R.parent/'cva6-pulp-v2/tools/spike/bin/spike'
env['LD_LIBRARY_PATH']=str(spike.parent.parent/'lib')+':'+env.get('LD_LIBRARY_PATH','')
results={}
def run(name,cmd,cwd=O,timeout=60):
    with (O/(name+'.log')).open('w') as f:
        try: rc=subprocess.run(list(map(str,cmd)),cwd=cwd,env=env,stdout=f,stderr=subprocess.STDOUT,timeout=timeout).returncode
        except subprocess.TimeoutExpired: rc=124
    results[name]={'command':list(map(str,cmd)),'returncode':rc};save('results.json',results)
    print(name,rc,flush=True)
    return rc
elf=O/'cov014.elf'
assert run('compile',['riscv64-unknown-elf-gcc','-march=rv64im_zicsr','-mabi=lp64','-nostdlib','-nostartfiles','-static','-mcmodel=medany','-Wl,--no-relax','-T',O/'test.ld',O/'cov014.S','-o',elf])==0
assert run('spike',[spike,'--isa=rv64gc','-l','--log-commits',elf])==0
rtl=O/'rtl';(rtl/'logs/round1b').mkdir(parents=True)
run('rtl',[R/'work-ver-cov/Variane_testharness','--max-cycles=100000','+debug_disable=1',elf,'+tohost_addr=80004000'],rtl)

def parse(p,spike=False):
    records=[];started=False
    for line in p.read_text().splitlines():
        m=re.match((r'^core\s+0:\s+' if spike else '^')+r'([0-3]) 0x([a-f0-9]+) \(0x([a-f0-9]+)\)(.*)',line)
        if not m:continue
        mode,pc,ins,tail=m.groups();pc=int(pc,16);ins=int(ins,16)
        if pc==0x80000000:started=True
        if not started:continue
        regs=[(k,int(n),int(v,16)) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([a-f0-9]+)',tail) if k!='x' or int(n)!=0]
        stores=[(int(a,16),int(v,16)&((1<<(8*(1<<((ins>>12)&7))))-1)) for a,v in re.findall(r'\bmem 0x([a-f0-9]+) 0x([a-f0-9]+)',tail)]
        records.append([int(mode),pc,ins,regs,stores])
        if any(a==0x80004000 for a,v in stores):break
    return records
a=parse(rtl/'trace_rvfi_hart_00.dasm');b=parse(O/'spike.log',True)
diff={'scope':'Ordered privilege, PC, instruction, nonzero GPR/FPR writes and retired stores from ELF entry through tohost. No CSR/trap equivalence claim.','dut_records':len(a),'spike_records':len(b),'match':bool(a) and a==b,'first_differences':[{'index':i,'dut':x,'spike':y} for i,(x,y) in enumerate(zip(a,b)) if x!=y][:10]}
save('trace_diff.json',diff)
save('dut_records.json',a);save('spike_records.json',b)
spec=importlib.util.spec_from_file_location('bridge',R/'tests/round1e/cva6_verilator_bridge.py');mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
cov=mod.read_covergroups(rtl/'logs/round1b/coverage_smoke.dat')
target={k:v for k,v in cov.items() if 'cg_m_ext' in k and any(s in k for s in ['cp_div_opcode','cp_divisor_zero','cp_signed_overflow_case','cross_div_opcode'])}
save('cov014_bins.json',target)
deviations=re.findall(r'\[CVA6_COV\]\[DEVIATION\] DEV_.*',(O/'rtl.log').read_text())
after={str(p):sha(p) for p in protected};changed=[p for p in before if before[p]!=after[p]]
save('protected_after.json',after)
results.update(trace_diff=diff,case_count=len(cases),native_universe=len(cov),native_hit=sum(v>0 for v in cov.values()),cov014_total=len(target),cov014_hit=sum(v>0 for v in target.values()),cov014_missing=[k for k,v in target.items() if not v],deviations=deviations,protected_changed=changed,asm_sha256=sha(O/'cov014.S'),elf_sha256=sha(elf),coverage_merged=False)
mandatory={k:v for k,v in target.items() if not ('cross_div_opcode_signed_overflow' in k and any('.'+op+'_x_' in k for op in ['DIVU','REMU','DIVUW','REMUW']))}
results.update(mandatory_total=len(mandatory),mandatory_hit=sum(v>0 for v in mandatory.values()),unsigned_overflow_cross_note='8 native bins remain in the unchanged 2275-bin universe despite source ignore_bins. Listed separately; no waiver or native denominator change.')
results['status']='PASS_DIRECTED' if diff['match'] and results['rtl']['returncode']==0 and '*** SUCCESS *** (tohost = 0)' in (O/'rtl.log').read_text() and not deviations and not changed and len(cov)==2275 and len(mandatory)==36 and all(mandatory.values()) else 'REVIEW_REQUIRED'
save('results.json',results)
print(json.dumps(results,indent=2))
