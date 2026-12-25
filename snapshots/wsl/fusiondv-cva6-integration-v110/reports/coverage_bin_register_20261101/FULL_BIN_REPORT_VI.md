# Covergroup và từng bin chưa hit — 2026-11-01

Snapshot: stage8, observed 1516/2275 (66,64%); còn 759 bin. Đây không phải accepted/full architectural signoff.

Bảng gồm đủ mọi covergroup trong universe 2275. Các nhóm 0 MISS không có dòng bin còn thiếu; không có nghĩa đã full feature signoff. Lượt này chỉ đọc/audit và lập hồ sơ, không chạy test hoặc thay RTL/sampler.

Trạng thái “chưa kết luận” khác “test đã FAIL”. Chỉ các mismatch có evidence mới được ghi đã tái hiện. Known issue do người dùng cung cấp giữ nhãn riêng. Không waiver hay thay denominator.

## Tổng hợp covergroup

| Covergroup | Hit / tổng | Chưa hit |
|---|---:|---:|
| cg_atomic | 41/65 | 24 |
| cg_atomic_permission | 21/24 | 3 |
| cg_compressed | 116/182 | 66 |
| cg_core_config | 6/6 | 0 |
| cg_csr | 88/130 | 42 |
| cg_d_ext_arith | 25/25 | 0 |
| cg_d_ext_conv | 47/71 | 24 |
| cg_d_ext_fma | 10/10 | 0 |
| cg_d_ext_mem | 10/10 | 0 |
| cg_d_ext_misc | 16/16 | 0 |
| cg_debug | 11/40 | 29 |
| cg_exception | 25/47 | 22 |
| cg_extra_isa | 70/72 | 2 |
| cg_f_ext_arith | 25/25 | 0 |
| cg_f_ext_conv | 43/61 | 18 |
| cg_f_ext_fma | 10/10 | 0 |
| cg_f_ext_mem | 11/11 | 0 |
| cg_f_ext_misc | 16/16 | 0 |
| cg_fence | 12/14 | 2 |
| cg_fence_t | 1/69 | 68 |
| cg_fp_ctrl | 23/33 | 10 |
| cg_interrupt | 36/73 | 37 |
| cg_m_ext | 47/55 | 8 |
| cg_memory_map | 14/189 | 175 |
| cg_pa_width | 5/5 | 0 |
| cg_perf | 110/259 | 149 |
| cg_pmp | 44/73 | 29 |
| cg_privilege | 12/19 | 7 |
| cg_reset_boot | 4/4 | 0 |
| cg_rv64_width | 14/14 | 0 |
| cg_rv64i_alu | 158/168 | 10 |
| cg_rv64i_ctrl | 47/47 | 0 |
| cg_rv64i_mem | 43/43 | 0 |
| cg_superscalar | 9/10 | 1 |
| cg_sv39 | 108/109 | 1 |
| cg_trap_context | 215/220 | 5 |
| cg_trap_vector | 12/39 | 27 |
| cg_wfi | 11/11 | 0 |

## Cách đọc hồ sơ

Mỗi bin có trạng thái, nguyên nhân, bước xử lý, known issue liên quan và đường dẫn sampler. Các đường dẫn sampler là vị trí khai báo coverpoint/cross, không tự chứng minh root cause RTL.

## cg_atomic — 24 bin chưa hit

### BIN-0001 — `cg_atomic.cp_region_capability.BootROM_no_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region BootROM_no_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:56`.

### BIN-0002 — `cg_atomic.cp_region_capability.MMIO_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region MMIO_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:56`.

### BIN-0003 — `cg_atomic.cp_region_capability.cache_controlled_LRSC_AMO`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region cache_controlled_LRSC_AMO trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:56`.

### BIN-0004 — `cg_atomic.cross_aq_rl_main_ram.aqrl_00_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0005 — `cg_atomic.cross_aq_rl_main_ram.aqrl_00_x_MMIO_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0006 — `cg_atomic.cross_aq_rl_main_ram.aqrl_00_x_cache_controlled_LRSC_AMO`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0007 — `cg_atomic.cross_aq_rl_main_ram.aqrl_01_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0008 — `cg_atomic.cross_aq_rl_main_ram.aqrl_01_x_MMIO_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0009 — `cg_atomic.cross_aq_rl_main_ram.aqrl_01_x_cache_controlled_LRSC_AMO`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0010 — `cg_atomic.cross_aq_rl_main_ram.aqrl_10_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0011 — `cg_atomic.cross_aq_rl_main_ram.aqrl_10_x_MMIO_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0012 — `cg_atomic.cross_aq_rl_main_ram.aqrl_10_x_cache_controlled_LRSC_AMO`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0013 — `cg_atomic.cross_aq_rl_main_ram.aqrl_11_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0014 — `cg_atomic.cross_aq_rl_main_ram.aqrl_11_x_MMIO_AMO_no_LRSC`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0015 — `cg_atomic.cross_aq_rl_main_ram.aqrl_11_x_cache_controlled_LRSC_AMO`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross aq/rl_main_ram chủ động loại các region ngoài RAM.
- Hướng xử lý: Đề nghị xác nhận excluded cho cross này; kiểm tra region capability ở coverpoint riêng nếu map hỗ trợ.
- Bằng chứng hiện có: atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65`.

### BIN-0016 — `cg_atomic.cross_atomic_kind_region.AMO_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region AMO_x_BootROM_no_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0017 — `cg_atomic.cross_atomic_kind_region.AMO_x_MMIO_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region AMO_x_MMIO_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0018 — `cg_atomic.cross_atomic_kind_region.AMO_x_cache_controlled_LRSC_AMO`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region AMO_x_cache_controlled_LRSC_AMO trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0019 — `cg_atomic.cross_atomic_kind_region.LR_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region LR_x_BootROM_no_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0020 — `cg_atomic.cross_atomic_kind_region.LR_x_MMIO_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region LR_x_MMIO_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0021 — `cg_atomic.cross_atomic_kind_region.LR_x_cache_controlled_LRSC_AMO`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region LR_x_cache_controlled_LRSC_AMO trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0022 — `cg_atomic.cross_atomic_kind_region.SC_x_BootROM_no_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region SC_x_BootROM_no_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0023 — `cg_atomic.cross_atomic_kind_region.SC_x_MMIO_AMO_no_LRSC`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region SC_x_MMIO_AMO_no_LRSC trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

### BIN-0024 — `cg_atomic.cross_atomic_kind_region.SC_x_cache_controlled_LRSC_AMO`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Xác minh region SC_x_cache_controlled_LRSC_AMO trên map thực rồi kích thích AMO/LR/SC tương ứng. Với operation không hỗ trợ, kiểm tra cause/tval theo spec; không ép MMIO/ROM semantics của map khác.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:63`.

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

## cg_compressed — 66 bin chưa hit

### BIN-0028 — `cg_compressed.cp_c_ctrl_opcode.c_ebreak`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Chạy EBREAK/C.EBREAK với raw encoding và handler kiểm tra cause3, EPC và tval theo contract của CPU. Nếu lệch, ghi expected/actual và không promote lượt lỗi.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:64`.
- Lưu ý báo mentor: COV-074 (tval), và COV-082 nếu vào Debug; không giả nhận đã tái hiện bin này.

