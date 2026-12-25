# Initialization Verification Failed

- Failing instruction index: 26
- Reason: Implementation CVA6 has mismatching memory writes

| Implementation | Instruction | Register Writes | Memory Writes |
|------|------|------------|----------|
| Spike | `sd x10, 0(x9)` | - | 0x0=0x80, 0x1=0xa5, 0x2=0xde, 0x3=0xda, 0x4=0x53, 0x5=0xff, 0x6=0x93, 0x7=0x35 |
| CVA6 | `sd x10, 0(x9)` | - | - |
