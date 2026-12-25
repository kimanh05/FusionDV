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
