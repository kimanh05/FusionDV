# Exception Difference Removal Report

- Original test instruction count: 198
- Removed: 7
- Remaining test instruction count: 191

## Test Instruction #0 (global index 46)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f20, f14, dyn` | f20=0x5554155f9d0be8d0, f14=0x13f47a41e8248eab | - | - |
| CVA6 | `froundnx.s f20, f14, dyn` | f20=0x5554155f9d0be8d0, f14=0x13f47a41e8248eab | - | 0x2 |

## Test Instruction #12 (global index 58)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x16, f20, f15` | x16=0xd334d91b9b3940c5, f20=0xffffffff7fc00000, f15=0x5b846fc1eb9227f0 | - | - |
| CVA6 | `fleq.s x16, f20, f15` | x16=0xd334d91b9b3940c5, f20=0x5554155f9d0be8d0, f15=0x5b846fc1eb9227f0 | - | 0x2 |

## Test Instruction #86 (global index 132)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x18, f15, rtz` | x18=0x10, f15=0xbb66dcd96a08325d | - | - |
| CVA6 | `fcvtmod.w.d x18, f15, rtz` | x18=0x10, f15=0xbb66dcd96a08325d | - | 0x2 |

## Test Instruction #148 (global index 194)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.d f16, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff4f800000, f20=0x7ff8000000000000 | - | - |
| CVA6 | `fround.d f16, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff4f800000, f20=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #177 (global index 223)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f17, 0.875` | f17=0xffffffff80000000 | - | - |
| CVA6 | `fli.d f17, 0.875` | f17=0xffffffff80000000 | - | 0x2 |

## Test Instruction #193 (global index 239)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x17, f18, f13` | x17=0x30, f18=0x7ff0000000000001, f13=0x7ff8000000000000 | - | - |
| CVA6 | `fleq.s x17, f18, f13` | x17=0x30, f18=0x7ff0000000000001, f13=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #195 (global index 241)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f20, f14` | x19=0x100, f20=0x7ff8000000000000, f14=0xffffffff5eaaaaab | - | - |
| CVA6 | `fltq.s x19, f20, f14` | x19=0x100, f20=0x7ff8000000000000, f14=0xffffffff5eaaaaab | - | 0x2 |

