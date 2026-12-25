# E0 RISCV-DV/PyFlow — kết quả đo thực tế

{
  "attempts": 238,
  "dut_completed": 238,
  "e0_only_hit": 447,
  "common_baseline_union": 547,
  "new_over_common_baseline": 41,
  "total": 2275,
  "wall_seconds": 14365.296414058961,
  "retired_instructions": 195312,
  "coverage_merge": "NOT_RUN",
  "architectural_equivalence": "NOT_CHECKED",
  "unreachable": "NOT_PROVEN; unobserved bins need sampling and configuration review"
}

E0-only là union native của riêng E0. Common baseline union là E0 cộng baseline 506 bin không xác định thuần riscv-dv. Không trộn lịch sử E1/E2. DUT completion không chứng minh tương đương Spike. Unobserved không đồng nghĩa unreachable. Mục tiêu 70–80% chưa được bảo đảm.

|Covergroup|Total|E0-only|Common union|
|---|---:|---:|---:|
|cg_atomic|65|0|0|
|cg_atomic_permission|24|0|0|
|cg_compressed|182|98|99|
|cg_core_config|6|3|3|
|cg_csr|130|36|48|
|cg_d_ext_arith|25|0|7|
|cg_d_ext_conv|71|0|6|
|cg_d_ext_fma|10|0|0|
|cg_d_ext_mem|10|0|0|
|cg_d_ext_misc|16|0|6|
|cg_debug|40|9|10|
|cg_exception|47|5|11|
|cg_extra_isa|72|0|0|
|cg_f_ext_arith|25|0|4|
|cg_f_ext_conv|61|0|17|
|cg_f_ext_fma|10|0|5|
|cg_f_ext_mem|11|0|0|
|cg_f_ext_misc|16|0|8|
|cg_fence|14|2|2|
|cg_fence_t|69|1|1|
|cg_fp_ctrl|33|0|12|
|cg_interrupt|73|17|17|
|cg_m_ext|55|42|47|
|cg_memory_map|189|9|9|
|cg_pa_width|5|0|0|
|cg_perf|259|0|0|
|cg_pmp|73|1|1|
|cg_privilege|19|1|1|
|cg_reset_boot|4|4|4|
|cg_rv64_width|14|14|14|
|cg_rv64i_alu|168|134|136|
|cg_rv64i_ctrl|47|35|35|
|cg_rv64i_mem|43|11|15|
|cg_superscalar|10|9|9|
|cg_sv39|109|1|1|
|cg_trap_context|220|6|10|
|cg_trap_vector|39|9|9|
|cg_wfi|11|0|0|