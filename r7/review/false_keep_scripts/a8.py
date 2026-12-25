from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    return cl,ref
res=dict(led['results']);res.update(led['new_eligible'])
for b,v in sorted(res.items()):
    if b.startswith('cg_csr.cp_id') or b.startswith('cg_csr.cp_access_class') or b.startswith('cg_csr.cp_csr_addr') or 'WARL' in b or b.startswith('cg_csr.cross_csr_legality'):
        print(b,v['verdict'],v['reason'],v['supporters'],v['hits'],v['example'][:2])
ids={'cg_csr.cp_id_csr.misa':0x301,'cg_csr.cp_id_csr.mvendorid':0xf11,'cg_csr.cp_id_csr.marchid':0xf12,'cg_csr.cp_id_csr.mimpid':0xf13,'cg_csr.cp_id_csr.mhartid':0xf14,'cg_csr.cp_id_csr.mconfigptr':0xf15,'cg_pmp.cp_cfg_register.pmpcfg2_entries8_15':0x3a2}
for b,a in ids.items():
    if b not in res or res[b]['verdict']!='KEEP': print('skip',b, res.get(b,{}).get('verdict')); continue
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    print(b,len(sp))
    for r in sp[:6]:
        cl,ref=get(r); st=oracle.committed_stream(cl)
        rows=[]
        idx=-1
        for i,x in enumerate(st):
            if x['kind']=='R': idx+=1; last=x
            if x['kind']=='C' and x['addr']==a:
                y=ref['rows'][idx] if idx<len(ref['rows']) else None
                rows.append((x['csr_kind'],x['illegal'],hex(x['rdata']),'rd',last['rd'] if last['pc']==x['pc'] else '?', y['writes'] if y else None))
        print('  ',r['ids'][0],r['classes']['GPR_RESULT']['status'],r['classes']['GPR_RESULT']['compared'],rows[:6])
