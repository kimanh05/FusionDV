# Exception Difference Removal Report

- Original test instruction count: 232
- Removed: 8
- Remaining test instruction count: 224

## Test Instruction #20 (global index 66)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f19, f16, f15` | f19=0xf74457aea74af8f1, f16=0x243716a6226ef67, f15=0x8957867ad133e7cc | - | - |
| CVA6 | `fmaxm.s f19, f16, f15` | f19=0xf74457aea74af8f1, f16=0x243716a6226ef67, f15=0x8957867ad133e7cc | - | 0x2 |

## Test Instruction #52 (global index 98)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x17, f13, f19` | x17=0x1b, f13=0xffffffff00000000, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.s x17, f13, f19` | x17=0x1b, f13=0xffffffff00000000, f19=0xf74457aea74af8f1 | - | 0x2 |

## Test Instruction #57 (global index 103)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f14, f19, f19` | f14=0x243716a6226ef67, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fminm.d f14, f19, f19` | f14=0x243716a6226ef67, f19=0xf74457aea74af8f1 | - | 0x2 |

## Test Instruction #84 (global index 130)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.s f17, f18, f15` | f17=0xffffffff00000000, f18=0xffffffffbf800000, f15=0x7ff0000000000001 | - | - |
| CVA6 | `fminm.s f17, f18, f15` | f17=0xffffffff00000000, f18=0xffffffffbf800000, f15=0x7ff0000000000001 | - | 0x2 |

## Test Instruction #97 (global index 143)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.d x19, f13, f16` | x19=0x8000000000000000, f13=0xffffffffffffffff, f16=0xaaaaaaaaaaaaaaaa | - | - |
| CVA6 | `fltq.d x19, f13, f16` | x19=0x8000000000000000, f13=0xffffffffffffffff, f16=0xaaaaaaaaaaaaaaaa | - | 0x2 |

## Test Instruction #102 (global index 148)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.d x18, f19, f17` | x18=0x1b, f19=0xffffffff7fc00000, f17=0xffffffff7fc00000 | - | - |
| CVA6 | `fleq.d x18, f19, f17` | x18=0x1b, f19=0xf74457aea74af8f1, f17=0xffffffff00000000 | - | 0x2 |

## Test Instruction #194 (global index 240)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x14, f16, f13` | x14=0xffffffffffffffff, f16=0xffffffff7fc00000, f13=0xffffffff00000000 | - | - |
| CVA6 | `fltq.s x14, f16, f13` | x14=0xffffffffffffffff, f16=0xffffffff7fc00000, f13=0xffffffff00000000 | - | 0x2 |

## Test Instruction #230 (global index 276)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fltq.s x19, f14, f19` | x19=0xc2c2187df29d424d, f14=0xffffffff007ffffe, f19=0xffffffff7fc00000 | - | - |
| CVA6 | `fltq.s x19, f14, f19` | x19=0xc2c2187df29d424d, f14=0xffffffff007ffffe, f19=0xffffffff7fc00000 | - | 0x2 |

