# Write Difference Replay Report

- Difference source: History instructions together with the current instruction cause the difference
- Test instruction index: 221
- Global index: 267

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x17, fflags, x0` | x17=0x366cd2da6e3ef1ba | - | x17=0x0 | - |
| CVA6 | `csrrs x17, fflags, x0` | x17=0x366cd2da6e3ef1ba | - | x17=0x0 | - |

