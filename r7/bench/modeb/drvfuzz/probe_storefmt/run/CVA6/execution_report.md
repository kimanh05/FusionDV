# CVA6 Execution Output Detail Report

## 📋 Basic Info

| Item | Value |
|------|-------|
| RISC-V Implementation | CVA6 |
| ISA Base | Rv64 |
| Instruction Count | 10 |
| Exception Count | 0 |
| User Memory Range | 0x0000000080002000 - 0x000000008fffffff |

## 📊 Execution Trace Summary

> Memory-context addresses are shown as 0-based offsets relative to the start of user memory.

| Instruction Index | Instruction | Changes | Register Context | Memory Context | Exception |
|---------|------|-----------|------------|------------|------|
| 0 | `li x5, 0x80002000` | x5:?→0x80002000 | - | - |
| 1 | `li x6, 0x1122334455667788` | x6:?→0x1122334455667788 | - | - |
| 2 | `sb x6, 3(x5)` | - | x6=0x1122334455667788, x5=0x80002000 | - |
| 3 | `sh x6, 6(x5)` | - | x6=0x1122334455667788, x5=0x80002000 | - |
| 4 | `sw x6, 12(x5)` | - | x6=0x1122334455667788, x5=0x80002000 | - |
| 5 | `sd x6, 16(x5)` | - | x6=0x1122334455667788, x5=0x80002000 | - |
| 6 | `fmv.d.x f1, x6` | f1:?→0x1122334455667788 | x6=0x1122334455667788 | - |
| 7 | `fsw f1, 28(x5)` | - | f1=0x1122334455667788, x5=0x80002000 | - |
| 8 | `fsd f1, 32(x5)` | - | f1=0x1122334455667788, x5=0x80002000 | - |
| 9 | `sb x6, 41(x5)` | - | x6=0x1122334455667788, x5=0x80002000 | - |

## 📈 Statistics Summary

| Metric | Value |
|--------|-------|
| Instructions with writes | 3 (30.00%) |
| Instructions with exceptions | 0 (0.00%) |
| Instructions without writes or exceptions | 10 (100.00%) |