### BIN-0029 — `cg_compressed.cross_c_alu_imm.c_add_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0030 — `cg_compressed.cross_c_alu_imm.c_add_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0031 — `cg_compressed.cross_c_alu_imm.c_add_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0032 — `cg_compressed.cross_c_alu_imm.c_add_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0033 — `cg_compressed.cross_c_alu_imm.c_addi16sp_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0034 — `cg_compressed.cross_c_alu_imm.c_addi4spn_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0035 — `cg_compressed.cross_c_alu_imm.c_addw_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0036 — `cg_compressed.cross_c_alu_imm.c_addw_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0037 — `cg_compressed.cross_c_alu_imm.c_addw_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0038 — `cg_compressed.cross_c_alu_imm.c_addw_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0039 — `cg_compressed.cross_c_alu_imm.c_and_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0040 — `cg_compressed.cross_c_alu_imm.c_and_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0041 — `cg_compressed.cross_c_alu_imm.c_and_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0042 — `cg_compressed.cross_c_alu_imm.c_and_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0043 — `cg_compressed.cross_c_alu_imm.c_lui_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0044 — `cg_compressed.cross_c_alu_imm.c_mv_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0045 — `cg_compressed.cross_c_alu_imm.c_mv_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0046 — `cg_compressed.cross_c_alu_imm.c_mv_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0047 — `cg_compressed.cross_c_alu_imm.c_mv_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0048 — `cg_compressed.cross_c_alu_imm.c_nop_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0049 — `cg_compressed.cross_c_alu_imm.c_nop_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0050 — `cg_compressed.cross_c_alu_imm.c_or_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0051 — `cg_compressed.cross_c_alu_imm.c_or_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0052 — `cg_compressed.cross_c_alu_imm.c_or_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0053 — `cg_compressed.cross_c_alu_imm.c_or_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0054 — `cg_compressed.cross_c_alu_imm.c_slli_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0055 — `cg_compressed.cross_c_alu_imm.c_srai_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0056 — `cg_compressed.cross_c_alu_imm.c_srli_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0057 — `cg_compressed.cross_c_alu_imm.c_sub_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0058 — `cg_compressed.cross_c_alu_imm.c_sub_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0059 — `cg_compressed.cross_c_alu_imm.c_sub_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0060 — `cg_compressed.cross_c_alu_imm.c_sub_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0061 — `cg_compressed.cross_c_alu_imm.c_subw_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0062 — `cg_compressed.cross_c_alu_imm.c_subw_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0063 — `cg_compressed.cross_c_alu_imm.c_subw_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0064 — `cg_compressed.cross_c_alu_imm.c_subw_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0065 — `cg_compressed.cross_c_alu_imm.c_xor_x_max_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0066 — `cg_compressed.cross_c_alu_imm.c_xor_x_min_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0067 — `cg_compressed.cross_c_alu_imm.c_xor_x_non_corner_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0068 — `cg_compressed.cross_c_alu_imm.c_xor_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46`.

### BIN-0069 — `cg_compressed.cross_c_alu_reg.c_addi16sp_x_compact_x8_to_x15`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0070 — `cg_compressed.cross_c_alu_reg.c_addi16sp_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0071 — `cg_compressed.cross_c_alu_reg.c_addi4spn_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0072 — `cg_compressed.cross_c_alu_reg.c_addi4spn_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0073 — `cg_compressed.cross_c_alu_reg.c_addw_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0074 — `cg_compressed.cross_c_alu_reg.c_addw_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0075 — `cg_compressed.cross_c_alu_reg.c_and_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0076 — `cg_compressed.cross_c_alu_reg.c_and_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0077 — `cg_compressed.cross_c_alu_reg.c_andi_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0078 — `cg_compressed.cross_c_alu_reg.c_andi_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0079 — `cg_compressed.cross_c_alu_reg.c_lui_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0080 — `cg_compressed.cross_c_alu_reg.c_nop_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0081 — `cg_compressed.cross_c_alu_reg.c_nop_x_compact_x8_to_x15`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0082 — `cg_compressed.cross_c_alu_reg.c_or_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0083 — `cg_compressed.cross_c_alu_reg.c_or_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0084 — `cg_compressed.cross_c_alu_reg.c_srai_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0085 — `cg_compressed.cross_c_alu_reg.c_srai_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0086 — `cg_compressed.cross_c_alu_reg.c_srli_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0087 — `cg_compressed.cross_c_alu_reg.c_srli_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0088 — `cg_compressed.cross_c_alu_reg.c_sub_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0089 — `cg_compressed.cross_c_alu_reg.c_sub_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0090 — `cg_compressed.cross_c_alu_reg.c_subw_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0091 — `cg_compressed.cross_c_alu_reg.c_subw_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0092 — `cg_compressed.cross_c_alu_reg.c_xor_x_SP_x2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

### BIN-0093 — `cg_compressed.cross_c_alu_reg.c_xor_x_other_legal_GPR`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Tổ hợp compressed bị khai báo ignore_bins trong model.
- Hướng xử lý: Đối chiếu opcode với ràng buộc immediate/register. Đề nghị mentor xác nhận NA/excluded; chỉ sửa model nếu contract thực sự yêu cầu tổ hợp này.
- Bằng chứng hiện có: compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions)
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:53`.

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

## cg_d_ext_conv — 24 bin chưa hit

### BIN-0136 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_LU_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0137 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_L_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0138 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_S_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0139 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_S_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0140 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_S_x_min_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0141 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_S_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0142 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_WU_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0143 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0144 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_LU_D_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước.
- Hướng xử lý: Review lại boundary: dùng giá trị FP lớn nhất còn chuyển đổi hợp lệ hoặc giữ exact-max là NA. Không sửa expected flags để ép PASS.
- Bằng chứng hiện có: FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0145 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_L_D_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước.
- Hướng xử lý: Review lại boundary: dùng giá trị FP lớn nhất còn chuyển đổi hợp lệ hoặc giữ exact-max là NA. Không sửa expected flags để ép PASS.
- Bằng chứng hiện có: FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0146 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_L_D_x_min_in_range`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Viết test riêng cho FCVT_L_D_x_min_in_range với input đúng signed minimum, RM rõ ràng, fflags clear/readback, expected result và NV=0. Tách từng opcode để mismatch trước không che test sau; giữ FAIL riêng nếu gặp lỗi tương tự FCVT.W.D.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0147 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_S_D_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0148 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_S_D_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0149 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_S_D_x_min_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0150 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_S_D_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0151 — `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_min_in_range`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: FCVT.W.D(-2^31) trả kết quả số đúng nhưng RTL có NV, Spike không có.
- Hướng xử lý: Giữ ELF/input/fflags mismatch; mentor review fpnew conversion boundary, sửa RTL nếu xác nhận rồi replay cả selfcheck và trace.
- Bằng chứng hiện có: fp_exact_boundaries_20261101; candidate CAND_FCVT_SIGNED_MIN_NV.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0152 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_D_X_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0153 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_D_X_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0154 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_D_X_x_min_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0155 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_D_X_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0156 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_X_D_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0157 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_X_D_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0158 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_X_D_x_min_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

### BIN-0159 — `cg_d_ext_conv.cross_conv_opcode_boundary.FMV_X_D_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114`.

## cg_debug — 29 bin chưa hit

### BIN-0160 — `cg_debug.cp_debug_csr_scenario.dcsr_Debug_read`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho dcsr_Debug_read với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0161 — `cg_debug.cp_debug_csr_scenario.dcsr_Debug_write`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho dcsr_Debug_write với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0162 — `cg_debug.cp_debug_csr_scenario.dcsr_prv2_write_readback_M`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho dcsr_prv2_write_readback_M với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.
- Lưu ý báo mentor: COV-083: người dùng báo dcsr.prv=2 không WARL về M.

### BIN-0163 — `cg_debug.cp_debug_csr_scenario.dcsr_xdebugver_read4`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho dcsr_xdebugver_read4 với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0164 — `cg_debug.cp_debug_csr_scenario.dpc_Debug_readwrite`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho dpc_Debug_readwrite với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0165 — `cg_debug.cp_debug_csr_scenario.normal_mode_dcsr_access_IllegalInstruction`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_mode_dcsr_access_IllegalInstruction với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0166 — `cg_debug.cp_debug_csr_scenario.normal_mode_dpc_access_IllegalInstruction`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_mode_dpc_access_IllegalInstruction với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0167 — `cg_debug.cp_debug_csr_scenario.normal_mode_dscratch_access_IllegalInstruction`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_mode_dscratch_access_IllegalInstruction với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52`.

### BIN-0168 — `cg_debug.cp_debug_entry_source.EBREAK`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho EBREAK với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:31`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0169 — `cg_debug.cp_debug_entry_source.single_step`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho single_step với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:31`.

