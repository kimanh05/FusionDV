from pathlib import Path
import shutil
b=Path.home()/'riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv/pygen/pygen_src'
o=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027/backups'
p=b/'isa/riscv_instr.py';s=p.read_text();start=s.index('        idx = BitArray',s.index('    def get_rand_instr('));end=s.index('\n    @classmethod',start)
s=s[:start]+'''        def names(values):
            result = set()
            for value in values:
                if isinstance(value, (list, tuple)):
                    result.update(names(value))
                else:
                    result.add(value.name if hasattr(value, "name") else value)
            return result
        candidates = list(cls.instr_names)
        if include_instr:
            allowed = names(include_instr)
            candidates = [n for n in candidates if n.name in allowed]
        if include_category:
            allowed = names(include_category)
            candidates = [n for n in candidates if cls.instr_template[n].category.name in allowed]
        if include_group:
            allowed = names(include_group)
            candidates = [n for n in candidates if cls.instr_template[n].group.name in allowed]
        excluded = names(exclude_instr)
        categories = names(exclude_category)
        groups = names(exclude_group)
        candidates = [n for n in candidates if n.name not in excluded
                      and cls.instr_template[n].category.name not in categories
                      and cls.instr_template[n].group.name not in groups]
        if not candidates:
            raise ValueError("No legal instruction matches include/exclude filters")
        name = random.choice(candidates)
        return cls.create_instr(name, cls.instr_registry[name])
''' +s[end:]
p.write_text(s)
p=b/'riscv_instr_stream.py'
if not (o/p.name).exists():shutil.copy2(p,o/p.name)
s=p.read_text().replace('self.allowed_instr = riscv_instr.basic_instr','self.allowed_instr = list(riscv_instr.basic_instr)')
p.write_text(s)
