from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
bins=[b for b in res if 'CZERO' in b or 'Zicond' in b or 'Zcb' in b or '.C_' in b]
for b in bins: print(b,res[b]['verdict'],res[b]['supporters'],res[b]['hits'],res[b]['example'],res[b]['required'])
c=collections.Counter()
for r in us:
    for b in bins:
        if b in r['hits']:
            c[(tuple(r['spike_args']))]+=1
            break
print(c)
byid={i:r for r in runs for i in r['ids']}
r=byid['c70:308']
print(r['spike_args'],r['commits'],r['hits'].get('cg_extra_isa.cp_exact_opcode.CZERO_EQZ'))
d=R+'/r7/audit/'+r['sha'][:16]
for l in gzip.open(d+'/spike.log.gz','rt',errors='replace'):
    if 'cmov' in l or 'czero' in l or 'ISA' in l or '0e62d3b3' in l: print(l.rstrip()[:110])
