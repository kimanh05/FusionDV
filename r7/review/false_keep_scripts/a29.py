from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
# --- synthetic: trap after window
TOHOST=0x80001000
spike="\n".join(["core   0: 3 0x0000000080000000 (0x00000013)",
 "core   0: 3 0x0000000080000004 (0x00002023) mem 0x0000000080001000 0x00000001"])
rtl=spike.replace("core   0: ","")
def R_(pc,mn='I_ADDI',raw=0x13):
    return f"R 0 {pc:016x} {raw:08x} 1 0 {mn} 0 0 0 1 {0:016x} {0:016x} {0:016x} {0:016x} {0:016x} 0 0 00 0 3"
log="\n".join([R_(0x80000000),R_(0x80000004,'I_SW',0x2023),R_(0x80000008),f"T {0x8000000c:016x} {11:016x} {0:016x} 0 0",R_(0x80000040)])
e=oracle.evaluate(rtl,spike,log,TOHOST)
print({k:(v['status'],v['compared']) for k,v in e['classes'].items() if k in('COMMIT_FLOW','TRAP','TRAP_TVAL')})
b='cg_exception.cp_ecall_source.M'
print('unmet for',b,oracle.unmet(b,tbl,e['classes'],1,base))
log2="\n".join([R_(0x80000000),R_(0x80000004,'I_SW',0x2023),f"T {0x80000008:016x} {11:016x} {0:016x} 0 0"])
e2=oracle.evaluate(rtl,spike,log2,TOHOST)
print('T directly after tohost:',e2['classes']['TRAP']['status'],e2['classes']['TRAP']['first_mismatch'])
# --- synthetic: AMO overwritten before read
sp2="\n".join(["core   0: 3 0x0000000080000000 (0x0062b02f) x5 0x0 mem 0x0000000080002000 mem 0x0000000080002000 0x00000005",
"core   0: 3 0x0000000080000004 (0x00733023) mem 0x0000000080002000 0x00000009",
"core   0: 3 0x0000000080000008 (0x00033383) x7 0x0000000000000009 mem 0x0000000080002000",
"core   0: 3 0x000000008000000c (0x00002023) mem 0x0000000080001000 0x00000001"])
rt2=sp2.replace("core   0: ","").replace("x5 0x0 mem 0x0000000080002000 mem 0x0000000080002000 0x00000005","x5 0x0 mem 0x0000000080002000")
a=oracle.compare_trace_classes(oracle.parse_trace(rt2,TOHOST),oracle.parse_trace(sp2,TOHOST))
print('AMO overwritten:',a['STORE_MEM'])
# --- CSR vacuity numbers
pc={}
def P(r):
    i=r['ids'][0]
    if i not in pc:
        d=R+'/r7/audit/'+r['sha'][:16]
        cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
        s=oracle.committed_stream(cl)
        pc[i]=(collections.Counter(x['addr'] for x in s if x['kind']=='P'),[x for x in s if x['kind']=='C' and x['addr']==0x301])
    return pc[i]
for b in ('cg_core_config.cp_xlen.XLEN_64','cg_core_config.cp_translation_mode_support.Bare'):
    a=0x301 if 'xlen' in b else 0x180
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    print(b,len(sp),'with compare on csr',sum(1 for r in sp if P(r)[0][a]),'CSR_STATE VACUOUS',sum(1 for r in sp if r['classes']['CSR_STATE']['status']=='VACUOUS'))
# wt_f supporters
byid={r['ids'][0]:r for r in us}
for i in ('wt_f:000','wt_f:002'):
    r=byid[i]; print(i,r['classes']['CSR_STATE']['status'],r['classes']['CSR_STATE']['compared'],r['classes']['INTERRUPT']['status'],[b for b in r['hits'] if b.startswith('cg_interrupt') and ('MSIP' in b or 'msip' in b) and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)])
    print('  addrs',sorted(hex(a) for a in P(r)[0]))
# INTERRUPT requiring KEEP bins
n=[b for b,v in res.items() if v['verdict']=='KEEP' and 'INTERRUPT' in v['required']]
print(len(n))
c=collections.Counter()
for b in n:
    for r in us:
        if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base): c[r['classes']['INTERRUPT']['status']]+=1
print(c)
# tail JAL only bins
J=[b for b,v in res.items() if v['verdict']=='KEEP' and re.search(r'JAL|c_j\b|rd_class\.x0',b) and 'JALR' not in b]
print(J)
