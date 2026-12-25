# Write Difference Replay Report

- Difference source: History instructions together with the current instruction cause the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x0 | - |
| CVA6 | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x0 | - |

