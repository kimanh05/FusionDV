# Write Difference Removal Report

- Original test instruction count: 228
- Removed: 53
- Remaining test instruction count: 175

- Extra history instructions removed: 52

## Test Instruction #52, global index 98

- Classification: Each implementation's writes are different

- Tag: Known - CSR DIFFERENCE

- Difference source: History instructions together with the current instruction cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x15, fflags, x0` | x15=0x0 | - | x15=0x5 | - |
| CVA6 | `csrrs x15, fflags, x0` | x15=0x0 | - | x15=0x4 | - |

