## Test Instruction #13, global index 59

- Classification: Each implementation's writes are different

- Difference source: history instructions and current instruction jointly cause the difference

| Implementation | Instruction | Register Context | Memory Context | Register Writes | Memory Writes |
|------|------|------------|------------|------------|----------|
| Spike | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x1 | - |
| CVA6 | `csrrs x18, fflags, x0` | x18=0xb73fbec9ae691b16 | - | x18=0x0 | - |
