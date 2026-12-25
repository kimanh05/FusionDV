from load import *
import copy
res=json.load(open('patched.json'))
pc={s:c for s,_,c in res}
rs=[r for r in runs() if r['sha'] in pc]
cls=table['bins']
def verdict(classes_of, tbl, label):
    idx=collections.defaultdict(list)
    for r in rs:
        for b in r['hits']: idx[b].append(r)
    out={}
    for b,row in led['results'].items():
        sup=[r for r in idx[b] if not o.unmet(b,tbl,classes_of(r),r['hits'][b],base)]
        if sup: v=('KEEP',None)
        else:
            best=None
            for r in idx[b]:
                u=o.unmet(b,tbl,classes_of(r),r['hits'][b],base)
                if best is None or len(u)<len(best): best=u
            v=('PENDING','+'.join(best) if best else 'ONLY_IN_VOID_RUNS')
        out[b]=v
    print(label,collections.Counter(v[0] for v in out.values()))
    return out
base0=verdict(lambda r:r['classes'],cls,'current')
p1=verdict(lambda r:pc[r['sha']],cls,'oracle patch')
print('now KEEP by group',collections.Counter(b.split('.')[0] for b in p1 if p1[b][0]=='KEEP' and base0[b][0]!='KEEP'))
print('lost',[b for b in p1 if p1[b][0]!='KEEP' and base0[b][0]=='KEEP'])
print('residual',collections.Counter((b.split('.')[0],p1[b][1]) for b in p1 if p1[b][0]!='KEEP').most_common())
json.dump(p1,open('p1.json','w'))
for b in sorted(p1):
    if p1[b][0]!='KEEP' and b.split('.')[0] in('cg_perf','cg_csr','cg_pmp','cg_interrupt','cg_trap_vector') and p1[b][1]!='ONLY_IN_VOID_RUNS': print(b,p1[b][1])
