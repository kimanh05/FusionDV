from load import *
m={e['sha']:e for e in json.load(open(R/'r7/corpus/manifest.json'))['elfs']}
rs=[r for r in runs() if r.get('classes') and not o.run_blockers(r.get('dut_success'),r.get('spike_rc')==0,r.get('classes'),r['deviation'])]
cls=table['bins']
idx=collections.defaultdict(list)
for r in rs:
    for b in r['hits']: idx[b].append(r)
F3={2:'W',3:'D'}; F5={0:'AMOADD',1:'AMOSWAP',4:'AMOXOR',0xc:'AMOAND',8:'AMOOR',0x10:'AMOMIN',0x14:'AMOMAX',0x18:'AMOMINU',0x1c:'AMOMAXU',3:'SC'}
good=collections.defaultdict(set); bad=collections.Counter(); allinst=collections.Counter()
ex=[]
for r in rs:
    if r['classes']['STORE_MEM']['status']!='PASS': continue
    d=R/'r7/audit'/r['sha'][:16]
    ref=o.parse_trace(gzip.open(d/'spike.log.gz','rt',errors='replace').read(),int(m[r['sha']]['tohost'],16))['rows']
    for i,y in enumerate(ref):
        op=y['opcode']
        if op&3==3 and op&0x7f==0x2f and y['store']:
            f5=(op>>27)&0x1f; w=F3.get((op>>12)&7,'?'); name=f"{F5.get(f5,f5)}_{w}"
            a=y['store'][0]; allinst[name]+=1
            res=None
            for j in range(i+1,len(ref)):
                z=ref[j]
                if z['load']==a or (z['load'] is not None and abs(z['load']-a)<8 and z['load']&~7==a&~7):
                    res=('load',z['load']==a,[k for k in z['writes']],hex(z['pc']),hex(z['opcode'])); break
                if z['store'] and z['store'][0]&~7==a&~7:
                    res=('store',hex(z['pc'])); break
            if res and res[0]=='load' and res[1] and res[2]:
                good[name].add(r['sha'])
            else:
                bad[(name,str(res and res[0]))]+=1
                if len(ex)<10: ex.append((r['ids'][0],name,hex(y['pc']),hex(a),res))
print(allinst); print(bad.most_common(30)); print(ex)
for b in sorted(cls):
    if b.startswith('cg_atomic.cp_amo_opcode_width') or b.startswith('cg_atomic.cp_sc_outcome') or 'cp_lrsc_opcode.SC' in b:
        sup=[r for r in idx[b] if not o.unmet(b,cls,r['classes'],r['hits'][b],base)]
        n=b.split('.')[-1]
        print(b,'sup',len(sup),'readback-proven',len([r for r in sup if r['sha'] in good.get(n,())]), [r['ids'][0] for r in sup][:3])
