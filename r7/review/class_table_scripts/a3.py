from load import *
import pickle
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
rs=runs()
cls=table['bins']
us=[r for r in rs if r.get('classes') and not o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
ev=collections.defaultdict(set) # bin -> set of sha where discriminating instance exists
BIT={'NV':16,'DZ':8,'OF':4,'UF':2,'NX':1}
for r in us:
    if r['classes']['FFLAGS']['status'] not in ('PASS',): continue
    d=R/'r7/audit'/r['sha'][:16]
    clog=gzip.open(d/'cov_commit_hart_0.log.gz','rt',errors='replace').read()
    slog=gzip.open(d/'spike.log.gz','rt',errors='replace').read()
    ref=o.parse_trace(slog,int(m[r['sha']]['tohost'],16))
    rows=ref['rows']; st=o.committed_stream(o.parse_commit_log(clog))
    idx=0; flags=0
    for row in st:
        if row['kind']!='R': continue
        if idx>=len(rows): break
        rr=rows[idx]
        if row['pc']!=rr['pc']: break
        after=rr['csrs'].get(1,flags)
        mn=row['mn']
        ff=row['fflags']
        if not mn.startswith('I_CSR') and o.FP_FLAG_OP.match(mn):
            pre='f' if mn.endswith('_S') or '_S_' in mn else 'd'
            if re.match(r'I_F(ADD|SUB|MUL|DIV|SQRT)_(S|D)$',mn):
                g='cg_f_ext_arith' if mn.endswith('S') else 'cg_d_ext_arith'
                for n,b in BIT.items():
                    if ff&b and not flags&b: ev[g+'.cp_fflag.'+n].add(r['sha'])
            mm=re.match(r'I_FCVT_(W|WU|L|LU)_(S|D)$',mn)
            if mm and ff&16:
                g='cg_f_ext_conv' if mm[2]=='S' else 'cg_d_ext_conv'
                name=f"FCVT_{mm[1]}_{mm[2]}_x_just_below_min_or_above_max"
                if not flags&16: ev[g+'.cross_conv_opcode_boundary.'+name].add(r['sha'])
        flags=after; idx+=1
idx=collections.defaultdict(list)
for r in us:
    for b in r['hits']: idx[b].append(r)
for b in sorted(cls):
    if '.cp_fflag.' in b and 'fp_ctrl' not in b or 'just_below' in b and 'cross' in b:
        sup=[r for r in idx[b] if not o.unmet(b,cls,r['classes'],r['hits'][b],base)]
        e=[r for r in sup if r['sha'] in ev[b]]
        print(b, led['results'].get(b,led['new_eligible'].get(b,{})).get('verdict'), 'sup',len(sup),'discriminating',len(e), [r['ids'][0] for r in sup][:3] if not e else '')
