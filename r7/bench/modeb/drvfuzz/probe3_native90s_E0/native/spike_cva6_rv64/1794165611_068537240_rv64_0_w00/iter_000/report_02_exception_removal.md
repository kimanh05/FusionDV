# Exception Difference Removal Report

- Original test instruction count: 219
- Removed: 6
- Remaining test instruction count: 213

## Test Instruction #26 (global index 72)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f20, 2.5` | f20=0x8000000000000000 | - | - |
| CVA6 | `fli.d f20, 2.5` | f20=0x8000000000000000 | - | 0x2 |

## Test Instruction #49 (global index 95)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x13, f17, f19` | x13=0x55555554, f17=0x7ff8000000000000, f19=0x7ff8000000000000 | - | - |
| CVA6 | `fleq.d x13, f17, f19` | x13=0x55555554, f17=0x7ff8000000000000, f19=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #61 (global index 107)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x18, f15, f16` | x18=0x0, f15=0x7ff8000000000000, f16=0x7ff8000000000000 | - | - |
| CVA6 | `fltq.s x18, f15, f16` | x18=0x0, f15=0x7ff8000000000000, f16=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #106 (global index 152)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f15, f14, f15` | f15=0xffffffff7fc00000, f14=0xfffffffffb16d253 | - | - |
| CVA6 | `fmaxm.s f15, f14, f15` | f15=0xffffffff7fc00000, f14=0xfffffffffb16d253 | - | 0x2 |

## Test Instruction #161 (global index 207)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f14, f15, f16` | f14=0x7ff8000000000000, f15=0x77b1b86128d56827, f16=0x7fefffffffffffff | - | - |
| CVA6 | `fmaxm.s f14, f15, f16` | f14=0x7ff8000000000000, f15=0x77b1b86128d56827, f16=0x7ff0000000000000 | - | 0x2 |

## Test Instruction #197 (global index 243)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f17, f18, f18` | f17=0x7ff8000000000000, f18=0x7ff8000000000000 | - | - |
| CVA6 | `fmaxm.d f17, f18, f18` | f17=0x7ff8000000000000, f18=0x7ff8000000000000 | - | 0x2 |

