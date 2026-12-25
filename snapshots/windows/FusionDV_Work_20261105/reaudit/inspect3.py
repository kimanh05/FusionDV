from pathlib import Path
H=Path.home(); F=H/'fusiondv-cva6-integration-v110'; C=H/'riscv-tools/cva6-pulp-v1.0.0'
for path in [F/'tools/directed_standard_hpm_20261105.py',C/'src/cov/csr_cov.sv',C/'src/cov/pmp_cov.sv']:
 print(path)
 for n,s in enumerate(path.read_text().splitlines(),1):
  if path.suffix=='.py' and n<=145 or any(x in s for x in ('hpm','cfg_v','MPP','cp_status','mstatus','PMPCFG2')): print(n,s)
