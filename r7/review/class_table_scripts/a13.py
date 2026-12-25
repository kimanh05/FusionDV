from load import *
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
res=json.load(open('patched.json'))
pc={s:c for s,_,c in res}
rs=[r for r in runs() if r['sha'] in pc]
cls=table['bins']
idx=collections.defaultdict(list)
for r in rs:
    for b in r['hits']: idx[b].append(r)
lost=[b for b,row in led['results'].items() if row['verdict']=='KEEP' and not any(not o.unmet(b,cls,pc[r['sha']],r['hits'][b],base) for r in idx[b])]
print('lost',lost)
lost2=[b for b,row in led['new_eligible'].items() if not any(not o.unmet(b,cls,pc[r['sha']],r['hits'][b],base) for r in idx[b])]
print('lost new_eligible',lost2)
b='cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range'
print(cls[b])
for r in idx[b]:
    print(r['ids'][:2],o.unmet(b,cls,r['classes'],r['hits'][b],base),{k:r['classes'][k]['status'] for k in cls[b] if k in r['classes']})
    d=R/'r7/audit'/r['sha'][:16]
    rd=lambda n: gzip.open(d/n,'rt',errors='replace').read()
    ref=o.parse_trace(rd('spike.log.gz'),int(m[r['sha']]['tohost'],16))
    st=o.committed_stream(o.parse_commit_log(rd('cov_commit_hart_0.log.gz')))
    i=0;flags=0
    for row in st:
        if row['kind']!='R': continue
        if i>=len(ref['rows']): break
        y=ref['rows'][i]
        if row['pc']!=y['pc']: break
        aft=y['csrs'].get(1,flags)
        if row['mn']=='I_FCVT_S_WU' and row['opa']&0xffffffff==0xffffffff:
            print('   ',hex(row['pc']),hex(row['opa']),'rm',row['rm'],'res',hex(row['result']),'dutff',row['fflags'],'before',flags,'c1',y['csrs'].get(1),'spike',y['writes'])
        flags=aft;i+=1
# failed SC later load in c70:239
r=[x for x in rs if 'c70:239' in x['ids']][0]
d=R/'r7/audit'/r['sha'][:16]
ref=o.parse_trace(gzip.open(d/'spike.log.gz','rt',errors='replace').read(),int(m[r['sha']]['tohost'],16))['rows']
st=[x for x in o.committed_stream(o.parse_commit_log(gzip.open(d/'cov_commit_hart_0.log.gz','rt',errors='replace').read())) if x['kind']=='R']
res=[]
for i,(x,y) in enumerate(zip(st,ref)):
    if x['mn'] in('I_SC_W','I_SC_D') and not y['store']:
        a=x['opa']; later=[j for j in range(i+1,len(ref)) if ref[j]['load'] is not None and ref[j]['load']&~7==a&~7]
        res.append((hex(x['pc']),hex(a),bool(later)))
print(res)
