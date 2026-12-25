from load import *
import gzip,json,re
import cva6_fp_ref as ref
runs=load(); us=usable_runs(runs)
RMN={0:'RNE',1:'RTZ',2:'RDN',3:'RUP',4:'RMM'}
res=dict(led['results']);res.update(led['new_eligible'])
# event index: (group, mn, cls) -> run ids w/ exact agreement
EV=collections.defaultdict(set); BAD=[]
stat=collections.Counter()
def s64(v): return v-(1<<64) if v>>63 else v
def s32(v):
    v&=0xffffffff
    return v-(1<<32) if v>>31 else v
for r in us:
    d=R+'/r7/audit/'+r['sha'][:16]
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    rid=r['ids'][0]
    for x in oracle.committed_stream(cl):
        if x['kind']!='R' or not x['ops_vld']: continue
        m=re.match(r'I_FCVT_(W|WU|L|LU)_(S|D)$',x['mn'])
        if m and x['rm'] in RMN:
            tgt,fmt=m[1],m[2]
            bits=ref.unbox(x['opa']) if fmt=='S' else x['opa']
            rr,ff=ref.float_to_int(bits,fmt,tgt,RMN[x['rm']])
            stat['f2i']+=1
            ok=(rr&((1<<64)-1))==x['result'] and ff==x['fflags']
            if not ok:
                stat['f2i_bad']+=1; BAD.append((rid,x['mn'],hex(x['pc']),hex(x['opa']),x['rm'],hex(x['result']),hex(rr&((1<<64)-1)),hex(x['fflags']),hex(ff),r['classes']['FFLAGS']['status'],r['classes']['GPR_RESULT']['status']))
            continue
        m=re.match(r'I_FCVT_(S|D)_(W|WU|L|LU)$',x['mn'])
        if m and x['rm'] in RMN:
            fmt,src=m[1],m[2]
            v=x['opa']
            if src=='W': v=s32(v)
            elif src=='WU': v&=0xffffffff
            elif src=='L': v=s64(v)
            bits,ff=ref.int_to_float(v,fmt,RMN[x['rm']])
            exp=(bits|(0xffffffff<<32)) if fmt=='S' else bits
            stat['i2f']+=1
            if exp!=x['result'] or ff!=x['fflags']:
                stat['i2f_bad']+=1; BAD.append((rid,x['mn'],hex(x['pc']),hex(x['opa']),x['rm'],hex(x['result']),hex(exp),hex(x['fflags']),hex(ff),r['classes']['FFLAGS']['status'],r['classes']['FPR_RESULT']['status']))
print(stat)
print(collections.Counter((b[1],b[-2],b[-1]) for b in BAD).most_common(30))
print([b for b in BAD if b[-2]!='FAIL' and b[-1]!='FAIL'][:20])
