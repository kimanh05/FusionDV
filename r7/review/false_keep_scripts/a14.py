from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
res=dict(led['results']);res.update(led['new_eligible'])
def get(r):
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    return oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
F5={0:'AMOADD',1:'AMOSWAP',2:'LR',3:'SC',4:'AMOXOR',8:'AMOOR',12:'AMOAND',16:'AMOMIN',20:'AMOMAX',24:'AMOMINU',28:'AMOMAXU'}
def mnem(op):
    return F5.get(op>>27,'?')+('_D' if (op>>12)&7==3 else '_W')
bins=[b for b,v in res.items() if v['verdict']=='KEEP' and b.startswith('cg_atomic.cp_amo_opcode_width')]+[b for b,v in res.items() if v['verdict']=='KEEP' and b.startswith(('cg_atomic.cp_sc_outcome.success','cg_atomic.cp_lrsc_opcode.SC'))]
need={}
info=collections.defaultdict(lambda:collections.Counter())
runstat={}
for b in bins:
    sp=[r for r in us if b in r['hits'] and not oracle.unmet(b,tbl,r['classes'],r['hits'][b],base)]
    name=b.split('.')[-1]
    for r in sp:
        rid=r['ids'][0]
        if rid not in runstat:
            ref=get(r); rows=ref['rows']; out=[]
            for i,y in enumerate(rows):
                op=y['opcode']
                if op&0x7f==0x2f and op&3==3 and y['store']:
                    a=y['store'][0]; w=8 if (op>>12)&7==3 else 4
                    verdict='no_later_access'
                    for j in range(i+1,len(rows)):
                        z=rows[j]
                        # overlapping store first => overwritten
                        if z['load'] is not None and abs(z['load']-a)<8:
                            rd=(z['opcode']>>7)&31
                            lw=None
                            if z['load']==a:
                                f3=(z['opcode']>>12)&7
                                verdict='readback_rd%s_w%s'%('0' if rd==0 else 'x', 'full' if z['writes'] or (z['opcode']&0x7f==0x2f) else '?')
                                if z['opcode']&3!=3: verdict='readback_c'
                            else: verdict='near_load'
                            break
                        if z['store'] is not None and abs(z['store'][0]-a)<w and z['load'] is None:
                            verdict='overwritten_before_read'; break
                    out.append((mnem(op),verdict,(op>>7)&31,hex(y['pc'])))
            runstat[rid]=out
        for m,v,rd,pc in runstat[rid]:
            if m==name or (name=='success' and m.startswith('SC')) or (name in('SC_W','SC_D') and m==name):
                info[b][v]+=1; info[b]['rd0' if rd==0 else 'rdX']+=1
    need[b]=len(sp)
for b in bins: print(b,need[b],dict(info[b]))
