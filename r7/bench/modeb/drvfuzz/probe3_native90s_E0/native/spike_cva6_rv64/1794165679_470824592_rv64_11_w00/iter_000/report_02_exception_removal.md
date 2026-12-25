# Exception Difference Removal Report

- Original test instruction count: 231
- Removed: 3
- Remaining test instruction count: 228

## Test Instruction #35 (global index 81)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x18, f16, f14` | x18=0x0, f16=0x3e3ed2c5717960e1, f14=0x7ff8000000000000 | - | - |
| CVA6 | `fleq.s x18, f16, f14` | x18=0x0, f16=0x3e3ed2c5717960e1, f14=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #62 (global index 108)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f15, f20, dyn # Post data-sensitive cleanup` | f15=0xffffffff5f000000, f20=0xffffffff7f800001 | - | - |
| CVA6 | `froundnx.s f15, f20, dyn # Post data-sensitive cleanup` | f15=0xffffffff5f000000, f20=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #114 (global index 160)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x13, f15, f14` | x13=0xffffffffffffffff, f15=0xffffffff00000001, f14=0xffffffff5f2aaaab | - | - |
| CVA6 | `fltq.s x13, f15, f14` | x13=0xffffffffffffffff, f15=0xffffffff00000001, f14=0xffffffff5f2aaaab | - | 0x2 |

