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
