## cg_trap_context — 5 bin chưa hit

### BIN-0728 — `cg_trap_context.cp_delegation_scenario.S_ECALL_cause9_forced_to_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong S_ECALL_cause9_forced_to_M, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:87`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0729 — `cg_trap_context.cp_delegation_scenario.U_interrupt_delegated_to_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong U_interrupt_delegated_to_S, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:87`.

### BIN-0730 — `cg_trap_context.cp_delegation_scenario.U_interrupt_not_delegated_to_M_or_higher_path`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong U_interrupt_not_delegated_to_M_or_higher_path, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:87`.

### BIN-0731 — `cg_trap_context.cp_tval_payload_class.PC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong PC, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:73`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.

### BIN-0732 — `cg_trap_context.cp_tval_payload_class.zero`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo đúng source privilege/delegation/fault trong zero, handler tự kiểm tra cause/EPC/tval và target mode. Với competing faults cần đảm bảo cả hai điều kiện cùng tồn tại tại điểm ưu tiên; nếu thiếu hook thì ghi harness gap.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:73`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng payload tval; phải kiểm tra expected theo từng nguyên nhân trap.
