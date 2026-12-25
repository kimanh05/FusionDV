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
for b in ('cg_csr.cross_status_field_value.SPIE_x_value_0','cg_csr.cross_status_field_value.SPIE_x_value_1'):
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    print(b,[(r['ids'],r['hits'][b]) for r in sp], led['results'][b]['hits'])
    for r in sp[:1]:
        cl,ref=get(r); st=oracle.committed_stream(cl)
        i=-1; idx=-1
        for x in st:
            if x['kind']=='R': idx+=1
            if x['kind']=='R' and x['mn'] in('I_SRET','I_MRET'):
                y=ref['rows'][idx]
                print('  ',x['mn'],hex(x['pc']),'priv',x['priv'],{k:hex(v) for k,v in y['csrs'].items()})
            if x['kind']=='T': print('  T',hex(x['pc']),hex(x['cause']))
            if x['kind']=='C' and x['addr'] in(0x100,0x300): print('  C',hex(x['addr']),x['csr_kind'],hex(x['rdata']),hex(x['wval']),x['illegal'])
            if x['kind']=='P' and x['addr'] in(0x100,0x300): print('  P',hex(x['addr']),hex(x['value']))
