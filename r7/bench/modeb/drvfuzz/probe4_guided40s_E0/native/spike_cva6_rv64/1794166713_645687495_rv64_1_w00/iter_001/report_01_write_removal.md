# Write Difference Removal Report

- Original test instruction count: 213
- Removed: 13
- Remaining test instruction count: 200

- Extra history instructions removed: 12

## Test Instruction #12, global index 58

- Classification: Each implementation's writes are different

- Tag: Known - CSR DIFFERENCE

- Difference source: History instructions together with the current instruction cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x17, fflags, x0` | x17=0xee866c43da3af | - | x17=0x3 | - |
| CVA6 | `csrrs x17, fflags, x0` | x17=0xee866c43da3af | - | x17=0x2 | - |

