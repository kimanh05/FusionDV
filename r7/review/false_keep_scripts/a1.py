from load import *
runs=load()
usable=[r for r in runs if not oracle.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
print(len(runs),len(usable))
print('classes cmp to table', tbl==json.load(open(R+'/fusiondv-cva6-integration-v110/configs/wt_oracle_classes.json'))['bins'])
# for each KEEP bin compute supporters and vacuity: classes that are VACUOUS in ALL supporters
vac=collections.Counter(); ex={}
out=[]
res=dict(led['results']); res.update(led['new_eligible'])
for b,v in res.items():
    if v['verdict']!='KEEP': continue
    sup=[r for r in usable if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    needed=oracle.required_classes(b,tbl)
    for c in needed:
        if c in ('FP_OPERAND_BOX',): continue
        if all(r['classes'][c]['status']=='VACUOUS' for r in sup):
            vac[c]+=1; ex.setdefault(c,[]).append(b)
            out.append((b,c,len(sup)))
print(vac)
for c,l in ex.items():
    g=collections.Counter('.'.join(x.split('.')[:2]) for x in l)
    print(c,g.most_common(60))
import json as j; j.dump(out,open(SP+'/allvac.json','w'))
