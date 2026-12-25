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
# run feature: mip read with rd!=0 compared bits seen set
feat={}
for r in us:
    cl,ref=get(r); st=oracle.committed_stream(cl)
    rows={}
    seen=0; seen0=False; n=0
    for i,x in enumerate(st):
        if x['kind']=='C' and x['addr'] in(0x344,0x144) and x['csr_kind']=='CK_READ':
            # find R next/prev with same pc for rd
            rd=None
            for y in st[max(0,i-3):i+3]:
                if y['kind']=='R' and y['pc']==x['pc']: rd=y['rd']
            if rd: seen|=x['rdata']; n+=1
    feat[r['ids'][0]]=(seen,n)
for b,v in sorted(res.items()):
    if v['verdict']=='KEEP' and b.startswith(pat):
        sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
        print(b,len(sp),[ (r['ids'][0],hex(feat[r['ids'][0]][0]),r['hits'][b],base.get(b,0)) for r in sp][:5])
