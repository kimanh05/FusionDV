from load import *
import gzip,json,re
from fractions import Fraction as Fr
import cva6_fp_ref as ref
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
def rne(x,fmt):
    # round Fraction to bits (RNE). x!=0
    eb,fb=ref.FORMATS[fmt]
    if x==0: return 0
    neg=x<0; m=abs(x)
    bias=(1<<(eb-1))-1; emin=1-bias; emax=bias
    e=m.numerator.bit_length()-m.denominator.bit_length()
    while Fr(2)**e>m: e-=1
    while Fr(2)**(e+1)<=m: e+=1
    ee=max(e,emin)
    q=m/(Fr(2)**(ee-fb))
    k=q.numerator//q.denominator; rem=q-k
    if rem>Fr(1,2) or (rem==Fr(1,2) and k&1): k+=1
    if k>=(1<<(fb+1)): k>>=1; ee+=1
    if ee>emax: bits=((1<<eb)-1)<<fb
    elif k<(1<<fb): bits=k  # subnormal
    else: bits=((ee+bias)<<fb)|(k&((1<<fb)-1))
    return bits|(int(neg)<<(eb+fb))
def val(bits,fmt):
    t=ref.decode(bits,fmt); return t
for g,fmt,mask in (('cg_f_ext_fma','S',(1<<32)-1),('cg_d_ext_fma','D',(1<<64)-1)):
    b=g+'.cp_fused_discriminator.case_where_fused_result_differs_from_mul_then_add'
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    good=[]
    for r in sp:
        d=R+'/r7/audit/'+r['sha'][:16]
        cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
        st=oracle.committed_stream(cl)
        n=0;gd=0
        for x in st:
            if x['kind']=='R' and re.match(r'I_FN?M(ADD|SUB)_'+fmt,x['mn']) and x['rm']==0 and x['ops_vld']:
                A,B,C=[v&mask for v in (x['opa'],x['opb'],x['imm'])]
                da,db,dc=[val(v,fmt) for v in (A,B,C)]
                if any(t[0]!='num' for t in (da,db,dc)): continue
                a,b_,c=[(-1 if t[1] else 1)*t[2] if False else t[2] for t in (da,db,dc)]
                # decode returns signed? normalise
                n+=1
                mn=x['mn']
                sa,sb=1,1
                p=rne(a*b_,fmt)
                pv=val(p,fmt)
                if pv[0]!='num': continue
                pp=pv[2]
                sgn={'I_FMADD':(1,1),'I_FMSUB':(1,-1),'I_FNMSUB':(-1,1),'I_FNMADD':(-1,-1)}[mn[:-2]]
                u=rne(sgn[0]*pp+sgn[1]*c,fmt); res=x['result']&mask
                exact=rne(sgn[0]*a*b_+sgn[1]*c,fmt)
                if u!=res and exact==res: gd+=1
        good.append((r['ids'][0],n,gd))
    print(b,good)
