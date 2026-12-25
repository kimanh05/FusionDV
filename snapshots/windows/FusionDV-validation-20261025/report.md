# Kiểm thử FusionDV orchestrator/campaign — 25/10/2026

Repo Ubuntu WSL: /home/kiman/fusiondv-cva6-integration-v110
Repo không có Git. Bản gốc trước sửa: /home/kiman/fusiondv-cva6-integration-v110/backups/orchestrator-fix-20261025T123748Z
Manifest hash bản gốc: /home/kiman/fusiondv-cva6-integration-v110/backups/orchestrator-fix-20261025T123748Z/sha256.json — đã kiểm tra lại.

## Thay đổi
- feasible() yêu cầu lệnh sinh ELF/testcase MỚI ở đầu câu. Chỉ loại các cụm phủ định lịch sử có danh sách hoạt động và ranh giới rõ ràng; không loại cả phần còn lại của câu. Chấp nhận câu báo lỗi ban đầu, without repeating…, và hậu tố steps.
- Inspection/diagnostic/standalone/disassembly, exact operand targeting, action ngoài allowlist, profile sai, provenance sai vẫn bị chặn. Không dùng Qwen reason để thực thi lệnh tùy ý; generator luôn dùng profile cố định.
- Validator claim xử lý without guaranteed… nhưng vẫn chặn khẳng định guarantee/closure/equivalence dương phía sau.
- Tách round_status và next_plan_status. PlannerRejected/PlannerUnavailable của đề xuất advisory không đổi round đã hoàn tất thành FAILED. Lỗi feedback, evidence, bộ nhớ, baseline và lỗi ghi file ngoài planner vẫn làm round thất bại.
- DUT feedback được xác minh lại sau memory update trước lập kế hoạch tiếp theo. Mỗi round mới gọi Qwen lại, dùng feedback được xác minh và hash binding mới; không tự thực thi next_plan_only.
- Giữ profile DATA DRVFuzz; kiểm tra thêm đường dẫn root/python/spike của SEQUENCE Cascade.
- Campaign có timeout/llm-timeout/round-timeout/num-predict, dừng khi round lỗi hoặc thiếu kết quả. Run ID mới tự sinh; không ghi đè run cũ.

## Kết quả
- py_compile: PASS trên source sửa và regression tests.
- 71 unit/regression tests: PASS. Log: unit-tests.log.
- Mock DATA 3 rounds: campaign_4bed09b5f3c8 — PASS.
- Mock SEQUENCE 2 rounds: campaign_77c212b1814a — PASS.
- Mock SEQUENCE 3 rounds sau mở rộng parser: campaign_49361f708816 — PASS.
- Campaign thật: campaign_39594ab83a37 — 2/2 ROUND_COMPLETED, exit 0.
  - Round 1: DATA/DRVFuzz; 43 bin ứng viên; advisory VALIDATED_ADVISORY_ONLY.
  - Round 2: DATA/DRVFuzz; 28 bin ứng viên; advisory FAILED vì cụm phủ định có hậu tố steps.
  - Số bin ứng viên là từng testcase, có thể trùng nhau; không cộng thành coverage chính thức.
- Đã đối chiếu lại plan provenance, generator manifests, ELF hashes, DUT completion/comparison, feedback round 1 -> round 2 và baseline hash. audit.json ghi chi tiết.
- Round 1 và 2 sinh ELF có hash khác nhau. Không replay ELF/plan cũ.
- Coverage/trace dùng chung trở về trạng thái trước chạy (coverage tạm trước đó không tồn tại).
- Hai lần thử trước (campaign_65682b79208a và campaign_2258feeec3cb) đều chỉ hoàn tất round 1: round 2 bị chặn trước generation do token truncation / biến thể câu phủ định. Log được giữ nguyên, không đổi trạng thái lịch sử.

## Kiểm tra cuối và giới hạn
Sau campaign thật, đã bổ sung hậu tố steps trong danh sách hoạt động phủ định. Source của campaign đã kiểm thử được lưu ở campaign_validated_sources/ để đối chiếu hash lịch sử.
Sau chỉnh cú pháp cuối: chạy lại đủ 71 tests, py_compile, kiểm tra câu lỗi qua validator thật và Qwen live PLAN_ONLY_PASS tại:
/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/orchestrator_v116/fix_final_plan_20261025/result.json
Không chạy thêm DUT sau chỉnh cú pháp cuối này.

Campaign thật chọn DATA cả hai round. Cascade đã qua preflight, pins, kiểm tra ELF/Spike fixture và adapter dry-run, tampering tests, mock campaign; chưa có DUT Cascade mới trong lần kiểm thử này.
Hai DUT thật vẫn có deviation_review=REVIEW_REQUIRED; architectural_equivalence=NOT_CHECKED. Không suy ra tương đương ISA hay đóng coverage.

Coverage chính thức vẫn 506/2275; không merge, waiver hay đổi denominator.
Baseline SHA256: 7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba
Source đổi làm plan lịch sử stale theo thiết kế. Không dùng lại plan-file cũ; tạo plan mới.

## Lệnh chạy tiếp trong Ubuntu WSL
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/cva6_campaign_v117.py --execute --budget 2 --timeout 120 --llm-timeout 120 --round-timeout 600 --num-predict 300

Lệnh này tạo campaign mới, Qwen chọn backend, tối đa hai rounds và không merge coverage.
