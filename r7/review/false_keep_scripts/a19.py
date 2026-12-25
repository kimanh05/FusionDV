from load import *
import gzip,re,json
runs=load(); us=usable_runs(runs)
byid={i:r for r in runs for i in r['ids']}
man={x['sha']:x for x in json.load(open(R+'/r7/corpus/manifest.json'))['elfs']}
r=byid['c70:027']
d=R+'/r7/audit/'+r['sha'][:16]
cl=oracle.parse_commit_log(gzip.open(d+'/cov_commit_hart_0.log.gz','rt',errors='replace').read())
st=oracle.committed_stream(cl)
print(r['hits'].get('cg_memory_map.cross_boundary_access.RAM_start_x_W'),r['hits'].get('cg_memory_map.cp_boundary_address.RAM_start'))
for x in st:
    if x['kind']=='R' and x['mn'] in('I_SB','I_SH','I_SW','I_SD','I_FSW','I_FSD') and x['vaddr']>>3==0x80000000>>3: print(x)
print(open(d+'/dut.log').read()[:300])
print(r['spike_args'], man[r['sha']].get('tohost'), man[r['sha']].keys())
