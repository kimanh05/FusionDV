# Exception Difference Removal Report

- Original test instruction count: 234
- Removed: 10
- Remaining test instruction count: 224

## Test Instruction #15 (global index 61)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x15, f16, f15` | x15=0xffffffffffffffff, f16=0xbf2fa1baccba32ef, f15=0xd978db277e2f16af | - | - |
| CVA6 | `fleq.d x15, f16, f15` | x15=0xffffffffffffffff, f16=0xbf2fa1baccba32ef, f15=0xd978db277e2f16af | - | 0x2 |

## Test Instruction #76 (global index 122)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f20, f19, dyn` | f20=0xffffffff00000001, f19=0x7ff0000000000000 | - | - |
| CVA6 | `froundnx.s f20, f19, dyn` | f20=0xffffffff00000001, f19=0x7ff0000000000000 | - | 0x2 |

## Test Instruction #88 (global index 134)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f18, f15, rmm # Post data-sensitive cleanup` | f18=0xffffffff7fc00000, f15=0xffffffff7fc00000 | - | - |
| CVA6 | `froundnx.s f18, f15, rmm # Post data-sensitive cleanup` | f18=0xffffffff7fc00000, f15=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #101 (global index 147)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f14, f16` | x19=0x8000000000000000, f14=0xffffffff7fc00000, f16=0x7ff0000000000001 | - | - |
| CVA6 | `fltq.s x19, f14, f16` | x19=0x8000000000000000, f14=0xffffffff7fc00000, f16=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #150 (global index 196)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f18, f15, dyn` | f18=0x7ff0000000000001, f15=0xffffffff80000000 | - | - |
| CVA6 | `froundnx.d f18, f15, dyn` | f18=0x7ff0000000000001, f15=0xffffffff80000000 | - | 0x2 |

## Test Instruction #152 (global index 198)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f20, f15, f13` | f20=0xffffffff7fc00000, f15=0xffffffff80000000, f13=0xffffffff00000000 | - | - |
| CVA6 | `fminm.s f20, f15, f13` | f20=0xffffffff00000001, f15=0xffffffff80000000, f13=0xffffffff00000000 | - | 0x2 |

## Test Instruction #170 (global index 216)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f14, 256.0` | f14=0x7ff0000000000001 | - | - |
| CVA6 | `fli.d f14, 256.0` | f14=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #195 (global index 241)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.d x15, f19, f14` | x15=0x7fffffff, f19=0xffffffff00000001, f14=0x4070000000000000 | - | - |
| CVA6 | `fltq.d x15, f19, f14` | x15=0x7fffffff, f19=0xffffffff00000001, f14=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #200 (global index 246)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x20, f16, f19` | x20=0x15, f16=0xffffffff007fffff, f19=0xffffffff00000001 | - | - |
| CVA6 | `fltq.s x20, f16, f19` | x20=0x15, f16=0xffffffff007fffff, f19=0xffffffff00000001 | - | 0x2 |

## Test Instruction #207 (global index 253)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x18, f13, f19` | x18=0x8000000000000000, f13=0xffffffff00000000, f19=0xffffffff00000001 | - | - |
| CVA6 | `fltq.s x18, f13, f19` | x18=0x8000000000000000, f13=0xffffffff00000000, f19=0xffffffff00000001 | - | 0x2 |

