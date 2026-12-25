from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
res=dict(led['results']);res.update(led['new_eligible'])
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    return cl,ref
bins=[b for b,v in res.items() if v['verdict']=='KEEP' and re.match(r'cg_csr\.cross_status_field_value\.(MPIE|SPIE)_x_',b)]
print(bins, [ (b,v['verdict'],v['reason']) for b,v in res.items() if re.match(r'cg_csr\.cross_status_field_value\.(MPIE|SPIE)_x_',b)])
BIT={'MPIE':7,'SPIE':5}
for b in bins:
    f=b.split('.')[2].split('_x_')[0]; val=int(b[-1])
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    tot=collections.Counter(); proven=[]
    for r in sp:
        cl,ref=get(r); st=oracle.committed_stream(cl)
        state=None # last compared mstatus value, invalidated by trap/xret
        pv=0
        for x in st:
            if x['kind']=='P' and x['addr'] in(0x300,0x100): state=x['value']
            elif x['kind']=='T': state=None
            elif x['kind']=='R':
                if x['mn'] in('I_MRET','I_SRET'):
                    want=(f=='MPIE' and x['mn']=='I_MRET') or (f=='SPIE' and x['mn']=='I_SRET')
                    if want:
                        if state is None: tot['unproven_event']+=1
                        elif ((state>>BIT[f])&1)==val: tot['proven']+=1; pv+=1
                        else: tot['othervalue']+=1
                    state=None
        if pv: proven.append(r['ids'][0])
    print(b,len(sp),dict(tot),proven[:3])
