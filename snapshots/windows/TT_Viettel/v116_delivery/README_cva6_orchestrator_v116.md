# FusionDV v1.16: Qwen compact và plan có thể dùng lại

Đã bổ sung `cva6_qwen_compact_v116.py`; v114/v115 giữ nguyên.

Lập plan với Qwen thật, KHÔNG sinh testcase hay chạy DUT:

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/cva6_orchestrator_v116.py --plan-only --llm-timeout 600
```

Mỗi lệnh gọi live tối đa một lần; lỗi transport, JSON, phản hồi thiếu/truncated hoặc plan bị từ chối đều dừng, không fallback và không tự retry. `--llm-timeout` 30..900 giây, timeout tiến trình bridge cộng 20 giây. Khi timeout, xem metrics/error rồi chỉ thử lại bằng lệnh plan-only. Client đã dừng không chứng minh Ollama server đã ngừng tính toán; kiểm tra server nếu lần gọi tiếp theo vẫn bị chậm. Không khẳng định có GPU.

Prompt chỉ lấy candidate DATA đang nối được, missing bins liên quan, COV-013, feedback mới đã kiểm chứng, tối đa hai outcome gần đây, giới hạn backend và known issues. Không nhét danh sách absent bins, toàn bộ history hoặc log/provenance vào prompt. Hồ sơ đầy đủ vẫn ở `before_memory.json`, `before_context.json`, `memory_before.json`, `plan_feedback_input.json` và plan/provenance trong thư mục output riêng. Giữ nguyên bằng chứng lịch sử; không tính mock hay PLAN_ONLY là gain.

`plan_0_request.json` lưu payload thực tế; `plan_0_ollama.json` lưu phản hồi server đầy đủ; `plan_0_metrics.json` ghi byte prompt/request, model/options, wall time, prompt/eval/load durations và số token nếu server trả về, cùng lỗi/returncode. Token chưa có thì để null, không ước lượng thành số đo. Mặc định `--num-ctx 4096 --num-predict 160`; giới hạn context 2048..8192, output 80..300, prompt tối đa 10000 UTF-8 bytes. Các metrics bridge không có trong mock.

Kết quả thành công phải là `PLAN_ONLY_PASS`, có đường dẫn `plan` trong JSON cuối. Kiểm tra lại plan mà không gọi Qwen hay chạy DUT:

```bash
python3 tools/cva6_orchestrator_v116.py --plan-only --plan-file /duong/dan/output/plan.json
```

Chỉ khi người dùng chủ động muốn chạy một round thật:

```bash
python3 tools/cva6_orchestrator_v116.py --execute --plan-file /duong/dan/output/plan.json --timeout 120 --max-cycles 30000 --llm-timeout 600
```

Thay đường dẫn bằng `plan` thực tế. Plan được kiểm schema/provenance hash, allowlist/candidate metadata, baseline native và JSON, coverage model, LLM model, feedback hiện tại, `--round` (mặc định round1i), tuổi tối đa 6 giờ, profile và nhãn live Qwen trước khi generation. Plan cũ không có resume binding bị từ chối. Sai/thiếu/stale/unsupported/no-action thì dừng. Không dùng mock để execute. Không tự chọn lại Qwen nếu `--plan-file` hỏng. Không dùng lại run-id; mỗi lần có output riêng.

Trước generation, hash nội dung plan được reserve append-only trong `used_plans`. Plan đã bắt đầu execute, kể cả round lỗi/ngắt, không được chạy lại bằng cùng plan. Lập plan mới và review trạng thái round cũ. Dry-run và kiểm plan không reserve. Khóa orchestrator ngăn các lệnh điều phối đồng thời.

Sau round thật, luồng feedback/memory/next-plan vẫn hoạt động. `next_plan_only.json` là gợi ý sau round; chưa được bind vào round tương lai, cần lập plan-only mới với round phù hợp trước execute. DATA DRVFuzz đúng profile đã pin; SEQUENCE NOT_INTEGRATED. Nhánh generation/DUT mới chưa được xác nhận bằng mô phỏng thật trong lần sửa này.

Kiểm tra không chạy DUT:

```bash
python3 -m unittest discover -s tools -p 'test_cva6*v11*.py'
python3 tools/cva6_orchestrator_v116.py --dry-run --mock-qwen
```

Coverage chính thức 506/2275 (38 groups); 44 bins round1h vẫn chưa review/merge. Diagnostic không merge hoặc tính Agent gain. Known issues REPORT_ONLY; waiver NONE; denominator adjustment NONE; architectural equivalence NOT_CHECKED. Không có merge CLI.

Backup trước sửa nằm tại `experiments/cva6_closure/backups/v116-compact-20261024T101803Z`, kèm SHA256 manifest. Có thể khôi phục các file v116 từ backup khi cần; không tự động khôi phục trong lần chạy thất bại.

## Kết quả kiểm tra ngày 24/10/2026

Syntax PASS; 43 tests v114-v116 PASS; dry-run toàn luồng PASS. Ba kiểm tra CLI thực tế: resume mock plan-only không gọi model và không tạo generator PASS; sai round bị từ chối PASS; plan live cũ bị chặn bởi provenance sau sửa PASS.

Đã gọi Qwen live đúng MỘT lần: transport thành công sau 44.26 giây, prompt 3090 byte/827 token, output 64 token. Phản hồi chọn đúng action DATA nhưng first_check chỉ là round1h. Review từ chối vì đó là round đã chạy và không yêu cầu generation mới. Result ban đầu được giữ trong result_before_semantic_review.json; result.json cập nhật PLAN_REJECTED_ON_REVIEW, kèm semantic_review.json. Không có plan live hợp lệ để execute.

Sau review, validator yêu cầu generation/testcase/ELF, kiểm round trong first_check, prompt truyền requested_round và yêu cầu câu hành động cụ thể. Bản cuối được kiểm offline/dry-run, CHƯA gọi live lần hai. Không sử dụng plan trong output 20261024T101933Z-203f217123 hoặc 20261024T102103Z-c29c850b51.

Test memory legacy riêng: 1 PASS, 1 FAIL tại test_real_collection do cố định số planner_decisions=3 nhưng dữ liệu hiện có 4. Giữ nguyên collector và test v1; không sửa lịch sử để làm test pass.

Bước tiếp theo vẫn là lệnh --plan-only ở đầu tài liệu; chỉ khi PLAN_ONLY_PASS sau validator cuối mới dùng plan được in ra cho một round thật theo lựa chọn của người dùng.