### BIN-0170 — `cg_debug.cp_debug_region_scenario.normal_mode_fetch_fault`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_mode_fetch_fault với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:65`.
- Lưu ý báo mentor: COV-084 có thể liên quan bảo vệ debug region; cần tái hiện đúng đường truy cập.

### BIN-0171 — `cg_debug.cp_debug_region_scenario.normal_mode_read_fault`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_mode_read_fault với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:65`.
- Lưu ý báo mentor: COV-084 có thể liên quan bảo vệ debug region; cần tái hiện đúng đường truy cập.

### BIN-0172 — `cg_debug.cp_debug_region_scenario.normal_mode_write_fault`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_mode_write_fault với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:65`.
- Lưu ý báo mentor: COV-084 có thể liên quan bảo vệ debug region; cần tái hiện đúng đường truy cập.

### BIN-0173 — `cg_debug.cp_ebreak_event_scenario.M_EBREAK_disabled_normalBreakpoint`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho M_EBREAK_disabled_normalBreakpoint với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:39`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0174 — `cg_debug.cp_ebreak_event_scenario.M_EBREAK_enabled_enterDebug`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho M_EBREAK_enabled_enterDebug với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:39`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0175 — `cg_debug.cp_ebreak_event_scenario.S_EBREAK_disabled_normalBreakpoint`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho S_EBREAK_disabled_normalBreakpoint với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:39`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0176 — `cg_debug.cp_ebreak_event_scenario.S_EBREAK_enabled_enterDebug`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho S_EBREAK_enabled_enterDebug với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:39`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0177 — `cg_debug.cp_ebreak_event_scenario.U_EBREAK_disabled_normalBreakpoint`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho U_EBREAK_disabled_normalBreakpoint với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:39`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0178 — `cg_debug.cp_ebreak_event_scenario.U_EBREAK_enabled_enterDebug`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho U_EBREAK_enabled_enterDebug với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:39`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0179 — `cg_debug.cp_prior_priv.U`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho U với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:34`.

### BIN-0180 — `cg_debug.cp_saved_state_check.debug_entry_changes_dpc_dcsr_only`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho debug_entry_changes_dpc_dcsr_only với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:47`.

### BIN-0181 — `cg_debug.cp_saved_state_check.normal_trap_CSR_unchanged_on_debug_entry`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho normal_trap_CSR_unchanged_on_debug_entry với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:47`.

### BIN-0182 — `cg_debug.cross_debug_entry_source_prior_priv.EBREAK_x_M`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho EBREAK_x_M với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0183 — `cg_debug.cross_debug_entry_source_prior_priv.EBREAK_x_S`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho EBREAK_x_S với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0184 — `cg_debug.cross_debug_entry_source_prior_priv.EBREAK_x_U`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho EBREAK_x_U với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.
- Lưu ý báo mentor: COV-082 có thể liên quan EBREAK vào Debug vẫn đổi mepc/mcause.

### BIN-0185 — `cg_debug.cross_debug_entry_source_prior_priv.external_halt_x_U`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho external_halt_x_U với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.

### BIN-0186 — `cg_debug.cross_debug_entry_source_prior_priv.single_step_x_M`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho single_step_x_M với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.

### BIN-0187 — `cg_debug.cross_debug_entry_source_prior_priv.single_step_x_S`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho single_step_x_S với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.

### BIN-0188 — `cg_debug.cross_debug_entry_source_prior_priv.single_step_x_U`

- Trạng thái: Chờ môi trường debug và review known issue.
- Vì sao/chướng ngại: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này.
- Hướng xử lý: Tạo kích thích cho single_step_x_U với harness debug, kiểm tra dpc/dcsr và state M/S/U, xác nhận raw native event. Nếu không có đường debug, ghi thiếu harness; nếu DUT sai, giữ log và mở issue.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:37`.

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

## cg_extra_isa — 2 bin chưa hit

### BIN-0211 — `cg_extra_isa.cp_exact_opcode.C_ZEXT_H`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: Opcode ZEXT.H/C.ZEXT.H bị RTL báo illegal trong lượt đã lưu, Spike thực thi được.
- Hướng xử lý: Xác nhận ISA extension/revision và config, kiểm tra decoder. Nếu contract hỗ trợ thì mở lỗi RTL; nếu không, xác nhận NA theo cấu hình. Không đổi expected thành illegal để ép closure.
- Bằng chứng hiện có: extra_isa_corners/zcb_corners; candidate CAND_ZEXT_H_SUPPORT.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv:63`.

### BIN-0212 — `cg_extra_isa.cp_zbb_opcode.ZEXT_H`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: Opcode ZEXT.H/C.ZEXT.H bị RTL báo illegal trong lượt đã lưu, Spike thực thi được.
- Hướng xử lý: Xác nhận ISA extension/revision và config, kiểm tra decoder. Nếu contract hỗ trợ thì mở lỗi RTL; nếu không, xác nhận NA theo cấu hình. Không đổi expected thành illegal để ép closure.
- Bằng chứng hiện có: extra_isa_corners/zcb_corners; candidate CAND_ZEXT_H_SUPPORT.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv:36`.

## cg_f_ext_conv — 18 bin chưa hit

### BIN-0213 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_LU_S_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước.
- Hướng xử lý: Review lại boundary: dùng giá trị FP lớn nhất còn chuyển đổi hợp lệ hoặc giữ exact-max là NA. Không sửa expected flags để ép PASS.
- Bằng chứng hiện có: FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0214 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_L_S_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước.
- Hướng xử lý: Review lại boundary: dùng giá trị FP lớn nhất còn chuyển đổi hợp lệ hoặc giữ exact-max là NA. Không sửa expected flags để ép PASS.
- Bằng chứng hiện có: FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0215 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_L_S_x_min_in_range`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Viết test riêng cho FCVT_L_S_x_min_in_range với input đúng signed minimum, RM rõ ràng, fflags clear/readback, expected result và NV=0. Tách từng opcode để mismatch trước không che test sau; giữ FAIL riêng nếu gặp lỗi tương tự FCVT.W.D.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0216 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_LU_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0217 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_L_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0218 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0219 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_W_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class.
- Hướng xử lý: Xác nhận bin ngoài miền nguồn là NA hoặc đổi yêu cầu thành kết quả/rounding/overflow của phép chuyển đổi phù hợp.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0220 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_WU_S_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước.
- Hướng xử lý: Review lại boundary: dùng giá trị FP lớn nhất còn chuyển đổi hợp lệ hoặc giữ exact-max là NA. Không sửa expected flags để ép PASS.
- Bằng chứng hiện có: FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0221 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước.
- Hướng xử lý: Review lại boundary: dùng giá trị FP lớn nhất còn chuyển đổi hợp lệ hoặc giữ exact-max là NA. Không sửa expected flags để ép PASS.
- Bằng chứng hiện có: FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0222 — `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_min_in_range`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Viết test riêng cho FCVT_W_S_x_min_in_range với input đúng signed minimum, RM rõ ràng, fflags clear/readback, expected result và NV=0. Tách từng opcode để mismatch trước không che test sau; giữ FAIL riêng nếu gặp lỗi tương tự FCVT.W.D.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0223 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_W_X_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0224 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_W_X_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0225 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_W_X_x_min_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0226 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_W_X_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0227 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_X_W_x_just_below_min_or_above_max`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0228 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_X_W_x_max_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0229 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_X_W_x_min_in_range`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

### BIN-0230 — `cg_f_ext_conv.cross_conv_opcode_boundary.FMV_X_W_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Hàm bnd_mask không phân loại boundary cho opcode này, mask mặc định bằng 0.
- Hướng xử lý: Review ý nghĩa boundary của opcode rồi bổ sung sampler hoặc đánh dấu NA. Thêm test đơn thuần không phát sinh mẫu.
- Bằng chứng hiện có: f_ext_cov.sv / d_ext_cov.sv: bnd_mask default zero for raw moves and S/D conversion
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129`.

## cg_fence — 2 bin chưa hit

### BIN-0231 — `cg_fence.cp_fencei_visibility.new_instruction_observed_after_fence`

- Trạng thái: Chức năng có bằng chứng pass; native monitor chưa hit.
- Vì sao/chướng ngại: SMC test tự kiểm tra và trace oracle thấy instruction mới sau FENCE.I, native bin vẫn MISS.
- Hướng xử lý: Đối chiếu PC/opcode/patch range và event binding fence_cov/cov_top. Sửa monitor chỉ sau khi xác nhận điều kiện; giữ MISS đến khi native replay có bằng chứng.
- Bằng chứng hiện có: fence_sd_patch và SMC trace audit trong mentor ledger.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv:32`.

