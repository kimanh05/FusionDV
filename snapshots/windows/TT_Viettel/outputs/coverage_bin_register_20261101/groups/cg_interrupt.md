## cg_interrupt — 37 bin chưa hit

### BIN-0311 — `cg_interrupt.cp_external_irq_scenario.delegated_SEIP_take_S_code9`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong delegated_SEIP_take_S_code9, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:56`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0312 — `cg_interrupt.cp_external_irq_scenario.nondelegated_MEIP_take_M_code11`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong nondelegated_MEIP_take_M_code11, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:56`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0313 — `cg_interrupt.cp_irq_gating_delegation_scenario.eligible_delegated_take_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong eligible_delegated_take_S, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:62`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0314 — `cg_interrupt.cp_irq_gating_delegation_scenario.eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:62`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0315 — `cg_interrupt.cp_msip_eligibility_scenario.pending1_MSIE1_globalMIE1_take_code3`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong pending1_MSIE1_globalMIE1_take_code3, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:40`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0316 — `cg_interrupt.cp_msip_eligibility_scenario.source_cleared_no_retrigger`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong source_cleared_no_retrigger, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:40`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0317 — `cg_interrupt.cp_mtip_eligibility_scenario.pending1_MTIE1_globalMIE1_take_code7`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong pending1_MTIE1_globalMIE1_take_code7, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:48`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0318 — `cg_interrupt.cp_mtip_eligibility_scenario.source_cleared_or_advanced_no_retrigger`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong source_cleared_or_advanced_no_retrigger, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:48`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0319 — `cg_interrupt.cp_priority_pending_set.MEIP_MSIP_MTIP_selects_MEIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MEIP_MSIP_MTIP_selects_MEIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:81`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0320 — `cg_interrupt.cp_priority_pending_set.SEIP_SSIP_STIP_selects_SEIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SEIP_SSIP_STIP_selects_SEIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:81`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0321 — `cg_interrupt.cp_priority_pending_set.after_MEIP_clear_MSIP_MTIP_selects_MSIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong after_MEIP_clear_MSIP_MTIP_selects_MSIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:81`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0322 — `cg_interrupt.cp_priority_pending_set.after_MSIP_clear_MTIP_selects_MTIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong after_MSIP_clear_MTIP_selects_MTIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:81`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0323 — `cg_interrupt.cp_priority_pending_set.after_SEIP_clear_SSIP_STIP_selects_SSIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong after_SEIP_clear_SSIP_STIP_selects_SSIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:81`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0324 — `cg_interrupt.cp_priority_pending_set.after_SSIP_clear_STIP_selects_STIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong after_SSIP_clear_STIP_selects_STIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:81`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0325 — `cg_interrupt.cp_selected_irq.MEIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MEIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:89`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0326 — `cg_interrupt.cp_selected_irq.MSIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MSIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:89`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0327 — `cg_interrupt.cp_selected_irq.MTIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MTIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:89`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0328 — `cg_interrupt.cp_selected_irq.SEIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SEIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:89`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0329 — `cg_interrupt.cp_selected_irq.SSIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SSIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:89`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0330 — `cg_interrupt.cp_selected_irq.STIP`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong STIP, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:89`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0331 — `cg_interrupt.cross_irq_source_scenario.MEIP_x_delegated_pending_visible_via_sip_sie`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không được delegate xuống S.
- Hướng xử lý: Kiểm tra WARL mideleg và path vào M; xác nhận tổ hợp delegated-to-S là NA.
- Bằng chứng hiện có: interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.

### BIN-0332 — `cg_interrupt.cross_irq_source_scenario.MEIP_x_eligible_delegated_take_S`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không được delegate xuống S.
- Hướng xử lý: Kiểm tra WARL mideleg và path vào M; xác nhận tổ hợp delegated-to-S là NA.
- Bằng chứng hiện có: interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.

### BIN-0333 — `cg_interrupt.cross_irq_source_scenario.MEIP_x_eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MEIP_x_eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0334 — `cg_interrupt.cross_irq_source_scenario.MEIP_x_global_enable0_no_take`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MEIP_x_global_enable0_no_take, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0335 — `cg_interrupt.cross_irq_source_scenario.MEIP_x_source_enable0_no_take`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MEIP_x_source_enable0_no_take, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0336 — `cg_interrupt.cross_irq_source_scenario.MSIP_x_delegated_pending_visible_via_sip_sie`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không được delegate xuống S.
- Hướng xử lý: Kiểm tra WARL mideleg và path vào M; xác nhận tổ hợp delegated-to-S là NA.
- Bằng chứng hiện có: interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.

### BIN-0337 — `cg_interrupt.cross_irq_source_scenario.MSIP_x_eligible_delegated_take_S`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không được delegate xuống S.
- Hướng xử lý: Kiểm tra WARL mideleg và path vào M; xác nhận tổ hợp delegated-to-S là NA.
- Bằng chứng hiện có: interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.

### BIN-0338 — `cg_interrupt.cross_irq_source_scenario.MSIP_x_eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MSIP_x_eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0339 — `cg_interrupt.cross_irq_source_scenario.MTIP_x_delegated_pending_visible_via_sip_sie`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không được delegate xuống S.
- Hướng xử lý: Kiểm tra WARL mideleg và path vào M; xác nhận tổ hợp delegated-to-S là NA.
- Bằng chứng hiện có: interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.

### BIN-0340 — `cg_interrupt.cross_irq_source_scenario.MTIP_x_eligible_delegated_take_S`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không được delegate xuống S.
- Hướng xử lý: Kiểm tra WARL mideleg và path vào M; xác nhận tổ hợp delegated-to-S là NA.
- Bằng chứng hiện có: interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.

### BIN-0341 — `cg_interrupt.cross_irq_source_scenario.MTIP_x_eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MTIP_x_eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0342 — `cg_interrupt.cross_irq_source_scenario.SEIP_x_eligible_delegated_take_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SEIP_x_eligible_delegated_take_S, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0343 — `cg_interrupt.cross_irq_source_scenario.SEIP_x_eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SEIP_x_eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0344 — `cg_interrupt.cross_irq_source_scenario.SSIP_x_eligible_delegated_take_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SSIP_x_eligible_delegated_take_S, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0345 — `cg_interrupt.cross_irq_source_scenario.SSIP_x_eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SSIP_x_eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0346 — `cg_interrupt.cross_irq_source_scenario.STIP_x_eligible_delegated_take_S`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong STIP_x_eligible_delegated_take_S, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0347 — `cg_interrupt.cross_irq_source_scenario.STIP_x_eligible_nondelegated_take_M`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong STIP_x_eligible_nondelegated_take_M, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.
