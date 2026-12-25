# Exception Difference Removal Report

- Original test instruction count: 193
- Removed: 11
- Remaining test instruction count: 182

## Test Instruction #32 (global index 78)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f13, f20, f18` | f13=0x52378d98e54ba316, f20=0x41dca698ddc00000, f18=0xffffffff7fc00000 | - | - |
| CVA6 | `fmaxm.d f13, f20, f18` | f13=0x52378d98e54ba316, f20=0x41dca698ddc00000, f18=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #43 (global index 89)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f15, 0.75` | f15=0xffffffff47f00000 | - | - |
| CVA6 | `fli.s f15, 0.75` | f15=0xffffffff47f00000 | - | 0x2 |

## Test Instruction #53 (global index 99)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f13, f16, f15` | f13=0xffffffff7fc00000, f16=0xc91369a17c63db82, f15=0xffffffff3f400000 | - | - |
| CVA6 | `fminm.d f13, f16, f15` | f13=0xffffffff7fc00000, f16=0xc91369a17c63db82, f15=0xffffffff47f00000 | - | 0x2 |

## Test Instruction #55 (global index 101)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x20, f19, f20` | x20=0x1e000, f19=0x7ff8000000000000, f20=0x41dca698ddc00000 | - | - |
| CVA6 | `fltq.s x20, f19, f20` | x20=0x1e000, f19=0x7ff8000000000000, f20=0x41dca698ddc00000 | - | 0x2 |

## Test Instruction #57 (global index 103)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x18, f16, f13` | x18=0x1e000, f16=0xc91369a17c63db82, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fleq.s x18, f16, f13` | x18=0x1e000, f16=0xc91369a17c63db82, f13=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #76 (global index 122)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.d x16, f17, f15` | x16=0x0, f17=0xffffffffff800000, f15=0xffffffff007fffff | - | - |
| CVA6 | `fltq.d x16, f17, f15` | x16=0x0, f17=0xffffffffff800000, f15=0xffffffff007fffff | - | 0x2 |

## Test Instruction #95 (global index 141)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f20, 2.5` | f20=0xffffffff007fffff | - | - |
| CVA6 | `fli.s f20, 2.5` | f20=0xffffffff007fffff | - | 0x2 |

## Test Instruction #99 (global index 145)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f13, f15, f19` | f13=0xffffffff007fffff, f15=0xffffffffffc00000, f19=0x7ff8000000000000 | - | - |
| CVA6 | `fminm.d f13, f15, f19` | f13=0xffffffff007fffff, f15=0xffffffffffc00000, f19=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #133 (global index 179)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f15, f13, f13` | f15=0x7ff8000000000000, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fmaxm.s f15, f13, f13` | f15=0x7ff8000000000000, f13=0xffffffff007fffff | - | 0x2 |

## Test Instruction #137 (global index 183)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.d f13, f13, dyn # Post data-sensitive cleanup` | f13=0x7ff8000000000000 | - | - |
| CVA6 | `fround.d f13, f13, dyn # Post data-sensitive cleanup` | f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #167 (global index 213)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f13, f20, rup # Post data-sensitive cleanup` | f13=0xffffffff7fc00000, f20=0x7ff0000000000001 | - | - |
| CVA6 | `froundnx.d f13, f20, rup # Post data-sensitive cleanup` | f13=0xffffffff7fc00000, f20=0x7ff0000000000001 | - | 0x2 |

