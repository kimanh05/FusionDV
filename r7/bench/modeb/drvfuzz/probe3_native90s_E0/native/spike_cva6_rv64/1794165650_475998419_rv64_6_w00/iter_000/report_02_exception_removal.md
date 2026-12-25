# Exception Difference Removal Report

- Original test instruction count: 190
- Removed: 7
- Remaining test instruction count: 183

## Test Instruction #27 (global index 73)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x16, f20, f13` | x16=0xffffffffffffffff, f20=0xb4512fd93fb01de1, f13=0x7ff0000000000001 | - | - |
| CVA6 | `fltq.s x16, f20, f13` | x16=0xffffffffffffffff, f20=0xb4512fd93fb01de1, f13=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #47 (global index 93)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup` | x14=0x10, f14=0x7ff8000000000000 | - | - |
| CVA6 | `fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup` | x14=0x11, f14=0x7ff8000000000000 | - | 0x2 |

## Test Instruction #57 (global index 103)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f14, f17, f16` | f14=0x7ff0000000000001, f17=0xfb3b348618aa0ada, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fmaxm.s f14, f17, f16` | f14=0x7ff0000000000001, f17=0xfb3b348618aa0ada, f16=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #79 (global index 125)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.d f17, f18, rtz` | f17=0xfb3b348618aa0ada, f18=0xfff0000000000001 | - | - |
| CVA6 | `froundnx.d f17, f18, rtz` | f17=0xfb3b348618aa0ada, f18=0xfff0000000000001 | - | 0x2 |

## Test Instruction #81 (global index 127)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f18, f15, f14` | f18=0xfff0000000000001, f15=0x4030000000000000, f14=0xffffffff7fc00000 | - | - |
| CVA6 | `fminm.d f18, f15, f14` | f18=0xfff0000000000001, f15=0x4031000000000000, f14=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #115 (global index 161)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x18, f16, rtz` | x18=0x17, f16=0xffffffff7fc00000 | - | - |
| CVA6 | `fcvtmod.w.d x18, f16, rtz` | x18=0x19, f16=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #135 (global index 181)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `froundnx.s f18, f15, rup` | f18=0xffffffff41800000, f15=0xffffffffd0af18b6 | - | - |
| CVA6 | `froundnx.s f18, f15, rup` | f18=0xffffffff41880000, f15=0xffffffffd0af18b6 | - | 0x2 |

