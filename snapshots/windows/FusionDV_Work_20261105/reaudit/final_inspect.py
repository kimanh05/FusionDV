from audit import C,F,OUT
from pathlib import Path
import re,json
p=C/'work-ver-cov/Variane_testharness__verFiles.dat'
line=next(x for x in p.read_text().splitlines() if x.startswith('C '))
print(line[:4200])
for p in (C/'core/load_store_unit.sv', C/'core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv',C/'corev_apu/tb/ariane_testharness.sv'):
 for i,s in enumerate(p.read_text().splitlines(),1):
  if re.search(r'LR_D|LR_W|ST_ADDR_MISALIGNED|default_mst|default_port|NrCommitPorts|CVA6Config.*(CExt|HExt|BExt|Zcb|PMP)',s): print(p.relative_to(C),i,s)
d=sorted(F.glob('reports/reaudit_directed_final*'))[-1]
for r in json.loads((d/'results.json').read_text()):
 if r['name'] not in {'mcycle','minstret','hpm3','pmp_na4','c_ebreak'}: continue
 print(r['name'],r.get('strict_first_mismatch'))
 p=Path(r['directory'])
 for f in ('spike.log','trace_rvfi_hart_00.dasm'):
  print(f,[s for s in (p/f).read_text().splitlines() if re.search(r'exception|3a0|pmpcfg0|mhpmcounter3|mcountinhibit|mcause|mepc',s,re.I)][-12:])
