# Nhánh A — vòng xử lý 8, 2026-11-01

Kết quả: observed union 1516/2275 = 66.64%; còn 759 bin. Tăng 2 bin so với 1514, giữ nguyên mẫu số.

Test mới enabled_delegated_pending.S: bật MIE và SIE, kiểm tra readback, delegate SSIP/STIP/SEIP về S trong lúc chạy M. Kiểm tra pending/enable/clear cùng luồng chạy không trap. Spike và RTL đều PASS; MATCH_SCOPED 465/465 commits; RTL báo 0 deviation. Native coverage mới:

- cg_csr.cross_status_field_value.MIE_x_value_1
- cg_csr.cross_status_field_value.SIE_x_value_1

Test chỉ kiểm tra điều kiện pending/enabled ở M; không tuyên bố đã kiểm chứng interrupt được nhận ở S. Comparison chỉ PC/opcode/privilege/GPR/FPR đến tohost, không full CSR/PTE/memory/trap equivalence.

## Bảng xử lý bin còn lại

| Hướng xử lý | Số bin |
|---|---:|
| TARGETED_REVIEW | 116 |
| MODEL_OR_NA | 301 |
| REFERENCE_GAP | 48 |
| DUT_OR_ISA_CONFIG | 4 |
| DEBUG_ENVIRONMENT | 29 |
| MONITOR_GAP | 1 |
| CUSTOM_ISA_ENVIRONMENT | 68 |
| MAP_APPLICABILITY | 175 |
| PMP_CONFIG_REVIEW | 17 |

## Hành động ưu tiên

1. MODEL_OR_NA (301): chuẩn bị review exclusion hoặc sửa model, không tự waiver/đổi denominator. Ignore/NA, sampler không phát mẫu, và giá trị biên bất khả thi là các nguyên nhân khác nhau; file TSV giữ lý do riêng từng bin.
2. TARGETED_REVIEW: trước hết đọc ID CSR còn thiếu, kiểm tra expectation DUT/Spike; phân tích các phép FP→int signed minimum độc lập để test không dừng ở mismatch FCVT.W.D đầu tiên. Kiểm tra counter allow bằng oracle không phụ thuộc số đếm theo thời gian. Đây là ứng viên cần review, chưa cam kết hit.
3. MAP_APPLICABILITY: đối chiếu 175 bin với map PULP thực. Sampler xét range byte, nên end_minus_1 không tự động bất khả thi. Không dùng trace sheet VtSingleCPU để suy ra tín hiệu CVA6.
4. PMP_CONFIG_REVIEW: 17 bin upper entries chưa tự waive: sampler lấy mẫu CSR access có thể ghi native hit dù storage entry không tồn tại. Nếu viết test, expectation phải là WARL/read-zero theo cấu hình; không báo đã kiểm chứng PMP16.
5. REFERENCE_GAP: giữ riêng các test DUT-only hiện có. Không làm Spike thành no-op rồi tuyên bố equivalence. Cần oracle cho custom CSR/counter hoặc reference hỗ trợ đúng semantics, sau đó review policy.
6. MONITOR_GAP: đối chiếu sự kiện FENCE.I với retired trace trước khi sửa monitor; giữ native MISS hiện tại. old-before-fence không phải hành vi ISA bắt buộc.
7. DEBUG_ENVIRONMENT / CUSTOM_ISA_ENVIRONMENT: xác minh kích thích debug và custom fence.t trước khi viết batch; VCS license không tự tạo harness/reference.
8. DUT_OR_ISA_CONFIG: giữ failing ELF/log/selfcheck cho PMP TOR lock, FCVT.W.D flags, ZEXT.H/C.ZEXT.H. Chưa promote coverage từ lượt lỗi.

## Known issue và giới hạn

Giữ nguyên ledger reports/mentor_issues/register.json: COV-042; COV-017/071; COV-060; COV-074; COV-082/083/084; COV-044; COV-065. Đây gồm các issue người dùng cung cấp và candidate đã có bằng chứng; không coi tất cả đã tái hiện ở vòng 8. Không phát hiện mismatch RTL mới trong test vòng 8.

Scenario HIT không đảm bảo design đúng, đặc biệt sampler non-strict. Toàn bộ union vẫn là observed; accepted promotion NOT_PERFORMED, full architectural signoff false. E1 baseline/Python tests, RTL và sampler được giữ nguyên. Audit đã kiểm tra hash E1; 36 run Assembly được union từ bằng chứng pass.

## Bằng chứng

- experiments/manual_directed/branch_a_stage8_enabled_pending_20261101/results.json
- experiments/manual_directed/branch_a_stage8_enabled_pending_20261101/enabled_delegated_pending/run/comparison.json
- experiments/manual_directed/branch_a_stage8_audit_20261101/summary.json
- remaining_bins_actions.tsv: tên chính xác và hướng xử lý cho từng bin còn lại.
