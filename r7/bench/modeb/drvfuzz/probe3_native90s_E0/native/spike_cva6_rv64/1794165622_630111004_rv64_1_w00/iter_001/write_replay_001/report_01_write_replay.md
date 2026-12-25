# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.s f13, f20, f18, rup # Post data-sensitive cleanup` | f13=0xffffffffffffffff, f20=0xffffffff1e6c09df, f18=0xffffffffb08e6e44 | - | f13=0xffffffffad541fac | - |
| CVA6 | `fdiv.s f13, f20, f18, rup # Post data-sensitive cleanup` | f13=0xffffffffffffffff, f20=0xffffffff1e6c09df, f18=0xffffffffb08e6e44 | - | f13=0xffffffffad541fad | - |