### BIN-0232 — `cg_fence.cp_fencei_visibility.old_instruction_observed_before_fence`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Test self-modifying code trước FENCE.I, ghi nhận native/trace nếu tự nhiên thấy instruction cũ. ISA không bắt buộc phải thấy instruction cũ; nếu chỉ thấy mới, đề nghị mục tiêu optional/NA, không sửa test để ép hành vi bắt buộc sai.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv:32`.

## cg_fence_t — 68 bin chưa hit

### BIN-0233 — `cg_fence_t.cp_ceil_high_zero.bits63_33_all_zero`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu bits63_33_all_zero với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:74`.

### BIN-0234 — `cg_fence_t.cp_ceil_relation.increase_when_new_measurement_larger`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu increase_when_new_measurement_larger với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:77`.

### BIN-0235 — `cg_fence_t.cp_ceil_relation.same_when_new_measurement_not_larger`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu same_when_new_measurement_not_larger với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:77`.

### BIN-0236 — `cg_fence_t.cp_ceil_trigger.U_mode_exit`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu U_mode_exit với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:70`.

### BIN-0237 — `cg_fence_t.cp_field_pattern.all_nonopcode_fields_one`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu all_nonopcode_fields_one với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0238 — `cg_fence_t.cp_field_pattern.all_nonopcode_fields_zero`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu all_nonopcode_fields_zero với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0239 — `cg_fence_t.cp_field_pattern.at_least_16_random_nonopcode_patterns`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu at_least_16_random_nonopcode_patterns với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0240 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[0]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[0] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0241 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[1]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[1] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0242 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[2]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[2] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0243 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[3]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[3] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0244 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[4]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[4] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0245 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[5]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[5] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0246 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[6]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[6] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0247 — `cg_fence_t.cp_field_pattern.funct3_each_0_to_7[7]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu funct3_each_0_to_7[7] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0248 — `cg_fence_t.cp_field_pattern.rd_other`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rd_other với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0249 — `cg_fence_t.cp_field_pattern.rd_x0`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rd_x0 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0250 — `cg_fence_t.cp_field_pattern.rd_x1`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rd_x1 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0251 — `cg_fence_t.cp_field_pattern.rs1_other`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rs1_other với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0252 — `cg_fence_t.cp_field_pattern.rs1_x0`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rs1_x0 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0253 — `cg_fence_t.cp_field_pattern.rs1_x1`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rs1_x1 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0254 — `cg_fence_t.cp_field_pattern.rs2_other`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rs2_other với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0255 — `cg_fence_t.cp_field_pattern.rs2_x0`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rs2_x0 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0256 — `cg_fence_t.cp_field_pattern.rs2_x1`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu rs2_x1 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:39`.

### BIN-0257 — `cg_fence_t.cp_observed_effect.completion_seen`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu completion_seen với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:58`.

### BIN-0258 — `cg_fence_t.cp_observed_effect.pipeline_drain_seen`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu pipeline_drain_seen với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:58`.

### BIN-0259 — `cg_fence_t.cp_observed_effect.required_flush_seen`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu required_flush_seen với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:58`.

### BIN-0260 — `cg_fence_t.cp_opcode0b.opcode_0x0B`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu opcode_0x0B với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:36`.

### BIN-0261 — `cg_fence_t.cp_pad_class.pad_0`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu pad_0 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:49`.

### BIN-0262 — `cg_fence_t.cp_pad_class.pad_nonzero`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu pad_nonzero với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:49`.

### BIN-0263 — `cg_fence_t.cp_pad_pattern.pattern_0x00000000`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu pattern_0x00000000 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0264 — `cg_fence_t.cp_pad_pattern.pattern_0x00000001`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu pattern_0x00000001 với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0265 — `cg_fence_t.cp_pad_pattern.pattern_0xFFFFFFFF`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu pattern_0xFFFFFFFF với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0266 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[0]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[0] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0267 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[10]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[10] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0268 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[11]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[11] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0269 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[12]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[12] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0270 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[13]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[13] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0271 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[14]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[14] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0272 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[15]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[15] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0273 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[16]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[16] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0274 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[17]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[17] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0275 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[18]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[18] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0276 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[19]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[19] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0277 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[1]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[1] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0278 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[20]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[20] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0279 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[21]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[21] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0280 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[22]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[22] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0281 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[23]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[23] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0282 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[24]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[24] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0283 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[25]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[25] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0284 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[26]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[26] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0285 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[27]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[27] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0286 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[28]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[28] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0287 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[29]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[29] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0288 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[2]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[2] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0289 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[30]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[30] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0290 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[31]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[31] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0291 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[3]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[3] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0292 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[4]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[4] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0293 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[5]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[5] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0294 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[6]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[6] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0295 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[7]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[7] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0296 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[8]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[8] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0297 — `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[9]`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu walking_1_each_of_32_bits[9] với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:64`.

### BIN-0298 — `cg_fence_t.cp_prefence_activity.cache_activity_if_observable`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu cache_activity_if_observable với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:53`.

### BIN-0299 — `cg_fence_t.cp_prefence_activity.none`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu none với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:53`.

### BIN-0300 — `cg_fence_t.cp_prefence_activity.outstanding_load_or_store`

- Trạng thái: Chờ xác minh custom ISA/reference/harness.
- Vì sao/chướng ngại: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này.
- Hướng xử lý: Đối chiếu outstanding_load_or_store với opcode/CSR/trigger thật; xây test custom và oracle đo/đọc trạng thái theo spec. Nếu Spike không hỗ trợ, review cơ chế kiểm tra chuyên biệt trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:53`.

## cg_fp_ctrl — 10 bin chưa hit

### BIN-0301 — `cg_fp_ctrl.cp_fp_csr.ftran`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của ftran. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:31`.

### BIN-0302 — `cg_fp_ctrl.cp_ftran_pattern.pattern_0x00`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của pattern_0x00. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0303 — `cg_fp_ctrl.cp_ftran_pattern.pattern_0x7F`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của pattern_0x7F. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0304 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[0]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[0]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0305 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[1]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[1]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0306 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[2]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[2]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0307 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[3]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[3]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0308 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[4]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[4]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0309 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[5]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[5]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0310 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[6]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[6]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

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

## cg_m_ext — 8 bin chưa hit

### BIN-0348 — `cg_m_ext.cross_div_opcode_signed_overflow.DIVUW_x_no_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0349 — `cg_m_ext.cross_div_opcode_signed_overflow.DIVUW_x_signed_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0350 — `cg_m_ext.cross_div_opcode_signed_overflow.DIVU_x_no_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0351 — `cg_m_ext.cross_div_opcode_signed_overflow.DIVU_x_signed_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0352 — `cg_m_ext.cross_div_opcode_signed_overflow.REMUW_x_no_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0353 — `cg_m_ext.cross_div_opcode_signed_overflow.REMUW_x_signed_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0354 — `cg_m_ext.cross_div_opcode_signed_overflow.REMU_x_no_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

