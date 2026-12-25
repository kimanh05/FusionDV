from pathlib import Path
p=Path.home()/'riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv/pygen/pygen_src/riscv_amo_instr_lib.py'
s=p.read_text().replace('    def gen_amo_instr(self):\n        for i in range(self.num_amo):','    def gen_amo_instr(self):\n        base_regs = list(self.rs1_reg)\n        for i in range(self.num_amo):')
s=s.replace('vsc.rangelist(self.rs1_reg)', 'vsc.rangelist(base_regs)')
p.write_text(s)
