from pathlib import Path
import json,re,collections
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027'
results=json.loads((o/'results.json').read_text());triage=[]
for r in results:
    if r['status']=='PASS':continue
    d=o/'tests'/r['name'];p=d/'trace_rvfi_hart_00.dasm'
    lines=p.read_text(errors='replace').splitlines() if p.exists() else []
    traps=collections.Counter(x for x in lines if 'exception @' in x)
    pcs=collections.Counter(re.findall(r'^core\s+0: (0x[0-9a-f]+)', '\n'.join(lines),re.M))
    diffs=[]
    if (d/'dut.signature').exists() and (d/'spike.signature').exists():
        a=(d/'dut.signature').read_text().split();b=(d/'spike.signature').read_text().split()
        diffs=[{'word':i,'dut':x,'spike':y} for i,(x,y) in enumerate(zip(a,b)) if x!=y]
    triage.append({'test':r['name'],'status':r['status'],'reference_returncode':r.get('reference',{}).get('returncode'),'dut_returncode':r.get('dut',{}).get('returncode'),'top_traps':traps.most_common(5),'most_frequent_pcs':pcs.most_common(5),'signature_difference_count':len(diffs),'first_signature_differences':diffs[:12],'tail':lines[-6:]})
(o/'failure_triage.json').write_text(json.dumps(triage,indent=2)+'\n')
print(json.dumps(triage,indent=2))
