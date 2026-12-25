## cg_csr — 42 bin chưa hit

### BIN-0094 — `cg_csr.cp_cache_access_kind.read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:98`.

### BIN-0095 — `cg_csr.cp_cache_access_kind.reset_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:98`.

### BIN-0096 — `cg_csr.cp_cache_access_kind.write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:98`.

### BIN-0097 — `cg_csr.cp_cache_csr.dcache_0x7C1`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:93`.

### BIN-0098 — `cg_csr.cp_cache_csr.icache_0x7C0`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:93`.

### BIN-0099 — `cg_csr.cp_cache_value.value_0`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:101`.

### BIN-0100 — `cg_csr.cp_cache_value.value_1`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:101`.

### BIN-0101 — `cg_csr.cp_id_csr.marchid`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đọc marchid trong M, lấy expected từ RTL/config và Spike build, kiểm tra RO/giá trị đúng. Nếu ID khác do implementation thì ghi reference/config gap, không ép equality sai.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:88`.

### BIN-0102 — `cg_csr.cp_id_csr.mvendorid`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Đọc mvendorid trong M, lấy expected từ RTL/config và Spike build, kiểm tra RO/giá trị đúng. Nếu ID khác do implementation thì ghi reference/config gap, không ép equality sai.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:88`.

### BIN-0103 — `cg_csr.cross_cache_csr_access_kind.dcache_0x7C1_x_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:104`.

### BIN-0104 — `cg_csr.cross_cache_csr_access_kind.dcache_0x7C1_x_reset_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:104`.

### BIN-0105 — `cg_csr.cross_cache_csr_access_kind.dcache_0x7C1_x_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:104`.

### BIN-0106 — `cg_csr.cross_cache_csr_access_kind.icache_0x7C0_x_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:104`.

### BIN-0107 — `cg_csr.cross_cache_csr_access_kind.icache_0x7C0_x_reset_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:104`.

### BIN-0108 — `cg_csr.cross_cache_csr_access_kind.icache_0x7C0_x_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:104`.

### BIN-0109 — `cg_csr.cross_cache_csr_value.dcache_0x7C1_x_value_0`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:105`.

### BIN-0110 — `cg_csr.cross_cache_csr_value.dcache_0x7C1_x_value_1`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:105`.

### BIN-0111 — `cg_csr.cross_cache_csr_value.icache_0x7C0_x_value_0`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:105`.

### BIN-0112 — `cg_csr.cross_cache_csr_value.icache_0x7C0_x_value_1`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test cache_control_csrs: reset/read/write/mask đúng icache 0x7c0 hoặc dcache 0x7c1 theo tên bin. Cần custom CSR oracle/reference; không merge DUT-only vào union hiện tại.
- Bằng chứng hiện có: cache_control_csrs: DUT selfcheck PASS; Spike illegal custom cache CSR; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:105`.

### BIN-0113 — `cg_csr.cross_csr_legality.WARL_noop_x_M_x_Illegal_Instruction`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: WARL_noop của class hiện tại là CSR M-level hợp lệ khi ở M; inspect csr_class và RTL để xác nhận liệu Illegal_Instruction có đường hợp lệ không. Nếu không có, đề nghị sửa cross/NA; chưa khẳng định lỗi core.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63`.

### BIN-0114 — `cg_csr.cross_csr_legality.WARL_noop_x_S_x_commit`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Các CSR thuộc WARL_noop này là M-level; S/U không thể commit hợp lệ.
- Hướng xử lý: Kiểm chứng illegal trap ở S/U; đề nghị xác nhận tổ hợp commit S/U là NA.
- Bằng chứng hiện có: csr_cov.sv:66; these WARL no-op CSRs are M-level
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63`.

### BIN-0115 — `cg_csr.cross_csr_legality.WARL_noop_x_U_x_commit`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Các CSR thuộc WARL_noop này là M-level; S/U không thể commit hợp lệ.
- Hướng xử lý: Kiểm chứng illegal trap ở S/U; đề nghị xác nhận tổ hợp commit S/U là NA.
- Bằng chứng hiện có: csr_cov.sv:66; these WARL no-op CSRs are M-level
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63`.

### BIN-0116 — `cg_csr.cross_csr_legality.unimplemented_x_M_x_commit`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: CSR không implemented nhưng tổ hợp lại yêu cầu commit hợp lệ; model ignore.
- Hướng xử lý: Giữ test illegal-instruction cho CSR không tồn tại, đề nghị xác nhận tổ hợp commit là excluded.
- Bằng chứng hiện có: csr_cov.sv:64; unimplemented CSR cannot commit legally
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63`.

### BIN-0117 — `cg_csr.cross_csr_legality.unimplemented_x_S_x_commit`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: CSR không implemented nhưng tổ hợp lại yêu cầu commit hợp lệ; model ignore.
- Hướng xử lý: Giữ test illegal-instruction cho CSR không tồn tại, đề nghị xác nhận tổ hợp commit là excluded.
- Bằng chứng hiện có: csr_cov.sv:64; unimplemented CSR cannot commit legally
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63`.

### BIN-0118 — `cg_csr.cross_csr_legality.unimplemented_x_U_x_commit`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: CSR không implemented nhưng tổ hợp lại yêu cầu commit hợp lệ; model ignore.
- Hướng xử lý: Giữ test illegal-instruction cho CSR không tồn tại, đề nghị xác nhận tổ hợp commit là excluded.
- Bằng chứng hiện có: csr_cov.sv:64; unimplemented CSR cannot commit legally
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63`.

### BIN-0119 — `cg_csr.cross_status_field_value.MIE_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0120 — `cg_csr.cross_status_field_value.MIE_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0121 — `cg_csr.cross_status_field_value.MPIE_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0122 — `cg_csr.cross_status_field_value.MPIE_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0123 — `cg_csr.cross_status_field_value.MPP_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0124 — `cg_csr.cross_status_field_value.MPRV_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0125 — `cg_csr.cross_status_field_value.MPRV_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0126 — `cg_csr.cross_status_field_value.MXR_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0127 — `cg_csr.cross_status_field_value.MXR_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0128 — `cg_csr.cross_status_field_value.SIE_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0129 — `cg_csr.cross_status_field_value.SIE_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0130 — `cg_csr.cross_status_field_value.SPIE_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0131 — `cg_csr.cross_status_field_value.SPIE_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0132 — `cg_csr.cross_status_field_value.SPP_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0133 — `cg_csr.cross_status_field_value.SPP_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0134 — `cg_csr.cross_status_field_value.SUM_x_value_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.

### BIN-0135 — `cg_csr.cross_status_field_value.SUM_x_value_3`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Model loại giá trị 2/3 của field 1 bit hoặc giá trị MPP=2 không áp dụng.
- Hướng xử lý: Xác nhận phạm vi field/cấu hình; test WARL/readback hợp lệ nếu cần. Không yêu cầu field chứa giá trị bất khả thi.
- Bằng chứng hiện có: csr_cov.sv:83-85; binary fields cannot hold 2/3; MPP=2 excluded
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:82`.
