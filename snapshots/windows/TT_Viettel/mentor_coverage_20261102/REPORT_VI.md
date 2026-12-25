# BÁO CÁO MENTOR — Coverage CVA6, 02/11/2026

Raw snapshot: **1516/2275 = 66,64%**, unhit **759**. Strict: **1195/2275 = 52,53%**. Strict ∪ semantic-scoped: **1397/2275 = 61,41%**, unhit **878**. Semantic có 382 bin, chỉ thêm 202 bin unique vào strict. Full architectural accepted = **0**; chưa full signoff. Pass-gated trong báo cáo nghĩa là tập union theo gate/phạm vi hiện có, không phải toàn bộ ISA/memory/CSR/trap đã được kiểm chứng.

Nguồn chính: strict_reaudit_20261101T101727Z/final_bins.tsv, final_runs.tsv, REPORT_VI.md, final_summary.json; semantic_scoped_20261102T053123Z/bins.tsv, summary.json, manifest.json, REPORT_VI.md. Đã join bằng tên bin đầy đủ, kiểm universe trùng nhau và không trùng tên; đối chiếu mọi bit raw với branch_a_stage8_20261101/audit_merged_bins.tsv. Không suy raw từ tỷ lệ tổng.

## Từng covergroup

| group | total | raw_hit | raw_unhit | pass_gated_hit | pass_gated_unhit |
|---|---|---|---|---|---|
| cg_atomic | 65 | 41 | 24 | 41 | 24 |
| cg_atomic_permission | 24 | 21 | 3 | 21 | 3 |
| cg_compressed | 182 | 116 | 66 | 115 | 67 |
| cg_core_config | 6 | 6 | 0 | 6 | 0 |
| cg_csr | 130 | 88 | 42 | 88 | 42 |
| cg_d_ext_arith | 25 | 25 | 0 | 15 | 10 |
| cg_d_ext_conv | 71 | 47 | 24 | 36 | 35 |
| cg_d_ext_fma | 10 | 10 | 0 | 3 | 7 |
| cg_d_ext_mem | 10 | 10 | 0 | 10 | 0 |
| cg_d_ext_misc | 16 | 16 | 0 | 4 | 12 |
| cg_debug | 40 | 11 | 29 | 0 | 40 |
| cg_exception | 47 | 25 | 22 | 20 | 27 |
| cg_extra_isa | 72 | 70 | 2 | 70 | 2 |
| cg_f_ext_arith | 25 | 25 | 0 | 11 | 14 |
| cg_f_ext_conv | 61 | 43 | 18 | 30 | 31 |
| cg_f_ext_fma | 10 | 10 | 0 | 3 | 7 |
| cg_f_ext_mem | 11 | 11 | 0 | 11 | 0 |
| cg_f_ext_misc | 16 | 16 | 0 | 0 | 16 |
| cg_fence | 14 | 12 | 2 | 13 | 1 |
| cg_fence_t | 69 | 1 | 68 | 1 | 68 |
| cg_fp_ctrl | 33 | 23 | 10 | 23 | 10 |
| cg_interrupt | 73 | 36 | 37 | 36 | 37 |
| cg_m_ext | 55 | 47 | 8 | 47 | 8 |
| cg_memory_map | 189 | 14 | 175 | 12 | 177 |
| cg_pa_width | 5 | 5 | 0 | 5 | 0 |
| cg_perf | 259 | 110 | 149 | 110 | 149 |
| cg_pmp | 73 | 44 | 29 | 44 | 29 |
| cg_privilege | 19 | 12 | 7 | 12 | 7 |
| cg_reset_boot | 4 | 4 | 0 | 4 | 0 |
| cg_rv64_width | 14 | 14 | 0 | 14 | 0 |
| cg_rv64i_alu | 168 | 158 | 10 | 149 | 19 |
| cg_rv64i_ctrl | 47 | 47 | 0 | 47 | 0 |
| cg_rv64i_mem | 43 | 43 | 0 | 41 | 2 |
| cg_superscalar | 10 | 9 | 1 | 9 | 1 |
| cg_sv39 | 109 | 108 | 1 | 108 | 1 |
| cg_trap_context | 220 | 215 | 5 | 215 | 5 |
| cg_trap_vector | 39 | 12 | 27 | 12 | 27 |
| cg_wfi | 11 | 11 | 0 | 11 | 0 |

