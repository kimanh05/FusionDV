from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
byid={i:r for r in runs for i in r['ids']}
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    return cl,ref
r=byid['c70:370']
print(r['spike_args'],r['classes']['CSR_STATE'])
cl,ref=get(r); st=oracle.committed_stream(cl)
n=0
idx=-1
for i,x in enumerate(st):
    if x['kind']=='R': idx+=1
    if x['kind']=='C' and x['addr']==0x180:
        p=st[i+1]
        y=ref['rows'][idx]
        print(x['csr_kind'],hex(x['wval']),'P',hex(p.get('value',-1)),'spk',{k:hex(v) for k,v in y['csrs'].items()},hex(x['rdata']))
        n+=1
        if n>70: break
