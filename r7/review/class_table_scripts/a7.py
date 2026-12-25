from load import *
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
rs=runs()
want=['remaining:006','remaining:007','c70:303','wt_f:003','wt_f:000','traps:008','traps:004','wt_b:009','traps:006','traps:005']
for r in rs:
    if not set(r['ids'])&set(want): continue
    bl=o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])
    d=R/'r7/audit'/r['sha'][:16]
    rd=lambda n: gzip.open(d/n,'rt',errors='replace').read()
    st=o.committed_stream(o.parse_commit_log(rd('cov_commit_hart_0.log.gz')))
    ref=o.parse_trace(rd('spike.log.gz'),int(m[r['sha']]['tohost'],16))
    print('==',r['ids'][:3],bl,{k:v['status'] for k,v in r['classes'].items() if v['status'] not in('PASS','VACUOUS')}, r['spike_args'])
    idx=0
    for row in st:
        if row['kind']=='R':
            if row['mn'] in('I_LB','I_LBU','I_LH','I_LHU','I_LW','I_LWU','I_LD','I_SB','I_SH','I_SW','I_SD','I_LR_W','I_SC_W','I_AMOSWAP_W') and row['vaddr']<0x80000000:
                y=ref['rows'][idx] if idx<len(ref['rows']) else None
                print('  R',hex(row['pc']),row['mn'],'va',hex(row['vaddr']),'res',hex(row['result']),'spike',y and (y['load'] and hex(y['load']),y['store'],y['writes']))
            idx+=1
        elif row['kind']=='T':
            print('  T',hex(row['pc']),hex(row['cause']),hex(row['tval']))
    print('  reftraps',[(t['cause'],hex(t['epc']),t['tval'] and hex(t['tval'])) for t in ref['traps']][:6])