### BIN-0355 — `cg_m_ext.cross_div_opcode_signed_overflow.REMU_x_signed_overflow`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned.
- Hướng xử lý: Xác nhận cross unsigned là NA; dùng bin divide-by-zero/result của unsigned để kiểm chứng đúng mục đích. Không ép hit signed-overflow bằng unsigned test.
- Bằng chứng hiện có: m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46`.

## cg_memory_map — 175 bin chưa hit

### BIN-0356 — `cg_memory_map.cp_access_type.AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:52`.

### BIN-0357 — `cg_memory_map.cp_access_type.LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:52`.

### BIN-0358 — `cg_memory_map.cp_boundary_address.BOOTROM_end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0359 — `cg_memory_map.cp_boundary_address.BOOTROM_middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0360 — `cg_memory_map.cp_boundary_address.CC_end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0361 — `cg_memory_map.cp_boundary_address.CC_middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0362 — `cg_memory_map.cp_boundary_address.CC_start`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_start: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0363 — `cg_memory_map.cp_boundary_address.CLINT_end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0364 — `cg_memory_map.cp_boundary_address.CLINT_middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0365 — `cg_memory_map.cp_boundary_address.PLIC_end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0366 — `cg_memory_map.cp_boundary_address.PLIC_middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0367 — `cg_memory_map.cp_boundary_address.PLIC_start`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_start: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0368 — `cg_memory_map.cp_boundary_address.RAM_end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0369 — `cg_memory_map.cp_boundary_address.RAM_middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0370 — `cg_memory_map.cp_boundary_address.UART_end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0371 — `cg_memory_map.cp_boundary_address.UART_middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0372 — `cg_memory_map.cp_boundary_address.UART_start`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_start: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:32`.

### BIN-0373 — `cg_memory_map.cp_boundary_class.end_minus_1`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với end_minus_1: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:73`.

### BIN-0374 — `cg_memory_map.cp_boundary_class.middle`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với middle: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:73`.

### BIN-0375 — `cg_memory_map.cp_boundary_class.start_base`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với start_base: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:73`.

### BIN-0376 — `cg_memory_map.cp_bus_response.error`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với error: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:84`.

### BIN-0377 — `cg_memory_map.cp_outcome.access_fault`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với access_fault: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:55`.

### BIN-0378 — `cg_memory_map.cp_region.PLIC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:63`.

### BIN-0379 — `cg_memory_map.cp_region_window.clock_0x00100000`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:67`.

### BIN-0380 — `cg_memory_map.cp_region_window.control_0x02010000`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:67`.

### BIN-0381 — `cg_memory_map.cp_region_window.peripheral_0x00001000`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:67`.

### BIN-0382 — `cg_memory_map.cp_region_window.reset_0x00110000`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:67`.

### BIN-0383 — `cg_memory_map.cp_special_region_scenario.beyond_RAM_fetch_bus_error_case`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với beyond_RAM_fetch_bus_error_case: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:78`.

### BIN-0384 — `cg_memory_map.cp_special_region_scenario.normal_mode_debug_region_access_fault`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với normal_mode_debug_region_access_fault: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:78`.

### BIN-0385 — `cg_memory_map.cp_special_region_scenario.unmapped_data_access_fault`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với unmapped_data_access_fault: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:78`.

### BIN-0386 — `cg_memory_map.cross_boundary_access.BOOTROM_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0387 — `cg_memory_map.cross_boundary_access.BOOTROM_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0388 — `cg_memory_map.cross_boundary_access.BOOTROM_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0389 — `cg_memory_map.cross_boundary_access.BOOTROM_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0390 — `cg_memory_map.cross_boundary_access.BOOTROM_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0391 — `cg_memory_map.cross_boundary_access.BOOTROM_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0392 — `cg_memory_map.cross_boundary_access.BOOTROM_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0393 — `cg_memory_map.cross_boundary_access.BOOTROM_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0394 — `cg_memory_map.cross_boundary_access.BOOTROM_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0395 — `cg_memory_map.cross_boundary_access.BOOTROM_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0396 — `cg_memory_map.cross_boundary_access.BOOTROM_start_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_start_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0397 — `cg_memory_map.cross_boundary_access.BOOTROM_start_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_start_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0398 — `cg_memory_map.cross_boundary_access.BOOTROM_start_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_start_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0399 — `cg_memory_map.cross_boundary_access.BOOTROM_start_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với BOOTROM_start_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0400 — `cg_memory_map.cross_boundary_access.CC_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0401 — `cg_memory_map.cross_boundary_access.CC_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0402 — `cg_memory_map.cross_boundary_access.CC_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0403 — `cg_memory_map.cross_boundary_access.CC_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0404 — `cg_memory_map.cross_boundary_access.CC_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0405 — `cg_memory_map.cross_boundary_access.CC_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0406 — `cg_memory_map.cross_boundary_access.CC_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0407 — `cg_memory_map.cross_boundary_access.CC_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0408 — `cg_memory_map.cross_boundary_access.CC_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0409 — `cg_memory_map.cross_boundary_access.CC_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0410 — `cg_memory_map.cross_boundary_access.CC_start_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_start_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0411 — `cg_memory_map.cross_boundary_access.CC_start_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_start_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0412 — `cg_memory_map.cross_boundary_access.CC_start_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_start_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0413 — `cg_memory_map.cross_boundary_access.CC_start_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_start_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0414 — `cg_memory_map.cross_boundary_access.CC_start_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CC_start_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0415 — `cg_memory_map.cross_boundary_access.CLINT_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0416 — `cg_memory_map.cross_boundary_access.CLINT_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0417 — `cg_memory_map.cross_boundary_access.CLINT_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0418 — `cg_memory_map.cross_boundary_access.CLINT_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0419 — `cg_memory_map.cross_boundary_access.CLINT_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0420 — `cg_memory_map.cross_boundary_access.CLINT_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0421 — `cg_memory_map.cross_boundary_access.CLINT_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0422 — `cg_memory_map.cross_boundary_access.CLINT_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0423 — `cg_memory_map.cross_boundary_access.CLINT_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0424 — `cg_memory_map.cross_boundary_access.CLINT_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0425 — `cg_memory_map.cross_boundary_access.CLINT_start_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_start_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0426 — `cg_memory_map.cross_boundary_access.CLINT_start_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_start_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0427 — `cg_memory_map.cross_boundary_access.CLINT_start_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với CLINT_start_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0428 — `cg_memory_map.cross_boundary_access.PLIC_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0429 — `cg_memory_map.cross_boundary_access.PLIC_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0430 — `cg_memory_map.cross_boundary_access.PLIC_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0431 — `cg_memory_map.cross_boundary_access.PLIC_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0432 — `cg_memory_map.cross_boundary_access.PLIC_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0433 — `cg_memory_map.cross_boundary_access.PLIC_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0434 — `cg_memory_map.cross_boundary_access.PLIC_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0435 — `cg_memory_map.cross_boundary_access.PLIC_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0436 — `cg_memory_map.cross_boundary_access.PLIC_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0437 — `cg_memory_map.cross_boundary_access.PLIC_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0438 — `cg_memory_map.cross_boundary_access.PLIC_start_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_start_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0439 — `cg_memory_map.cross_boundary_access.PLIC_start_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_start_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0440 — `cg_memory_map.cross_boundary_access.PLIC_start_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_start_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0441 — `cg_memory_map.cross_boundary_access.PLIC_start_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_start_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0442 — `cg_memory_map.cross_boundary_access.PLIC_start_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với PLIC_start_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0443 — `cg_memory_map.cross_boundary_access.RAM_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0444 — `cg_memory_map.cross_boundary_access.RAM_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0445 — `cg_memory_map.cross_boundary_access.RAM_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0446 — `cg_memory_map.cross_boundary_access.RAM_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0447 — `cg_memory_map.cross_boundary_access.RAM_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0448 — `cg_memory_map.cross_boundary_access.RAM_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0449 — `cg_memory_map.cross_boundary_access.RAM_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0450 — `cg_memory_map.cross_boundary_access.RAM_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0451 — `cg_memory_map.cross_boundary_access.RAM_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0452 — `cg_memory_map.cross_boundary_access.RAM_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0453 — `cg_memory_map.cross_boundary_access.RAM_start_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_start_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0454 — `cg_memory_map.cross_boundary_access.RAM_start_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_start_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0455 — `cg_memory_map.cross_boundary_access.RAM_start_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với RAM_start_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0456 — `cg_memory_map.cross_boundary_access.UART_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0457 — `cg_memory_map.cross_boundary_access.UART_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0458 — `cg_memory_map.cross_boundary_access.UART_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0459 — `cg_memory_map.cross_boundary_access.UART_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0460 — `cg_memory_map.cross_boundary_access.UART_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0461 — `cg_memory_map.cross_boundary_access.UART_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0462 — `cg_memory_map.cross_boundary_access.UART_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0463 — `cg_memory_map.cross_boundary_access.UART_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0464 — `cg_memory_map.cross_boundary_access.UART_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0465 — `cg_memory_map.cross_boundary_access.UART_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0466 — `cg_memory_map.cross_boundary_access.UART_start_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_start_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0467 — `cg_memory_map.cross_boundary_access.UART_start_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_start_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0468 — `cg_memory_map.cross_boundary_access.UART_start_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_start_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0469 — `cg_memory_map.cross_boundary_access.UART_start_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_start_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0470 — `cg_memory_map.cross_boundary_access.UART_start_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với UART_start_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:61`.

