from load import *
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
rs=runs()
agg=collections.Counter(); byrun={}
irq=[]
ff_hole=collections.Counter(); ff_ex=[]
for r in rs:
    if r.get('classes') is None or o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation']): continue
    d=R/'r7/audit'/r['sha'][:16]
    clog=gzip.open(d/'cov_commit_hart_0.log.gz','rt',errors='replace').read()
    slog=gzip.open(d/'spike.log.gz','rt',errors='replace').read()
    ref=o.parse_trace(slog,int(m[r['sha']]['tohost'],16))
    rows=ref['rows']; st=o.committed_stream(o.parse_commit_log(clog))
    idx=0; last=None; sk=collections.Counter(); flags=0
    for row in st:
        if idx>=len(rows) and row['kind']=='R': break
        if row['kind']=='R':
            rr=rows[idx]
            if row['pc']!=rr['pc']: break
            after=rr['csrs'].get(1,flags)
            logged=1 in rr['csrs']
            if not row['mn'].startswith('I_CSR'):
                if o.FP_FLAG_OP.match(row['mn']):
                    # strong check: spike logs fflags iff op raised flags
                    if bool(row['fflags'])!=logged:
                        ff_hole[(r['ids'][0],row['mn'])]+=1
                        if len(ff_ex)<40: ff_ex.append((r['ids'][0],hex(row['pc']),row['mn'],row['fflags'],flags,rr['csrs'].get(1)))
            flags=after
            last=rr['csrs']; idx+=1
        elif row['kind']=='P':
            a=o.CSR_ALIAS.get(row['addr'],row['addr'])
            if last is None or (a not in last and not(a==3 and 1 in last and 2 in last)):
                sk[('P',hex(row['addr']))]+=1
        elif row['kind']=='C' and not row['illegal'] and row['csr_kind']!='CK_READ' and row['addr'] not in o.LOGGED_CSRS:
            sk[('C',hex(row['addr']))]+=1
        elif row['kind']=='T' and row['cause']>>63:
            irq.append((r['ids'][0],hex(row['pc']),hex(row['cause']),idx))
    byrun[r['sha']]=(r['ids'],sk,r['classes']['CSR_STATE']['status'])
    for k,v in sk.items(): agg[k]+=1
print(agg.most_common(60))
print(len(irq),irq[:30])
print('ffhole runs',len(set(k[0] for k in ff_hole)),sum(ff_hole.values()))
print(ff_hole.most_common(30))
print(ff_ex[:30])
import pickle; pickle.dump(byrun,open('byrun.pkl','wb'))
