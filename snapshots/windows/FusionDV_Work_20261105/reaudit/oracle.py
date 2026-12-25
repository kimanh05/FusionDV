from pathlib import Path
import json,sys
from audit import OUT,F
sys.path.insert(0,str(F/'tools'))
import directed_standard_traps_runner_20261105 as R

def csr_reads(trace, addr):
    return [next(iter(x['writes'].values())) for x in trace
            if int(x['opcode'],16)&127==115 and int(x['opcode'],16)>>20==addr and x['writes']]

def evidence(pos,neg):
    def parse(row):
        sym=R.fp.m.symbols(Path(row['elf']))
        p=Path(row['directory'])/'trace_rvfi_hart_00.dasm'
        return R.fp.parse(p,sym['tohost'])[0]
    p,n=parse(pos),parse(neg)
    name=pos['name']
    if name in {'mcycle','minstret'}:
        addr,bit=(0xb00,1) if name=='mcycle' else (0xb02,4)
        pv,nv=csr_reads(p,addr),csr_reads(n,addr)
        ok=(len(pv)==4 and pv[:2]==nv==[0x1234]*2 and pv[2]<pv[3]
            and csr_reads(p,0x320)==csr_reads(n,0x320)==[bit])
    elif name in {'hpm3','hpm4','hpm5'}:
        addr=0xb00+int(name[-1])
        pv,nv=csr_reads(p,addr),csr_reads(n,addr)
        ok=pv==[0x12345,0x5a] and nv==[0x12345]
    elif name=='pmpcfg2':
        pv,nv=csr_reads(p,0x3a2),csr_reads(n,0x3a2)
        ok=pv==nv==[0,0] and csr_reads(p,0x3a0)==[31]
    elif name=='pmp_na4':
        pv,nv=csr_reads(p,0x3a0),csr_reads(n,0x3a0)
        ok=pv==nv==[31,31]
    else:
        return {'passed':pos.get('strict_pass') and pos.get('strict_first_tohost')==[1,1]
                and neg.get('strict_first_tohost')==[3,3], 'mode':'strict_trace'}
    return {'passed':ok and pos['strict_first_tohost'][0]==1 and neg['strict_first_tohost'][0]==3,
            'positive_reads':pv,'negative_reads':nv,'mode':'independent_rvfi_csr_values'}