TỔNG: 2275 | raw hit 1516 | raw unhit 759 | pass-gated hit 1397 | pass-gated unhit 878.

Có 38 covergroup; 23 nhóm raw chưa đủ. Union có 1 bin ngoài raw snapshot và raw có 120 bin chưa đạt gate; không lấy 1516−1397 làm số bin raw bị loại. Tên bin đầy đủ: bin_membership.tsv.

## Bin chưa hit và nguyên nhân có thể

Unhit không đồng nghĩa RTL bug. raw_unhit_triage.tsv giữ từng bin, rule, source excerpt, issue liên quan và hành động. Phân loại kế thừa có kiểm tra nguồn, không phải chứng minh reachability. TARGETED_REVIEW chỉ là ứng viên test thêm, chưa được khẳng định feasible; known issue mapping không tự chứng minh bug gây MISS. Không giảm denominator cho NA/ignore.

### cg_atomic

- Ví dụ unhit (raw hoặc pass-gated): `cg_atomic.cp_region_capability.BootROM_no_AMO_no_LRSC; cg_atomic.cp_region_capability.MMIO_AMO_no_LRSC`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:56]; MODEL_OR_NA: Cross aq/rl_main_ram chủ động loại các region ngoài RAM. atomic_cov.sv:66; this aq/rl cross explicitly ignores non-RAM regions [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:65]

### cg_atomic_permission

- Ví dụ unhit (raw hoặc pass-gated): `cg_atomic_permission.cp_amo_permission_scenario.AMO_region_denied; cg_atomic_permission.cp_lrsc_permission_scenario.LRSC_region_denied`
- Nguyên nhân/giới hạn bằng chứng: MODEL_OR_NA: Bin region-denied được khai báo NA do RTL hiện tại thiếu data-side PMA check. atomic_cov.sv:89,95; NA: current RTL lacks data-side PMA check [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:91]; TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv:83]

### cg_compressed

- Ví dụ unhit (raw hoặc pass-gated): `cg_compressed.cp_c_ctrl_opcode.c_ebreak; cg_compressed.cross_c_alu_imm.c_add_x_max_legal; cg_compressed.cross_c_alu_reg.c_slli_x_SP_x2`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:64]; MODEL_OR_NA: Tổ hợp compressed bị khai báo ignore_bins trong model. compressed_cov.sv: explicit ignore combinations (register-only/immediate/register restrictions) [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv:46]

### cg_core_config

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_csr

- Ví dụ unhit (raw hoặc pass-gated): `cg_csr.cp_cache_access_kind.read; cg_csr.cp_cache_access_kind.reset_read`
- Nguyên nhân/giới hạn bằng chứng: REFERENCE_GAP: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge. cache_control_csrs: RTL selfcheck PASS; Spike Illegal on 0x7c0; full run excluded [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:98]; TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:88]; MODEL_OR_NA: Các CSR thuộc WARL_noop này là M-level; S/U không thể commit hợp lệ. csr_cov.sv:66; these WARL no-op CSRs are M-level [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv:63]

### cg_d_ext_arith

- Ví dụ unhit (raw hoặc pass-gated): `cg_d_ext_arith.cp_d_arith_opcode.FSQRT_D`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_d_ext_conv

- Ví dụ unhit (raw hoặc pass-gated): `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_LU_x_just_below_min_or_above_max; cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_L_x_just_below_min_or_above_max; cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S`
- Nguyên nhân/giới hạn bằng chứng: MODEL_OR_NA: Đầu vào integer đã nằm trong miền của chính kiểu nguồn; sampler không phát out-of-range class. f_ext_cov.sv / d_ext_cov.sv: typed integer input cannot be outside its source integer type [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114]; TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114]; DUT_OR_ISA_CONFIG: FCVT.W.D(-2^31) trả kết quả số đúng nhưng RTL có NV, Spike không có. FCVT.W.D(-2^31), correct numeric result but NV=16 on RTL vs 0 on Spike; exact saved failing trace [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv:114]

### cg_d_ext_fma

- Ví dụ unhit (raw hoặc pass-gated): `cg_d_ext_fma.cp_d_fma_opcode.FMSUB_D`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_d_ext_mem

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_d_ext_misc

