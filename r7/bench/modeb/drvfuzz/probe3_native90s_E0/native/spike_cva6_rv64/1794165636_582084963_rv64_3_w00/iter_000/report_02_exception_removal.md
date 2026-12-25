# Exception Difference Removal Report

- Original test instruction count: 211
- Removed: 8
- Remaining test instruction count: 203

## Test Instruction #3 (global index 49)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup` | x13=0x6220ca8f9464bd8f, f20=0x7ff8000000000000 | - | - |
| CVA6 | `fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup` | x13=0x6220ca8f9464bd8f, f20=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #13 (global index 59)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup` | x14=0x4e20666658d5d9d9, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup` | x14=0x4e20666658d5d9d9, f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #19 (global index 65)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f17, f14, f20` | f17=0x936f54924af8af3c, f14=0xfb033a42f705d6f5, f20=0xffffffff7fc00000 | - | - |
| CVA6 | `fminm.s f17, f14, f20` | f17=0x936f54924af8af3c, f14=0xfb033a42f705d6f5, f20=0xffffffff00000000 | - | 0x2 |

## Test Instruction #38 (global index 84)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f20, f18, rtz # Post data-sensitive cleanup` | f20=0x7ff8000000000000, f18=0xffffffff7f800001 | - | - |
| CVA6 | `froundnx.s f20, f18, rtz # Post data-sensitive cleanup` | f20=0x7ff8000000000000, f18=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #58 (global index 104)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x14, f16, f19` | x14=0xffffffffffffffe7, f16=0xcb5baf585b2efb24, f19=0x7ff8000000000000 | - | - |
| CVA6 | `fleq.s x14, f16, f19` | x14=0xffffffffffffffe7, f16=0xcb5baf585b2efb24, f19=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #94 (global index 140)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f15, 2.5` | f15=0xa95dffd0bc54e2b4 | - | - |
| CVA6 | `fli.d f15, 2.5` | f15=0xa95dffd0bc54e2b4 | - | 0x2 |

## Test Instruction #137 (global index 183)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f15, f15, rdn` | f15=0x4004000000000000 | - | - |
| CVA6 | `froundnx.s f15, f15, rdn` | f15=0xa95dffd0bc54e2b4 | - | 0x2 |

## Test Instruction #197 (global index 243)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x14, f17, f14` | x14=0x14, f17=0xffffffff7f800000, f14=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.s x14, f17, f14` | x14=0x14, f17=0xffffffff7f800000, f14=0xffffffff7fc00000 | - | 0x2 |

