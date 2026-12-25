# Exception Difference Removal Report

- Original test instruction count: 218
- Removed: 5
- Remaining test instruction count: 213

## Test Instruction #20 (global index 66)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f18, f20, dyn # Post data-sensitive cleanup` | f18=0xffffffff7fc00000, f20=0xffffffff7f800001 | - | - |
| CVA6 | `froundnx.s f18, f20, dyn # Post data-sensitive cleanup` | f18=0xffffffff7fc00000, f20=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #33 (global index 79)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f20, f20, f14` | f20=0xffffffff7f800001, f14=0x6836984a8c21793c | - | - |
| CVA6 | `fmaxm.s f20, f20, f14` | f20=0xffffffff7f800001, f14=0x6836984a8c21793c | - | 0x2 |

## Test Instruction #60 (global index 106)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f13, f20, f19` | f13=0xfffffffffffff, f20=0xffffffff00000001, f19=0x15c1e0215d1b7b96 | - | - |
| CVA6 | `fminm.d f13, f20, f19` | f13=0xfffffffffffff, f20=0xffffffff00000001, f19=0x15c1e0215d1b7b96 | - | 0x2 |

## Test Instruction #182 (global index 228)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f19, f14, f13` | f19=0x2a70b8bed27ca324, f14=0xaa70b8bed27ca324, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fminm.s f19, f14, f13` | f19=0x2a70b8bed27ca324, f14=0xaa70b8bed27ca324, f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #215 (global index 261)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x20, f18, f18` | x20=0xffffffffffffffff, f18=0x0 | - | - |
| CVA6 | `fleq.s x20, f18, f18` | x20=0xffffffffffffffff, f18=0x0 | - | 0x2 |