- Ví dụ unhit (raw hoặc pass-gated): `cg_d_ext_misc.cp_d_misc_opcode.FEQ_D`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_debug

- Ví dụ unhit (raw hoặc pass-gated): `cg_debug.cp_debug_csr_scenario.dcsr_Debug_read; cg_debug.cp_debug_csr_scenario.dcsr_Debug_write; cg_debug.cp_debug_csr_scenario.dscratch0_Debug_readwrite`
- Nguyên nhân/giới hạn bằng chứng: DEBUG_ENVIRONMENT: Điều kiện debug cần entry/exit/DMI hoặc trigger được điều khiển và quan sát; không có bằng chứng test đóng bin này. requires Debug Mode infrastructure and COV-082/083/084 disposition [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/debug_cov.sv:52]

### cg_exception

- Ví dụ unhit (raw hoặc pass-gated): `cg_exception.cp_cause.cause8_ecall_U; cg_exception.cp_cause.cause9_ecall_S; cg_exception.cp_cause.cause11_ecall_M`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:67]; MODEL_OR_NA: Instruction-address-misaligned cause0 được khai báo NA trong cấu hình C/IALIGN hiện tại. exception_cov.sv:40; NA for current compressed instruction alignment configuration [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv:34]

### cg_extra_isa

- Ví dụ unhit (raw hoặc pass-gated): `cg_extra_isa.cp_exact_opcode.C_ZEXT_H; cg_extra_isa.cp_zbb_opcode.ZEXT_H`
- Nguyên nhân/giới hạn bằng chứng: DUT_OR_ISA_CONFIG: Opcode ZEXT.H/C.ZEXT.H bị RTL báo illegal trong lượt đã lưu, Spike thực thi được. ZEXT.H / C.ZEXT.H rejected on RTL while extended-ISA Spike accepts; raw trace saved [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv:63]

### cg_f_ext_arith

- Ví dụ unhit (raw hoặc pass-gated): `cg_f_ext_arith.cp_f32_value_class.neg_inf`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_f_ext_conv

- Ví dụ unhit (raw hoặc pass-gated): `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_LU_S_x_max_in_range; cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_L_S_x_max_in_range; cg_f_ext_conv.cp_f_conv_opcode.FCVT_S_WU`
- Nguyên nhân/giới hạn bằng chứng: MODEL_OR_NA: Nguồn FP không biểu diễn chính xác integer maximum của trường hợp này. Saturation ra maximum kèm NV được sampler phân loại out-of-range trước. FP source cannot represent exact integer maximum; saturated maximum has NV and is classified out-of-range before max_in_range [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129]; TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv:129]

### cg_f_ext_fma

- Ví dụ unhit (raw hoặc pass-gated): `cg_f_ext_fma.cp_f_fma_opcode.FMSUB_S`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_f_ext_mem

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_f_ext_misc

- Ví dụ unhit (raw hoặc pass-gated): `cg_f_ext_misc.cp_f32_special_class.finite_nonzero`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_fence

- Ví dụ unhit (raw hoặc pass-gated): `cg_fence.cp_fencei_visibility.new_instruction_observed_after_fence; cg_fence.cp_fencei_visibility.old_instruction_observed_before_fence`
- Nguyên nhân/giới hạn bằng chứng: MONITOR_GAP: SMC test tự kiểm tra và trace oracle thấy instruction mới sau FENCE.I, native bin vẫn MISS. SW and SD patch both execute new bytes after FENCE.I in matching RVFI; native visibility counter remains0 [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv:32]; TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv:32]

### cg_fence_t

- Ví dụ unhit (raw hoặc pass-gated): `cg_fence_t.cp_ceil_high_zero.bits63_33_all_zero; cg_fence_t.cp_ceil_relation.increase_when_new_measurement_larger`
- Nguyên nhân/giới hạn bằng chứng: CUSTOM_ISA_ENVIRONMENT: Chưa có xác nhận đầy đủ cho kích thích custom fence.t và reference của điều kiện này. FENCE.T/custom CSR support must be established in Spike before dual validation [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv:74]

### cg_fp_ctrl

