# Write Difference Removal Report

- Original test instruction count: 80
- Removed: 1
- Remaining test instruction count: 79

## Test Instruction #20, global index 66

- Classification: Each implementation's writes are different

- Tag: Unknown

- Difference source: Single test instruction causes the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.d f18, f18, rdn` | f18=0x394091ed33105234 | - | f18=0x3c9706e6c1699777 | - |
| CVA6 | `fsqrt.d f18, f18, rdn` | f18=0x394091ed33105234 | - | f18=0x3c9706e6c1699778 | - |

