# E0 RISCV-DV/PyFlow — kết quả đo thực tế

{
  "attempts": 1,
  "dut_completed": 0,
  "e0_only_hit": 0,
  "common_baseline_union": 506,
  "new_over_common_baseline": 0,
  "total": 2275,
  "wall_seconds": 7.495510442997329,
  "retired_instructions": 0,
  "coverage_merge": "NOT_RUN",
  "architectural_equivalence": "NOT_CHECKED",
  "unreachable": "NOT_PROVEN; unobserved bins need sampling and configuration review"
}

E0-only là union native của riêng E0. Common baseline union là E0 cộng baseline 506 bin không xác định thuần riscv-dv. Không trộn lịch sử E1/E2. DUT completion không chứng minh tương đương Spike. Unobserved không đồng nghĩa unreachable. Mục tiêu 70–80% chưa được bảo đảm.

|Covergroup|Total|E0-only|Common union|
|---|---:|---:|---:|
|cg_atomic|65|0|0|
|cg_atomic_permission|24|0|0|
|cg_compressed|182|0|87|
|cg_core_config|6|0|3|
|cg_csr|130|0|48|
|cg_d_ext_arith|25|0|7|
|cg_d_ext_conv|71|0|6|
|cg_d_ext_fma|10|0|0|
|cg_d_ext_mem|10|0|0|
|cg_d_ext_misc|16|0|6|
|cg_debug|40|0|10|
|cg_exception|47|0|11|
|cg_extra_isa|72|0|0|
|cg_f_ext_arith|25|0|4|
|cg_f_ext_conv|61|0|17|
|cg_f_ext_fma|10|0|5|
|cg_f_ext_mem|11|0|0|
|cg_f_ext_misc|16|0|8|
|cg_fence|14|0|2|
|cg_fence_t|69|0|1|
|cg_fp_ctrl|33|0|12|
|cg_interrupt|73|0|17|
|cg_m_ext|55|0|46|
|cg_memory_map|189|0|9|
|cg_pa_width|5|0|0|
|cg_perf|259|0|0|
|cg_pmp|73|0|1|
|cg_privilege|19|0|1|
|cg_reset_boot|4|0|4|
|cg_rv64_width|14|0|14|
|cg_rv64i_alu|168|0|110|
|cg_rv64i_ctrl|47|0|33|
|cg_rv64i_mem|43|0|15|
|cg_superscalar|10|0|9|
|cg_sv39|109|0|1|
|cg_trap_context|220|0|10|
|cg_trap_vector|39|0|9|
|cg_wfi|11|0|0|