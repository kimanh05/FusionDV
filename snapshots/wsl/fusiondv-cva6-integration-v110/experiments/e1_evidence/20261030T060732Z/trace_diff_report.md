# Instruction trace comparison

Replayed original ELF without regeneration. Boot ROM excluded by PC < 0x80000000; stop immediately after successful tohost store at 0x80004000 (RTL may retire a trailing loop before termination). No in-program resynchronization. Compare ordered PC/opcode, privilege, GPR/FPR writes; compressed opcode masked to 16 bits. x0 writes excluded. Register values remain exact, including CSR reads. Full CSR writes, PTE effects and complete trap cause/tval equivalence unavailable. MATCH_SCOPED does not mean architectural signoff.

| Test | RTL rc | Spike rc | RTL commits | Spike commits | Result | First mismatch |
| --- | --- | --- | --- | --- | --- | --- |
| memory_000_8b | 0 | 0 | 15 | 15 | MATCH_SCOPED | null |
| csr_000_csrrw | 0 | 0 | 24 | 24 | MISMATCH_OR_MISSING | {"index": 18, "rtl": {"pc": "0x80000046", "opcode": "0x30102ff3", "privilege": 3, "writes": {"x31": 9223372036856090927}}, "spike": {"pc": "0x80000046", "opcode": "0x30102ff3", "privilege": 3, "writes": {"x31": 9223372036856090925}}} |
| fl_vm_001_sfence_mapping | 0 | 0 | 321 | 325 | MISMATCH_OR_MISSING | {"index": 95, "rtl": {"pc": "0x8000017c", "opcode": "0xa3383", "privilege": 3, "writes": {"x7": 1234605616436508552}}, "spike": {"pc": "0x8000017c", "opcode": "0xa3383", "privilege": 3, "writes": {"x7": 7383520305096045380}}} |
| fl_vm_002_ad_data_fault_retry | 0 | 0 | 303 | 303 | MATCH_SCOPED | null |

Machine-readable normalized streams, exact commands, ELF hashes and raw logs are in each test directory.

Đã đọc riscv-dv/scripts/spike_log_to_trace_csv.py và instr_trace_compare.py. Parser có dừng tại ECALL; comparator mặc định bỏ lệnh không cập nhật GPR. Để giữ toàn bộ PC/opcode/privilege và trap-handler execution trong SV39, dùng parser strict nhỏ trong replay_trace.py, thay vì gọi công cụ mặc định rồi suy diễn instruction equivalence.
