from load import *
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
rs=runs()
us=[r for r in rs if r.get('classes') and not o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
cls=table['bins']
allb=dict(led['results']); allb.update(led['new_eligible'])
idx=collections.defaultdict(list)
for r in us:
    for b in r['hits']: idx[b].append(r)
# F2 counts
pat={'I2F(rule74/98)':(r'cross_conv_opcode_boundary\.FCVT_(S|D)_(W|WU|L|LU)_x_','GPR_RESULT'),'F2I(rule73/97)':(r'cross_conv_opcode_boundary\.FCVT_(W|WU|L|LU)_(S|D)_x_','FPR_RESULT')}
for n,(p,c) in pat.items():
    tot=0;only=[];withfail=collections.Counter()
    for b,row in allb.items():
        if row['verdict']=='KEEP' and re.search(p,b):
            tot+=1
            sup=[r for r in idx[b] if not o.unmet(b,cls,r['classes'],r['hits'][b],base)]
            f=[r for r in sup if r['classes'][c]['status']=='FAIL']
            if f: withfail[b]=(len(f),len(sup))
            if len(f)==len(sup): only.append(b)
    print(n,'KEEP bins',tot,'with a FAIL-operand supporter',len(withfail),'only such',only, list(withfail.items())[:12])
for b in ('cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range','cg_extra_isa.cp_exact_opcode.C_SB','cg_extra_isa.cp_exact_opcode.C_SH'):
    print(b,allb.get(b),len(idx[b]),[r['ids'][0] for r in rs if b in (r['hits'] or {})][:5])
# FCVT_W_S zero
b='cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_zero'
for r in [x for x in rs if b in (x['hits'] or {})]:
    d=R/'r7/audit'/r['sha'][:16]
    rd=lambda n: gzip.open(d/n,'rt',errors='replace').read()
    ref=o.parse_trace(rd('spike.log.gz'),int(m[r['sha']]['tohost'],16))
    st=o.committed_stream(o.parse_commit_log(rd('cov_commit_hart_0.log.gz')))
    i=0;flags=0
    print('==',r['ids'][:2],o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation']),r['classes']['FFLAGS']['status'],r['classes']['FFLAGS']['mismatches'],r['classes']['GPR_RESULT']['status'])
    for row in st:
        if row['kind']!='R': continue
        if i>=len(ref['rows']): break
        y=ref['rows'][i]
        if row['pc']!=y['pc']: break
        aft=y['csrs'].get(1,flags)
        if row['mn']=='I_FCVT_W_S' and (row['opa']>>32)==0xffffffff and (row['opa']&0x7fffffff)==0:
            print('  ',hex(row['pc']),hex(row['opa']),'rm',row['rm'],'res',hex(row['result']),'dutff',row['fflags'],'before',flags,'c1',y['csrs'].get(1),'spike rd',y['writes'])
        flags=aft;i+=1
    print('   ffl first',r['classes']['FFLAGS']['first_mismatch'],'gpr',r['classes']['GPR_RESULT']['first_mismatch'])
# failed SC readback
r=[x for x in us if 'c70:239' in x['ids']][0]
d=R/'r7/audit'/r['sha'][:16]
ref=o.parse_trace(gzip.open(d/'spike.log.gz','rt',errors='replace').read(),int(m[r['sha']]['tohost'],16))['rows']
for i,y in enumerate(ref):
    op=y['opcode']
    if op&3==3 and op&0x7f==0x2f and (op>>27)==3 and not y['store']:
        print('failed SC',hex(y['pc']),y['writes'],'next ops',[(hex(z['pc']),z['load'] and hex(z['load']),z['store']) for z in ref[i+1:i+8]])
