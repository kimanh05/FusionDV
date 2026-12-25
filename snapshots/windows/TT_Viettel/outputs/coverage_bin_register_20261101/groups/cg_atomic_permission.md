## cg_atomic_permission — 3 bin chưa hit

### BIN-0025 — `cg_atomic_permission.cp_amo_permission_scenario.AMO_region_denied`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Bin region-denied được khai báo NA do RTL hiện tại thiếu data-side PMA check.
- Hướng xử lý: Mentor xác định đây là tính năng không áp dụng hay thiếu so với spec. Nếu spec yêu cầu thì mở issue design; không chỉ viết thêm test.
- Bằng chứng hiện có: atomic_cov.sv:89,95; NA: current RTL lacks data-side PMA check
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:91`.

### BIN-0026 — `cg_atomic_permission.cp_lrsc_permission_scenario.LRSC_region_denied`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Bin region-denied được khai báo NA do RTL hiện tại thiếu data-side PMA check.
- Hướng xử lý: Mentor xác định đây là tính năng không áp dụng hay thiếu so với spec. Nếu spec yêu cầu thì mở issue design; không chỉ viết thêm test.
- Bằng chứng hiện có: atomic_cov.sv:89,95; NA: current RTL lacks data-side PMA check
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:83`.

### BIN-0027 — `cg_atomic_permission.cp_lrsc_permission_scenario.LR_R_denied`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo LR với quyền/alignment/translation đúng tên bin, dùng trap handler kiểm tra cause, tval và privilege; tách PMP với page permissions để khoanh vùng. Ghi mismatch nếu LR bị phân loại như store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:83`.
- Lưu ý báo mentor: COV-017/071 và/hoặc COV-060 do người dùng báo; cần tái hiện từng tình huống.
