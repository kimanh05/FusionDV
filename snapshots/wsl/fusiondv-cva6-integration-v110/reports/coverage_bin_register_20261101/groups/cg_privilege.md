## cg_privilege — 7 bin chưa hit

### BIN-0709 — `cg_privilege.cp_mprv_clear.required_and_observed`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đặt MPRV=1 và quyền về đích trong tên bin; kiểm tra post-xRET status/readback và hiệu ứng memory, đối chiếu spec cho MRET/SRET riêng. Nếu không clear theo yêu cầu, lưu trap/CSR evidence; không dùng scenario HIT thay signoff.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:41`.
- Lưu ý báo mentor: COV-042 đã được người dùng báo cho MRET RVH=0; không tự gán mọi SRET là cùng lỗi.

### BIN-0710 — `cg_privilege.cp_mprv_clear.required_but_not_cleared`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Giá trị biểu diễn vi phạm MPRV-clear, được ignore vì là checker failure.
- Hướng xử lý: Giữ ở assertion/issue thay vì coverage target; dùng required_and_observed để chứng minh đúng.
- Bằng chứng hiện có: privilege_cov.sv:43; checker failure is ignored, not a closure target
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:41`.

### BIN-0711 — `cg_privilege.cross_xret_mprv_clear.MRET_to_M_x_required_and_observed`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: MRET về M không thuộc trường hợp bắt buộc clear MPRV của cross này.
- Hướng xử lý: Xác nhận NA; tập trung kiểm tra return về privilege thấp hơn theo spec.
- Bằng chứng hiện có: privilege_cov.sv:46; clear requirement cross ignores return to M
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:45`.

### BIN-0712 — `cg_privilege.cross_xret_mprv_clear.MRET_to_S_x_required_and_observed`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đặt MPRV=1 và quyền về đích trong tên bin; kiểm tra post-xRET status/readback và hiệu ứng memory, đối chiếu spec cho MRET/SRET riêng. Nếu không clear theo yêu cầu, lưu trap/CSR evidence; không dùng scenario HIT thay signoff.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:45`.
- Lưu ý báo mentor: COV-042 đã được người dùng báo cho MRET RVH=0; không tự gán mọi SRET là cùng lỗi.

### BIN-0713 — `cg_privilege.cross_xret_mprv_clear.MRET_to_U_x_required_and_observed`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đặt MPRV=1 và quyền về đích trong tên bin; kiểm tra post-xRET status/readback và hiệu ứng memory, đối chiếu spec cho MRET/SRET riêng. Nếu không clear theo yêu cầu, lưu trap/CSR evidence; không dùng scenario HIT thay signoff.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:45`.
- Lưu ý báo mentor: COV-042 đã được người dùng báo cho MRET RVH=0; không tự gán mọi SRET là cùng lỗi.

### BIN-0714 — `cg_privilege.cross_xret_mprv_clear.SRET_to_S_x_required_and_observed`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đặt MPRV=1 và quyền về đích trong tên bin; kiểm tra post-xRET status/readback và hiệu ứng memory, đối chiếu spec cho MRET/SRET riêng. Nếu không clear theo yêu cầu, lưu trap/CSR evidence; không dùng scenario HIT thay signoff.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:45`.
- Lưu ý báo mentor: COV-042 đã được người dùng báo cho MRET RVH=0; không tự gán mọi SRET là cùng lỗi.

### BIN-0715 — `cg_privilege.cross_xret_mprv_clear.SRET_to_U_x_required_and_observed`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đặt MPRV=1 và quyền về đích trong tên bin; kiểm tra post-xRET status/readback và hiệu ứng memory, đối chiếu spec cho MRET/SRET riêng. Nếu không clear theo yêu cầu, lưu trap/CSR evidence; không dùng scenario HIT thay signoff.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:45`.
- Lưu ý báo mentor: COV-042 đã được người dùng báo cho MRET RVH=0; không tự gán mọi SRET là cùng lỗi.
