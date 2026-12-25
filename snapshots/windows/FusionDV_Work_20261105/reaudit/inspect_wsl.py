from pathlib import Path
import json,re
H=Path.home(); C=H/'riscv-tools/cva6-pulp-v1.0.0'; F=H/'fusiondv-cva6-integration-v110'
p=sorted(F.glob('reports/reaudit_failed*'))[-1]
r=json.loads((p/'results.json').read_text())
print(p, r[0].keys())
for x in r:
    print(x['name'], x['original_elf_sha256']==x['replay_elf_sha256'], x.get('directory'), [(k,v) for k,v in x.items() if 'mismatch' in k or 'strict' in k])
for pat,regex in [('src/cov/*.sv',r'pmpcfg2|pmp_config|pmpcfg.*WARL|retire_2|sample.*issue|MPP_H'),('core/csr_regfile.sv',r'PMPCFG2|NrPMPEntries|MCOUNTEREN'),('core/include/*pkg.sv',r'ISSUE_WIDTH\s*=|CVA6ConfigNrCommitPorts'),('Makefile.coverage.local',r'COVERIGN|TARGET_CFG|coverage'),('corev_apu/tb/*sv',r'ariane_soc::(UART|CLINT)|AXI.*[Ee]rr')]:
 for f in C.glob(pat):
    for n,s in enumerate(f.read_text(errors='replace').splitlines(),1):
        if re.search(regex,s,re.I): print(f.relative_to(C),n,s.strip())
