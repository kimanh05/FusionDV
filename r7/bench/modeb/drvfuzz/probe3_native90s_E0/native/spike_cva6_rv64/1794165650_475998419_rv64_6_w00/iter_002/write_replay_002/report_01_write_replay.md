# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.s f14, f19, rup` | f14=0xdc9520d2bd7dd69f, f19=0xfff0000000000001 | - | f14=0xffffffff7fc00000 | - |
| CVA6 | `fsqrt.s f14, f19, rup` | f14=0xdc9520d2bd7dd69f, f19=0xfff0000000000001 | - | f14=0xffffffff1a3504f3 | - |

