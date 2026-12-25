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
