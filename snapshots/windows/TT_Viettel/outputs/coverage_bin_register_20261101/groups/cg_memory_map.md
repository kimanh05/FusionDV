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