- Ví dụ unhit (raw hoặc pass-gated): `cg_fp_ctrl.cp_fp_csr.ftran; cg_fp_ctrl.cp_ftran_pattern.pattern_0x00`
- Nguyên nhân/giới hạn bằng chứng: REFERENCE_GAP: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge. ftran_patterns: RTL all patterns PASS; Spike Illegal on CSR0x800; full run excluded [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv:31]

### cg_interrupt

- Ví dụ unhit (raw hoặc pass-gated): `cg_interrupt.cp_external_irq_scenario.delegated_SEIP_take_S_code9; cg_interrupt.cp_external_irq_scenario.nondelegated_MEIP_take_M_code11`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:56]; MODEL_OR_NA: Machine-level interrupt không được delegate xuống S. interrupt_cov.sv:76; machine-level interrupt sources cannot delegate to S [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv:74]

### cg_m_ext

- Ví dụ unhit (raw hoặc pass-gated): `cg_m_ext.cross_div_opcode_signed_overflow.DIVUW_x_no_overflow; cg_m_ext.cross_div_opcode_signed_overflow.DIVUW_x_signed_overflow`
- Nguyên nhân/giới hạn bằng chứng: MODEL_OR_NA: Signed-overflow chỉ lấy mẫu signed DIV/REM, không lấy mẫu unsigned. m_ext_cov.sv: signed-overflow coverpoint only samples signed DIV/REM; unsigned cross ignored [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv:46]

### cg_memory_map

- Ví dụ unhit (raw hoặc pass-gated): `cg_memory_map.cp_access_type.AMO; cg_memory_map.cp_access_type.LRSC; cg_memory_map.cp_special_region_scenario.Debug_mode_debug_region_access_allowed`
- Nguyên nhân/giới hạn bằng chứng: MAP_APPLICABILITY: Chưa xác nhận region/boundary/access trong tên bin áp dụng và có responder trên PULP harness. reference map is VtSingleCPU; confirm PULP harness region/device support [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv:52]

### cg_pa_width

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_perf

- Ví dụ unhit (raw hoặc pass-gated): `cg_perf.cp_counter_scenario.S_cycle_mcounteren1_allow; cg_perf.cp_counter_scenario.S_instret_mcounteren1_allow`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. HPM9..31 read-zero/write-ignore obligations now hit; remaining implemented counters/gating/event-map and ignored crosses require separate validation [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34]; REFERENCE_GAP: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge. RTL self-check PASS, Spike returns0 for storage/inhibit; do not merge these diagnostic runs [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:34]; MODEL_OR_NA: Cross ghép counter thực với kịch bản WARL hoặc ngược lại; bị ignore_bins. perf_cov.sv:70-73; native hpm[n] maps to actual CSR index n+3; implementation and WARL scenarios mutually exclusive [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv:69]

### cg_pmp

- Ví dụ unhit (raw hoặc pass-gated): `cg_pmp.cp_addr_register.pmpaddr[10]; cg_pmp.cp_addr_register.pmpaddr[11]`
- Nguyên nhân/giới hạn bằng chứng: PMP_CONFIG_REVIEW: Cấu hình hiện tại có 8 PMP entry; bin thuộc CSR/entry 8..15 chưa hit. Sampler vẫn có thể đếm CSR access dù storage không tồn tại. PULP config source NrPMPEntries=8 vs supplied requirement 16; confirm build binding [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:48]; TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:89]; REFERENCE_GAP: Test/reference hiện có khác nhau hoặc Spike không hỗ trợ, chưa đủ điều kiện dual-run merge. RTL retains 0x1f, profiled Spike returns 0x17 after NA4 write; no promotion [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:58]; DUT_OR_ISA_CONFIG: Locked TOR không giữ previous pmpaddr lower bound như reference trong test tái hiện. Confirmed reproducer: locked TOR6, preceding entry5 OFF, PMPADDR5 changes on RTL but not Spike; not waived [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv:81]

### cg_privilege

- Ví dụ unhit (raw hoặc pass-gated): `cg_privilege.cp_mprv_clear.required_and_observed; cg_privilege.cp_mprv_clear.required_but_not_cleared`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:41]; MODEL_OR_NA: Giá trị biểu diễn vi phạm MPRV-clear, được ignore vì là checker failure. privilege_cov.sv:43; checker failure is ignored, not a closure target [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv:41]

