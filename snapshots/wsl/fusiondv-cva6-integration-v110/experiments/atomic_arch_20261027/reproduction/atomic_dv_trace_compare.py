from pathlib import Path
import json,re
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027/dv_focused_run'
def parse(path,spike=False):
    records=[];started=False
    for line in path.read_text().splitlines():
        m=re.match((r'^core\s+0:\s+' if spike else '^')+r'([0-3]) 0x([a-f0-9]+) \(0x([a-f0-9]+)\)(.*)',line)
        if not m:continue
        mode,pc,ins,tail=m.groups();pc=int(pc,16);ins=int(ins,16)
        if pc==0x80000000:started=True
        if not started:continue
        regs=[(k,int(n),int(v,16)) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([a-f0-9]+)',tail) if k!='x' or int(n)!=0]
        stores=[]
        for addr,value in re.findall(r'\bmem 0x([a-f0-9]+) 0x([a-f0-9]+)',tail):
            width=1<<((ins>>12)&7) if ins&127 in (0x23,0x27) else (4 if ((ins>>13)&7)==6 else 8)
            stores.append((int(addr,16),int(value,16)&((1<<(8*width))-1)))
        records.append({'mode':int(mode),'pc':pc,'instruction':ins,'register_writes':regs,'stores':stores})
        if any(a==0x80004000 and v==1 for a,v in stores):break
    return records
a=parse(o/'trace_rvfi_hart_00.dasm');b=parse(o/'spike.log',True)
diff=[{'index':i,'dut':x,'spike':y} for i,(x,y) in enumerate(zip(a,b)) if x!=y]
result=json.loads((o/'result.json').read_text());result.update(differential_scope='Exact mode, PC, instruction, GPR/FPR writeback and retired store data through successful tohost; CSR writes and trap side effects not directly available in RVFI text',dut_compared_records=len(a),spike_compared_records=len(b),writeback_store_trace_match=bool(a) and a==b,first_differences=diff[:20])
def atomic(records):return [{k:v for k,v in x.items() if k!='stores'} for x in records if x['instruction']&127==47]
result['atomic_writeback_records_dut']=len(atomic(a));result['atomic_writeback_records_spike']=len(atomic(b));result['atomic_writeback_match']=bool(atomic(a)) and atomic(a)==atomic(b)
result['store_comparison_limitation']='RVFI text exposes AMO operand or omits AMO store when rd is nonzero; Spike prints updated memory. Such differences are observational, not proof of an RTL mismatch.'
deviations=re.findall(r'\[CVA6_COV\]\[DEVIATION\] (DEV_\w+) #', (o/'dut.log').read_text());result['observed_deviations']=sorted(set(deviations))
if deviations:result.update(status='BUG_OBSERVED',reason='Native monitor observed '+', '.join(sorted(set(deviations)))+'; not waived, no validated coverage merge')
elif a==b and a and result['dut']['returncode']==0:result.update(status='PASS_TRACE',reason='Differential retirement/writeback/store trace matches within documented scope')
else:result.update(status='TRACE_MISMATCH',reason='DUT writeback/store trace differs from Spike or incomplete')
(o/'result.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({k:result[k] for k in ('status','dut_compared_records','spike_compared_records','atomic_writeback_records_dut','atomic_writeback_records_spike','atomic_writeback_match','observed_deviations')},indent=2))
