from pathlib import Path
import json,csv
H=Path.home(); F=H/'fusiondv-cva6-integration-v110'; C=H/'riscv-tools/cva6-pulp-v1.0.0'
p=F/'reports/directed_standard_irq_followup_20261105'
print((p/'protected_sha256.json').read_text()[:4500])
print([x for x in (p/'remaining_standard.tsv').read_text().splitlines() if 'pmpcfg2' in x or 'retire_2' in x or 'hpmcounter' in x][:35])
print([x for x in (p/'scope_exclusions.tsv').read_text().splitlines() if 'pmpcfg2' in x or 'retire_2' in x][:30])
print(json.loads((F/'reports/directed_standard_remaining_20261105/results.json').read_text())[0]['spike_command'])
for path,low,high in [('src/cov/pmp_cov.sv',24,64),('core/csr_regfile.sv',2484,2505),('core/csr_regfile.sv',2570,2590),('src/cov/cva6_cov_defines.svh',1,55),('corev_apu/tb/ariane_testharness.sv',687,704)]:
 print(path)
 for n,s in enumerate((C/path).read_text().splitlines(),1):
  if low<=n<=high: print(n,s)
