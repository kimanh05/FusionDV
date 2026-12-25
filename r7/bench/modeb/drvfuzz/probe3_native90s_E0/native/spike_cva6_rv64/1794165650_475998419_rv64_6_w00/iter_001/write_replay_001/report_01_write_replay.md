# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.s f14, f15, f17, rmm` | f14=0xdc9520d2bd7dd69f, f15=0xdb08b2fb99df3010, f17=0xfb3b348618aa0ada | - | f14=0xffffffff7fc00000 | - |
| CVA6 | `fdiv.s f14, f15, f17, rmm` | f14=0xdc9520d2bd7dd69f, f15=0xdb08b2fb99df3010, f17=0xfb3b348618aa0ada | - | f14=0xffffffffc0a8015e | - |

