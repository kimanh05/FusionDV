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
b='cg_csr.cp_access_class.WARL_noop'
sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
c=collections.Counter()
for r in sp:
    cl,ref=get(r); st=oracle.committed_stream(cl)
    for i,x in enumerate(st):
        if x['kind']=='C' and (x['addr']==0x301 or 0x323<=x['addr']<=0x33f or 0xb03<=x['addr']<=0xb1f or 0x7c0<=x['addr']<=0x7ff):
            n=st[i+1] if i+1<len(st) else {}
            c[(hex(x['addr']),x['csr_kind'],x['illegal'],hex(x['rdata']),hex(x['wval'])[:18], n.get('kind'),hex(n.get('value',0)) )]+=1
print(c.most_common(20))
print(sp[0]['ids'],sp[0]['classes']['CSR_STATE'])
