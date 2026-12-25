from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
stat=collections.Counter(); ex=[]
for r in us:
    d=R+'/r7/audit/'+r['sha'][:16]
    th=int(man[r['sha']]['tohost'],16)
    rtl=oracle.parse_trace(gzip.open(d+'/trace_rvfi_hart_00.dasm.gz','rt',errors='replace').read(),th)
    ref=oracle.parse_trace(gzip.open(d+'/spike.log.gz','rt',errors='replace').read(),th)
    rows=list(rtl['rows'])
    for t in ref['traps']:
        i=t['index']
        if i<len(rows) and rows[i]['pc']==t['epc'] and (i>=len(ref['rows']) or ref['rows'][i]['pc']!=t['epc']):
            x=rows[i]
            stat['dropped']+=1
            if x['store']: stat['dropped_with_store']+=1; ex.append((r['ids'][0],hex(x['pc']),hex(x['opcode']),t['cause'],hex(x['store'][0]),hex(x['store'][1])))
            if x['load'] is not None: stat['dropped_with_load']+=1
            if x['writes']: stat['dropped_with_write']+=1
            del rows[i]
print(stat); print(ex[:12])
d=R+'/r7/audit/'
