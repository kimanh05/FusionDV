# Exception Difference Removal Report

- Original test instruction count: 203
- Removed: 9
- Remaining test instruction count: 194

## Test Instruction #16 (global index 62)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f20, f17, f14` | f20=0x41d13812eb000000, f17=0x51dde490ca3fb8b, f14=0x87ebd1bb5178653c | - | - |
| CVA6 | `fminm.s f20, f17, f14` | f20=0x41d13812eb000000, f17=0x51dde490ca3fb8b, f14=0x87ebd1bb5178653c | - | 0x2 |

## Test Instruction #58 (global index 104)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f18, f14, f15` | f18=0x3ff0000000000000, f14=0x7ff8000000000000, f15=0x7ff8000000000000 | - | - |
| CVA6 | `fminm.s f18, f14, f15` | f18=0x3ff0000000000000, f14=0x7ff8000000000000, f15=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #69 (global index 115)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f20, f16, rmm # Post data-sensitive cleanup` | f20=0xfff8000000000000, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fround.s f20, f16, rmm # Post data-sensitive cleanup` | f20=0xfff8000000000000, f16=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #84 (global index 130)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f20, 1.0` | f20=0xffffffff7fc00000 | - | - |
| CVA6 | `fli.s f20, 1.0` | f20=0xfff8000000000000 | - | 0x2 |

## Test Instruction #86 (global index 132)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x18, f16, f15` | x18=0x11, f16=0xffffffff7fc00000, f15=0x7ff8000000000000 | - | - |
| CVA6 | `fleq.d x18, f16, f15` | x18=0x11, f16=0xffffffff7fc00000, f15=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #118 (global index 164)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f17, f15, f14` | f17=0x1, f15=0x7ff8000000000000, f14=0xffffffff7f800000 | - | - |
| CVA6 | `fmaxm.s f17, f15, f14` | f17=0x1, f15=0x7ff8000000000000, f14=0xffffffff7f800000 | - | 0x2 |

## Test Instruction #166 (global index 212)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x16, f20, f13` | x16=0x10, f20=0x7ff8000000000000, f13=0xffffffffffc00000 | - | - |
| CVA6 | `fleq.s x16, f20, f13` | x16=0x10, f20=0x7ff8000000000000, f13=0xffffffffffc00000 | - | 0x2 |

## Test Instruction #184 (global index 230)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f20, f16, f15` | f20=0x7ff8000000000000, f16=0xffffffff7fc00000, f15=0x7ff8000000000000 | - | - |
| CVA6 | `fminm.s f20, f16, f15` | f20=0x7ff8000000000000, f16=0xffffffff7fc00000, f15=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #191 (global index 237)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x13, f13, f16` | x13=0xfffffffffffffff3, f13=0x7ff8000000000000, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fleq.d x13, f13, f16` | x13=0xfffffffffffffff3, f13=0x7ff8000000000000, f16=0xffffffff7fc00000 | - | 0x2 |