### BIN-0471 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0472 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0473 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0474 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0475 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0476 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0477 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0478 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0479 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0480 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0481 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_start_base_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0482 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_start_base_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0483 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_start_base_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0484 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_start_base_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0485 — `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với clock_0x00100000_x_start_base_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0486 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0487 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0488 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0489 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0490 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0491 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0492 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0493 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0494 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0495 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0496 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_start_base_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0497 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_start_base_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0498 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_start_base_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0499 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_start_base_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0500 — `cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với control_0x02010000_x_start_base_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0501 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0502 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0503 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0504 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0505 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0506 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0507 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0508 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0509 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0510 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0511 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_start_base_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0512 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_start_base_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0513 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_start_base_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0514 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_start_base_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0515 — `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với peripheral_0x00001000_x_start_base_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0516 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_end_minus_1_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_end_minus_1_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0517 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_end_minus_1_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_end_minus_1_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0518 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_end_minus_1_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_end_minus_1_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0519 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_end_minus_1_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_end_minus_1_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0520 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_end_minus_1_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_end_minus_1_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0521 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_middle_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_middle_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0522 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_middle_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_middle_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0523 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_middle_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_middle_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0524 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_middle_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_middle_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0525 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_middle_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_middle_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0526 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_AMO`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_start_base_x_AMO: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0527 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_LRSC`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_start_base_x_LRSC: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0528 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_R`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_start_base_x_R: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0529 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_W`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_start_base_x_W: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

### BIN-0530 — `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_X`

- Trạng thái: Chờ xác minh map/tính áp dụng.
- Vì sao/chướng ngại: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness.
- Hướng xử lý: Với reset_0x00110000_x_start_base_x_X: đối chiếu địa chỉ start/end và quyền R/W/X/AMO/LRSC trong map thực; tạo aligned access phủ boundary theo byte range; selfcheck dữ liệu hoặc cause/tval theo map. Nếu region không có, ghi cấu hình không áp dụng kèm bằng chứng.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:76`.

## cg_perf — 149 bin chưa hit

### BIN-0531 — `cg_perf.cp_counter_scenario.S_cycle_mcounteren1_allow`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Mở đúng gate mcounteren/scounteren cho mode trong tên bin rồi đọc cycle/instret, kiểm tra không trap và tính hợp lệ. So sánh oracle không dựa exact counter giữa simulator có timing khác; review policy trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0532 — `cg_perf.cp_counter_scenario.S_instret_mcounteren1_allow`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Mở đúng gate mcounteren/scounteren cho mode trong tên bin rồi đọc cycle/instret, kiểm tra không trap và tính hợp lệ. So sánh oracle không dựa exact counter giữa simulator có timing khác; review policy trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0533 — `cg_perf.cp_counter_scenario.U_cycle_both_gates1_allow`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Mở đúng gate mcounteren/scounteren cho mode trong tên bin rồi đọc cycle/instret, kiểm tra không trap và tính hợp lệ. So sánh oracle không dựa exact counter giữa simulator có timing khác; review policy trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0534 — `cg_perf.cp_counter_scenario.U_instret_both_gates1_allow`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Mở đúng gate mcounteren/scounteren cho mode trong tên bin rồi đọc cycle/instret, kiểm tra không trap và tính hợp lệ. So sánh oracle không dựa exact counter giữa simulator có timing khác; review policy trước khi merge.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0535 — `cg_perf.cp_counter_scenario.mcountinhibit_CY1_stops_cycle`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin mcountinhibit_CY1_stops_cycle. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0536 — `cg_perf.cp_counter_scenario.mcountinhibit_IR1_stops_instret`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin mcountinhibit_IR1_stops_instret. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0537 — `cg_perf.cp_counter_scenario.mcycle_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin mcycle_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0538 — `cg_perf.cp_counter_scenario.minstret_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin minstret_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34`.

### BIN-0539 — `cg_perf.cp_hpm_access.machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:60`.

### BIN-0540 — `cg_perf.cp_hpm_access.machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:60`.

