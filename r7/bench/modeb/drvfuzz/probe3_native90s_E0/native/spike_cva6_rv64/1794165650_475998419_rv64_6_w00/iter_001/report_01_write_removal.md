# Write Difference Removal Report

- Original test instruction count: 183
- Removed: 1
- Remaining test instruction count: 182

## Test Instruction #13, global index 59

- Classification: Each implementation's writes are different

- Tag: Known - CVA6 FDIV_S BUG

- Difference source: Single test instruction causes the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.s f14, f15, f17, rmm` | f14=0xdc9520d2bd7dd69f, f15=0xdb08b2fb99df3010, f17=0xfb3b348618aa0ada | - | f14=0xffffffff7fc00000 | - |
| CVA6 | `fdiv.s f14, f15, f17, rmm` | f14=0xdc9520d2bd7dd69f, f15=0xdb08b2fb99df3010, f17=0xfb3b348618aa0ada | - | f14=0xffffffffc0a8015e | - |

