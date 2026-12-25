# E1 theo Feature List v2.1

Seed: 20261031. Test: 2. E0: 856/2275, hash không đổi.
Trước batch: 13 bin E1 unique. Batch: 252 candidate so với E0, incremental 242. Tổng tiềm năng: 1111/2275. Không merge.

| Nhóm | E0 | Trước batch | Sau batch | Tăng thêm | Tổng bins |
|---|---:|---:|---:|---:|---:|
| cg_trap_context | 9 | 16 | 215 | 199 | 220 |
| cg_memory_map | 9 | 9 | 9 | 0 | 189 |
| cg_sv39 | 1 | 1 | 4 | 3 | 109 |
| cg_pmp | 1 | 1 | 16 | 15 | 73 |
| cg_csr | 42 | 46 | 54 | 8 | 130 |
| cg_exception | 9 | 11 | 11 | 0 | 47 |
| cg_trap_vector | 9 | 9 | 11 | 2 | 39 |
| cg_perf | 0 | 0 | 4 | 4 | 259 |
| cg_wfi | 0 | 0 | 1 | 1 | 11 |

## Nguồn FL và giới hạn

Latest local FL v2.1 by modification time; MentorReviewed variants also inspected, not silently substituted.
- /mnt/c/Users/kiman/Downloads/CVA6_FeatureList_v2.1 (1)=.xlsx — SHA256 `f9e566ab55e608092f283e7b6fc0abf80127d452334bde064a05065a58e5e1f4`
- /mnt/c/Users/kiman/Downloads/CVA6_Testplan_v2.1_KimAnh.xlsx — SHA256 `b272cc9f5298646297522668d9a1b4f428b2f9ce8552abfdbaf1a55071862723`
- /mnt/c/Users/kiman/Downloads/CVA6_Coverage_Matrix_v2.1_KimAnh_updated_20261028.xlsx — SHA256 `e9501f655f5d3ccd5dc9722713bee2c7ab16596b69c5eb75ba0f7bd43c2764a7`

FL has ID/group/feature/subfeature/description/reference only; feasibility/extension/privilege/exclusions derived from text and deployed sampling/config, not invented FL columns.
FL-001 specifies cv64a6_sc_imafdc_sv39_wb; deployed PULP cv64a6_imafdc_sv39; FL-050 specifies16 PMP vs deployed8. No global FL conformance claimed.
Không coi số coverage của workbook 28/10 là E0 hiện tại; số thật lấy từ native E0 + toàn bộ E1. Mapping hierarchy VtCPU chỉ là nguồn requirement; sampling dùng PULP src/cov/cva6_cov_bind.sv.

## Kết quả và verification

- fl_trap_000_scratch_misaligned: DUAL_SELFCHECK_OK_TRACE_DIFF_NOT_RUN; Spike rc=0, RTL rc=0; tohost=0x80004000; deviation=[]; incremental vs prior=197.
- fl_trap_001_u_m_s_delegation: DUAL_SELFCHECK_OK_TRACE_DIFF_NOT_RUN; Spike rc=0, RTL rc=0; tohost=0x80004000; deviation=[]; incremental vs prior=45.
Đây là dual self-check; chưa đối chiếu RVFI-Spike trace hay signature giữa hai model. Candidate không phải FL closure. Không chỉnh E0/FL/ba run cũ.
Misaligned LD/SD đã có bin hit từ E0: lần này xác nhận hành vi, không nhận gain exception mới.
cg_perf:4/259 nhờ stimulus đọc machine counter; chưa có bằng chứng collector hỏng. cg_wfi:1/11 do SRET TSR0; chưa chạy WFI. CLINT có nối timer_irq/ipi; cần chuẩn bị pending/wakeup trước thử WFI.

## Traceability và hole review

fl_traceability.tsv: FL-ID → expected behavior → COV/TP → exact bins/hole → precondition/stimulus → test → checker → result. coverage_hole_review.tsv giữ UNVERIFIED khi matrix không có exact point mapping.
Hole review là đánh giá để chuẩn bị stimulus, không phải waiver. Không đổi mẫu số2275. target_mismatch là checker failure; Direct×BASE+4cause là impossible cross; cause0 không reachable normal flow với C.
PMP entries8..15: CSR access collector có thể hit dù storage/enforcement không tồn tại; không coi hit là chứng minh16 entries. Sv39 translation, permission/fault và page-table scenarios còn chưa test.
Memory map: cần đối chiếu VtCPU region với PULP memory model trước test boundary/MMIO; không suy luận access-fault bằng bin name. Competing-fault bins cần hook tb_fault_setup, không chỉ ASM.

## File thay đổi

- tools/e1_directed_starter/run_e1.py: provenance FL, hash và incremental union all prior E1, tự sinh báo cáo.
- tools/e1_directed_starter/e1_directed/generator.py: đăng ký fl_trap.
- tools/e1_directed_starter/e1_directed/fl_directed.py: hai scenario dựa FL.
- tools/e1_directed_starter/fl_mapping.json và fl_report.py: nguồn traceability và report.
- Backup trước chỉnh nằm trong backups/e1_fl_*.
