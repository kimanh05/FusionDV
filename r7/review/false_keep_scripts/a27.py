from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
res=dict(led['results']);res.update(led['new_eligible'])
cache={}
def load_run(r):
    i=r['ids'][0]
    if i in cache: return cache[i]
    d=R+'/r7/audit/'+r['sha'][:16]; th=int(man[r['sha']]['tohost'],16)
    cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
    txt=gzip.open(d+'/spike.log.gz','rt',errors='replace').read()
    ref=oracle.parse_trace(txt,th)
    raw={}
    for m in re.finditer(r'core\s+0: 0x([0-9a-f]+) \(0x([0-9a-f]+)\) (\S+)',txt):
        raw[int(m[1],16)]=(int(m[2],16),m[3])
    st=oracle.committed_stream(cl)
    # events: list of traps with: cause,pc,tval,pre priv(prev R priv or handler), next R pc & priv, raw, mn
    ev=[]; csr=[]
    tvec={'m':0,'s':0}; prev=None; RR=[x for x in st if x['kind']=='R']
    n=len(st)
    # tvec tracking P
    for k,x in enumerate(st):
        if x['kind']=='P' and x['addr']==0x305: tvec['m']=x['value']
        if x['kind']=='P' and x['addr']==0x105: tvec['s']=x['value']
        if x['kind']=='R': prev=x
        if x['kind']=='T':
            nx=next((y for y in st[k+1:] if y['kind']=='R'),None)
            rw,mn=raw.get(x['pc'],(None,None))
            ev.append(dict(cause=x['cause'],pc=x['pc'],tval=x['tval'],pre=prev['priv'] if prev else None,nx=nx,raw=rw,mn=mn,tv=dict(tvec)))
    cache[i]=dict(st=st,R=RR,ev=ev,ref=ref,raw=raw)
    return cache[i]
