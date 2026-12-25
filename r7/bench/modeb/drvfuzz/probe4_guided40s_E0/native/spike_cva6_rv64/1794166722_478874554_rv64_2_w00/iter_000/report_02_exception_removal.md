# Exception Difference Removal Report

- Original test instruction count: 208
- Removed: 11
- Remaining test instruction count: 197

## Test Instruction #16 (global index 62)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f14, 0.4375` | f14=0x32008af415f826a7 | - | - |
| CVA6 | `fli.d f14, 0.4375` | f14=0x32008af415f826a7 | - | 0x2 |

## Test Instruction #21 (global index 67)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f20, 2.0` | f20=0xc1c03943e8000000 | - | - |
| CVA6 | `fli.s f20, 2.0` | f20=0xc1c03943e8000000 | - | 0x2 |

## Test Instruction #45 (global index 91)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup` | x17=0xfffffffffffff894, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup` | x17=0xfffffffffffff894, f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #49 (global index 95)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f14, f16, rne # Post data-sensitive cleanup` | f14=0x3fdc000000000000, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `froundnx.s f14, f16, rne # Post data-sensitive cleanup` | f14=0x32008af415f826a7, f16=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #53 (global index 99)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f17, f15, rup # Post data-sensitive cleanup` | f17=0x7ff0000000000001, f15=0x7ff8000000000000 | - | - |
| CVA6 | `froundnx.d f17, f15, rup # Post data-sensitive cleanup` | f17=0x7ff0000000000001, f15=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #66 (global index 112)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup` | x15=0x11, f20=0x7ff8000000000000 | - | - |
| CVA6 | `fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup` | x15=0x10, f20=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #70 (global index 116)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f20, 3.0` | f20=0x7ff8000000000000 | - | - |
| CVA6 | `fli.d f20, 3.0` | f20=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #105 (global index 151)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f19, f16, f20` | f19=0x848ba0aa114ace48, f16=0xffffffff7fc00000, f20=0xfffffffffffff | - | - |
| CVA6 | `fmaxm.s f19, f16, f20` | f19=0x848ba0aa114ace48, f16=0xffffffff7fc00000, f20=0xfffffffffffff | - | 0x2 |

## Test Instruction #121 (global index 167)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f17, f14, rup # Post data-sensitive cleanup` | f17=0xffffffff7fc00000, f14=0xffffffff7f800001 | - | - |
| CVA6 | `froundnx.s f17, f14, rup # Post data-sensitive cleanup` | f17=0xffffffff7fc00000, f14=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #140 (global index 186)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f15, f19, f18` | f15=0xffffffff7fc00000, f19=0xffffffff7fc00000, f18=0x1 | - | - |
| CVA6 | `fminm.d f15, f19, f18` | f15=0xffffffff7fc00000, f19=0x848ba0aa114ace48, f18=0x1 | - | 0x2 |

## Test Instruction #183 (global index 229)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f15, f20, f16` | f15=0x7ff8000000000000, f20=0xffffffff00000011, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fmaxm.d f15, f20, f16` | f15=0xffffffff7fc00000, f20=0xffffffff00000010, f16=0xffffffff7fc00000 | - | 0x2 |