### cg_reset_boot

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_rv64_width

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_rv64i_alu

- Ví dụ unhit (raw hoặc pass-gated): `cg_rv64i_alu.cross_opcode_operand.AUIPC_x_all_ones; cg_rv64i_alu.cross_opcode_operand.AUIPC_x_max_signed; cg_rv64i_alu.cross_opcode_operand.ANDI_x_all_ones`
- Nguyên nhân/giới hạn bằng chứng: MODEL_OR_NA: LUI/AUIPC không có source GPR; src_ok loại hai opcode. rv64i_cov.sv:47,94; LUI/AUIPC do not sample source operands [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv:46]

### cg_rv64i_ctrl

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

### cg_rv64i_mem

- Ví dụ unhit (raw hoặc pass-gated): `cg_rv64i_mem.cp_addr_offset_class.half_off[3]`
- Nguyên nhân/giới hạn bằng chứng: Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv

### cg_superscalar

- Ví dụ unhit (raw hoặc pass-gated): `cg_superscalar.cp_issue_count.issue_2`
- Nguyên nhân/giới hạn bằng chứng: MODEL_OR_NA: Issue interface hiện tại là scalar; issue_2 được khai báo NA. superscalar_cov.sv: issue_2 NA; current scalar issue/ack interface cannot issue two [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv:18]

### cg_sv39

