# Exception Difference Removal Report

- Original test instruction count: 195
- Removed: 7
- Remaining test instruction count: 188

## Test Instruction #4 (global index 50)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f19, f13, f14` | f19=0xb7861f57cb54616e, f13=0x562a6c051b453029, f14=0xfa8c8366f596a551 | - | - |
| CVA6 | `fminm.d f19, f13, f14` | f19=0xb7861f57cb54616e, f13=0x562a6c051b453029, f14=0xfa8c8366f596a551 | - | 0x2 |

## Test Instruction #6 (global index 52)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fround.s f18, f14, rne` | f18=0x535d9b96ad7f1e9f, f14=0xfa8c8366f596a551 | - | - |
| CVA6 | `fround.s f18, f14, rne` | f18=0x535d9b96ad7f1e9f, f14=0xfa8c8366f596a551 | - | 0x2 |

## Test Instruction #11 (global index 57)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.d f15, f19, f15` | f15=0x382753255fe55392, f19=0xfa8c8366f596a551 | - | - |
| CVA6 | `fmaxm.d f15, f19, f15` | f15=0x382753255fe55392, f19=0xb7861f57cb54616e | - | 0x2 |

## Test Instruction #118 (global index 164)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fminm.d f16, f20, f13` | f16=0xffffffff80000000, f20=0xfff0000000000000, f13=0xfff0000000000000 | - | - |
| CVA6 | `fminm.d f16, f20, f13` | f16=0xffffffff80000000, f20=0xfff0000000000000, f13=0xfff0000000000000 | - | 0x2 |

## Test Instruction #121 (global index 167)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fmaxm.s f16, f16, f13` | f16=0xfff0000000000000, f13=0xfff0000000000000 | - | - |
| CVA6 | `fmaxm.s f16, f16, f13` | f16=0xffffffff80000000, f13=0xfff0000000000000 | - | 0x2 |

## Test Instruction #140 (global index 186)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fleq.s x14, f17, f17` | x14=0x0, f17=0xef19d54ae3220d0b | - | - |
| CVA6 | `fleq.s x14, f17, f17` | x14=0x0, f17=0xef19d54ae3220d0b | - | 0x2 |

## Test Instruction #178 (global index 224)

| Implementation | Instruction | Register Context | Memory Context | Exception |
|------|------|------------|------------|------|
| Spike | `fli.d f16, 0x1.0p-4` | f16=0x1ffffffffffffe | - | - |
| CVA6 | `fli.d f16, 0x1.0p-4` | f16=0x1ffffffffffffe | - | 0x2 |

