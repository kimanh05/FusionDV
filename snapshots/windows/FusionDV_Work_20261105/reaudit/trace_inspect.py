from pathlib import Path
import json,re,sys
from audit import F,C,OUT
sys.path.insert(0,str(F/'tools'))
import directed_standard_traps_runner_20261105 as R
for name in ('directed','replay'):
 d=json.loads((OUT/(name+'_summary.json')).read_text())
 for row in d['tests']:
    if name=='directed' and row['name'].endswith('_negative'): continue
    p=Path(row['directory']); print(row['name'],[x.name for x in p.iterdir()])
    if name=='directed':
        sym=R.fp.m.symbols(Path(d['wsl_directory'])/'tests'/row['name']/'test.elf')
        trace,_=R.fp.parse(p/'trace_rvfi_hart_00.dasm',sym['tohost'])
        print([(x['pc'],x['opcode'],x['writes']) for x in trace if (int(x['opcode'],16)&127)==115])
    else:
        for f in p.glob('*.dasm'):
            if 'rvfi' in f.name: continue
            print('\n'.join([line for line in f.read_text().splitlines() if re.search(r'trap|illegal|exception|9c69|080343bb|50000000',line,re.I)][-12:]))
for p,pat in [('core/store_unit.sv',r'MISALIGNED|ACCESS_FAULT|LR_D'),('core/mmu_sv39/mmu.sv',r'ACCESS_FAULT|is_store'),('core/decoder.sv',r'ZEXTH|ZEXT_H|PACK|RVB'),('core/compressed_decoder.sv',r'zext|RVZCB'),('src/cov/csr_cov.sv',r's_field\('),('Makefile.coverage.local',r'.')]:
 f=C/p
 if not f.is_file(): continue
 print(p)
 for i,s in enumerate(f.read_text().splitlines(),1):
    if re.search(pat,s,re.I): print(i,s)
