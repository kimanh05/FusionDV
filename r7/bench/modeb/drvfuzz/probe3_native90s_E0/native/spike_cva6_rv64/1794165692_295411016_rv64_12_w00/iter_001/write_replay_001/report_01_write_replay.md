# Write Difference Replay Report

- Difference source: Single test instruction causes the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `fsqrt.d f14, f13, rdn` | f14=0x2335c6d4606358da, f13=0x7cf8208a55de5b36 | - | f14=0x5e73a5d26eb0bd33 | - |
| CVA6 | `fsqrt.d f14, f13, rdn` | f14=0x2335c6d4606358da, f13=0x7cf8208a55de5b36 | - | f14=0x5e73a5d26eb0bd34 | - |

