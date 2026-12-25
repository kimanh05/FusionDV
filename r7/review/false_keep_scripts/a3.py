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
# FFLAGS presence check: DUT flags vs Spike-logged c1 on non-CSR rows
stat=collections.Counter(); ex=[]
for r in usable:
    cl,ref=get(r)
    st=oracle.committed_stream(cl); rows=ref['rows']; idx=0; flags=0
    for row in st:
        if row['kind']!='R': continue
        if idx>=len(rows): break
        y=rows[idx]
        if row['pc']!=y['pc']: stat['align']+=1; break
        after=y['csrs'].get(1,flags); logged=1 in y['csrs']
        fp=row['mn'].startswith('I_F') and not row['mn'].startswith('I_FENCE')
        if fp and not row['mn'].startswith('I_CSR'):
            raised=after&~flags
            d=row['fflags']
            stat['fp_rows']+=1
            if logged and d==0: stat['spike_logged_dut0']+=1; ex.append(('spike_only',r['ids'][0],row['mn'],hex(row['pc']),bin(flags),bin(after)))
            if d and not logged: stat['dut_flag_no_spike_log']+=1; ex.append(('dut_only',r['ids'][0],row['mn'],hex(row['pc']),bin(d),bin(flags)))
            if d and logged and (d&flags): stat['flag_already_sticky']+=1
            if d and d&~raised: stat['dut_flag_stale_covered']+=1
        flags=after; idx+=1
print(stat)
print(ex[:40])
json.dump(ex,open('fflag_ex.json','w'))
