from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    return cl,ref
res=dict(led['results']);res.update(led['new_eligible'])
pat=('cg_interrupt.','cg_wfi.cp_wfi_scenario.M_WFI_event','cg_csr.cp_dependent_operation.interrupt','cg_csr.cp_status_field.MIE','cg_csr.cp_status_field.SIE','cg_csr.cross_status_field_value.MIE','cg_csr.cross_status_field_value.SIE')
sups=collections.defaultdict(list)
for b,v in res.items():
    if v['verdict']=='KEEP' and b.startswith(pat):
        for r in us:
            if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base):
                sups[r['ids'][0]].append(b)
print(len(sups))
byid={r['ids'][0]:r for r in us}
for rid,bs in sups.items():
    r=byid[rid]; cl,ref=get(r)
    st=oracle.committed_stream(cl)
    C=[x for x in st if x['kind']=='C' and x['addr'] in (0x344,0x144,0x304,0x104,0x303)]
    print(rid,len(bs),'GPR',r['classes']['GPR_RESULT']['status'],'INT',r['classes']['INTERRUPT']['status'],'TRAP',r['classes']['TRAP']['status'],'CSR',r['classes']['CSR_STATE']['status'],r['spike_args'])
    print('   ',[(hex(x['addr']),x['csr_kind'][3:],hex(x['rdata']),hex(x['wval'])) for x in C][:14])
    # stores to CLINT
    print('   clint stores', [ (hex(x['vaddr']),hex(x['opb'])) for x in st if x['kind']=='R' and x['mn'] in('I_SW','I_SD') and 0x2000000<=x['vaddr']<0x2010000][:8], 'irq',sum(1 for x in st if x['kind']=='T' and x['cause']>>63))
