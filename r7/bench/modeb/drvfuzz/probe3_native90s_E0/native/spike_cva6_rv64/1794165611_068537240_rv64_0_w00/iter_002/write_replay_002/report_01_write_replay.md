# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.d f18, f18, rdn` | f18=0x394091ed33105234 | - | f18=0x3c9706e6c1699777 | - |
| CVA6 | `fsqrt.d f18, f18, rdn` | f18=0x394091ed33105234 | - | f18=0x3c9706e6c1699778 | - |

