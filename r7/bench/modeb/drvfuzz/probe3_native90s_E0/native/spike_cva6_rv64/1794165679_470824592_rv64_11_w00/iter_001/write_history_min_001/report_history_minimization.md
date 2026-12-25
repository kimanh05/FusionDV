# History Difference Minimization Report

- Original global index: 98
- Original test instruction index: 52
- Minimized history start: 36
- History instruction count: 16

- Classification: Each implementation's writes are different

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x15, fflags, x0` | x15=0xd4894bdfb05d6d24 | - | x15=0x5 | - |
| CVA6 | `csrrs x15, fflags, x0` | x15=0xd4894bdfb05d6d24 | - | x15=0x4 | - |
