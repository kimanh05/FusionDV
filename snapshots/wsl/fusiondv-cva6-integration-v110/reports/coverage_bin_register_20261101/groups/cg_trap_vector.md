## cg_trap_vector — 27 bin chưa hit

### BIN-0733 — `cg_trap_vector.cp_cause.MEIP_11`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MEIP_11, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0734 — `cg_trap_vector.cp_cause.MSIP_3`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MSIP_3, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0735 — `cg_trap_vector.cp_cause.MTIP_7`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong MTIP_7, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0736 — `cg_trap_vector.cp_cause.SEIP_9`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SEIP_9, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0737 — `cg_trap_vector.cp_cause.SSIP_1`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong SSIP_1, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0738 — `cg_trap_vector.cp_cause.STIP_5`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong STIP_5, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0739 — `cg_trap_vector.cp_target_check.PC_equals_BASE_plus_4xcause`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong PC_equals_BASE_plus_4xcause, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:46`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0740 — `cg_trap_vector.cp_target_check.target_mismatch`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: target_mismatch là lỗi checker, không phải coverage pass target.
- Hướng xử lý: Ghi issue nếu mismatch xảy ra; không cố tạo lỗi để đóng coverage.
- Bằng chứng hiện có: trap_cov.sv:49; target mismatch is checker failure, ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:46`.

### BIN-0741 — `cg_trap_vector.cp_trap_kind.interrupt`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong interrupt, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:33`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0742 — `cg_trap_vector.cross_mode_target_check.Direct_x_PC_equals_BASE_plus_4xcause`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Sampler chỉ phát class BASE+4*cause cho vectored interrupt, không cho Direct.
- Hướng xử lý: Giữ Direct→BASE; xác nhận cross Direct→BASE+4*cause là NA theo cách phân loại hiện tại.
- Bằng chứng hiện có: trap_cov.sv:126-135; BASE+4*cause class emitted only in vectored interrupt mode
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:56`.

### BIN-0743 — `cg_trap_vector.cross_mode_target_check.Vectored_x_PC_equals_BASE_plus_4xcause`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong Vectored_x_PC_equals_BASE_plus_4xcause, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:56`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0744 — `cg_trap_vector.cross_vector_mode_csr_kind.Direct_x_mtvec_x_interrupt`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong Direct_x_mtvec_x_interrupt, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:51`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0745 — `cg_trap_vector.cross_vector_mode_csr_kind.Direct_x_stvec_x_interrupt`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong Direct_x_stvec_x_interrupt, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:51`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0746 — `cg_trap_vector.cross_vector_mode_csr_kind.Vectored_x_mtvec_x_interrupt`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong Vectored_x_mtvec_x_interrupt, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:51`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0747 — `cg_trap_vector.cross_vector_mode_csr_kind.Vectored_x_stvec_x_interrupt`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong Vectored_x_stvec_x_interrupt, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:51`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0748 — `cg_trap_vector.cross_vectored_csr_cause.mtvec_x_MEIP_11`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong mtvec_x_MEIP_11, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0749 — `cg_trap_vector.cross_vectored_csr_cause.mtvec_x_MSIP_3`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong mtvec_x_MSIP_3, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0750 — `cg_trap_vector.cross_vectored_csr_cause.mtvec_x_MTIP_7`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong mtvec_x_MTIP_7, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0751 — `cg_trap_vector.cross_vectored_csr_cause.mtvec_x_SEIP_9`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong mtvec_x_SEIP_9, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0752 — `cg_trap_vector.cross_vectored_csr_cause.mtvec_x_SSIP_1`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong mtvec_x_SSIP_1, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0753 — `cg_trap_vector.cross_vectored_csr_cause.mtvec_x_STIP_5`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong mtvec_x_STIP_5, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0754 — `cg_trap_vector.cross_vectored_csr_cause.stvec_x_MEIP_11`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không delegate vào stvec.
- Hướng xử lý: Xác nhận NA và kiểm tra các interrupt S-level hợp lệ vào stvec.
- Bằng chứng hiện có: trap_cov.sv:54; machine interrupts cannot be delegated to stvec
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.

### BIN-0755 — `cg_trap_vector.cross_vectored_csr_cause.stvec_x_MSIP_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không delegate vào stvec.
- Hướng xử lý: Xác nhận NA và kiểm tra các interrupt S-level hợp lệ vào stvec.
- Bằng chứng hiện có: trap_cov.sv:54; machine interrupts cannot be delegated to stvec
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.

### BIN-0756 — `cg_trap_vector.cross_vectored_csr_cause.stvec_x_MTIP_7`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Machine-level interrupt không delegate vào stvec.
- Hướng xử lý: Xác nhận NA và kiểm tra các interrupt S-level hợp lệ vào stvec.
- Bằng chứng hiện có: trap_cov.sv:54; machine interrupts cannot be delegated to stvec
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.

### BIN-0757 — `cg_trap_vector.cross_vectored_csr_cause.stvec_x_SEIP_9`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong stvec_x_SEIP_9, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0758 — `cg_trap_vector.cross_vectored_csr_cause.stvec_x_SSIP_1`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong stvec_x_SSIP_1, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.

### BIN-0759 — `cg_trap_vector.cross_vectored_csr_cause.stvec_x_STIP_5`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Kích thích đúng source/mode/delegation nêu trong stvec_x_STIP_5, chỉ enable source cần kiểm tra, handler kiểm tra interrupt bit/cause, EPC, tval và PC entry. Với priority tạo pending set rồi clear từng nguồn; giữ timeout và log rõ ràng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:52`.
- Lưu ý báo mentor: COV-074 có thể ảnh hưởng tval interrupt; COV-044 liên quan stvec vectored. Cần tách source/timing/reference với RTL.
