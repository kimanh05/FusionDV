# FusionDV CVA6 Planner v1.14 và runner tối thiểu

Đã triển khai trực tiếp trong `/home/kiman/fusiondv-cva6-integration-v110`.

## Phạm vi

- Planner luôn PLAN_ONLY. Mapping max_signed -> COV-013 có evidence RTL + dòng matrix tương ứng; mapping ngoài các nhánh đã kiểm chứng là NOT_VERIFIED.
- Predicate: rst_n && ret.valid && ret.ops_vld && is_mul; operand A hoặc B phải là 0x7fffffffffffffff. int_cls dùng 64 bit cả với MULW.
- DATA_M_MUL_MAX_SIGNED là DIRECTED_DIAGNOSTIC_ONLY. EXPLORE_M_GENERATOR dùng profile DRVFuzz đã chạy trước đây, không hứa điều khiển exact operand. DIVW divisor-zero đã hit không còn là target thiếu.
- Chỉ gửi context rút gọn và dòng matrix liên quan vào Qwen; giữ nguyên memory đầy đủ. Validate response JSON, action allowlist, và chặn lý do divide sai cho multiply. Lưu response thô riêng, không thực thi text từ LLM.
- Runner tối thiểu chỉ nối bước GENERATE với profile CVA6/RV64 đã kiểm chứng, một testcase, timeout 1..300 giây; dry-run mặc định, --execute mới sinh ELF. Không có DUT stage hoặc merge stage trong phiên bản này. --merge-coverage bị từ chối kể cả có opt-in; cần triển khai workflow DUT cô lập trước.
- Không dùng adapter Spike/boom-v3 làm DUT CVA6. Mọi nhánh PyFlow/atomic/diagnostic chưa xác minh đều bị chặn. Generation success, DUT completion, architectural equivalence và coverage gain là các trường riêng.
- Binary/config/log bằng chứng được pin hash. Plan được đối chiếu lại với source report và registry candidate trong code; evidence đổi hash thì phải lập lại plan.
- Mỗi runner tạo thư mục round + UTC + UUID. Không ghi đè log; timeout kết thúc cả process group. Mock plan chỉ dry-run.

## File mới

1. tools/cva6_coverage_plan_v114.py
2. tools/cva6_execution_runner_v114.py
3. tools/test_cva6_v114.py
4. configs/cva6_runner_profiles_v114.json
5. tools/README_cva6_v114.md

Không sửa v1.13 hoặc collector. Backup sáu file trước triển khai tại:
`experiments/cva6_closure/backups/v114-20261023T095405059137Z/`
`manifest.json` lưu SHA-256 đường dẫn gốc. Chỉ restore đúng file cần phục hồi, không copy toàn bộ thư mục backup lên source. Các script v1.14 là file mới nên rollback có thể chuyển sang gọi v1.13, không cần thay thế v1.13.

## Mở VS Code trong WSL Ubuntu

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
code tools/cva6_coverage_plan_v114.py tools/cva6_execution_runner_v114.py tools/README_cva6_v114.md
```

## Tái lập kiểm thử và plan

Chạy trong terminal WSL Ubuntu. Tên output có timestamp, script từ chối ghi đè nếu trùng.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
export CVA6=/home/kiman/riscv-tools/cva6-pulp-v1.0.0
python3 -m py_compile tools/cva6_coverage_plan_v114.py tools/cva6_execution_runner_v114.py tools/test_cva6_v114.py
python3 tools/test_cva6_v114.py

OUT="experiments/cva6_closure/round1h/recheck_$(date -u +%Y%m%dT%H%M%S)"
mkdir "$OUT"
python3 tools/cva6_coverage_plan_v114.py \
  --report "$CVA6/logs/round1g/bridge/round1g_coverage.json" \
  --feedback experiments/cva6_closure/round1g/coverage_feedback.json \
  --experience experiments/cva6_closure/experience_context_v1.json \
  --out "$OUT/candidates.json"

python3 tools/cva6_coverage_plan_v114.py \
  --report "$CVA6/logs/round1g/bridge/round1g_coverage.json" \
  --feedback experiments/cva6_closure/round1g/coverage_feedback.json \
  --experience experiments/cva6_closure/experience_context_v1.json \
  --mock-response experiments/cva6_closure/round1h/v114_validation/mock_response.json \
  --out "$OUT/mock_plan.json"
python3 tools/cva6_execution_runner_v114.py \
  --plan "$OUT/mock_plan.json" --round round1h --dry-run --budget 1 --timeout 60

python3 tools/cva6_coverage_plan_v114.py \
  --report "$CVA6/logs/round1g/bridge/round1g_coverage.json" \
  --feedback experiments/cva6_closure/round1g/coverage_feedback.json \
  --experience experiments/cva6_closure/experience_context_v1.json \
  --out "$OUT/qwen_plan.json" \
  --llm --model qwen3:4b-instruct --llm-timeout 300
python3 tools/cva6_execution_runner_v114.py \
  --plan "$OUT/qwen_plan.json" --round round1h --dry-run --budget 1 --timeout 60
```

