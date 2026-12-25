# Exception Difference Removal Report

- Original test instruction count: 226
- Removed: 8
- Remaining test instruction count: 218

## Test Instruction #11 (global index 57)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x20, f14, f20` | x20=0xc045a79f8b79c77d, f14=0xbbefd8f0a0f7c480, f20=0xe863754f22b43d2a | - | - |
| CVA6 | `fleq.s x20, f14, f20` | x20=0xc045a79f8b79c77d, f14=0xbbefd8f0a0f7c480, f20=0xe863754f22b43d2a | - | 0x2 |

## Test Instruction #30 (global index 76)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.d x17, f19, f16` | x17=0x200, f19=0x8a7f1b0a758a54ad, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.d x17, f19, f16` | x17=0x200, f19=0x8a7f1b0a758a54ad, f16=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #62 (global index 108)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f13, 0x1.0p-8` | f13=0xfffffffffffff | - | - |
| CVA6 | `fli.s f13, 0x1.0p-8` | f13=0xfffffffffffff | - | 0x2 |

## Test Instruction #91 (global index 137)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f18, f13, f20` | f18=0x8000000000000000, f13=0xffffffff3b800000, f20=0xe863754f22b43d2a | - | - |
| CVA6 | `fmaxm.s f18, f13, f20` | f18=0x8000000000000000, f13=0xfffffffffffff, f20=0xe863754f22b43d2a | - | 0x2 |

## Test Instruction #149 (global index 195)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f16, f19, dyn` | f16=0x7ff8000000000000, f19=0xffffffff7f800001 | - | - |
| CVA6 | `froundnx.d f16, f19, dyn` | f16=0x7ff8000000000000, f19=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #157 (global index 203)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x14, f16, f20` | x14=0x7d, f16=0x7ff8000000000000, f20=0xffffffff7f800000 | - | - |
| CVA6 | `fleq.s x14, f16, f20` | x14=0x7d, f16=0x7ff8000000000000, f20=0xffffffff7f800000 | - | 0x2 |

## Test Instruction #161 (global index 207)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f20, f20, rtz # Post data-sensitive cleanup` | f20=0xffffffff7fc00000 | - | - |
| CVA6 | `froundnx.s f20, f20, rtz # Post data-sensitive cleanup` | f20=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #224 (global index 270)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f17, f17, f19` | f17=0xffffffffff800000, f19=0xffffffff7f800001 | - | - |
| CVA6 | `fminm.d f17, f17, f19` | f17=0xffffffffff800000, f19=0xffffffff7f800001 | - | 0x2 |

