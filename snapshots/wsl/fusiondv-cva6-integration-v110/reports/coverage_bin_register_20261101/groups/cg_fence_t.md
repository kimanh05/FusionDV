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
