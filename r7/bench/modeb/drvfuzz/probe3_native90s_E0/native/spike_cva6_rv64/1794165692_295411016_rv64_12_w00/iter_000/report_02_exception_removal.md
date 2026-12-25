# Exception Difference Removal Report

- Original test instruction count: 197
- Removed: 12
- Remaining test instruction count: 185

## Test Instruction #13 (global index 59)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f17, -1.0` | f17=0xe2018a9935e7b451 | - | - |
| CVA6 | `fli.d f17, -1.0` | f17=0xe2018a9935e7b451 | - | 0x2 |

## Test Instruction #20 (global index 66)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f19, f14, dyn` | f19=0xffffffff7fc00000, f14=0x2335c6d4606358da | - | - |
| CVA6 | `froundnx.s f19, f14, dyn` | f19=0xffffffff7fc00000, f14=0x2335c6d4606358da | - | 0x2 |

## Test Instruction #55 (global index 101)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f14, f14` | x19=0x11, f14=0x7ff8000000000000 | - | - |
| CVA6 | `fltq.s x19, f14, f14` | x19=0x11, f14=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #75 (global index 121)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f15, f19, rne` | f15=0xffffffff00000000, f19=0xffffffffff800000 | - | - |
| CVA6 | `fround.s f15, f19, rne` | f15=0xffffffff00000000, f19=0xffffffffff800000 | - | 0x2 |

## Test Instruction #82 (global index 128)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f17, f16, rne` | f17=0xffffffff7fc00000, f16=0xffffffff00000000 | - | - |
| CVA6 | `froundnx.d f17, f16, rne` | f17=0xffffffff7fc00000, f16=0xffffffff00000000 | - | 0x2 |

## Test Instruction #101 (global index 147)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x20, f15, rtz` | x20=0x1, f15=0xffffffff7fffffff | - | - |
| CVA6 | `fcvtmod.w.d x20, f15, rtz` | x20=0x1, f15=0xffffffff7fffffff | - | 0x2 |

## Test Instruction #105 (global index 151)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f18, f18, f18` | f18=0x0 | - | - |
| CVA6 | `fminm.d f18, f18, f18` | f18=0x0 | - | 0x2 |

## Test Instruction #126 (global index 172)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x18, f16, f18` | x18=0x0, f16=0x0, f18=0x0 | - | - |
| CVA6 | `fleq.d x18, f16, f18` | x18=0x0, f16=0x0, f18=0x0 | - | 0x2 |

## Test Instruction #136 (global index 182)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x14, f13, f18` | x14=0x0, f13=0x7ff8000000000000, f18=0x0 | - | - |
| CVA6 | `fltq.s x14, f13, f18` | x14=0x0, f13=0x7ff8000000000000, f18=0x0 | - | 0x2 |

## Test Instruction #145 (global index 191)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x16, f14, f13` | x16=0x0, f14=0x8000000000000000, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fltq.s x16, f14, f13` | x16=0x0, f14=0x8000000000000000, f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #180 (global index 226)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f20, f17, f13` | f20=0x8000000000000000, f17=0x7ff8000000000000, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fmaxm.s f20, f17, f13` | f20=0x8000000000000000, f17=0xffffffff7fc00000, f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #188 (global index 234)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x14, f20, f15` | x14=0x11, f20=0xffffffff7fc00000, f15=0xffffffff007fffff | - | - |
| CVA6 | `fleq.d x14, f20, f15` | x14=0x11, f20=0x8000000000000000, f15=0xffffffff007fffff | - | 0x2 |

