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
stat=collections.Counter(); ex=collections.defaultdict(list)
NOREG=re.compile(r'I_(LUI|AUIPC|JAL$|ECALL|EBREAK|FENCE|WFI|MRET|SRET|UNKNOWN|CSR)')
FPX=re.compile(r'I_F(ADD|SUB|MUL|DIV|SQRT|MIN|MAX|N?M(ADD|SUB)|SGNJ|EQ|LT|LE|CLASS|CVT_(W|WU|L|LU)_|MV_X)')
for r in us:
    cl,ref=get(r); st=oracle.committed_stream(cl); rows=ref['rows']; idx=0; X={}
    for row in st:
        if row['kind']!='R': continue
        if idx>=len(rows): break
        y=rows[idx]
        if row['pc']!=y['pc']: break
        mn=row['mn']
        if row['ops_vld']:
            st_op=re.match(r'I_(SB|SH|SW|SD|FSW|FSD)$',mn) 
            if st_op and y['store']:
                stat['st']+=1
                if row['vaddr']!=y['store'][0]:
                    stat['st_bad']+=1; ex['st'].append((r['ids'][0],mn,hex(row['pc']),hex(row['vaddr']),hex(y['store'][0])))
            if mn.startswith(('I_LR','I_SC','I_AMO')):
                a=y['store'][0] if y['store'] else y['load']
                stat['at']+=1
                if a is not None and row['opa']!=a:
                    stat['at_bad']+=1; ex['at'].append((r['ids'][0],mn,hex(row['pc']),hex(row['opa']),hex(a)))
            if not NOREG.match(mn) and not FPX.match(mn) and not mn.startswith('I_F') and row['rs1'] and row['rs1'] in X:
                # int op: opa==rs1
                stat['ia']+=1
                if row['opa']!=X[row['rs1']]:
                    stat['ia_bad']+=1; ex['ia'].append((r['ids'][0],mn,hex(row['pc']),hex(row['opa']),hex(X[row['rs1']]),r['classes']['GPR_RESULT']['status']))
        for k,v in y['writes'].items():
            if k[0]=='x': X[int(k[1:])]=v
        idx+=1
print(stat)
for k,v in ex.items():
    print(k,len(v),collections.Counter(e[1] for e in v).most_common(12)); print(v[:8])
