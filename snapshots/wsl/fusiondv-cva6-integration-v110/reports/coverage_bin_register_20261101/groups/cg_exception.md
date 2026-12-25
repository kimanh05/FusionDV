## cg_exception — 22 bin chưa hit

### BIN-0189 — `cg_exception.cp_cause.cause8_ecall_U`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong cause8_ecall_U, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:67`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0190 — `cg_exception.cp_cause.cause9_ecall_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong cause9_ecall_S, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:67`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0191 — `cg_exception.cp_ecall_source.S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong S, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:64`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0192 — `cg_exception.cp_ecall_source.U`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong U, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:64`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0193 — `cg_exception.cp_instruction_exception_cause.cause0_instruction_address_misaligned`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Instruction-address-misaligned cause0 được khai báo NA trong cấu hình C/IALIGN hiện tại.
- Hướng xử lý: Xác nhận alignment và đường tạo exception hiện tại; không dùng PC lẻ giả tạo để ép hit.
- Bằng chứng hiện có: exception_cov.sv:40; NA for current compressed instruction alignment configuration
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:34`.

### BIN-0194 — `cg_exception.cp_instruction_exception_cause.cause3_breakpoint`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Chạy EBREAK/C.EBREAK với raw encoding và handler kiểm tra cause3, EPC và tval theo contract của CPU. Nếu lệch, ghi expected/actual và không promote lượt lỗi.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:34`.
- Lưu ý báo mentor: COV-074 (tval), và COV-082 nếu vào Debug; không giả nhận đã tái hiện bin này.

### BIN-0195 — `cg_exception.cp_load_exception_scenario.LR_cause13_page_fault_where_translation_applies`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo LR với quyền/alignment/translation đúng tên bin, dùng trap handler kiểm tra cause, tval và privilege; tách PMP với page permissions để khoanh vùng. Ghi mismatch nếu LR bị phân loại như store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:43`.
- Lưu ý báo mentor: COV-017/071 và/hoặc COV-060 do người dùng báo; cần tái hiện từng tình huống.

### BIN-0196 — `cg_exception.cp_load_exception_scenario.LR_cause4_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo LR với quyền/alignment/translation đúng tên bin, dùng trap handler kiểm tra cause, tval và privilege; tách PMP với page permissions để khoanh vùng. Ghi mismatch nếu LR bị phân loại như store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:43`.
- Lưu ý báo mentor: COV-017/071 và/hoặc COV-060 do người dùng báo; cần tái hiện từng tình huống.

### BIN-0197 — `cg_exception.cp_load_exception_scenario.LR_cause5_access_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo LR với quyền/alignment/translation đúng tên bin, dùng trap handler kiểm tra cause, tval và privilege; tách PMP với page permissions để khoanh vùng. Ghi mismatch nếu LR bị phân loại như store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:43`.
- Lưu ý báo mentor: COV-017/071 và/hoặc COV-060 do người dùng báo; cần tái hiện từng tình huống.

### BIN-0198 — `cg_exception.cp_priority_scenario.crafted_fetch_competing_fault_selects_highest_fetch_cause`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong crafted_fetch_competing_fault_selects_highest_fetch_cause, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:89`.

### BIN-0199 — `cg_exception.cp_priority_scenario.data_misaligned_plus_access_selects_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong data_misaligned_plus_access_selects_misaligned, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:89`.

### BIN-0200 — `cg_exception.cp_priority_scenario.data_misaligned_plus_page_selects_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong data_misaligned_plus_page_selects_misaligned, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:89`.

### BIN-0201 — `cg_exception.cp_priority_scenario.data_page_plus_access_selects_page`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong data_page_plus_access_selects_page, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:89`.

### BIN-0202 — `cg_exception.cp_priority_scenario.illegal_vs_lower_priority_condition_selects_illegal`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong illegal_vs_lower_priority_condition_selects_illegal, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:89`.

### BIN-0203 — `cg_exception.cp_target_priv.S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong S, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:70`.

### BIN-0204 — `cg_exception.cp_tval_contract_scenario.interrupt_0`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong interrupt_0, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:79`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0205 — `cg_exception.cp_tval_contract_scenario.software_EBREAK_PC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Chạy EBREAK/C.EBREAK với raw encoding và handler kiểm tra cause3, EPC và tval theo contract của CPU. Nếu lệch, ghi expected/actual và không promote lượt lỗi.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:79`.
- Lưu ý báo mentor: COV-074 (tval), và COV-082 nếu vào Debug; không giả nhận đã tái hiện bin này.

### BIN-0206 — `cg_exception.cross_ecall_source_target.M_x_S`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Source/target ECALL bị model khai báo impossible/ignore.
- Hướng xử lý: Đối chiếu quy tắc delegation và test các source/target hợp lệ; xác nhận excluded.
- Bằng chứng hiện có: exception_cov.sv:75; these source/target combinations explicitly ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:74`.

### BIN-0207 — `cg_exception.cross_ecall_source_target.S_x_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong S_x_M, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0208 — `cg_exception.cross_ecall_source_target.S_x_S`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Source/target ECALL bị model khai báo impossible/ignore.
- Hướng xử lý: Đối chiếu quy tắc delegation và test các source/target hợp lệ; xác nhận excluded.
- Bằng chứng hiện có: exception_cov.sv:75; these source/target combinations explicitly ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:74`.

### BIN-0209 — `cg_exception.cross_ecall_source_target.U_x_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong U_x_M, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0210 — `cg_exception.cross_ecall_source_target.U_x_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong U_x_S, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.
