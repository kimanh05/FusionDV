from pathlib import Path
base=Path.home()/'riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv/pygen/pygen_src'
p=base/'isa/riscv_instr.py';s=p.read_text()
s=s.replace('cls.instr_category[items]', 'cls.instr_category[items.name if hasattr(items, "name") else items]').replace('if items in cls.instr_category:', 'if (items.name if hasattr(items, "name") else items) in cls.instr_category:')
s=s.replace('cls.instr_group[items]', 'cls.instr_group[items.name if hasattr(items, "name") else items]').replace('if items in cls.instr_group:', 'if (items.name if hasattr(items, "name") else items) in cls.instr_group:')
p.write_text(s)
p=base/'riscv_amo_instr_lib.py';s=p.read_text().replace('self.sc_instr = riscv_instr.get_rand_instr(include_instr = allowed_sc_instr)', 'self.sc_instr = riscv_instr.get_rand_instr(include_instr = [riscv_instr_name_t.SC_D if self.lr_instr.instr_name == riscv_instr_name_t.LR_D else riscv_instr_name_t.SC_W])')
p.write_text(s)
