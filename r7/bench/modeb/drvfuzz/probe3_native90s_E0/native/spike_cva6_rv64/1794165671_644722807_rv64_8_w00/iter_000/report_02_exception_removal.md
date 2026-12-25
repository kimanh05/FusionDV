# Exception Difference Removal Report

- Original test instruction count: 244
- Removed: 6
- Remaining test instruction count: 238

## Test Instruction #54 (global index 100)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f15, f18, dyn # Post data-sensitive cleanup` | f15=0xc63c4b6322af31e, f18=0xffffffff7fc00000 | - | - |
| CVA6 | `fround.s f15, f18, dyn # Post data-sensitive cleanup` | f15=0xc63c4b6322af31e, f18=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #58 (global index 104)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f20, f18, rdn # Post data-sensitive cleanup` | f20=0xffffffff7fc00000, f18=0xffffffff7fc00000 | - | - |
| CVA6 | `froundnx.s f20, f18, rdn # Post data-sensitive cleanup` | f20=0xffffffff7fc00000, f18=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #115 (global index 161)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f15, f16, f15` | f15=0x0, f16=0x7ff0000000000001 | - | - |
| CVA6 | `fminm.s f15, f16, f15` | f15=0x0, f16=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #128 (global index 174)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f18, 0.5` | f18=0x7ff8000000000000 | - | - |
| CVA6 | `fli.s f18, 0.5` | f18=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #214 (global index 260)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f15, f17, dyn # Post data-sensitive cleanup` | f15=0x8000000000000000, f17=0xffffffff7fc00000 | - | - |
| CVA6 | `froundnx.s f15, f17, dyn # Post data-sensitive cleanup` | f15=0x8000000000000000, f17=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #233 (global index 279)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f18, f19` | x19=0xfffffffffffffff8, f18=0x1, f19=0x10000000000000 | - | - |
| CVA6 | `fltq.s x19, f18, f19` | x19=0xfffffffffffffff8, f18=0x1, f19=0x10000000000000 | - | 0x2 |

