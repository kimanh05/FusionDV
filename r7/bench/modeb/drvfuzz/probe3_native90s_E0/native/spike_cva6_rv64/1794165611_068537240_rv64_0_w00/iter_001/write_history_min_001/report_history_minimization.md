# History Difference Minimization Report

- Original global index: 178
- Original test instruction index: 132
- Minimized history start: 99
- History instruction count: 33

- Classification: Each implementation's writes are different

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff46031800, f15=0x77b1b86128d56827, f20=0x2dc1b02af1ab3ed0 | - | f16=0x7fefffffffffffff | - |
| CVA6 | `fdiv.d f16, f15, f20, dyn # Post data-sensitive cleanup` | f16=0xffffffff46031800, f15=0x77b1b86128d56827, f20=0x2dc1b02af1ab3ed0 | - | f16=0x7ff0000000000000 | - |
