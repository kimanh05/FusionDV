from pathlib import Path
import json,shutil,sys
from audit import F,OUT,sha
sys.path.insert(0,str(F/'tools'))
import directed_standard_remaining_20261105 as previous
R=previous.runner
base=F/'reports/directed_standard_remaining_20261105'
out=Path(sys.argv[1]).resolve()
out.mkdir()
R.fp.m.O=out
original=json.loads((base/'results.json').read_text())
inventory={r['name']:r for r in json.loads((base/'inventory.json').read_text())}
results=[]
for i,r in enumerate(original):
    if r.get('contract_pass'): continue
    name=r['name']
    test=dict(inventory[name])
    target=out/'tests'/name
    shutil.copytree(Path(r['elf']).parent,target)
    elf=target/Path(r['elf']).name
    assert sha(elf)==sha(r['elf'])==r['elf_sha256']
    test['elf']=str(elf)
    test['spike_command']=r['spike_command'][:-1]+[str(elf)]
    row=R.fp.run((i,test))
    results.append(row)
    R.fp.m.save(out/'results.json',results)
    print(name,row['strict_first_tohost'],flush=True)
R.fp.m.save(OUT/'replay_summary.json',dict(wsl_directory=str(out),tests=results))
