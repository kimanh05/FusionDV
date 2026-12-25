# Audit bin chưa hit — 2026-11-01

1514/2275 observed (66.55%); 761 chưa hit. Accepted promotion chưa thực hiện; chưa full architectural signoff.

## Phân nhóm

| Nhóm | Chưa hit | Không hit theo model hiện tại | Còn lại cần xem xét |
|---|---:|---:|---:|
| cg_atomic | 24 | 12 | 12 |
| cg_atomic_permission | 3 | 2 | 1 |
| cg_compressed | 66 | 65 | 1 |
| cg_csr | 44 | 22 | 22 |
| cg_d_ext_conv | 24 | 22 | 2 |
| cg_debug | 29 | 0 | 29 |
| cg_exception | 22 | 3 | 19 |
| cg_extra_isa | 2 | 0 | 2 |
| cg_f_ext_conv | 18 | 16 | 2 |
| cg_fence | 2 | 0 | 2 |
| cg_fence_t | 68 | 0 | 68 |
| cg_fp_ctrl | 10 | 0 | 10 |
| cg_interrupt | 37 | 6 | 31 |
| cg_m_ext | 8 | 8 | 0 |
| cg_memory_map | 175 | 0 | 175 |
| cg_perf | 149 | 127 | 22 |
| cg_pmp | 29 | 0 | 29 |
| cg_privilege | 7 | 2 | 5 |
| cg_rv64i_alu | 10 | 10 | 0 |
| cg_superscalar | 1 | 1 | 0 |
| cg_sv39 | 1 | 0 | 1 |
| cg_trap_context | 5 | 0 | 5 |
| cg_trap_vector | 27 | 5 | 22 |

## Quy tắc không hit hiện tại

| Quy tắc | Số bin |
|---|---:|
| ATOMIC_NONRAM_IGNORE | 12 |
| ATOMIC_PMA_NA | 2 |
| COMPRESSED_IGNORE | 65 |
| CSR_M_ONLY_NA | 2 |
| CSR_ILLEGAL_COMMIT | 3 |
| CSR_FIELD_IGNORE | 17 |
| INT_INPUT_RANGE | 8 |
| FP_NO_BOUNDARY_EMISSION | 24 |
| FP_MAX_NOT_REPRESENTABLE | 6 |
| IALIGN_NA | 1 |
| ECALL_TARGET_IGNORE | 2 |
| M_IRQ_DELEGATION_IGNORE | 6 |
| M_UNSIGNED_OVERFLOW | 8 |
| HPM_IGNORE | 127 |
| CHECKER_FAILURE_IGNORE | 1 |
| MRET_TO_M_IGNORE | 1 |
| LUI_AUIPC_NO_SOURCE | 10 |
| SINGLE_ISSUE_NA | 1 |
| TRAP_CHECKER_FAILURE_IGNORE | 1 |
| DIRECT_VECTOR_NO_EMISSION | 1 |
| STVEC_M_IRQ_NA | 3 |

Tổng: 301 không hit theo model/cấu hình hiện tại; 460 bị chặn hoặc cần phân tích. Những quy tắc này không có nghĩa tính năng vĩnh viễn không kiểm chứng được: thay model/cấu hình có thể thay kết luận.

Build metadata không có CVA6_COV_KEEP_NA; cva6_cov_defines.svh mặc định mở rộng NA thành ignore_bins. Native hpm[0] tương ứng HPM3, không phải HPM0.

## Bin bị chặn không đồng nghĩa không thể hit

Các known issue do người dùng cung cấp: COV-042, COV-017/071, COV-060, COV-074, COV-082/083/084, COV-044, COV-065. Sampler không strict có thể ghi hit cho scenario dù DUT sai, nên không dùng hit đó làm signoff. Không quy toàn bộ số bin của những COV này thành unreachable.

Các mismatch đã ghi: PMP TOR lower-bound lock; FCVT.W.D(-2^31) trả NV; ZEXT.H/C.ZEXT.H illegal ở RTL. Các khác biệt reference: cache CSR, FTRAN, HPM storage, mcountinhibit và PMP WARL/NA4. Xem reports/mentor_issues/register.json và log gốc.

Memory-map 175, fence.t 68, debug 29 và PMP upper entries cần đối chiếu map/config/harness; không đủ căn cứ nói tất cả không thể hit. end_minus_1 không tự động bất khả thi vì sampler xét byte range. FENCE.I visibility còn monitor gap dù test chức năng pass.

## Bằng chứng

Nguồn danh sách: /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/branch_a_stage7_report_20261101/remaining_bins_triage.tsv
Nguồn union: experiments/manual_directed/branch_a_stage7_audit_20261101/merged_bins.tsv
Không chạy regression, không đổi RTL/sampler/coverage denominator trong lượt audit này.
