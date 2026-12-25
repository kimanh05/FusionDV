## Test Instruction #52, global index 98

- Classification: Each implementation's writes are different

- Difference source: history instructions and current instruction jointly cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x15, fflags, x0` | x15=0xd4894bdfb05d6d24 | - | x15=0x5 | - |
| CVA6 | `csrrs x15, fflags, x0` | x15=0xd4894bdfb05d6d24 | - | x15=0x4 | - |
