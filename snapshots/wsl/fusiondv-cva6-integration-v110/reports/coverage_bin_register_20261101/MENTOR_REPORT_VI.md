# Hồ sơ báo mentor — bin chưa đóng

Hiện observed 1516/2275; 759 MISS. Không coi native HIT là accepted signoff.

## Cần quyết định xử lý

| Nhóm | Số bin |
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

301 bin model/NA: đề nghị xác nhận từng nhóm exclusion hoặc yêu cầu sửa model. Chưa có waiver.
175 map, 68 custom ISA, 29 debug, 17 PMP config: chờ xác minh tính áp dụng/harness; chưa đủ căn cứ gọi là lỗi design.
48 reference gap: chưa merge DUT-only hoặc run mismatch.
4 bin có mismatch RTL/ISA/config đã lưu: PMP TOR lock, FCVT.W.D flags và 2 bin ZEXT.H/C.ZEXT.H. Cần mentor review root cause/spec.
1 monitor gap: FENCE.I native visibility chưa hit dù chức năng/trace oracle đã pass.
116 bin còn review mục tiêu: không cam kết tất cả có thể hit. Known issue liên quan được ghi ở từng bin.

## Known issue đã được người dùng báo

COV-042; COV-017/071; COV-060; COV-074; COV-082/083/084; COV-044; COV-065. Không tự coi toàn bộ đã tái hiện lại.

## Yêu cầu mentor

- Chốt spec/config áp dụng cho các nhóm NA, memory map, PMP8/PMP16, custom ISA và debug.
- Xác nhận expectation/waiver hoặc yêu cầu sửa model/RTL.
- Chốt reference/oracle chuyên biệt cho custom CSR/counter trước khi thay policy merge.
- Với lỗi đã tái hiện: review failing ELF/log và expected/actual trong issue ledger gốc.

Xem ALL_759_BINS.tsv hoặc FULL_BIN_REPORT_VI.md để có đủ tên từng bin và hành động; MENTOR_BLOCKERS_AND_RISKS.tsv là phần được gắn blocker hoặc known-risk, không phải tất cả đã FAIL.