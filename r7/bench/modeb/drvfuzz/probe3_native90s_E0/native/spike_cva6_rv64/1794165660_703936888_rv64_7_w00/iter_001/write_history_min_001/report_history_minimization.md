# History Difference Minimization Report

- Original global index: 59
- Original test instruction index: 13
- Minimized history start: 7
- History instruction count: 6

- Classification: Each implementation's writes are different

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x1 | - |
| CVA6 | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x0 | - |
