from pathlib import Path
p=Path.home()/'riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv/pygen/pygen_src/riscv_amo_instr_lib.py'
s=p.read_text().replace('self.amo_instr[i].rd.inside(vsc.rangelist(self.rs1_reg))','self.amo_instr[i].rd.not_inside(vsc.rangelist(self.rs1_reg))')
s=s.replace('        with self.lr_instr.randomize_with():','        base_reg = self.rs1_reg[0]\n        with self.lr_instr.randomize_with():')
s=s.replace('# self.lr_instr.rs1 == self.rs1_reg[0]  # TODO Getting error','self.lr_instr.rs1 == base_reg').replace('# self.sc_instr.rs1 == self.rs1_reg[0]  # TODO','self.sc_instr.rs1 == base_reg')
s=s.replace('# self.lr_instr.rd != self.rs1_reg[0]  # TODO','self.lr_instr.rd != base_reg').replace('# self.sc_instr.rd != self.rs1_reg[0]  # TODO','self.sc_instr.rd != base_reg')
p.write_text(s)
