from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
def pmatch(a,sz,cfg,addr):
    first=-1;nm=0
    for k in range(8):
        c=(cfg>>(8*k))&0xff; m=(c>>3)&3; hit=False
        if m==1:
            lo=0 if k==0 else addr[k-1]<<2
            hi=addr[k]<<2
            hit= a>=lo and a+sz<=hi
        elif m==3:
            t=0; v=addr[k]
            while v&1 and t<54: v>>=1;t+=1
            lg=t+3
            lo=(addr[k]<<2)&~((1<<lg)-1)
            hit=a>=lo and a+sz<=lo+(1<<lg)
        if hit:
            nm+=1
            if first<0: first=k
    return first,nm
bins=[b for b,v in res.items() if v['verdict']=='KEEP' and b.startswith(('cg_pmp.cp_pmp_permission_scenario','cg_pmp.cp_pmp_priority_lock'))]
PMPRUN=set()
for b in bins:
    for r in us:
        if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base): PMPRUN.add(r['ids'][0])
byid={r['ids'][0]:r for r in us}
found=collections.defaultdict(set)
mn_active=collections.Counter()
for rid in PMPRUN:
    r=byid[rid]
    d=R+'/r7/audit/'+r['sha'][:16]
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    st=oracle.committed_stream(cl)
    cfg=0;addr=[0]*8;ms=0
    for x in st:
        if x['kind']=='P':
            if x['addr']==0x3a0: cfg=x['value']
            elif 0x3b0<=x['addr']<=0x3b7: addr[x['addr']-0x3b0]=x['value']
            elif x['addr'] in(0x300,0x100): ms=x['value']
        elif x['kind']=='R':
            active=any(((cfg>>(8*k))>>3)&3 for k in range(8))
            sz=2 if (x['raw']&3)!=3 else 4
            acc=[('X',x['pc'],sz,x['priv'])]
            mn=x['mn']
            if x['ops_vld']:
                m=re.match(r'I_(F?L[BHWD]U?)$',mn)
                if m: acc.append(('R',x['vaddr'],{'B':1,'H':2,'W':4,'D':8}[mn[-2] if mn.endswith('U') else mn[-1]],x['priv']))
                m=re.match(r'I_(F?S[BHWD])$',mn)
                if m: acc.append(('W',x['vaddr'],{'B':1,'H':2,'W':4,'D':8}[mn[-1]],x['priv']))
            for t,a,s,p in acc:
                k,nm=pmatch(a,s,cfg,addr)
                if k<0:
                    if p==3 and active: found['M_no_match_allow'].add(rid)
                    continue
                c=(cfg>>(8*k))&0xff; L=c>>7
                if p==3 and not L: continue
                if t=='R' and c&1: found['R_allow_load'].add(rid)
                if t=='X' and c&4: found['X_allow_fetch'].add(rid)
                if t=='W' and c&2: found['W_allow_store'].add(rid)
                if nm>1: found['overlap_lowest_index_wins'].add(rid)
                if L and p==3 and ((t=='X' and c&4) or (t=='R' and c&1) or (t=='W' and c&2)): found['locked_permission_applies_to_M'].add(rid)
for b in bins:
    n=b.split('.')[-1]
    sup=[r['ids'][0] for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    print(n,len(sup),'reconstructed',len(set(sup)&found[n]) if n in found else 'n/a', sorted(set(sup)&found[n])[:3] if n in found else '')
