# Exception Difference Removal Report

- Original test instruction count: 215
- Removed: 5
- Remaining test instruction count: 210

## Test Instruction #40 (global index 86)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f20, f16, f13` | f20=0x7ff0000000000001, f16=0xa5db06271eb6add2, f13=0xffffffff00000000 | - | - |
| CVA6 | `fmaxm.d f20, f16, f13` | f20=0x7ff0000000000001, f16=0xa5db06271eb6add2, f13=0xffffffff00000000 | - | 0x2 |

## Test Instruction #53 (global index 99)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f17, f19, f18` | f17=0xffffffff7fc00000, f19=0xb922c79337634829, f18=0xffffffff7fc00000 | - | - |
| CVA6 | `fmaxm.s f17, f19, f18` | f17=0xffffffff7fc00000, f19=0xb922c79337634829, f18=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #80 (global index 126)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f14, f20, f20` | f14=0xdeb7e32c90b833e7, f20=0x7ff8000000000000 | - | - |
| CVA6 | `fmaxm.s f14, f20, f20` | f14=0xdeb7e32c90b833e7, f20=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #97 (global index 143)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f17, f15, rmm` | f17=0xffffffff7fc00000, f15=0xffffffff09f07caa | - | - |
| CVA6 | `froundnx.s f17, f15, rmm` | f17=0xffffffff7fc00000, f15=0xffffffff09f07caa | - | 0x2 |

## Test Instruction #206 (global index 252)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f18, f13, rup` | f18=0xfffffffffffff, f13=0xffffffff00000000 | - | - |
| CVA6 | `froundnx.d f18, f13, rup` | f18=0xfffffffffffff, f13=0xffffffff00000000 | - | 0x2 |

