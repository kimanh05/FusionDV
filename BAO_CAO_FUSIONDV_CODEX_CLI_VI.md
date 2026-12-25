# FusionDV R7 — GPT Agent qua Codex CLI

Ngày 10/11/2026. Hoàn tất kiểm thử offline; chưa chạy live GPT smoke test hoặc benchmark.

## Kết quả và phạm vi

Đã đọc CLAUDE.md, các phần kiến trúc/kết quả của báo cáo orchestration và Hybrid/Mode B, mã orchestration, OpenAI adapter, registry, planner và test liên quan.

CLI thực tế: `codex-cli 0.167.0`; `codex login status` trả `Logged in using ChatGPT`.
`codex exec --help` xác nhận non-interactive, prompt qua stdin `-`, `--output-schema`, `--json` (JSONL events), `--output-last-message`, `--ephemeral`, `--ignore-user-config`, `--sandbox read-only`, `--skip-git-repo-check`. Không có cờ timeout: Python giới hạn `communicate(timeout=...)`, SIGKILL cả process group và thu hồi tiến trình khi hết giờ. Chưa xác minh inference thực tế theo yêu cầu không gọi model.

Adapter chạy trong thư mục tạm rỗng, bỏ user config nhưng giữ cơ chế auth của CODEX_HOME; ép `forced_login_method="chatgpt"`, provider CLI `openai`, bỏ OPENAI_API_KEY/CODEX_API_KEY khỏi môi trường con. Tắt shell/apps/plugins/multi_agent bằng các feature flag được CLI hiện tại liệt kê; web search disabled, sandbox read-only và approval never. Prompt chỉ nhận packet gồm holes, history, Known Issues, capabilities và budget; chỉ trả backend + knobs + attempts hoặc STOP. Backend vẫn tự sinh chương trình.

`gpt` gọi Codex để lập kế hoạch. `hybrid_gpt` dùng nguyên UCB/plateau/backoff và thêm cấu hình hợp lệ từ Agent thành arm. `--provider codex_cli` là mặc định; `--provider openai` phải chọn tường minh, vẫn cần opt-in và bảng giá API cũ. Không fallback provider/backend khi Agent lỗi.

Schema CLI dùng cùng SCHEMA, chuẩn hóa các knob tùy chọn thành null theo helper strict_schema hiện có. Kết quả được validate trước và sau bỏ null bằng validator schema subset không cần dependency mới, rồi qua validate_decision/validate_knobs hiện có. Validator fail closed nếu SCHEMA có keyword chưa hỗ trợ. Capability không hợp lệ vẫn có một lần hỏi lại với feedback theo logic cũ; không chuyển sang backend mặc định. JSON/schema lỗi, timeout, lỗi CLI/auth/quota làm dừng Agent, ghi plan_error; không tạo testcase thay thế.

Telemetry: từng call ghi provider, model yêu cầu (hoặc CLI default), model do event báo nếu có, request_attempts, seconds, exit_code, usage từ turn.completed nếu có, JSONL events và stderr. summary có agent_request_attempts, agent_calls (số vòng có gọi Agent), agent_seconds, provider/model. Retry giữ metrics từng lần trong first/retry. Chi phí Codex là null, không quy đổi token thành USD hay phần trăm hạn mức ChatGPT. Không suy ra model thực tế khi CLI không báo model; nên truyền --model cho lần đo cần tái lập.

Không sửa DRVFuzz, Cascade, BMC proxy, CVA6/Spike, registry, validator coverage, credit_bins, checkpoint E0/R7 hoặc dữ liệu benchmark. Không khởi động ext1, không gọi Claude mentor.

## File

- Sửa `fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py`: provider selection, GPT dispatch, schema check, telemetry.
- Mới `tools/fusiondv_codex.py`: adapter CLI, auth preflight, timeout và event parsing.
- Mới `tools/fusiondv_schema.py`: validator cho JSON Schema subset của quyết định.
- Mới `tools/test_fusiondv_codex.py`: 12 tests mock/offline.
- Mới báo cáo này, đồng thời là hướng dẫn sử dụng.
- `fusiondv_openai.py` đã đọc, không sửa.

## Kiểm thử offline và kiểm tra đăng nhập

Từ workspace root:

