# Write Difference Removal Report

- Original test instruction count: 224
- Removed: 1
- Remaining test instruction count: 223

## Test Instruction #104, global index 150

- Classification: Each implementation's writes are different

- Tag: Known - CVA6 FDIV_S BUG

- Difference source: Single test instruction causes the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.s f13, f20, f18, rup # Post data-sensitive cleanup` | f13=0xffffffffffffffff, f20=0xffffffff1e6c09df, f18=0xffffffffb08e6e44 | - | f13=0xffffffffad541fac | - |
| CVA6 | `fdiv.s f13, f20, f18, rup # Post data-sensitive cleanup` | f13=0xffffffffffffffff, f20=0xffffffff1e6c09df, f18=0xffffffffb08e6e44 | - | f13=0xffffffffad541fad | - |

