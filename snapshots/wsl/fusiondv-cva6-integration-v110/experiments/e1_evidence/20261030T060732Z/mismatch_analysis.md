# Phân tích mismatch

| Test | Quan sát | Diễn giải và giới hạn |
| --- | --- | --- |
| csr_000_csrrw | PC 0x80000046, csrr misa: RTL 0x800000000014112f, Spike 0x800000000014112d | XOR=0x2 (misa B). Replay Spike dùng --isa=rv64gc. Khác cấu hình/advertised extension cần đồng bộ, chưa kết luận lỗi RTL; không mask bỏ mismatch. |
| fl_vm_001_sfence_mapping | PC 0x8000017c: RTL 0x1122334455667788, Spike 0x6677889911223344 | Tương ứng before_fence_0: sau đổi PTE nhưng chưa sfence. Assembly cho phép cả old/new trước fence, nên trace có thể khác dù self-check hợp lệ. Cần comparator theo contract/phase hoặc test xác định; không tự resync và báo PASS. |
| fl_vm_002_ad_data_fault_retry | 303/303 commit khớp đến tohost | PC/opcode/privilege/GPR/FPR khớp; không có đầy đủ CSR/PTE/trap records để khẳng định toàn bộ equivalence |
| Kết thúc trace | RTL có thể retire thêm vòng lặp sau tohost | Comparator dừng tại successful tohost store 0x80004000 cho cả hai; giữ nguyên raw logs. Không bỏ lệnh ở giữa bài. |
