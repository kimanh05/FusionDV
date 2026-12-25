from pathlib import Path
import json,runpy,importlib.util,collections
c=runpy.run_path(str(Path(__file__).parent/'atomic_arch_campaign.py'),run_name='lib');r=c['R'];o=c['O']
s=importlib.util.spec_from_file_location('bridge',r/'tests/round1e/cva6_verilator_bridge.py');b=importlib.util.module_from_spec(s);s.loader.exec_module(b)
results=json.loads((o/'results.json').read_text());counter=collections.Counter();paths=[]
for x in results:
    if x['coverage_merge']=='INCLUDED':
        p=o/'tests'/x['name']/'logs/round1b/coverage_smoke.dat';counter.update(b.read_covergroups(p));paths.append(str(p))
merged=b.read_covergroups(o/'validated_merged.dat')
diff=[{'bin':k,'sum':counter[k],'native':v} for k,v in merged.items() if counter[k]!=v]
print(json.dumps({'included':len(paths),'unique_paths':len(set(paths)),'diff_bins':len(diff),'samples':diff[:12],'same_hit_set':{k for k,v in counter.items() if v>0}=={k for k,v in merged.items() if v>0}},indent=2))
