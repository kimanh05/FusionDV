from load import *
import gzip,re,json
runs=load()
usable=[r for r in runs if not oracle.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
stat=collections.Counter(); ex={}
tails={}
for r in usable:
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    st=oracle.committed_stream(cl)
    Rn=[i for i,x in enumerate(st) if x['kind']=='R']
    n=r['commits'][1]
    # trap removal: DUT cov log R only for non-trap (commit_ack). so n-th R is end
    if len(Rn)<n: stat['short']+=1; continue
    endi=Rn[n-1]
    tail=st[endi+1:]
    tR=[x for x in tail if x['kind']=='R']; tT=[x for x in tail if x['kind']=='T']; tC=[x for x in tail if x['kind']=='C']
    stat['with_tailR']+=bool(tR); stat['with_tailT']+=bool(tT); stat['with_tailC']+=bool(tC)
    tails[r['ids'][0]]=dict(R=len(tR),T=len(tT),C=len(tC),Tc=[hex(x['cause']) for x in tT][:5],mn=collections.Counter(x['mn'] for x in tR).most_common(5),last=hex(st[endi]['pc']))
    # pre-window?
    pre=cl[:len(cl)-len(st)]
    stat['pre_T']+=any(x['kind']=='T' for x in pre)
print(stat)
d=collections.Counter(v['R'] for v in tails.values()); print(sorted(d.items())[:30], max(d))
for k,v in sorted(tails.items(),key=lambda kv:-kv[1]['R'])[:15]: print(k,v)
print([ (k,v) for k,v in tails.items() if v['T']][:20])
print(collections.Counter(m for v in tails.values() for m,_ in v['mn']).most_common(30))
json.dump(tails,open('tails.json','w'))
