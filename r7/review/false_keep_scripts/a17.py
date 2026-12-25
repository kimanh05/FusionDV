from load import *
import gzip,json,re
runs=load(); us=usable_runs(runs)
res=dict(led['results']);res.update(led['new_eligible'])
def cls32(b):
    if b==0: return 'pos_zero'
    if b==0x80000000: return 'neg_zero'
    if b==0x3f800000: return 'pos_one'
    if b==0xbf800000: return 'neg_one'
    if b==0x7f800000: return 'pos_inf'
    if b==0xff800000: return 'neg_inf'
    return None
def isnan(b): return ((b>>23)&0xff)==0xff and (b&0x7fffff)!=0
want=[b for b,v in res.items() if v['verdict']=='KEEP' and re.match(r'cg_f_ext_(arith\.cp_f32_value_class|misc\.cp_f32_special_class)\.',b)]
print(len(want))
ops={}
out={}
for b in want:
    g=b.split('.')[0]; name=b.split('.')[-1]
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    if name not in('qnan','snan','pos_zero','neg_zero','pos_inf','neg_inf','pos_one','neg_one'): out[b]=len(sp); continue
    boxed=0; unboxed=0
    for r in sp:
        rid=r['ids'][0]
        if rid not in ops:
            d=R+'/r7/audit/'+r['sha'][:16]
            cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
            L=[]
            for x in oracle.committed_stream(cl):
                if x['kind']!='R' or not x['ops_vld']: continue
                m=x['mn']
                if re.match(r'I_F(ADD|SUB)_S',m): s=[x['opb'],x['imm']]
                elif re.match(r'I_F(MUL|DIV|MIN|MAX|SGNJN?X?|EQ|LT|LE)_S',m): s=[x['opa'],x['opb']]
                elif re.match(r'I_F(SQRT|CLASS)_S',m): s=[x['opa']]
                else: continue
                ar='arith' if re.match(r'I_F(ADD|SUB|MUL|DIV|SQRT)_S',m) else 'misc'
                for v in s: L.append((ar,v))
            ops[rid]=L
        a='arith' if 'arith' in g else 'misc'
        f=False
        for ar,v in ops[rid]:
            if ar!=a: continue
            bx=(v>>32)==0xffffffff
            lo=v&0xffffffff if bx else 0x7fc00000
            c=cls32(lo)
            if name=='qnan' and isnan(lo) and lo>>22&1:
                if bx: boxed+=1
                else: unboxed+=1
            elif name=='snan' and isnan(lo) and not lo>>22&1: boxed+=1
            elif c==name: boxed+=1
    out[b]=(len(sp),boxed,unboxed)
for k,v in out.items(): print(k,v)
