from load import *
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
dirty={}
for b,v in res.items():
    if v['verdict']!='KEEP': continue
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    clean=[r for r in sp if all(c['status'] in('PASS','VACUOUS') or k=='INTERRUPT' for k,c in r['classes'].items())]
    if not clean:
        cnt=collections.Counter()
        for r in sp:
            for k,c in r['classes'].items():
                if c['status'] not in('PASS','VACUOUS'): cnt[k+':'+c['status']]+=1
        dirty[b]=(len(sp),dict(cnt),[r['ids'][0] for r in sp][:3])
print(len(dirty))
g=collections.Counter('.'.join(b.split('.')[:2]) for b in dirty)
print(g.most_common(80))
for b,v in sorted(dirty.items()): print(b,v)
