# History Difference Minimization Report

- Original global index: 58
- Original test instruction index: 12
- Minimized history start: 11
- History instruction count: 1

- Classification: Each implementation's writes are different

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x17, fflags, x0` | x17=0xb41c2275e869733e | - | x17=0x1 | - |
| CVA6 | `csrrs x17, fflags, x0` | x17=0xb41c2275e869733e | - | x17=0x0 | - |
