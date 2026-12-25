from load import *
import gzip,re,json
runs=load()
usable=[r for r in runs if not oracle.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    return cl,ref
FL={'NV':16,'DZ':8,'OF':4,'UF':2,'NX':1}
res=dict(led['results']);res.update(led['new_eligible'])
flagbins={b:v for b,v in res.items() if '.cp_fflag.' in b and b.startswith(('cg_f_ext_arith','cg_d_ext_arith'))}
print({k:(v['verdict'],v['supporters']) for k,v in flagbins.items()})
sup={b:[r for r in usable if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)] for b in flagbins}
allruns={r['sha']:r for rs in sup.values() for r in rs}
print(len(allruns))
# per run: events
ev=collections.defaultdict(lambda: collections.Counter())
rows6=[]
for r in usable:
    s=r['classes']['FFLAGS']['status']
    if s not in('PASS','VACUOUS'): continue
    cl,ref=get(r)
    st=oracle.committed_stream(cl); rows=ref['rows']; idx=0; flags=0
    for row in st:
        if row['kind']!='R': continue
        if idx>=len(rows): break
        y=rows[idx]
        after=y['csrs'].get(1,flags); logged=1 in y['csrs']
        mn=row['mn']
        ari=re.match(r'I_F(ADD|SUB|MUL|DIV|SQRT)_(S|D)$',mn)
        if ari:
            g='cg_f_ext_arith' if ari[2]=='S' else 'cg_d_ext_arith'
            d=row['fflags']
            for n,m in FL.items():
                if d&m:
                    if (after&~flags)&m: ev[(r['sha'],g,n)]['proven']+=1
                    elif logged: ev[(r['sha'],g,n)]['sticky_logged']+=1
                    else: ev[(r['sha'],g,n)]['hidden_nolog']+=1
            if d==0:
                ev[(r['sha'],g,'none')]['spike_logged' if logged else 'proven']+=1
        if mn.startswith('I_F') and not mn.startswith('I_FENCE') and row['fflags'] and not logged:
            rows6.append((r['ids'][0],mn,hex(row['pc']),hex(row['opa']),hex(row['opb']),hex(row['imm']),hex(row['fflags']),bin(flags),row['rm']))
        flags=after; idx+=1
print(rows6)
for b in flagbins:
    g=b.split('.')[0]; n=b.split('.')[-1]
    t=collections.Counter()
    best=collections.Counter()
    for r in sup[b]:
        c=ev.get((r['sha'],g,n),collections.Counter())
        t.update(c)
        best['proven_run']+=bool(c['proven'])
    print(b,dict(t),dict(best),len(sup[b]))
