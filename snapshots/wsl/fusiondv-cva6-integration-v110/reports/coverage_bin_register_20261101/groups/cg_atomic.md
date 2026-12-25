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