### BIN-0541 — `cg_perf.cp_hpm_scenario.hpm[0]_x_machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[0]_x_machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0542 — `cg_perf.cp_hpm_scenario.hpm[0]_x_machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[0]_x_machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0543 — `cg_perf.cp_hpm_scenario.hpm[0]_x_read_returns0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0544 — `cg_perf.cp_hpm_scenario.hpm[0]_x_write_ignored_readback0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0545 — `cg_perf.cp_hpm_scenario.hpm[10]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0546 — `cg_perf.cp_hpm_scenario.hpm[10]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0547 — `cg_perf.cp_hpm_scenario.hpm[10]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0548 — `cg_perf.cp_hpm_scenario.hpm[10]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0549 — `cg_perf.cp_hpm_scenario.hpm[10]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0550 — `cg_perf.cp_hpm_scenario.hpm[11]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0551 — `cg_perf.cp_hpm_scenario.hpm[11]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0552 — `cg_perf.cp_hpm_scenario.hpm[11]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0553 — `cg_perf.cp_hpm_scenario.hpm[11]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0554 — `cg_perf.cp_hpm_scenario.hpm[11]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0555 — `cg_perf.cp_hpm_scenario.hpm[12]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0556 — `cg_perf.cp_hpm_scenario.hpm[12]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0557 — `cg_perf.cp_hpm_scenario.hpm[12]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0558 — `cg_perf.cp_hpm_scenario.hpm[12]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0559 — `cg_perf.cp_hpm_scenario.hpm[12]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0560 — `cg_perf.cp_hpm_scenario.hpm[13]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0561 — `cg_perf.cp_hpm_scenario.hpm[13]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0562 — `cg_perf.cp_hpm_scenario.hpm[13]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0563 — `cg_perf.cp_hpm_scenario.hpm[13]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0564 — `cg_perf.cp_hpm_scenario.hpm[13]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0565 — `cg_perf.cp_hpm_scenario.hpm[14]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0566 — `cg_perf.cp_hpm_scenario.hpm[14]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0567 — `cg_perf.cp_hpm_scenario.hpm[14]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0568 — `cg_perf.cp_hpm_scenario.hpm[14]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0569 — `cg_perf.cp_hpm_scenario.hpm[14]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0570 — `cg_perf.cp_hpm_scenario.hpm[15]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0571 — `cg_perf.cp_hpm_scenario.hpm[15]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0572 — `cg_perf.cp_hpm_scenario.hpm[15]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0573 — `cg_perf.cp_hpm_scenario.hpm[15]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0574 — `cg_perf.cp_hpm_scenario.hpm[15]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0575 — `cg_perf.cp_hpm_scenario.hpm[16]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0576 — `cg_perf.cp_hpm_scenario.hpm[16]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0577 — `cg_perf.cp_hpm_scenario.hpm[16]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0578 — `cg_perf.cp_hpm_scenario.hpm[16]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0579 — `cg_perf.cp_hpm_scenario.hpm[16]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0580 — `cg_perf.cp_hpm_scenario.hpm[17]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0581 — `cg_perf.cp_hpm_scenario.hpm[17]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0582 — `cg_perf.cp_hpm_scenario.hpm[17]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0583 — `cg_perf.cp_hpm_scenario.hpm[17]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0584 — `cg_perf.cp_hpm_scenario.hpm[17]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0585 — `cg_perf.cp_hpm_scenario.hpm[18]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0586 — `cg_perf.cp_hpm_scenario.hpm[18]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0587 — `cg_perf.cp_hpm_scenario.hpm[18]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0588 — `cg_perf.cp_hpm_scenario.hpm[18]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0589 — `cg_perf.cp_hpm_scenario.hpm[18]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0590 — `cg_perf.cp_hpm_scenario.hpm[19]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0591 — `cg_perf.cp_hpm_scenario.hpm[19]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0592 — `cg_perf.cp_hpm_scenario.hpm[19]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0593 — `cg_perf.cp_hpm_scenario.hpm[19]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0594 — `cg_perf.cp_hpm_scenario.hpm[19]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0595 — `cg_perf.cp_hpm_scenario.hpm[1]_x_machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[1]_x_machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0596 — `cg_perf.cp_hpm_scenario.hpm[1]_x_machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[1]_x_machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0597 — `cg_perf.cp_hpm_scenario.hpm[1]_x_read_returns0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0598 — `cg_perf.cp_hpm_scenario.hpm[1]_x_write_ignored_readback0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0599 — `cg_perf.cp_hpm_scenario.hpm[20]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0600 — `cg_perf.cp_hpm_scenario.hpm[20]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0601 — `cg_perf.cp_hpm_scenario.hpm[20]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0602 — `cg_perf.cp_hpm_scenario.hpm[20]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0603 — `cg_perf.cp_hpm_scenario.hpm[20]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0604 — `cg_perf.cp_hpm_scenario.hpm[21]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0605 — `cg_perf.cp_hpm_scenario.hpm[21]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0606 — `cg_perf.cp_hpm_scenario.hpm[21]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0607 — `cg_perf.cp_hpm_scenario.hpm[21]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0608 — `cg_perf.cp_hpm_scenario.hpm[21]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0609 — `cg_perf.cp_hpm_scenario.hpm[22]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0610 — `cg_perf.cp_hpm_scenario.hpm[22]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0611 — `cg_perf.cp_hpm_scenario.hpm[22]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0612 — `cg_perf.cp_hpm_scenario.hpm[22]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0613 — `cg_perf.cp_hpm_scenario.hpm[22]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0614 — `cg_perf.cp_hpm_scenario.hpm[23]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0615 — `cg_perf.cp_hpm_scenario.hpm[23]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0616 — `cg_perf.cp_hpm_scenario.hpm[23]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0617 — `cg_perf.cp_hpm_scenario.hpm[23]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0618 — `cg_perf.cp_hpm_scenario.hpm[23]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0619 — `cg_perf.cp_hpm_scenario.hpm[24]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0620 — `cg_perf.cp_hpm_scenario.hpm[24]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0621 — `cg_perf.cp_hpm_scenario.hpm[24]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0622 — `cg_perf.cp_hpm_scenario.hpm[24]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0623 — `cg_perf.cp_hpm_scenario.hpm[24]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0624 — `cg_perf.cp_hpm_scenario.hpm[25]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0625 — `cg_perf.cp_hpm_scenario.hpm[25]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0626 — `cg_perf.cp_hpm_scenario.hpm[25]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0627 — `cg_perf.cp_hpm_scenario.hpm[25]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0628 — `cg_perf.cp_hpm_scenario.hpm[25]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0629 — `cg_perf.cp_hpm_scenario.hpm[26]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0630 — `cg_perf.cp_hpm_scenario.hpm[26]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0631 — `cg_perf.cp_hpm_scenario.hpm[26]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0632 — `cg_perf.cp_hpm_scenario.hpm[26]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0633 — `cg_perf.cp_hpm_scenario.hpm[26]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0634 — `cg_perf.cp_hpm_scenario.hpm[27]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0635 — `cg_perf.cp_hpm_scenario.hpm[27]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0636 — `cg_perf.cp_hpm_scenario.hpm[27]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0637 — `cg_perf.cp_hpm_scenario.hpm[27]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0638 — `cg_perf.cp_hpm_scenario.hpm[27]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0639 — `cg_perf.cp_hpm_scenario.hpm[28]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0640 — `cg_perf.cp_hpm_scenario.hpm[28]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0641 — `cg_perf.cp_hpm_scenario.hpm[28]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0642 — `cg_perf.cp_hpm_scenario.hpm[28]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0643 — `cg_perf.cp_hpm_scenario.hpm[28]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0644 — `cg_perf.cp_hpm_scenario.hpm[2]_x_machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[2]_x_machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0645 — `cg_perf.cp_hpm_scenario.hpm[2]_x_machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[2]_x_machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0646 — `cg_perf.cp_hpm_scenario.hpm[2]_x_read_returns0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0647 — `cg_perf.cp_hpm_scenario.hpm[2]_x_write_ignored_readback0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0648 — `cg_perf.cp_hpm_scenario.hpm[3]_x_machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[3]_x_machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0649 — `cg_perf.cp_hpm_scenario.hpm[3]_x_machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[3]_x_machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0650 — `cg_perf.cp_hpm_scenario.hpm[3]_x_read_returns0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0651 — `cg_perf.cp_hpm_scenario.hpm[3]_x_write_ignored_readback0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0652 — `cg_perf.cp_hpm_scenario.hpm[4]_x_machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[4]_x_machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0653 — `cg_perf.cp_hpm_scenario.hpm[4]_x_machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[4]_x_machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0654 — `cg_perf.cp_hpm_scenario.hpm[4]_x_read_returns0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0655 — `cg_perf.cp_hpm_scenario.hpm[4]_x_write_ignored_readback0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0656 — `cg_perf.cp_hpm_scenario.hpm[5]_x_machine_read`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[5]_x_machine_read. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0657 — `cg_perf.cp_hpm_scenario.hpm[5]_x_machine_write`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu storage HPM3..8 hoặc mcountinhibit/mcycle/minstret theo bin hpm[5]_x_machine_write. Tách storage semantics khỏi giá trị counter phụ thuộc thời gian; cần reference/oracle được review.
- Bằng chứng hiện có: Các lượt hpm3_8_storage/cycle_instret_frozen đã có khác biệt RTL–Spike; xem ledger, không merge lượt mismatch.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0658 — `cg_perf.cp_hpm_scenario.hpm[5]_x_read_returns0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0659 — `cg_perf.cp_hpm_scenario.hpm[5]_x_write_ignored_readback0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0660 — `cg_perf.cp_hpm_scenario.hpm[6]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0661 — `cg_perf.cp_hpm_scenario.hpm[6]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0662 — `cg_perf.cp_hpm_scenario.hpm[6]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0663 — `cg_perf.cp_hpm_scenario.hpm[6]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0664 — `cg_perf.cp_hpm_scenario.hpm[6]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0665 — `cg_perf.cp_hpm_scenario.hpm[7]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0666 — `cg_perf.cp_hpm_scenario.hpm[7]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0667 — `cg_perf.cp_hpm_scenario.hpm[7]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0668 — `cg_perf.cp_hpm_scenario.hpm[7]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0669 — `cg_perf.cp_hpm_scenario.hpm[7]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0670 — `cg_perf.cp_hpm_scenario.hpm[8]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0671 — `cg_perf.cp_hpm_scenario.hpm[8]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0672 — `cg_perf.cp_hpm_scenario.hpm[8]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0673 — `cg_perf.cp_hpm_scenario.hpm[8]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0674 — `cg_perf.cp_hpm_scenario.hpm[8]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0675 — `cg_perf.cp_hpm_scenario.hpm[9]_x_event_select_if_defined`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0676 — `cg_perf.cp_hpm_scenario.hpm[9]_x_lower_priv_allow_when_gates1`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0677 — `cg_perf.cp_hpm_scenario.hpm[9]_x_lower_priv_trap_when_required_gate0`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0678 — `cg_perf.cp_hpm_scenario.hpm[9]_x_machine_read`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

### BIN-0679 — `cg_perf.cp_hpm_scenario.hpm[9]_x_machine_write`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins.
- Hướng xử lý: Kiểm tra HPM thực 3..8 và WARL 9..31. Native hpm[n] là counter n+3. Đề nghị loại tổ hợp không áp dụng khỏi mục tiêu sau review, giữ số liệu gốc.
- Bằng chứng hiện có: perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69`.

