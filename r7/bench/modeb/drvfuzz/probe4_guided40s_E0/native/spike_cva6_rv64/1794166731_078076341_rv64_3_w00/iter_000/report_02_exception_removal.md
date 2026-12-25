# Exception Difference Removal Report

- Original test instruction count: 197
- Removed: 7
- Remaining test instruction count: 190

## Test Instruction #20 (global index 66)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup` | x15=0xa7c654728676cfd6, f18=0x7ff0000000000001 | - | - |
| CVA6 | `fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup` | x15=0xa7c654728676cfd6, f18=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #102 (global index 148)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x19, f14, f20` | x19=0xffffffffdba0e1d1, f14=0xffffffff80000000, f20=0xffffffff00000000 | - | - |
| CVA6 | `fleq.s x19, f14, f20` | x19=0xffffffffdba0e1d1, f14=0xffffffff80000000, f20=0xffffffff00000000 | - | 0x2 |

## Test Instruction #119 (global index 165)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x16, f18, f20` | x16=0x0, f18=0xffffffff7fc00000, f20=0xffffffff00000000 | - | - |
| CVA6 | `fleq.d x16, f18, f20` | x16=0x0, f18=0xffffffff7fc00000, f20=0xffffffff00000000 | - | 0x2 |

## Test Instruction #123 (global index 169)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f17, f15, dyn # Post data-sensitive cleanup` | f17=0x7ff8000000000000, f15=0xffffffff7fc00000 | - | - |
| CVA6 | `fround.s f17, f15, dyn # Post data-sensitive cleanup` | f17=0x7ff8000000000000, f15=0xffffffff7fc00000 | - | 0x2 |

## Test Instruction #135 (global index 181)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f20, f20, dyn` | f20=0xffffffff00000000 | - | - |
| CVA6 | `fround.s f20, f20, dyn` | f20=0xffffffff00000000 | - | 0x2 |

## Test Instruction #149 (global index 195)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f18, f19, f13` | f18=0xffffffff7fc00000, f19=0xffffffffffc00000, f13=0xd2ce8b411668641 | - | - |
| CVA6 | `fminm.d f18, f19, f13` | f18=0xffffffff7fc00000, f19=0xffffffffffc00000, f13=0xd2ce8b411668641 | - | 0x2 |

## Test Instruction #189 (global index 235)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f18, f19, f14` | f18=0xffffffff80000000, f19=0xffffffff7fc00000, f14=0xffffffff80000000 | - | - |
| CVA6 | `fminm.s f18, f19, f14` | f18=0xffffffff80000000, f19=0xffffffff7fc00000, f14=0xffffffff80000000 | - | 0x2 |

