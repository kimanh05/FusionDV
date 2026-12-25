from pathlib import Path
p=Path.home()/'riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv/pygen/pygen_src/isa/riscv_instr.py'
s=p.read_text().replace('instr_h = copy.deepcopy(cls.instr_template[name])','instr_h = cls.instr_template[name].__class__() if cls.instr_template[name].group in [riscv_instr_group_t.RV32A, riscv_instr_group_t.RV64A] else copy.deepcopy(cls.instr_template[name])')
s=s.replace('random.randrange(0, len(include_instr) - 1)','random.randrange(len(include_instr))').replace('random.randrange(0, len(allowed_instr) - 1)','random.randrange(len(allowed_instr))').replace('random.randrange(0, len(cls.instr_names) - 1)','random.randrange(len(cls.instr_names))')
p.write_text(s)