## cg_pmp — 29 bin chưa hit

### BIN-0680 — `cg_pmp.cp_addr_register.pmpaddr[10]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0681 — `cg_pmp.cp_addr_register.pmpaddr[11]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0682 — `cg_pmp.cp_addr_register.pmpaddr[12]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0683 — `cg_pmp.cp_addr_register.pmpaddr[13]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0684 — `cg_pmp.cp_addr_register.pmpaddr[14]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0685 — `cg_pmp.cp_addr_register.pmpaddr[15]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0686 — `cg_pmp.cp_addr_register.pmpaddr[8]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0687 — `cg_pmp.cp_addr_register.pmpaddr[9]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48`.

### BIN-0688 — `cg_pmp.cp_cfg_register.pmpcfg2_entries8_15`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:44`.

### BIN-0689 — `cg_pmp.cp_fault_combination.PMP_deny_plus_memory_map_deny_selects_access_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp PMP_deny_plus_memory_map_deny_selects_access_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0690 — `cg_pmp.cp_fault_combination.misaligned_plus_access_fault_selects_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp misaligned_plus_access_fault_selects_misaligned. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0691 — `cg_pmp.cp_fault_combination.misaligned_plus_page_fault_selects_misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp misaligned_plus_page_fault_selects_misaligned. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0692 — `cg_pmp.cp_fault_combination.page_fault_plus_access_fault_selects_page_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp page_fault_plus_access_fault_selects_page_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89`.

### BIN-0693 — `cg_pmp.cp_na4_attempt_outcome.A_field_unchanged`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu PMP OFF/NA4 WARL với grain và số entry thực, dùng readback trước/sau để phân biệt reference với DUT. Giữ bin MISS đến khi expectation được chốt.
- Bằng chứng hiện có: pmp_napot_lock/pmp_na4_warl: khác biệt WARL đã lưu; chưa promote.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58`.

### BIN-0694 — `cg_pmp.cp_na4_attempt_outcome.no_trap`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu PMP OFF/NA4 WARL với grain và số entry thực, dùng readback trước/sau để phân biệt reference với DUT. Giữ bin MISS đến khi expectation được chốt.
- Bằng chứng hiện có: pmp_napot_lock/pmp_na4_warl: khác biệt WARL đã lưu; chưa promote.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58`.

### BIN-0695 — `cg_pmp.cp_na4_attempt_outcome.write_attempted`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Đối chiếu PMP OFF/NA4 WARL với grain và số entry thực, dùng readback trước/sau để phân biệt reference với DUT. Giữ bin MISS đến khi expectation được chốt.
- Bằng chứng hiện có: pmp_napot_lock/pmp_na4_warl: khác biệt WARL đã lưu; chưa promote.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58`.

### BIN-0696 — `cg_pmp.cp_pmp_entry.entry[10]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0697 — `cg_pmp.cp_pmp_entry.entry[11]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0698 — `cg_pmp.cp_pmp_entry.entry[12]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0699 — `cg_pmp.cp_pmp_entry.entry[13]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0700 — `cg_pmp.cp_pmp_entry.entry[14]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0701 — `cg_pmp.cp_pmp_entry.entry[15]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0702 — `cg_pmp.cp_pmp_entry.entry[8]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0703 — `cg_pmp.cp_pmp_entry.entry[9]`

- Trạng thái: Chờ xác minh cấu hình PMP và ý nghĩa hit.
- Vì sao/chướng ngại: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại.
- Hướng xử lý: Test legal/WARL/read-zero cho đúng CSR trong tên bin sau khi xác nhận reference. Nếu native hit do access, ghi chỉ kiểm chứng CSR access; không tuyên bố PMP16. Mentor xác nhận mục tiêu storage upper entries là NA theo config.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:41`.

### BIN-0704 — `cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tạo LR với quyền/alignment/translation đúng tên bin, dùng trap handler kiểm tra cause, tval và privilege; tách PMP với page permissions để khoanh vùng. Ghi mismatch nếu LR bị phân loại như store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:72`.
- Lưu ý báo mentor: COV-017/071 và/hoặc COV-060 do người dùng báo; cần tái hiện từng tình huống.

### BIN-0705 — `cg_pmp.cp_pmp_priority_lock_scenario.locked_TOR_protects_lower_bound`

- Trạng thái: Đã có mismatch; chờ review RTL/ISA/config.
- Vì sao/chướng ngại: Locked TOR không giữ previous pmpaddr lower bound như reference trong test tái hiện.
- Hướng xử lý: Review guard khóa TOR ở csr_regfile, giữ test confirm, sửa rồi replay. Không đưa coverage từ run FAIL vào union.
- Bằng chứng hiện có: pmp_tor_lower_bound_confirm_20261101; candidate CAND_PMP_TOR_LOWER_LOCK.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:81`.

### BIN-0706 — `cg_pmp.cp_selected_fault.access_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp access_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:95`.

### BIN-0707 — `cg_pmp.cp_selected_fault.misaligned`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp misaligned. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:95`.

### BIN-0708 — `cg_pmp.cp_selected_fault.page_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Thiết lập PMP và page table/map để tạo đúng tổ hợp page_fault. Kiểm tra selected cause/tval; một test chỉ phát một fault không chứng minh được ưu tiên competing faults.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:95`.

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

## cg_rv64i_alu — 10 bin chưa hit

### BIN-0716 — `cg_rv64i_alu.cross_opcode_operand.AUIPC_x_all_ones`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0717 — `cg_rv64i_alu.cross_opcode_operand.AUIPC_x_max_signed`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0718 — `cg_rv64i_alu.cross_opcode_operand.AUIPC_x_min_signed`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0719 — `cg_rv64i_alu.cross_opcode_operand.AUIPC_x_other_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0720 — `cg_rv64i_alu.cross_opcode_operand.AUIPC_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0721 — `cg_rv64i_alu.cross_opcode_operand.LUI_x_all_ones`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0722 — `cg_rv64i_alu.cross_opcode_operand.LUI_x_max_signed`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0723 — `cg_rv64i_alu.cross_opcode_operand.LUI_x_min_signed`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0724 — `cg_rv64i_alu.cross_opcode_operand.LUI_x_other_legal`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

### BIN-0725 — `cg_rv64i_alu.cross_opcode_operand.LUI_x_zero`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: LUI/AUIPC không có source GPR; src_ok loại hai opcode.
- Hướng xử lý: Đề nghị xác nhận cross operand là NA. Nếu muốn kiểm tra immediate/PC/result, bổ sung coverpoint phù hợp sau review model.
- Bằng chứng hiện có: rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46`.

## cg_superscalar — 1 bin chưa hit

### BIN-0726 — `cg_superscalar.cp_issue_count.issue_2`

- Trạng thái: Không đóng bằng test đơn thuần theo model/cấu hình hiện tại.
- Vì sao/chướng ngại: Issue interface hiện tại là scalar; issue_2 được khai báo NA.
- Hướng xử lý: Xác nhận NA theo cấu hình hiện tại; chỉ áp dụng mục tiêu này cho thiết kế có issue width 2.
- Bằng chứng hiện có: superscalar_cov.sv: issue_2 NA; current scalar issue/ack interface cannot issue two
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv:18`.

## cg_sv39 — 1 bin chưa hit

### BIN-0727 — `cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Tách noncanonical fetch/load/store; setup Sv39/PMP hợp lệ, handler kiểm tra cause/EPC/tval. Fetch có thể hit scenario dù data-side còn lỗi; nếu hit fetch phải ghi rõ chưa đóng lỗi load/store.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv:65`.
- Lưu ý báo mentor: COV-065: người dùng báo noncanonical VA chỉ fault ở fetch.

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
