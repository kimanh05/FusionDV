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
