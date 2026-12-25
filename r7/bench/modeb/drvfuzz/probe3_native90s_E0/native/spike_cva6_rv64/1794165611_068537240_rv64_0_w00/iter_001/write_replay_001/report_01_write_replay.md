# Write Difference Replay Report

- Difference source: History instructions together with the current instruction cause the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff46031800, f15=0x77b1b86128d56827, f20=0x2dc1b02af1ab3ed0 | - | f16=0x7ff0000000000000 | - |
| CVA6 | `fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff46031800, f15=0x77b1b86128d56827, f20=0x2dc1b02af1ab3ed0 | - | f16=0x7ff0000000000000 | - |

