# Write Difference Removal Report

- Original test instruction count: 196
- Removed: 1
- Remaining test instruction count: 195

## Test Instruction #159, global index 205

- Classification: Each implementation's writes are different

- Tag: Known - CVA6 FDIV_S BUG

- Difference source: Single test instruction causes the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.s f16, f16, f17, rdn # Post data-sensitive cleanup` | f16=0xffffffff7f7fffff, f17=0xffffffff00800000 | - | f16=0xffffffff7f7fffff | - |
| CVA6 | `fdiv.s f16, f16, f17, rdn # Post data-sensitive cleanup` | f16=0xffffffff7f7fffff, f17=0xffffffff00800000 | - | f16=0xffffffff7f800000 | - |

