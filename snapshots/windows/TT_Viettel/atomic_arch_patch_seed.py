from pathlib import Path
import shutil
b=Path.home()/'riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv/pygen/pygen_src'
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027/backups'
p=b/'test/riscv_instr_base_test.py'
if not (o/p.name).exists():shutil.copy2(p,o/p.name)
s=p.read_text().replace('        random.seed(rand_seed)','        random.seed(rand_seed)\n        from vsc.model.rand_state import RandState\n        cfg.set_randstate(RandState.mkFromSeed(rand_seed))')
p.write_text(s)
p=b/'isa/riscv_instr.py';s=p.read_text().replace("'{} {}, 0x{}, {}'", "'{} {}, 0x{:x}, {}'");p.write_text(s)