Nếu Qwen chọn diagnostic hoặc action experimental, runner từ chối là đúng thiết kế. Nếu response bị từ chối, xem file `*.llm-response.json`; file này không phải plan có thể chạy. Lần gọi bridge lỗi trước khi nhận JSON có thể không có file response.

Chỉ khi chủ động muốn sinh ELF từ plan Qwen hợp lệ có action EXPLORE_M_GENERATOR:

```bash
python3 tools/cva6_execution_runner_v114.py \
  --plan "$OUT/qwen_plan.json" --round round1h --execute --budget 1 --timeout 60
```

Lệnh trên chỉ generate, không mô phỏng DUT, không merge, không chứng minh target hit. Không chạy --execute với mock plan.

## Kết quả kiểm chứng

- Syntax PASS; 18 unit/safety tests PASS: mapping, stale DIVW, response schema/allowlist, claim/negation, stale hash/tampering, exclusive output, process failure và timeout.
- Ba negative CLI cases đã chạy: mock execute, merge, diagnostic-only đều bị chặn. Log `experiments/cva6_closure/round1h/v114_validation/negative_cli_results.json`.
- Mock planner và runner dry-run đã PASS với binary/config/toolchain thật. Không có generator hoặc DUT execution trong triển khai này.
- Hai lần Qwen đầu bị từ chối; response lần hai xác định lỗi validator bắt nhầm 'unguaranteed'. Đã sửa bằng word boundary và thêm regression test. Response audit giữ nguyên.
- Các plan mock cũ có thể bị stale sau cập nhật planner; dùng plan cuối hoặc lập lại với CLI bên trên. Không sửa hash trong plan để vượt preflight.
- Sáu protected files giữ nguyên SHA-256 so với backup: v1.13, collector, context, memory, matrix, known issues.
- Cumulative vẫn 506/2275 (22.24%), 38 covergroups theo baseline đã cung cấp; không tạo coverage mới. Không waiver, không đổi mẫu số. Diagnostic là evidence cô lập, không phải Agent gain. Architectural equivalence NOT_CHECKED.

Bước tiếp theo: review ELF/assembly nếu chọn chạy generation, rồi triển khai DUT worker có coverage output cô lập và kiểm tra completion trước khi thêm merge opt-in. Chưa được coi đây là runner closure end-to-end.

## Kết quả cuối qua Ollama thật

Windows Ollama qwen3:4b-instruct (num_ctx=8192, timeout=300) PASS. Plan: `experiments/cva6_closure/round1h/v114_validation/qwen_plan_final.json`; action `EXPLORE_M_GENERATOR`, exact operand hit không được bảo đảm. Runner dry-run trên chính plan này: DRY_RUN_VALIDATED. Log: `runner_qwen_dry_run.log`; tổng hợp: `validation_summary.json`. 18 tests PASS trong `unit_tests_final.log`. Không chạy generator/DUT/merge.
