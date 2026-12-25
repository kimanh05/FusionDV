# Write Difference Removal Report

- Original test instruction count: 213
- Removed: 133
- Remaining test instruction count: 80

- Extra history instructions removed: 132

## Test Instruction #132, global index 178

- Classification: Each implementation's writes are different

- Tag: Unknown

- Difference source: History instructions together with the current instruction cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff46031800, f15=0x77b1b86128d56827, f20=0x2dc1b02af1ab3ed0 | - | f16=0x7fefffffffffffff | - |
| CVA6 | `fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff46031800, f15=0x77b1b86128d56827, f20=0x2dc1b02af1ab3ed0 | - | f16=0x7ff0000000000000 | - |

