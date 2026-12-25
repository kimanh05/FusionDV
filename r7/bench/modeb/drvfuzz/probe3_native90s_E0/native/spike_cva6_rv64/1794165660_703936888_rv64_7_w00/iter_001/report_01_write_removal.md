# Write Difference Removal Report

- Original test instruction count: 210
- Removed: 14
- Remaining test instruction count: 196

- Extra history instructions removed: 13

## Test Instruction #13, global index 59

- Classification: Each implementation's writes are different

- Tag: Known - CSR DIFFERENCE

- Difference source: History instructions together with the current instruction cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x1 | - |
| CVA6 | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x0 | - |

