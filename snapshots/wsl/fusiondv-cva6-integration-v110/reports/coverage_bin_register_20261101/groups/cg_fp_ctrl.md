## cg_fp_ctrl — 10 bin chưa hit

### BIN-0301 — `cg_fp_ctrl.cp_fp_csr.ftran`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của ftran. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:31`.

### BIN-0302 — `cg_fp_ctrl.cp_ftran_pattern.pattern_0x00`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của pattern_0x00. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0303 — `cg_fp_ctrl.cp_ftran_pattern.pattern_0x7F`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của pattern_0x7F. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0304 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[0]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[0]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0305 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[1]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[1]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0306 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[2]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[2]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0307 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[3]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[3]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0308 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[4]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[4]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0309 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[5]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[5]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.

### BIN-0310 — `cg_fp_ctrl.cp_ftran_pattern.walking_1_over_bits0_to6[6]`

- Trạng thái: Bị chặn theo policy đối chiếu reference hiện tại.
- Vì sao/chướng ngại: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge.
- Hướng xử lý: Dùng test ftran_patterns: kiểm tra reset và mask 7 bit/pattern của walking_1_over_bits0_to6[6]. Cần reference hỗ trợ hoặc oracle chuyên biệt được review; không biến CSR thành no-op.
- Bằng chứng hiện có: ftran_patterns: DUT selfcheck PASS; Spike illegal CSR 0x800; run không merge.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:51`.
