# Initialization Verification Failed

- Failing instruction index: 26
- Reason: Implementation CVA6 has mismatching memory writes

| Implementation | Instruction | Register Writes | Memory Writes |
|------|------|------------|----------|
| Spike | `sd x10, 0(x9)` | - | 0x0=0x3f, 0x1=0x53, 0x2=0xf8, 0x3=0xe7, 0x4=0xe7, 0x5=0xca, 0x6=0x53, 0x7=0x32 |
| CVA6 | `sd x10, 0(x9)` | - | - |
