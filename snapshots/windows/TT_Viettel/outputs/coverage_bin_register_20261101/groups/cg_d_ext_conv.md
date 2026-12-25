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
