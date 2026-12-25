# Write Difference Removal Report

- Original test instruction count: 182
- Removed: 1
- Remaining test instruction count: 181

## Test Instruction #33, global index 79

- Classification: Each implementation's writes are different

- Tag: Known - CVA6 FSQRT_S BUG

- Difference source: Single test instruction causes the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.s f14, f19, rup` | f14=0xdc9520d2bd7dd69f, f19=0xfff0000000000001 | - | f14=0xffffffff7fc00000 | - |
| CVA6 | `fsqrt.s f14, f19, rup` | f14=0xdc9520d2bd7dd69f, f19=0xfff0000000000001 | - | f14=0xffffffff1a3504f3 | - |

