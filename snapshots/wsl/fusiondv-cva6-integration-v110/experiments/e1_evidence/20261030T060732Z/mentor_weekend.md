# Bằng chứng báo cáo cuối tuần

Kết quả đã đo đến 30/10/2026, chưa phải signoff.

| Hạng mục | Đã thực hiện / kết quả |
| --- | --- |
| Backup | Archive E0/E1 57 MiB, SHA256 OK; source bên ngoài đã snapshot riêng |
| Integrity | original_files.sha256 đã kiểm tra lại: exit 0, không thay đổi E0/E1 cũ |
| Coverage | E0=856/2275; E0+E1=1240/2275; +384 observed, còn 1035. Không tăng coverage chính thức trong phiên này |
| Trace replay | 4 saved ELF; memory 15 commits MATCH_SCOPED; SV39 A/D data retry 303 MATCH_SCOPED; CSR misa mismatch; SFENCE before-fence old/new mismatch |
| Architectural | 201/205 PASS; 4 bài không PASS đã inventory tên/trạng thái/evidence |
| Trap audit | 200 bin scratch trong 220 bin giải thích phần lớn 215 hit; collector quan sát write, cần audit sâu tín hiệu/sampling |
| Agent thực | Qwen chọn EXPLORE_M_GENERATOR → generator → DUT_COMPLETED → feedback + memory/ledger |
| Agent measured coverage | 354/2275 isolated; candidate vs legacy 506 baseline=45; không gọi là gain vs E0/E1 |
| Agent limitations | architectural_equivalence=NOT_CHECKED; coverage_merge=NOT_RUN; cần xem deviation và cấu hình trước campaign |
| Chưa hoàn tất | Bind baseline orchestrator sang E0 856, giải quyết mismatch/config và validation tất cả E1; chưa chạy E2/E3 benchmark |
| Bước tiếp | Review misa B config + contract SFENCE; trace gate; pilot Agent cùng baseline/budget rồi benchmark repetitions |

Bản này dùng cho cả hai mentor; báo cáo cuối tuần dựa trên bộ evidence hiện có, không suy diễn các ngày chưa chạy. Chưa cấu hình lịch cập nhật tự động hay gửi email.

Mẫu cập nhật ngày tiếp theo: ngày/commit hoặc hash, baseline, tests run/pass/fail, trace mismatches, measured new-bin union, runtime/budget, blocker, next action.

Bằng chứng cần mở: README.md → coverage_by_group.md → test_inventory.md → architectural_inventory.md → trace_diff_report.md → mismatch_analysis.md → trap_sampling_audit.md → fusiondv_audit.md. SHA256 và raw traces đi kèm để mentor kiểm tra lại.


Agent final: ROUND_COMPLETED; next plan VALIDATED_ADVISORY_ONLY (chưa execute). Target cg_m_ext.cp_operand_corner.max_signed = MISS. Có 1 event DEV_074_EBREAK_TVAL: EBREAK pc=0x80000522, xtval=0x9002, collector expected PC. REVIEW_REQUIRED; chưa phân loại dứt điểm spec/config/RTL/checker, không merge hay tuyên bố functional pass.
