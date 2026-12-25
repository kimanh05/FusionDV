# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.s f20, f18, rtz` | f20=0x7ff8000000000000, f18=0x7ff8000000000000 | - | f20=0xffffffff7fc00000 | - |
| CVA6 | `fsqrt.s f20, f18, rtz` | f20=0x7ff8000000000000, f18=0x7ff8000000000000 | - | f20=0xffffffff00000000 | - |