- Ví dụ unhit (raw hoặc pass-gated): `cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. remaining U fetch/superpage faults/noncanonical; known COV-065 noncanonical excluded from passing targets [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv:65]

### cg_trap_context

- Ví dụ unhit (raw hoặc pass-gated): `cg_trap_context.cp_delegation_scenario.S_ECALL_cause9_forced_to_M; cg_trap_context.cp_delegation_scenario.U_interrupt_delegated_to_S`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:87]

### cg_trap_vector

- Ví dụ unhit (raw hoặc pass-gated): `cg_trap_vector.cp_cause.MEIP_11; cg_trap_vector.cp_cause.MSIP_3`
- Nguyên nhân/giới hạn bằng chứng: TARGETED_REVIEW: Chưa có bằng chứng đủ để gọi bin này bất khả thi hoặc đã được kiểm chứng đúng. Not automatically declared unreachable or known issue; inspect sampler/config before next test [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:42]; MODEL_OR_NA: target_mismatch là lỗi checker, không phải coverage pass target. trap_cov.sv:49; target mismatch is checker failure, ignored [/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv:46]

### cg_wfi

- Ví dụ unhit (raw hoặc pass-gated): `Không có`
- Nguyên nhân/giới hạn bằng chứng: Không còn bin unhit ở hai tập này

## Known issues và việc cần làm

Không chạy mô phỏng mới trong lượt này. Mismatch có log lưu là bằng chứng lịch sử, không phải đã reproduce lại hôm nay. Chín mục KNOWN_* có nguồn mentor-reported trong experiments/cva6_closure/known_issues_v1.json, mapped_bin_ids rỗng và chưa waiver. FCVT NV giữ quarantine, không cộng coverage từ run FAIL.

| issue_id | feature | observed | expected | evidence_status | evidence_files | recommendation |
|---|---|---|---|---|---|---|
| KNOWN_COV-042 | COV-042: MRET không clear MPRV khi RVH=0. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | MRET về privilege thấp hơn M phải clear MPRV; cần kiểm revision ISA/RVH. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-017_071 | COV-017/071: lỗi của LR báo cause 6/7/15 thay vì 4/5/13. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | LR là load: misaligned/access/page fault tương ứng cause 4/5/13. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-060 | COV-060: LR bị PMP kiểm như lệnh ghi. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | LR kiểm quyền đọc; SC/AMO kiểm quyền tương ứng store/AMO. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-074 | COV-074: xtval chứa mã lệnh thay vì 0. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | xtval phụ thuộc loại trap và implementation; illegal instruction có thể chứa instruction bits hoặc 0. Cần xác định trap cụ thể trước khi gọi sai ISA. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-082 | COV-082: EBREAK vào Debug vẫn ghi mepc/mcause. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | Debug entry không phải machine trap; kiểm mepc/mcause không bị cập nhật bởi chính debug entry. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-083 | COV-083: ghi dcsr.prv=2 vẫn được giữ nguyên. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | dcsr.prv là WARL; giá trị 2 reserved trên M/S/U, cần đọc lại giá trị hợp lệ. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-084 | COV-084: không có bảo vệ debug region ở normal mode. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | Quyền truy cập debug region phụ thuộc Debug Spec/platform map/PMP; chưa đủ để kết luận bằng base ISA. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-044 | COV-044: stvec vectored không bị căn 256B. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | ISA cho phép vectored BASE có ràng buộc alignment chặt hơn; không bắt buộc mọi implementation căn 256B. Cần contract dự án. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| KNOWN_COV-065 | COV-065: VA non-canonical chỉ gây fault ở phía fetch. | Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại | Sv39 noncanonical VA phải gây page fault cho loại access tương ứng; kiểm đường load/store và privilege/satp. | Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này | Không có run evidence trong register | Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver. |
| CAND_PMP_TOR_LOWER_LOCK | Locked TOR cho đổi lower bound khi entry trước OFF | Bản confirm kiểm lock/cfg/upper bound rồi thấy RTL đổi PMPADDR5, Spike giữ nguyên | Entry6 locked TOR phải khóa PMPADDR5 dù entry5 OFF | Có mismatch/run failure lưu trên đĩa; nghi vấn RTL/config, chưa xác nhận root cause | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_tor_lower_bound_20261101/comparison.json; /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_tor_lower_bound_confirm_20261101/comparison.json | Giữ REVIEW_REQUIRED; cô lập reproducer, kiểm config/reference và waveform trước khi chốt RTL bug. |
| CAND_FCVT_SIGNED_MIN_NV | FCVT.W.D(-2^31) đặt NV trên RTL | Numeric result khớp, RTL fflags=0x10, Spike=0 | Kết quả -2^31 và fflags=0 với input biểu diễn chính xác và trong range | Có mismatch/run failure lưu trên đĩa; nghi vấn RTL/config, chưa xác nhận root cause | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fp_exact_boundaries_20261101/comparison.json | Giữ REVIEW_REQUIRED; cô lập reproducer, kiểm config/reference và waveform trước khi chốt RTL bug. |
| CAND_ZEXT_H_SUPPORT | ZEXT.H và C.ZEXT.H bị RTL Illegal Instruction | RTL trap trong các bài chứa ZEXT.H/C.ZEXT.H; các opcode khác được tách ra và PASS | Opcode được yêu cầu trong Feature/Coverage Matrix và Spike extended ISA chấp nhận | Có mismatch/run failure lưu trên đĩa; nghi vấn RTL/config, chưa xác nhận root cause | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/extra_isa_corners_20261101/comparison.json; /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/zcb_corners_20261101/comparison.json | Giữ REVIEW_REQUIRED; cô lập reproducer, kiểm config/reference và waveform trước khi chốt RTL bug. |
| REF_PMP_OFF_READBACK | PMPADDR OFF readback khác nhau | RTL clear bit0, Spike giữ bit0 ở profile đang dùng | Project G=1 đọc OFF/TOR với bit0=0 | Reference/config/capability gap; chưa kết luận lỗi RTL | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_napot_lock_20261101/comparison.json | Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected. |
| REF_PMP_NA4_WARL | Unsupported NA4 WARL khác nhau | RTL giữ cfg0x1f, Spike trả0x17 dù header ghi granularity8 | Project bỏ qua NA4 write và giữ entry trước | Reference/config/capability gap; chưa kết luận lỗi RTL | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_na4_warl_20261101/comparison.json | Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected. |
| REF_HPM3_8_STORAGE | HPM3..8 storage chưa khớp reference | RTL selfcheck PASS, Spike trả0 sau write0x123403 và FAIL | Event0: giá trị ghi vào counter implemented phải đọc lại được | Reference/config/capability gap; chưa kết luận lỗi RTL | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/hpm3_8_storage_20261101/comparison.json | Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected. |
| REF_COUNTER_INHIBIT | mcountinhibit/frozen counters chưa khớp | RTL selfcheck PASS, Spike đọc mcountinhibit0 và FAIL | CY/IR inhibit đọc lại5 và giữ frozen values | Reference/config/capability gap; chưa kết luận lỗi RTL | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/cycle_instret_frozen_20261101/comparison.json | Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected. |
| REF_CACHE_CUSTOM_CSR | Custom cache CSR reference support | RTL selfcheck PASS; Spike trap Illegal Instruction on custom CSR and FAIL | Reset1, write0/read0, all-ones write legalize1 | Reference/config/capability gap; chưa kết luận lỗi RTL | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/cache_control_csrs_20261101/comparison.json | Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected. |
| REF_FTRAN_CUSTOM_CSR | FTRAN reference support | RTL selfcheck PASS; Spike trap Illegal Instruction on custom CSR and FAIL | FTRAN writable7 bits, đúng zero/all-one/walking-one | Reference/config/capability gap; chưa kết luận lỗi RTL | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/ftran_patterns_20261101/comparison.json | Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected. |
| MONITOR_FENCEI_VISIBILITY | FENCE.I code mới chạy đúng nhưng native visibility bin MISS | Xem smc_trace_audit.json: independent ordered-retire observation và actual native counter | RVFI có retire instruction bytes đúng với patch sau FENCE.I; native monitor nên phản ánh tình huống theo contract | Coverage/monitor issue; functional trace có thể PASS | /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fence_masks_smc_20261101/comparison.json; /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fence_sd_patch_20261101/comparison.json | Review sampler; giữ native MISS, không tự cộng HIT. |

## Đối chiếu tài liệu và giới hạn

- reports/remaining_bins_audit_20261101 dùng 1514/2275, unhit 761 (cg_csr 44); snapshot stage8 đang báo dùng 1516/2275, unhit 759 (cg_csr 42). Không dùng tổng triage cũ cho bảng mới.
- Đã đọc feature_list.tsv, testplan.tsv và collector README: testplan ghi cv64a6_sc_imafdc_sv39_wb, two-way issue, trong khi collector source superscalar_cov.sv ghi ISSUE_WIDTH=1 và issue_2 NA. README collector cũng nêu PMP16 tùy chọn, config gốc 8 PMP. Đây là khác biệt contract/config phải chốt với build thực, không gọi core bug hoặc tự loại bin.
- Collector README nói 38 covergroup ở source; bảng này chỉ đếm universe 2275 được các audit pin. E1_covergroups.csv 26/10 là summary lịch sử riêng, không phải union raw stage8.
- Gate strict so ordered PC/opcode/privilege/GPR/FPR cùng selfcheck/monitors/provenance; semantic chỉ allowlist 3 ca counter/SFENCE. Chưa có full oracle CSR side effects/memory/PTE/trap toàn hệ.
- 31 Assembly mismatch debug được audit quy về external halt của harness, replay debug_disable PASS; không dùng để tuyên bố debug subsystem đúng. mcycle khác nhau và old/new mapping trước SFENCE không tự là RTL bug.
- TSV group có đầy đủ nguyên nhân; bin_membership.tsv liệt kê cả 2275 tên và hai trạng thái để tra mọi bin chưa hit.


## Kiểm tra bổ sung

Đã kiểm SHA256 toàn bộ 13 comparison.json theo issue register: đều khớp; chỉ xác thực bằng chứng đã lưu, không tái chạy mô phỏng. Chi tiết issue_evidence_verification.json.

Phân loại 759 raw MISS theo action_class của register (không phải số bug): {'TARGETED_REVIEW': 116, 'MODEL_OR_NA': 301, 'REFERENCE_GAP': 48, 'DUT_OR_ISA_CONFIG': 4, 'DEBUG_ENVIRONMENT': 29, 'MONITOR_GAP': 1, 'CUSTOM_ISA_ENVIRONMENT': 68, 'MAP_APPLICABILITY': 175, 'PMP_CONFIG_REVIEW': 17}. Còn 120 bin raw HIT nhưng chưa đạt gate; pass_gated_unhit.tsv liệt kê đủ 878 bin chưa đạt gate.

MONITOR_FENCEI_VISIBILITY là bằng chứng lịch sử của run cũ; replay mới đã hit cg_fence.cp_fencei_visibility.new_instruction_observed_after_fence. Không ghi issue này như mọi run hiện tại đều MISS. Cần so điều kiện giữa hai run để xác định phần monitor còn phải sửa.
