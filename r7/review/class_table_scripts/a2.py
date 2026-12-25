from load import *
import pickle
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
rs=runs()
strict={}
cls=table['bins']
for r in rs:
    if r.get('classes') is None or o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation']): continue
    d=R/'r7/audit'/r['sha'][:16]
    clog=gzip.open(d/'cov_commit_hart_0.log.gz','rt',errors='replace').read()
    slog=gzip.open(d/'spike.log.gz','rt',errors='replace').read()
    ref=o.parse_trace(slog,int(m[r['sha']]['tohost'],16))
    rows=ref['rows']; st=o.committed_stream(o.parse_commit_log(clog))
    idx=0; flags=0; bad=[]
    for row in st:
        if row['kind']!='R': continue
        if idx>=len(rows): break
        rr=rows[idx]
        if row['pc']!=rr['pc']: break
        after=rr['csrs'].get(1,flags); logged=1 in rr['csrs']
        if not row['mn'].startswith('I_CSR'):
            if bool(row['fflags'])!=logged or (flags|row['fflags'])!=after: bad.append((hex(row['pc']),row['mn'],row['fflags'],flags,rr['csrs'].get(1)))
        flags=after; idx+=1
    strict[r['sha']]=bad
pickle.dump(strict,open('strict.pkl','wb'))
print(collections.Counter((r['classes']['FFLAGS']['status'],bool(strict[r['sha']])) for r in rs if r['sha'] in strict))
idx=collections.defaultdict(list)
for r in rs:
    if r['sha'] in strict:
        for b in r['hits']: idx[b].append(r)
lost=[]
allb=dict(led['results']); allb.update(led['new_eligible'])
for b,row in allb.items():
    if row['verdict']!='KEEP' or 'FFLAGS' not in row['required']: continue
    sup=[r for r in idx[b] if not o.unmet(b,cls,r['classes'],r['hits'][b],base)]
    s2=[r for r in sup if not strict[r['sha']]]
    if not s2: lost.append((b,len(sup),[(r['ids'][0],strict[r['sha']][:2]) for r in sup][:2]))
print(len(lost))
for x in lost: print(x)
hp=[(r['ids'][0],strict[r['sha']][:3]) for r in rs if r['sha'] in strict and strict[r['sha']] and r['classes']['FFLAGS']['status']=='PASS']
print(len(hp)); print(hp[:15])
