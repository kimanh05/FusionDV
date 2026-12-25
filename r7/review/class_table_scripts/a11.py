from load import *
import copy
res=json.load(open('patched.json'))
pc={s:c for s,_,c in res}
rs=[r for r in runs() if r['sha'] in pc]
print('status GPR',collections.Counter(c['GPR_RESULT']['status'] for c in pc.values()),'TVAL',collections.Counter(c['TRAP_TVAL']['status'] for c in pc.values()))
cls=table['bins']
idx=collections.defaultdict(list)
for r in rs:
    for b in r['hits']: idx[b].append(r)
allb=dict(led['results']); allb.update(led['new_eligible'])
def run(tbl,bs,label):
    out={}
    for b in bs:
        sup=[r for r in idx[b] if not o.unmet(b,tbl,pc[r['sha']],r['hits'][b],bs_base)]
        out[b]=len(sup)
    k=sum(1 for b in led['results'] if out.get(b,0))
    print(label,'KEEP',k,'PENDING',len(led['results'])-k)
    return out
bs_base=base
s1=run(cls,cls,'S1 oracle only')
print('conv group',collections.Counter(b.split('.')[0] for b in led['results'] if s1[b] and led['results'][b]['verdict']!='KEEP'))
print('uncredited now KEEP',[b for b in cls if b not in led['results'] and s1[b] and b not in led['new_eligible']])
t=copy.deepcopy(cls)
def drop(b,c):
    t[b]=[x for x in t[b] if x!=c]
perf=[b for b in t if b.startswith('cg_perf') and 'MICROARCH' in t[b] and not ('event_select' in b or 'mcountinhibit' in b)]
print(perf)
for b in perf: drop(b,'MICROARCH')
mm=[b for b in t if b.startswith('cg_memory_map') and 'MICROARCH' in t[b] and re.search(r'(CLINT|PLIC|BOOTROM_start_x_R|BOOTROM_start$)',b)]
print(mm)
for b in mm:
    drop(b,'MICROARCH')
    if b.endswith('_x_R'): t[b].append('GPR_RESULT')
base2=dict(base); base2.pop('cg_memory_map.cross_boundary_access.RAM_start_x_X')
bs_base=base2
s2=run(t,t,'S2 oracle+table+baseline')
rest=collections.Counter()
for b,row in led['results'].items():
    if not s2[b]:
        best=None
        for r in idx[b]:
            u=o.unmet(b,t,pc[r['sha']],r['hits'][b],base2)
            if best is None or len(u)<len(best): best=u
        rest[(b.split('.')[0],'+'.join(best) if best is not None else 'ONLY_IN_VOID_RUNS')]+=1
print(rest.most_common())
for b in sorted(led['results']):
    if not s2[b] and b.split('.')[0] in('cg_perf','cg_csr','cg_memory_map'): print(b)
