# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fdiv.d f16, f17, f13, rtz` | f16=0xc84f8c1b9d7595e6, f17=0x711b1df5925db23e, f13=0x188a6f97d3570fd9 | - | f16=0x7fefffffffffffff | - |
| CVA6 | `fdiv.d f16, f17, f13, rtz` | f16=0xc84f8c1b9d7595e6, f17=0x711b1df5925db23e, f13=0x188a6f97d3570fd9 | - | f16=0x7ff0000000000000 | - |

