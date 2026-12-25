# Write Difference Removal Report

- Original test instruction count: 203
- Removed: 1
- Remaining test instruction count: 202

## Test Instruction #15, global index 61

- Classification: Each implementation's writes are different

- Tag: Known - CVA6 FSQRT_S BUG

- Difference source: Single test instruction causes the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.s f20, f18, rtz` | f20=0x7ff8000000000000, f18=0x7ff8000000000000 | - | f20=0xffffffff7fc00000 | - |
| CVA6 | `fsqrt.s f20, f18, rtz` | f20=0x7ff8000000000000, f18=0x7ff8000000000000 | - | f20=0xffffffff00000000 | - |

