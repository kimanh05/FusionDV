# Exception Difference Removal Report

- Original test instruction count: 197
- Removed: 11
- Remaining test instruction count: 186

## Test Instruction #25 (global index 71)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f17, f19, rup # Post data-sensitive cleanup` | f17=0x711b1df5925db23e, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fround.s f17, f19, rup # Post data-sensitive cleanup` | f17=0x711b1df5925db23e, f19=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #46 (global index 92)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x18, f20, rtz` | x18=0xacd2ef5309fee2db, f20=0xc1de5ccaa3c00000 | - | - |
| CVA6 | `fcvtmod.w.d x18, f20, rtz` | x18=0xacd2ef5309fee2db, f20=0xc1de5ccaa3c00000 | - | 0x2 |

## Test Instruction #50 (global index 96)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f17, f14, f19` | f17=0xffffffff7fc00000, f14=0x1a116ee1d99308f7, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fminm.s f17, f14, f19` | f17=0x711b1df5925db23e, f14=0x1a116ee1d99308f7, f19=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #52 (global index 98)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f16, f20` | x19=0x16, f16=0x7fefffffffffffff, f20=0xc1de5ccaa3c00000 | - | - |
| CVA6 | `fltq.s x19, f16, f20` | x19=0x16, f16=0x7ff0000000000000, f20=0xc1de5ccaa3c00000 | - | 0x2 |

## Test Instruction #60 (global index 106)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f14, f16, f15` | f14=0x1a116ee1d99308f7, f16=0x7fefffffffffffff, f15=0xffffffff7fc00000 | - | - |
| CVA6 | `fminm.d f14, f16, f15` | f14=0x1a116ee1d99308f7, f16=0x7ff0000000000000, f15=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #96 (global index 142)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f15, f13, f19` | f15=0xffffffff7fc00000, f13=0x7ff8000000000000, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fmaxm.d f15, f13, f19` | f15=0xffffffff7fc00000, f13=0x7ff8000000000000, f19=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #101 (global index 147)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x16, f19, f17` | x16=0x16, f19=0xffffffff7fc00000, f17=0xffffffff7fc00000 | - | - |
| CVA6 | `fleq.s x16, f19, f17` | x16=0x16, f19=0xffffffff7fc00000, f17=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #150 (global index 196)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f19, f14, f20` | f19=0xc1d5555555800000, f14=0xffffffff7f800001, f20=0xc1de5ccaa3c00000 | - | - |
| CVA6 | `fminm.d f19, f14, f20` | f19=0xc1d5555555800000, f14=0xffffffff7f800001, f20=0xc1de5ccaa3c00000 | - | 0x2 |

## Test Instruction #154 (global index 200)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f16, 0x1.0p-15` | f16=0x7ff8000000000000 | - | - |
| CVA6 | `fli.d f16, 0x1.0p-15` | f16=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #156 (global index 202)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f20, f19, f14` | f20=0xc1de5ccaa3c00000, f19=0x7ff8000000000000, f14=0xffffffff7f800001 | - | - |
| CVA6 | `fmaxm.d f20, f19, f14` | f20=0xc1de5ccaa3c00000, f19=0xc1d5555555800000, f14=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #180 (global index 226)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f15, f16, rup # Post data-sensitive cleanup` | f15=0x7ff8000000000000, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fround.s f15, f16, rup # Post data-sensitive cleanup` | f15=0x7ff8000000000000, f16=0xffffffff7fc00000 | - | 0x2 |

