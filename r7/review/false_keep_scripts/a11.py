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
for r in us:
    cl,ref=get(r); st=oracle.committed_stream(cl); rows=ref['rows']; idx=0
    X={};F={}
    cls=r['classes']
    for row in st:
        if row['kind']!='R': continue
        if idx>=len(rows): break
        y=rows[idx]; mn=row['mn']
        if row['pc']!=y['pc']: break
        wr=y['writes']
        # result compare
        if row['we_gpr'] and row['rd']:
            k=f"x{row['rd']}"
            v=wr.get(k)
            if v is not None:
                stat['res_x']+=1
                if v!=row['result']:
                    stat['res_x_bad']+=1; ex['res_x'].append((r['ids'][0],mn,hex(row['pc']),hex(row['result']),hex(v),cls['GPR_RESULT']['status']))
        if row['we_fpr']:
            k=f"f{row['rd']}"; v=wr.get(k)
            if v is not None:
                stat['res_f']+=1
                if v!=row['result']:
                    stat['res_f_bad']+=1; ex['res_f'].append((r['ids'][0],mn,hex(row['pc']),hex(row['result']),hex(v),cls['FPR_RESULT']['status']))
            else: stat['res_f_noref']+=1
        # operand
        if row['ops_vld'] and mn.startswith('I_F') and not mn.startswith('I_FENCE'):
            m=re.match(r'I_F(ADD|SUB|MUL|DIV|SQRT|MIN|MAX|MADD|MSUB|NMADD|NMSUB|SGNJ|SGNJN|SGNJX|EQ|LT|LE|CLASS|CVT_W|CVT_WU|CVT_L|CVT_LU|MV_X)_?(S|D|W)?',mn)
            def chk(val,reg,tag):
                if reg in F:
                    stat['op_'+tag]+=1
                    if F[reg]!=val:
                        stat['op_bad_'+tag]+=1; ex['op'].append((r['ids'][0],mn,hex(row['pc']),tag,hex(val),hex(F[reg]),))
            raw=row['raw']; rs1=(raw>>15)&31; rs2=(raw>>20)&31; rs3=(raw>>27)&31
            if not (raw&3==3): pass
            elif re.match(r'I_F(ADD|SUB)_',mn):
                chk(row['opb'],rs1,'addA'); chk(row['imm'],rs2,'addB')
            elif re.match(r'I_F(MUL|DIV|MIN|MAX|SGNJN?X?|EQ|LT|LE)_',mn):
                chk(row['opa'],rs1,'a'); chk(row['opb'],rs2,'b')
            elif re.match(r'I_F(N?M(ADD|SUB))_',mn):
                chk(row['opa'],rs1,'a'); chk(row['opb'],rs2,'b'); chk(row['imm'],rs3,'c')
            elif re.match(r'I_FSQRT|I_FCLASS|I_FCVT_(W|WU|L|LU)_|I_FMV_X',mn):
                chk(row['opa'],rs1,'a')
        for k,v in wr.items():
            if k[0]=='x': X[int(k[1:])]=v
            else: F[int(k[1:])]=v
        idx+=1
print(stat)
for k,v in ex.items():
    print(k,len(v),collections.Counter(e[1] for e in v).most_common(12),collections.Counter(e[-1] for e in v).most_common(5)); print(v[:10])
json.dump(ex,open('opres.json','w'))
