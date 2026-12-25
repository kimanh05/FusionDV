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
