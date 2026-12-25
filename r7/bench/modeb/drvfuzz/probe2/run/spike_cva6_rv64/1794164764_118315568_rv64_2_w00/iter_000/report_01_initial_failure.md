# Initialization Verification Failed

- Failing instruction index: 26
- Reason: Implementation CVA6 has mismatching memory writes

| Implementation | Instruction | Register Writes | Memory Writes |
|------|------|------------|----------|
| Spike | `sd x10, 0(x9)` | - | 0x0=0x3a, 0x1=0x9c, 0x2=0xf4, 0x3=0xd5, 0x4=0xd5, 0x5=0x01, 0x6=0x4d, 0x7=0xd5 |
| CVA6 | `sd x10, 0(x9)` | - | - |
