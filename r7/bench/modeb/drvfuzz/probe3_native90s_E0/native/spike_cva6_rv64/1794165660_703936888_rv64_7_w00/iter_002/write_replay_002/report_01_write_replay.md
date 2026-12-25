# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.s f16, f16, f17, rdn # Post data-sensitive cleanup` | f16=0xffffffff7f7fffff, f17=0xffffffff00800000 | - | f16=0xffffffff7f7fffff | - |
| CVA6 | `fdiv.s f16, f16, f17, rdn # Post data-sensitive cleanup` | f16=0xffffffff7f7fffff, f17=0xffffffff00800000 | - | f16=0xffffffff7f800000 | - |

