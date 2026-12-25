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
