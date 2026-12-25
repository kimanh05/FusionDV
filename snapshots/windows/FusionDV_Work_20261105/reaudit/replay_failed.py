from pathlib import Path
import json,sys
F=Path.home()/'fusiondv-cva6-integration-v110'
sys.path.insert(0,str(F/'tools'))
import directed_standard_remaining_20261105 as previous
R=previous.runner
base=F/'reports/directed_standard_remaining_20261105'
out=Path(sys.argv[1]).resolve()
out.mkdir()
R.fp.m.O=out
import shutil, hashlib
shutil.copy2(base/'test.ld',out/'test.ld')
rows=json.loads((base/'results.json').read_text())
failed={r['name']:r for r in rows if not r.get('contract_pass')}
print([(k,r.get('strict_first_tohost')) for k,r in failed.items()],flush=True)
results=[]
for i,(name,body,targets,gate) in enumerate(previous.programs()):
    if name not in failed: continue
    test=R.sc.prior.make_test(out,name,body,targets)
    if test['compile_returncode']:
        results.append(test)
    else:
        if name in {'zext_h','compressed_zext_h'}:
            test['spike_command'][-2]='--isa=rv64gc_zbb'+('_zcb' if name.startswith('compressed') else '')
        test['original_elf_sha256']=hashlib.sha256(Path(failed[name]['elf']).read_bytes()).hexdigest()
        test['replay_elf_sha256']=hashlib.sha256(Path(test['elf']).read_bytes()).hexdigest()
        results.append(R.fp.run((i,test)))
    R.fp.m.save(out/'results.json',results)
    print(name,results[-1].get('strict_first_tohost'),results[-1].get('deviations'),flush=True)
