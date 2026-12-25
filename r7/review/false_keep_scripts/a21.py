from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
CL={0:'zero',1:'one',(1<<64)-1:'all_ones',1<<63:'min_signed',(1<<63)-1:'max_signed'}
def cl(v,alu):
    c=CL.get(v,'other')
    if alu and c in('one','other'): return 'other_legal'
    if not alu and c=='other': return 'other_legal'
    return c
RT=set('ADD SUB SLL SLT SLTU XOR SRL SRA OR AND ADDW SUBW SLLW SRLW SRAW'.split())
Rr={}
def rows_of(r):
    i=r['ids'][0]
    if i in Rr: return Rr[i]
    d=R+'/r7/audit/'+r['sha'][:16]
    cl_=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    Rr[i]=[x for x in oracle.committed_stream(cl_) if x['kind']=='R']
    return Rr[i]
out=[]
bins=[b for b,v in res.items() if v['verdict']=='KEEP' and (b.startswith('cg_rv64i_alu.') or b.startswith('cg_m_ext.'))]
print(len(bins))
def match(b,x):
    g,p,n=b.split('.',2); mn=x['mn'][2:]
    if g=='cg_rv64i_alu':
        if p in('cp_opcode','cp_w_opcode'): return mn==n
        if p=='cross_opcode_operand':
            o,c=n.split('_x_')
            if mn!=o: return False
            s=[cl(x['opa'],True)]+([cl(x['opb'],True)] if mn in RT else [])
            return c in s
        if p=='cross_w_opcode_result_sign':
            o,c=n.split('_x_')
            return mn==o and ((x['result']>>31)&1)==int(c[-1])
        return None
    if g=='cg_m_ext':
        if p in('cp_mul_opcode','cp_div_opcode'): return mn==n
        if p=='cross_div_opcode_divisor_zero':
            o,c=n.split('_x_')
            w=mn.endswith('W')
            dz=(x['opb']&0xffffffff if w else x['opb'])==0
            return mn==o and dz==(c=='divisor_zero')
        if p=='cross_div_opcode_signed_overflow':
            o,c=n.split('_x_')
            w=mn.endswith('W')
            ov=((x['opa']&0xffffffff)==0x80000000 and (x['opb']&0xffffffff)==0xffffffff) if w else (x['opa']==1<<63 and x['opb']==(1<<64)-1)
            return mn==o and ov==(c=='signed_overflow')
        return None
un=collections.Counter()
for b in bins:
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    nz=z=0; nomatch=False
    for r in sp:
        for x in rows_of(r):
            m=match(b,x)
            if m is None: nomatch=True; break
            if m:
                if x['rd']: nz+=1
                else: z+=1
        if nomatch: break
    if nomatch: un['.'.join(b.split('.')[:2])]+=1; continue
    if nz==0: out.append((b,len(sp),z))
print(un); print(out)
