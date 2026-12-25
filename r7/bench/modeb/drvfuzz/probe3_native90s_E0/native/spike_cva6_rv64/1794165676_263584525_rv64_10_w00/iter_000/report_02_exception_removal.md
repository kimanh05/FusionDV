# Exception Difference Removal Report

- Original test instruction count: 220
- Removed: 8
- Remaining test instruction count: 212

## Test Instruction #105 (global index 151)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup` | x16=0x15, f14=0x7ff8000000000000 | - | - |
| CVA6 | `fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup` | x16=0x15, f14=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #135 (global index 181)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f19, f13, dyn` | f19=0x7ff8000000000000, f13=0xffffffff007fffff | - | - |
| CVA6 | `fround.s f19, f13, dyn` | f19=0x7ff8000000000000, f13=0xffffffff007fffff | - | 0x2 |

## Test Instruction #166 (global index 212)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x20, f15, f15` | x20=0xffffffffffffffff, f15=0xffffffff37f48726 | - | - |
| CVA6 | `fleq.s x20, f15, f15` | x20=0xffffffffffffffff, f15=0xffffffff37f48726 | - | 0x2 |

## Test Instruction #179 (global index 225)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f14, f15, dyn # Post data-sensitive cleanup` | f14=0x8000000000000000, f15=0xffffffff7f800001 | - | - |
| CVA6 | `fround.s f14, f15, dyn # Post data-sensitive cleanup` | f14=0x8000000000000000, f15=0xffffffff7f800001 | - | 0x2 |

## Test Instruction #182 (global index 228)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x13, f19, f20` | x13=0x15, f19=0xffffffff3f800000, f20=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.s x13, f19, f20` | x13=0x15, f19=0x7ff8000000000000, f20=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #189 (global index 235)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f15, f19, rup` | f15=0xffffffff7f800001, f19=0xffffffff3f800000 | - | - |
| CVA6 | `froundnx.s f15, f19, rup` | f15=0xffffffff7f800001, f19=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #194 (global index 240)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x16, f18, f20` | x16=0x15, f18=0x7ff8000000000000, f20=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.s x16, f18, f20` | x16=0x15, f18=0x7ff8000000000000, f20=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #203 (global index 249)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f19, f18, rne` | f19=0xffffffff3f800000, f18=0xffffffff00800000 | - | - |
| CVA6 | `froundnx.s f19, f18, rne` | f19=0x7ff8000000000000, f18=0xffffffff00800000 | - | 0x2 |

