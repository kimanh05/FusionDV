# Fresh E0 — batch cấu hình gốc còn lại

Thư mục: /home/kiman/fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028/E0_remaining_exact_20261028T130102

Baseline giữ nguyên: **856/2.275 (37,63%)**. Không merge coverage mới; không dùng dữ liệu Round1G.

Trạng thái hiện tại: {'TIMEOUT': 14, 'FAIL': 2, 'RUNNING': 1}

| Lớp | Iteration | Seed | Kết quả | Bước |
|---|---:|---:|---|---|
|riscv_amo_test|0|202610280|TIMEOUT|generation|
|riscv_amo_test|1|202610281|TIMEOUT|generation|
|riscv_ebreak_test|0|202610282|TIMEOUT|generation|
|riscv_ebreak_test|1|202610283|TIMEOUT|generation|
|riscv_floating_point_mmu_stress_test|0|202610284|TIMEOUT|generation|
|riscv_floating_point_mmu_stress_test|1|202610285|TIMEOUT|generation|
|riscv_floating_point_rand_test|0|202610286|TIMEOUT|generation|
|riscv_hint_instr_test|0|202610287|FAIL|generation|
|riscv_hint_instr_test|1|202610288|FAIL|generation|
|riscv_invalid_csr_test|0|202610289|TIMEOUT|generation|
|riscv_invalid_csr_test|1|202610290|TIMEOUT|generation|
|riscv_jump_stress_test|0|202610291|TIMEOUT|generation|
|riscv_jump_stress_test|1|202610292|TIMEOUT|generation|
|riscv_loop_test|0|202610293|TIMEOUT|generation|
|riscv_loop_test|1|202610294|TIMEOUT|generation|
|riscv_machine_mode_rand_test|0|202610295|TIMEOUT|generation|
|riscv_machine_mode_rand_test|1|202610296|RUNNING||

## Phạm vi và giới hạn

Giữ nguyên gen_opts, gcc_opts và số iterations của testlist gốc; mỗi iteration được tách riêng với seed xác định. Hai entry iterations=0 không được bật. Không sửa RTL hoặc generator. Mỗi child giới hạn 2 CPU affinity, nice 10 và 3 GiB bộ nhớ địa chỉ. Generation timeout 180 giây; compile 120 giây; RTL 120 giây và 500.000 cycles. TIMEOUT là giới hạn lượt chạy, không phải kết luận lỗi DUT.

RTL_COMPLETED_VALIDATION_PENDING chỉ xác nhận chương trình đến tohost SUCCESS; chưa phải PASS đối chiếu Spike. Coverage được giữ riêng từng lượt và không tự merge.

## Thứ tự xử lý tiếp

1. Các lớp sinh/compile thành công: kiểm tra ELF/trace, chạy Spike bằng cấu hình phù hợp và đối chiếu; chỉ xem xét merge sau kiểm chứng.
2. Generation TIMEOUT có log tiến triển: tăng ngân sách theo từng lớp, giữ nguyên cấu hình; lưu lượt retry mới và seed rõ ràng.
3. Lỗi compile/generator: xem diagnostics.json, phân biệt lỗi hạ tầng và thiếu hỗ trợ; không thay bằng directed test.
4. PMP/invalid CSR/MMU: kiểm tra hỗ trợ PyFlow và ISA/privilege, không coi chương trình chạy tới tohost là đủ kiểm chứng mục đích test.
5. Ebreak Debug cần debug stimulus; Full Interrupt cần IRQ stimulus native. Không tiếp tục build IRQ harness bằng phỏng đoán.
6. SFENCE: support_sfence=0, cần generator hỗ trợ đúng test; không dùng targeted coverage-hole tests trong E0.

Inventory đang chạy không có nghĩa là baseline đã hoàn tất. Xem complete.json để biết batch đã đánh giá hết hay chưa.