```bash
cd fusiondv-cva6-integration-v110/tools
../../.venv/bin/python -m unittest test_fusiondv_codex test_fusiondv_orchestrate.Registry test_fusiondv_orchestrate.Routing test_fusiondv_orchestrate.Signatures test_fusiondv_orchestrate.HybridRule -v
```

20/20 PASS (12 mới + 8 regression cũ), khoảng 5.5 giây, tuần tự. Kiểm tra JSON lỗi, schema sai kiểu/field/attempts, capability range, timeout kill group, quota/error event, provider dispatch, packet, Hybrid, Fixed/RR/UCB, và campaign gpt/hybrid_gpt thất bại không gọi backend. Các model call đều mock, không chạy DUT/generator. Không chạy toàn bộ suite vì có integration test chạy công cụ thật.

Log: `r7/review/codex_cli_backup_20261110/offline_tests.log`.

`python3 check_r7_offline.py`: PASS; R6 2020/1664/1623, R7 1539, DUT/Spike pins match, protected_changed=[]; có danh sách file khác baseline R6, các file này không được sửa trong phiên này.

Preflight không inference:

```bash
codex --version
codex exec --help
codex login status
cd fusiondv-cva6-integration-v110/tools
../../.venv/bin/python -c 'from fusiondv_codex import preflight; print(preflight())'
```

## Smoke live — chỉ chạy sau khi người dùng cho phép

Các lệnh dưới đây là hướng dẫn, CHƯA chạy. Dùng đường dẫn out mới, không tồn tại. Một testcase tối đa, một job; gồm Agent và backend/DUT. Nếu không truyền model, dùng default của CLI khi bỏ user config; không đọc FUSIONDV_OPENAI_MODEL.

```bash
python3 fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py \
  --arm gpt --provider codex_cli --checkpoint E0 --seed 1 \
  --seconds 60 --max-attempts 1 --llm-timeout 30 --effort medium \
  --out /tmp/fusiondv-codex-smoke-NEW
```

Thêm `--model <model-có-trong-tài-khoản>` hoặc đặt FUSIONDV_CODEX_MODEL. Đổi `--arm hybrid_gpt` để dùng Hybrid; lượt đầu thường chỉ là UCB, smoke một testcase không bảo đảm kích hoạt Codex. Kiểm tra campaign_config.json, summary.json, round_*/decision.json, plan_error.json và decision_*.events.jsonl. Thành công phải có decision hợp lệ và backend được validator chấp nhận. AGENT_UNAVAILABLE là lỗi cần xử lý, không phải kết quả Agent thành công. Lỗi model/effort không hỗ trợ được ghi lỗi, không tự đổi model.

OpenAI API tùy chọn: `--provider openai --model ...`, FUSIONDV_ALLOW_OPENAI=1, OPENAI_API_KEY và ba biến FUSIONDV_OPENAI_{INPUT,CACHED_INPUT,OUTPUT}_USD_PER_MTOK. Chỉ dùng khi chủ động chọn API; Codex không yêu cầu các biến này.

## Hạn mức

`codex login status` chỉ kiểm tra loại đăng nhập, không cho biết số dư quota. Xem trang Usage của Codex trong tài khoản hoặc mở CLI tương tác và gõ `/status` để xem rate-limit information mà tài khoản cung cấp. Không gửi prompt suy luận chỉ để kiểm tra hạn mức. Adapter không giả định có CLI quota endpoint, không đọc/in token đăng nhập. Usage token trong JSONL không đồng nghĩa phần trăm hạn mức ChatGPT. Khi CLI báo hết hạn mức, xem lỗi trong plan_error và events/stderr, chờ reset hoặc xử lý tài khoản rồi chủ động chạy một campaign mới.

Tài liệu OpenAI: [non-interactive mode](https://developers.openai.com/codex/noninteractive), [status và rate-limit information](https://developers.openai.com/blog/mastering-codex-remote-for-engineering). Help của CLI cài trên máy là căn cứ cho các cờ thực thi.

## Rollback

Backup nguyên trạng trước chỉnh sửa: `r7/review/codex_cli_backup_20261110/fusiondv_orchestrate.py` và `fusiondv_openai.py`. Để rollback logic chạy, chép lại fusiondv_orchestrate.py từ backup vào tools; các file adapter mới có thể giữ nguyên vì không còn được gọi. Không cần thay checkpoint, benchmark hay backend. Không rollback bằng cách chép cả repo cũ lên workspace.
