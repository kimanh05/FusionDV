from audit import C,BASE,F
from pathlib import Path
import re,json
queries={
'core/decoder.sv':[(722,760)],'core/compressed_decoder.sv':[(604,629)],
'src/cov/perf_cov.sv':[(67,155)],'src/cov/compressed_cov.sv':[(35,69),(90,140)],
'core/perf_counters.sv':[(145,232)],'core/load_store_unit.sv':[(280,355)]}
for f,ranges in queries.items():
 p=C/f
 if not p.exists(): continue
 print(f)
 for n,s in enumerate(p.read_text().splitlines(),1):
  if any(a<=n<=b for a,b in ranges): print(n,s)
for n in ('reaudit_exact','reaudit_directed'):
 d=sorted(F.glob(f'reports/{n}*'))[-1]
 for r in json.loads((d/'results.json').read_text()):
  if r['name'] not in {'zext_h','compressed_zext_h','unmapped_read','unmapped_write','hpm3','mcycle'}:continue
  for f in ('dut.log','spike.log','trace_rvfi_hart_00.dasm'):
   t=(Path(r['directory'])/f).read_text(errors='replace')
   print(r['name'],f,[l for l in t.splitlines() if re.search(r'decerr|response errored|exception|trap_|80000028.*(9c69|080343bb)',l,re.I)][-16:])