ST=re.compile(r'^(c\.)?(sb|sh|sw|sd|fsw|fsd|fsh|c\.\w*s[wd]\w*)$')
def is_amo(m): return bool(m) and m.startswith('amo')
def is_sc(m): return bool(m) and m.startswith('sc.')
def is_lr(m): return bool(m) and m.startswith('lr.')
def isst(m): return bool(m) and bool(re.match(r'(c\.)?(f?s[bhwd])(sp)?$',m))
def isld(m): return bool(m) and bool(re.match(r'(c\.)?(f?l[bhwd]u?)(sp)?$',m))
def chk(b,run):
    g,p,n=b.split('.',2); ev=run['ev']; RR=run['R']; st=run['st']
    if g=='cg_exception':
        c=None
        m=re.search(r'cause(\d+)',n)
        if p=='cp_instruction_exception_cause':
            return any(e['cause']==int(m[1]) for e in ev)
        if p=='cp_load_exception_scenario':
            return any(e['cause']==int(m[1]) and isld(e['mn']) for e in ev)
        if p=='cp_store_exception_scenario':
            f={'store':isst,'SC':is_sc,'AMO':is_amo}[n.split('_')[0]]
            return any(e['cause']==int(m[1]) and f(e['mn']) for e in ev)
        if p=='cp_mem_side_effect':
            return any(e['cause'] in(6,7,15) and (isst(e['mn']) or is_sc(e['mn']) or is_amo(e['mn'])) for e in ev)
        if p=='cp_cause': return any(e['cause']==int(m[1]) for e in ev)
        if p=='cp_ecall_source':
            return any(e['cause']=={'U':8,'S':9,'M':11}[n] for e in ev)
        if p=='cp_target_priv':
            return any(e['cause'] in(8,9,11) and e['nx'] and e['nx']['priv']=={'M':3,'S':1}[n] for e in ev)
        if p=='cross_ecall_source_target':
            s,t=n.split('_x_')
            return any(e['cause']=={'U':8,'S':9,'M':11}[s] and e['nx'] and e['nx']['priv']=={'M':3,'S':1}[t] for e in ev)
        if p=='cp_tval_contract_scenario':
            if n.startswith('access'): return any(e['cause'] in(1,5,7) for e in ev)
            if n.startswith('page'): return any(e['cause'] in(12,13,15) for e in ev)
            if n.startswith('misaligned'): return any(e['cause'] in(0,4,6) for e in ev)
            if n.startswith('illegal'): return any(e['cause']==2 for e in ev)
    if g=='cg_trap_vector':
        if p=='cp_vector_csr': return any(e['nx'] and e['nx']['priv']=={'mtvec':3,'stvec':1}[n] for e in ev)
        if p=='cp_trap_kind': return any((e['cause']>>63==0) for e in ev)
        if p=='cp_vector_mode':
            return any(e['nx'] and (e['tv']['m' if e['nx']['priv']==3 else 's']&1)==(n=='Vectored') for e in ev)
        if p=='cross_vector_mode_csr_kind':
            a,c,k=n.split('_x_')
            pv=3 if c=='mtvec' else 1
            return any(e['nx'] and e['nx']['priv']==pv and (e['tv']['m' if pv==3 else 's']&1)==(a=='Vectored') and (e['cause']>>63==0)==(k=='exception') and e['nx']['pc']==(e['tv']['m' if pv==3 else 's']&~3) for e in ev)
        if p=='cross_mode_target_check':
            a=n.split('_x_')[0]
            return any(e['nx'] and (e['tv']['m' if e['nx']['priv']==3 else 's']&1)==(a=='Vectored') for e in ev)
        if p=='cp_target_check': return any(e['nx'] for e in ev)
    if g=='cg_trap_context':
        if p=='cp_delegation_scenario':
            if n=='U_exception_not_delegated_to_M': return any(e['cause']>>63==0 and e['pre']==0 and e['nx'] and e['nx']['priv']==3 for e in ev)
            if n=='U_exception_delegated_to_S': return any(e['cause']>>63==0 and e['pre']==0 and e['nx'] and e['nx']['priv']==1 for e in ev)
            if n.startswith('S_ECALL'): return any(e['cause']==9 and e['nx'] and e['nx']['priv']==3 for e in ev)
        if p in('cp_scratch_pattern','cp_scratch_csr','cross_scratch_csr_pattern'):
            C=[x for x in st if x['kind']=='C' and x['addr'] in(0x340,0x140) and not x['illegal'] and x['csr_kind']!='CK_READ']
            def code(v):
                if v==0: return 'pattern_0x0'
                if v==(1<<64)-1: return 'pattern_0xFFFFFFFFFFFFFFFF'
                if v&(v-1)==0: return 'walking_1_each_writable_bit[%d]'%(v.bit_length()-1)
                return None
            if p=='cp_scratch_csr': return any((x['addr']==0x340)==(n=='mscratch') for x in C)
            if p=='cp_scratch_pattern': return any(code(x['wval'])==n for x in C)
            a,c=n.split('_x_',1)
            return any((x['addr']==0x340)==(a=='mscratch') and code(x['wval'])==c for x in C)
    if g=='cg_privilege':
        if p=='cp_xret_scenario':
            a,t=n.split('_to_')
            for k,x in enumerate(RR[:-1]):
                if x['mn']=='I_'+a and RR[k+1]['priv']=={'M':3,'S':1,'U':0}[t]: return True
            return False
        if p=='cp_transition_scenario':
            if 'via' in n:
                f,t=n.split('_via_')[0].split('_to_'); op=n.split('_')[-1]
                for k,x in enumerate(RR[:-1]):
                    if x['mn']=='I_'+op and x['priv']=={'M':3,'S':1,'U':0}[f] and RR[k+1]['priv']=={'M':3,'S':1,'U':0}[t]: return True
                return False
            m=re.match(r'(U|S)_trap_to_(M|S)',n)
            return any(e['pre']=={'U':0,'S':1}[m[1]] and e['nx'] and e['nx']['priv']=={'M':3,'S':1}[m[2]] for e in ev)
    if g=='cg_atomic':
        if p=='cp_amo_opcode_width': return any(x['mn']=='I_'+n for x in RR)
        if p=='cp_lrsc_opcode': return any(x['mn']=='I_'+n for x in RR)
        if p=='cp_sc_outcome': return any(x['mn'].startswith('I_SC') and (x['result']==0)==(n=='success') for x in RR)
        if p in('cp_aq_rl',):
            q=int(n[-2:],2)
            return any((x['mn'].startswith(('I_LR','I_SC','I_AMO')) and (x['raw']>>25)&3==q) for x in RR)
        if p=='cross_aq_rl_main_ram':
            q=int(n[5:7],2)
            return any((x['mn'].startswith(('I_LR','I_SC','I_AMO')) and (x['raw']>>25)&3==q and 0x80000000<=x['opa']<0x90000000) for x in RR)
    if g=='cg_memory_map' and p=='cross_boundary_access':
        m=re.match(r'RAM_(start|middle|end_minus_1)_x_(\w+)',n)
        if not m: return None
        t={'start':0x80000000,'middle':0x88000000,'end_minus_1':0x8fffffff}[m[1]]
        for x in RR:
            mn=x['mn']
            if m[2]=='X':
                sz=2 if (x['raw']&3)!=3 else 4
                if x['pc']<=t<x['pc']+sz: return True
                continue
            if not x['ops_vld']: continue
            if m[2]=='R' and re.match(r'I_(F?L[BHWD]U?)$',mn):
                sz={'B':1,'H':2,'W':4,'D':8}[mn[-2] if mn.endswith('U') else mn[-1]]
                if x['vaddr']<=t<x['vaddr']+sz: return True
            if m[2]=='W' and re.match(r'I_(F?S[BHWD])$',mn):
                sz={'B':1,'H':2,'W':4,'D':8}[mn[-1]]
                if x['vaddr']<=t<x['vaddr']+sz: return True
            if m[2]=='AMO' and mn.startswith('I_AMO'):
                sz=8 if mn.endswith('D') else 4
                if x['opa']<=t<x['opa']+sz: return True
            if m[2]=='LRSC' and mn.startswith(('I_LR','I_SC')):
                sz=8 if mn.endswith('D') else 4
                if x['opa']<=t<x['opa']+sz: return True
        return False
    if g=='cg_perf' and p=='cp_counter_scenario' and ('trap' in n):
        return any(e['cause']==2 for e in ev)
    if g=='cg_sv39' and p=='cp_tvm_vmop_scenario' and n.startswith('TVM1'):
        return any(e['cause']==2 for e in ev)
    return None
tot=collections.Counter(); fail=[]; unk=collections.Counter()
for b,v in res.items():
    if v['verdict']!='KEEP': continue
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    rs=[chk(b,load_run(r)) for r in sp[:8]]
    if any(x is None for x in rs): unk['.'.join(b.split('.')[:2])]+=1; continue
    tot[b.split('.')[0]]+=1
    if not any(rs): fail.append((b,[r['ids'][0] for r in sp[:3]]))
    elif not all(rs): tot['partial']+=1; print('partial',b,sum(rs),len(rs),[r['ids'][0] for r,x in zip(sp,rs) if not x][:3])
print(sum(v for k,v in tot.items() if k!='partial'),tot)
print('FAIL',fail)
print('unchecked',sum(unk.values()),unk.most_common(40))
