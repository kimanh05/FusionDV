from load import *
rs=[r for r in runs() if r.get('classes') and not o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
cls=table['bins']
idx=collections.defaultdict(list)
for r in rs:
    for b in r['hits']: idx[b].append(r)
allb=dict(led['results']); allb.update(led['new_eligible'])
out=collections.defaultdict(list)
for b,row in allb.items():
    if row['verdict']!='KEEP': continue
    sup=[r for r in idx[b] if not o.unmet(b,cls,r['classes'],r['hits'][b],base)]
    for c in row['required']:
        if c in('COMMIT_FLOW','INTERRUPT','FP_OPERAND_BOX'): continue
        n=[r for r in sup if r['classes'][c]['status']=='PASS']
        if not n:
            out[c].append((b,len(sup),','.join(x[:4] for x in row['required'])))
for c,v in out.items():
    print('==',c,'all supporters VACUOUS',len(v))
    for x in v: print('  ',x)
