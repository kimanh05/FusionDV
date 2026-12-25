from load import *
res=json.load(open('patched.json'))
pc={s:c for s,_,c in res}
rs=[r for r in runs() if r['sha'] in pc]
cls=table['bins']
idx=collections.defaultdict(list)
for r in rs:
    for b in r['hits']: idx[b].append(r)
allb=dict(led['results']); allb.update(led['new_eligible'])
new=[]
for b in cls:
    if b in allb and allb[b]['verdict']=='KEEP': continue
    sup=[r for r in idx[b] if not o.unmet(b,cls,pc[r['sha']],r['hits'][b],base)]
    if sup: new.append((b,b in led['results'],len(sup),[r['ids'][0] for r in sup][:3]))
print('newly KEEP total',len(new))
print('uncredited that become KEEP:')
for x in new:
    if not x[1]: print('  ',x)
# which of newly KEEP depend on 0x320 waiver
byrun=__import__('pickle').load(open('byrun.pkl','rb'))
w320={s for s,(ids,sk,st) in byrun.items() if ('P','0x320') in sk}
print([byrun[s][0][:2] for s in w320])
dep=[]
for x in new:
    b=x[0]
    sup=[r for r in idx[b] if not o.unmet(b,cls,pc[r['sha']],r['hits'][b],base)]
    if all(r['sha'] in w320 for r in sup): dep.append(b)
print('depend only on mcountinhibit waiver',dep)
for b in cls:
    if 'mcountinhibit' in b or 'cp_hpm_access.machine' in b or 'noncanonical' in b:
        print(b,allb.get(b,{}).get('verdict'),allb.get(b,{}).get('supporters'),cls[b])
# minstret / misa mismatches
for r in rs:
    if 'cg_perf.cp_counter_scenario.minstret_read' in r['hits'] or 'cg_csr.cp_id_csr.misa' in r['hits']:
        print(r['ids'][:2],r['classes']['GPR_RESULT']['status'],r['classes']['GPR_RESULT']['mismatches'],r['classes']['GPR_RESULT']['first_mismatch'], [k for k in ('cg_perf.cp_counter_scenario.minstret_read','cg_csr.cp_id_csr.misa') if k in r['hits']])
