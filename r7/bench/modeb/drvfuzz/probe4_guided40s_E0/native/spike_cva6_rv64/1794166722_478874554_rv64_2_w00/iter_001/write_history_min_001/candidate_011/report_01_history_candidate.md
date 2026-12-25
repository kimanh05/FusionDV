## Test Instruction #12, global index 58

- Classification: Each implementation's writes are different

- Difference source: history instructions and current instruction jointly cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x17, fflags, x0` | x17=0x366cd2da6e3ef1ba | - | x17=0x1 | - |
| CVA6 | `csrrs x17, fflags, x0` | x17=0x366cd2da6e3ef1ba | - | x17=0x0 | - |
