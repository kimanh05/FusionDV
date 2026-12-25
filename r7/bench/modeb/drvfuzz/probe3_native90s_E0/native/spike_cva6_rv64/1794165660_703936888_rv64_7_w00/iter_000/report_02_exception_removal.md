# Exception Difference Removal Report

- Original test instruction count: 220
- Removed: 10
- Remaining test instruction count: 210

## Test Instruction #41 (global index 87)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.d f19, f17, dyn` | f19=0x9f372bb62f09ddaa, f17=0xfffffffff60e2a6b | - | - |
| CVA6 | `fround.d f19, f17, dyn` | f19=0x9f372bb62f09ddaa, f17=0xfffffffff60e2a6b | - | 0x2 |

## Test Instruction #93 (global index 139)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f19, 0.875` | f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fli.s f19, 0.875` | f19=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #102 (global index 148)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f17, f20, f16` | f17=0xffffffff7fc00000, f20=0xfffffffffffff, f16=0x4031000000000000 | - | - |
| CVA6 | `fmaxm.d f17, f20, f16` | f17=0xffffffff7fc00000, f20=0xfffffffffffff, f16=0x4030000000000000 | - | 0x2 |

## Test Instruction #105 (global index 151)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f19, 0x1.0p-4` | f19=0xffffffff3f600000 | - | - |
| CVA6 | `fli.s f19, 0x1.0p-4` | f19=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #129 (global index 175)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.d f18, f20, rdn` | f18=0x1, f20=0xfff0000000000000 | - | - |
| CVA6 | `fround.d f18, f20, rdn` | f18=0x1, f20=0xfff0000000000000 | - | 0x2 |

## Test Instruction #151 (global index 197)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f16, f19, dyn # Post data-sensitive cleanup` | f16=0x4031000000000000, f19=0x7ff0000000000001 | - | - |
| CVA6 | `froundnx.d f16, f19, dyn # Post data-sensitive cleanup` | f16=0x4030000000000000, f19=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #171 (global index 217)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f18, f16, f18` | f18=0xfff0000000000000, f16=0x7ff8000000000000 | - | - |
| CVA6 | `fminm.s f18, f16, f18` | f18=0x1, f16=0x4030000000000000 | - | 0x2 |

## Test Instruction #189 (global index 235)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x20, f17, rtz` | x20=0x0, f17=0xffffffff00800000 | - | - |
| CVA6 | `fcvtmod.w.d x20, f17, rtz` | x20=0x0, f17=0xffffffff00800000 | - | 0x2 |

## Test Instruction #193 (global index 239)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.s f17, 0.3125` | f17=0xffffffff00800000 | - | - |
| CVA6 | `fli.s f17, 0.3125` | f17=0xffffffff00800000 | - | 0x2 |

## Test Instruction #208 (global index 254)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f13, f19` | x19=0x15, f13=0x7ff8000000000000, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.s x19, f13, f19` | x19=0x15, f13=0x7ff8000000000000, f19=0xffffffff7fc00000 | - | 0x2 |

