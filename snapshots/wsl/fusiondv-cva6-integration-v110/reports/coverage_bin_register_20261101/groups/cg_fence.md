## cg_fence — 2 bin chưa hit

### BIN-0231 — `cg_fence.cp_fencei_visibility.new_instruction_observed_after_fence`

- Trạng thái: Chức năng có bằng chứng pass; native monitor chưa hit.
- Vì sao/chướng ngại: SMC test tự kiểm tra và trace oracle thấy instruction mới sau FENCE.I, native bin vẫn MISS.
- Hướng xử lý: Đối chiếu PC/opcode/patch range và event binding fence_cov/cov_top. Sửa monitor chỉ sau khi xác nhận điều kiện; giữ MISS đến khi native replay có bằng chứng.
- Bằng chứng hiện có: fence_sd_patch và SMC trace audit trong mentor ledger.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv:32`.

### BIN-0232 — `cg_fence.cp_fencei_visibility.old_instruction_observed_before_fence`

- Trạng thái: Chưa kết luận; cần test có mục tiêu hoặc review điều kiện mẫu.
- Vì sao/chướng ngại: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng.
- Hướng xử lý: Test self-modifying code trước FENCE.I, ghi nhận native/trace nếu tự nhiên thấy instruction cũ. ISA không bắt buộc phải thấy instruction cũ; nếu chỉ thấy mới, đề nghị mục tiêu optional/NA, không sửa test để ép hành vi bắt buộc sai.
- Bằng chứng hiện có: Union stage8: native MISS. Chưa tái chạy bin này trong lượt lập báo cáo.
- Sampler: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv:32`.
