from load import *
import gzip,re,json,struct
runs=load()
byid={i:r for r in runs for i in r['ids']}
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
usable=[r for r in runs if not oracle.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    return cl,ref
ex=json.load(open('fflag_ex.json'))
by=collections.Counter((e[1]) for e in ex)
print(len(by))
cs=collections.Counter()
for rid in by:
    cs[byid[rid]['classes']['FFLAGS']['status']]+=by[rid]
print(cs)
print(collections.Counter((e[0],e[2],byid[e[1]]['classes']['FFLAGS']['status']) for e in ex))
print([ (k, byid[k]['classes']['FFLAGS']['first_mismatch']) for k in list(by)[:6]])
for rid,pc in (('c70:027','0x800006d6'),('c70:027','0x80001676'),('c70:027','0x800024d2'),('c70:027','0x800025a6'),('FP:iso018','0x80000028')):
    r=byid[rid]; cl,ref=get(r)
    st=oracle.committed_stream(cl); i=0
    for row in st:
        if row['kind']!='R': continue
        if hex(row['pc'])==pc:
            print(rid,row); print('  spike',{k:(hex(v) if isinstance(v,int) else v) for k,v in ref['rows'][i].items()})
            break
        i+=1
