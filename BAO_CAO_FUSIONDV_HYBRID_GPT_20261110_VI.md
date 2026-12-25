# FusionDV R7: Hybrid GPT, giới hạn gọi Agent và thiết kế đánh giá

Ngày 10/11/2026. Phần 1 đã kiểm thử offline. Chưa chạy live Hybrid, chưa chạy benchmark mới, chưa triển khai Phần 2–3. Không gọi/đăng nhập Claude, không gọi API trả phí.

## 1. Bằng chứng và thay đổi đã làm

Đã đọc lại CLAUDE.md, báo cáo tích hợp Codex CLI, orchestrator, adapter, schema, capability registry, test và kết quả smoke tại `runs/gpt-codex-smoke-20261110-063828/`.

Smoke GPT-only được xác nhận từ summary/config/decision: E0 **tái dựng**, seed 101; một testcase DRVFuzz; validated 621 → 637; 22.474 s tổng / 19.125 s planning; agent_request_attempts=1, exit_code=0, không validator rejection/failed attempt. Agent đề xuất 5 attempts nhưng campaign chặn còn 1 theo max-attempts. Usage trong decision: 15392 input, 265 output, 70 reasoning_output_tokens; không suy ra tiền USD hay phần trăm quota từ các số này. Chữ ký CSR_STATE:0x300 mang category CONFIG_OR_REFERENCE, không phải confirmed RTL bug. Kết quả này chứng minh đường GPT-only chạy được, chưa chứng minh Hybrid live hoặc lợi thế so với UCB.

### Logic Hybrid hiện có — giữ nguyên

`HybridPlanner.triggered()` chỉ đúng khi đồng thời:

1. Không còn batch của Agent đang thực thi (`batch is None`).
2. `since_gain >= 10`: ít nhất 10 testcase liên tiếp không có **new_validated**.
3. `since_call >= cooldown`: đủ số testcase kể từ lần nhận quyết định Agent trước.

`since_call` khởi tạo bằng cooldown=10, nên lần đầu không phải chờ thêm một khoảng riêng sau plateau. Với mọi testcase không gain, gọi lần đầu ở **vòng 11**, sau testcase thứ 10. Observed gain không reset plateau; attempt thất bại cũng là một observation không validated gain, không bị bỏ ra khỏi bộ đếm.

Khi `adopt()` nhận quyết định hợp lệ, tăng `calls`, reset since_call/gain_since_call. RUN thêm cấu hình thành arm GPT#k:BACKEND; batch chạy số attempts Agent yêu cầu, vẫn chịu trần attempts/thời gian campaign. UCB cập nhật arm này sau từng testcase và có thể dùng lại về sau mà không gọi GPT. STOP hợp lệ kết thúc NO_BACKEND_SUPPORTS_TARGET.

Cooldown ban đầu 10; nếu đã có lần gọi trước và tổng validated gain kể từ lần đó bằng 0, **tại adopt của lần mới** cooldown mới gấp đôi, tối đa 160. Bất kỳ testcase nào có validated gain reset since_gain=0 và cooldown về 10. Gain_since_call cộng gain từ mọi arm, không chứng minh gain do riêng GPT gây ra.

Điểm timing cần lưu ý: triggered kiểm tra cooldown cũ trước khi adopt tăng cooldown. Không gain, batch một testcase: gọi sau tổng 10, 20, 40, 80, 160, 320, 480… testcase; cooldown sau adopt lần lượt 10, 20, 40, 80, 160, 160… Đây là quy tắc hiện có, không sửa để làm smoke dễ hơn. Rule được dẫn xuất từ dữ liệu phát triển main1 trong `r7/bench/hybrid_trigger.json`; không phải thuật toán thích nghi phổ quát cho mọi core.

### Reward và lựa chọn UCB hiện có

Với testcase t, `v_t=len(new_validated)`, `o_t=len(new_observed)`, `d_t=attempt.seconds`:

```
rate_t = (v_t + 0.2 * o_t) / max(d_t, 0.1)
max_rate_t = max(max_rate_previous, rate_t)   # ban đầu 1e-9
n_a <- 0.9 * n_a; reward_a <- 0.9 * reward_a  # mọi arm có thống kê
n_selected += 1
reward_selected += rate_t / max_rate_t
index_a = reward_a/n_a + sqrt(2) * sqrt(log(max(sum_usable n, 1+1e-9))/n_a)
```

Ưu tiên arm chưa thử theo thứ tự shuffle bằng seed; sau đó chọn index cao nhất. BMC chỉ có mặt khi có target còn mở/hợp lệ; preset BMC mặc định giới hạn hai lần thử/target. Preset gồm DRVFuzz GENERAL, FP_CONVERSIONS, Cascade upstream, Cascade small và BMC; Hybrid thêm arm Agent.

Các giới hạn đã xác minh trong mã: đây là **discounted UCB**, không phải sliding-window/contextual bandit. Một bin vừa observed mới vừa validated mới có thể góp cả hai số hạng; observed không phải credit validated. Reward cũ không được chuẩn hóa lại khi max_rate tăng. attempt.seconds bao gồm xử lý attempt nhưng không gồm suy luận Agent; thời gian Agent vẫn tính trong ngân sách wall campaign. Vì vậy chưa thể gọi reward hiện tại là tối ưu toàn bộ chi phí hệ thống.

### Trần mới: --max-gpt-calls

Đã thêm vào orchestrator; mặc định **3** mỗi campaign, số nguyên không âm, không có chế độ unlimited ngầm.

| Tình huống | Hành vi |
|---|---|
| Một lời gọi GPT thành công | Dùng 1 suất |
| Lỗi CLI, JSON/schema, timeout/quota | Vẫn dùng 1 suất, dừng AGENT_UNAVAILABLE theo logic lỗi cũ; không tiếp tục UCB để che lỗi |
| Capability sai, còn suất | Hỏi lại tối đa một lần theo logic cũ; retry dùng thêm 1 suất |
| Capability sai, không còn suất retry | AGENT_CALL_BUDGET, ghi plan_error/rejected; không chạy quyết định sai hoặc backend thay thế |
| GPT-only hết suất sau quyết định hợp lệ | Hoàn tất batch hợp lệ trong attempts/time còn lại, rồi dừng AGENT_CALL_BUDGET |
| Hybrid hết suất sau quyết định hợp lệ | Hoàn tất batch; tiếp tục UCB. Khi plateau đòi gọi thêm, ghi event agent_call_budget với policy continue_ucb |
| N=0 | GPT-only dừng không sinh testcase; Hybrid chạy UCB, không gọi GPT |

Suất được reserve trước khi vào `agent.decide`, nên lỗi sớm cũng tính bảo thủ. Với provider codex_cli, giới hạn là số lần gọi adapter/khởi chạy `codex exec`, tính retry validator; không phải quota token hoặc số HTTP reconnect nội bộ của Codex. Adapter không tự launch thêm model cho lỗi. User config/API key không được dùng để tự chuyển sang API.

Config ghi max_gpt_calls và policy; context/packet ghi limit/used/remaining, cập nhật cả cho retry. Metrics có gpt_call_index. Summary ghi gpt_calls_used, max_gpt_calls, gpt_call_budget_exhausted. agent_calls vẫn là số vòng lập kế hoạch có gọi Agent; agent_request_attempts tính adapter attempts kể cả retry. Không đánh đồng ba khái niệm này.

### Test và dữ liệu bảo vệ

**32/32 PASS**, 7.735 s: 12 test budget/UCB mới, 12 mock adapter cũ, 8 regression registry/routing/signature/Hybrid cũ. Không gọi model, backend generator hoặc DUT. Campaign test không patch triggered: thật sự dùng plateau mặc định, xác nhận vòng gọi 11/21/41, cooldown 10/20/40; cap 0/1/2/3, retry, lỗi/quota/timeout, packet, CLI mặc định và input âm, reward/discount/UCB index. Có sentinel chặn Claude/OpenAI trong test campaign mới.

```bash
cd /home/kiman/fusiondv-r7-wip/fusiondv-cva6-integration-v110/tools
../../.venv/bin/python -m unittest \
  test_fusiondv_gpt_budget test_fusiondv_codex \
  test_fusiondv_orchestrate.Registry test_fusiondv_orchestrate.Routing \
  test_fusiondv_orchestrate.Signatures test_fusiondv_orchestrate.HybridRule -v
```

`check_r7_offline.py` PASS: R6 2020/1664/1623; R7 1539; pins DUT/Spike match; protected_changed=[]. Danh sách file khác baseline R6 đã có từ trước, không thuộc các thay đổi phiên này. So SHA trước/sau của 14 JSON checkpoint/audit/provenance/smoke: không đổi. Không chạy suite integration sinh chương trình/DUT.

Logs, backup và manifest: `r7/review/hybrid_gpt_call_budget_20261110/`:
`offline_tests.log`, `check_r7_offline.log`, `protected_before.json`, `protected_check.json`, `backup_sha256.json`.

### Live smoke đề xuất — CHƯA chạy, chờ xác nhận

Chọn R7 vì đã gần bão hòa, có cơ hội đạt plateau tự nhiên sớm hơn E0. Giữ nguyên ngưỡng 10/cooldown/backoff; seed 102 là seed smoke/phát triển, không dùng làm seed đánh giá cuối. Không ép trigger hoặc giả coverage. Đây là một job riêng, không qua queue ext1.

Từ workspace root, sau khi kiểm tra không có campaign/build khác và MemAvailable ít nhất 2 GiB:

```bash
free -m
out="runs/hybrid-gpt-smoke-$(date -u +%Y%m%d-%H%M%S)"
taskset -c 0,1 python3 fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py \
  --arm hybrid_gpt --provider codex_cli --checkpoint R7 --seed 102 \
  --seconds 180 --max-attempts 24 --max-gpt-calls 1 \
  --llm-timeout 45 --effort medium \
  --timeout 15 --gen-timeout 20 --max-cycles 200000 \
  --out "$out"
```

Giới hạn: **1 job, 2 CPU cores, tối đa 24 testcase, tối đa 1 lần gọi Codex kể cả retry, 45 s cho lần gọi đó**. Không truyền model dùng CLI default như smoke đã chạy; có thể chốt model tường minh trước khi chạy nếu cần tái lập. Chưa đo RAM peak của Hybrid+Codex, không tuyên bố có hard memory cap; theo dõi MemAvailable, dừng cây job nếu xuống dưới 0.9 GiB. Không build/rebuild DUT, không tạo nhiều job song song. `--seconds 180` là ngân sách scheduler, **không phải hard kill cả cây đúng giây 180**: thao tác generator/replay/parse/compress đang chạy có thể kết thúc sau mốc; per-process timeout giúp giới hạn thao tác dài. Không đề xuất timeout shell đơn giản vì Codex/generator có process group riêng và có thể còn tiến trình con.

Bằng chứng tối thiểu để ghi “Hybrid GPT đã xác minh live”:

- summary arm=hybrid_gpt/provider=codex_cli, gpt_calls_used=1, agent_request_attempts=1, crash=null.
- Có plan agent_called=true, hybrid_source=GPT, agent.provider=codex_cli, exit_code=0; events CLI có turn.completed, không error/turn.failed, quyết định qua validator.
- Các testcase trước call chứng minh plateau ≥10 không validated gain, invocation nêu đúng lý do; không phải chỉ chạy UCB.
- Ít nhất một attempt hybrid_source=GPT được backend thực thi và replay hoàn thành qua đường validator chung; báo gate/validated gain thật. STOP hợp lệ hoặc gọi GPT nhưng hết giờ trước testcase chỉ xác minh một phần, không xác minh đầy đủ đường backend.
- Báo số lần gọi/thời gian/usage, rejections/failures và peak RAM; gain bằng 0 vẫn có thể xác minh tích hợp, không chứng minh hiệu quả.

Nếu hết 180 s/24 attempts mà không đạt plateau và agent_calls=0: ghi **chưa xác minh Hybrid GPT live**, không tự chạy lại, không giảm ngưỡng hoặc gọi model bổ sung. Nếu cap=1 chặn retry thì ghi rõ smoke chưa hoàn tất, không tăng cap tự động.

### File và rollback

Sửa `tools/fusiondv_orchestrate.py`, `CLAUDE.md`. Mới `tools/test_fusiondv_gpt_budget.py`, báo cáo này và thư mục backup/log. Adapter `fusiondv_codex.py` không đổi. Không sửa UCB reward, Hybrid trigger/backoff, registry/backend, coverage validator, checkpoint, audit hoặc run cũ.

Rollback logic: chép `r7/review/hybrid_gpt_call_budget_20261110/fusiondv_orchestrate.py` vào `fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py`. Nếu rollback cả ghi chú, khôi phục CLAUDE.md cùng thư mục. Giữ các log/test/report mới để truy vết; không xóa dữ liệu cũ. Backup này là trạng thái **sau tích hợp Codex, trước thêm call budget**, khác backup tích hợp trước đó.

## 2. Thiết kế hai nhiệm vụ — chưa triển khai

### Trạng thái và khoảng trống

| Chức năng | Hiện trạng | Việc cần phát triển/xác minh |
|---|---|---|
| Replay trên DUT/Spike và credit validated | Có | Giữ cùng hợp đồng cho mọi backend |
| Agent phân tích holes/KI/history/capabilities | Có | Target cụ thể chỉ dùng khi backend có control thật; focus_groups không tự thành ràng buộc generator |
| Chọn DRVFuzz/Cascade/BMC + knobs/attempts | Có | Hiệu quả tương đối cần thực nghiệm |
| UCB/Hybrid/round-robin/fixed và trần GPT | Có | Rule plateau hiện tại chỉ điều tiết gọi Agent, không phải chuyển random regression → closure |
| PyFlow sinh ELF và replay common validator | Có, reference-only | Reliability/capability audit trước khi nâng thành backend chính |
| Random↔targeted chuyển theo hiệu quả/chi phí | Chưa có | Scheduler chiến lược, detector, logging và controlled probes |
| Sliding-window/contextual bandit | Chưa có | Offline simulation, ablation, pilot rồi mới chọn |
| Thích nghi giữa các core | Chưa được chứng minh | Core khác, coverage profile khác và calibration không nhìn test seeds |

### Khảo sát RISC-V DV PyFlow

Mã local được đọc, không chạy generator: `/home/kiman/riscv-tools/riscv-dv`, HEAD `b7a0b4b0b51346a3c64f159f81ea262d867c14a9`. Adapter `fusiondv_backends.py:riscvdv_command/generate` đã gọi run.py --simulator pyflow, gen+gcc_compile, seed từng attempt, kiểm tra ELF64 RISC-V/entry/tohost và replay bằng cùng DUT/Spike/credit_bins. Đây là điểm tích hợp có thể tái sử dụng.

Registry hiện `reference_only=true`, knobs={}, test do benchmark điều khiển. MAIN_BACKENDS, SCHEMA, SYSTEM, routing và UCB_PRESETS chỉ cho ba backend chính; nhánh riscv_dv hiện cycle năm test. Báo cáo trước ghi 3/5 lỗi sinh: non_compressed/no_fence/illegal_instr, 40–230 s/test; đây là bằng chứng lịch sử, **chưa tái đo trong phiên này**. `riscv_rand_instr_test` cũng đã bị loại khỏi danh sách local theo ghi chú mã. Không được lấy tên preset “compatible” làm chứng cứ tất cả chạy thành công.

README upstream mô tả PyFlow dùng Python/PyVSC, hỗ trợ RV32/RV64 IMAFDC và chỉ machine mode; functional coverage PyFlow riêng không thay coverage model FusionDV. Đây không phải tương đương toàn bộ SV/UVM/VCS flow. [README PyFlow](https://github.com/chipsalliance/riscv-dv/blob/master/pygen/pygen_src/README.md)

Ở local, simulator.yaml gọi generic `test/<gen_test>.py`; tên testlist không nhất thiết tương ứng một script cùng tên. run.py đổi gen_opts `+` thành `--` cho PyFlow. Parser có instr_cnt, num_of_sub_program, no_fence, illegal_instr_ratio… nhưng việc có tham số **chưa chứng minh** nó hoạt động đúng với mọi test/target. Cần audit testlist→gen_test→argv→ELF, không truyền tùy tiện SV plusargs và coi là control được hỗ trợ.

Đề xuất nâng backend qua các bước, mỗi bước có bằng chứng trước khi bật:

1. Pin source/dependencies/target/toolchain/linker; tái hiện nhỏ từng lỗi sau khi được phép. Phân loại generator/constraint/compile/layout/harness thay vì xem mọi lỗi là DUT.
2. Chọn tập test đã chứng minh chạy được bằng allowlist có lý do. Giữ manifest lịch sử năm test; nếu sửa/lọc thì version mới và chạy Random-only cùng tập mới, không âm thầm làm baseline yếu hơn.
3. Registry khai báo test enum, các knob đã xác minh (trước mắt chỉ test); evidence file:line và hiệu lực thực tế. Sau đó mới mở số instruction/subprogram… với range đo được. Seed luôn từ seed_for, Agent không chọn seed/instruction/operand.
4. Mở schema/prompt/MAIN_BACKENDS, routing, validate_knobs và UCB/RR cho RISCV_DV qua capability profile có version. Không gán hỗ trợ privilege/MMIO/interrupt chỉ vì README liệt kê test; cần ELF và oracle evidence.
5. Test mock command/knob/seed/reject; integration nhỏ nối generator→ELF→DUT/Spike→gate→bins. Đo thời gian/RAM/tỉ lệ thành công trước khi quyết định main-backend-ready. Không thay upstream cũ nếu chưa được cho phép.

Kết luận khả thi: **có nền adapter/replay để mở rộng**, chưa đủ bằng chứng công nhận một backend chính ổn định. Chưa sửa registry hoặc triển khai bước nâng cấp nào.

### Nhiệm vụ 1: khi nào đổi chiến lược

Đề xuất làm một lớp chính sách phía trên hợp đồng backend hiện có, lưu state trong campaign mới, không sửa validator. Hai trạng thái chiến lược RANDOM và TARGETED chỉ thể hiện ưu tiên phân bổ; RISCV_DV vẫn là ứng viên hợp lệ để quay lại sau chuyển. Không dùng coverage % cố định 70/80 làm điều kiện.

Dữ liệu mỗi action: validated gain, observed riêng, generation/replay/validation/planning wall, CPU-seconds, failures, test length, capability mask, trạng thái holes và ngân sách còn lại. Action quá dài được coi là quyết định có thời lượng, không giả mọi pull có chi phí bằng nhau. Failure/timeout tiêu ngân sách và có gain=0; loại lỗi môi trường thành signal riêng để tránh nhầm plateau do tool hỏng.

Phương án đầu để kiểm nghiệm:

- Warm-up một lượng dữ liệu tối thiểu để ước lượng hiệu quả random cho core hiện tại. Theo dõi **sum(new_validated)/sum(actual_seconds)** trên cửa sổ; không lấy mean của các ratio nếu muốn đo throughput tổng.
- Detector thay đổi trên reward/cost của **cùng random preset** (hoặc phân tầng preset), không trộn thay backend với thay đổi chất lượng random. So rolling recent/baseline, yêu cầu đủ mẫu; thử Page-Hinkley/CUSUM hoặc two-window test trên dữ liệu phát triển, ghi false alarm/detection delay. Suy giảm coverage thường dần dần, không bảo đảm có abrupt change.
- Detector cảnh báo chỉ mở một lượng probe closure giới hạn; không thể kết luận backend khác tốt hơn chỉ từ random giảm. Probe và Agent overhead đều trừ ngân sách. So hiệu quả ước lượng với uncertainty và chi phí chuyển/Agent; hysteresis và minimum dwell giảm dao động. Có thể không chuyển nếu chưa đủ bằng chứng hoặc ngân sách quá ít.
- Khi targeted, giữ probe random định kỳ có trần để học giá trị quay lại. So chi phí cơ hội trước khi chuyển lại; không đòi random phải vượt một coverage % tuyệt đối.

Phương án này thích nghi theo lịch sử/core, nhưng vẫn có hyperparameter như window/min-samples/confidence/dwell. Không gọi nó “không có ngưỡng”; các tham số phải freeze trên development data, kiểm tra độ nhạy và kiểm nghiệm chuyển core. Gain mới phụ thuộc tập coverage đã tích lũy, nên không thỏa ngay giả định reward độc lập/stationary của bandit chuẩn.

### Nhiệm vụ 2: phân bổ sau chuyển

Giữ Agent chỉ chọn backend/target/knobs/attempts qua schema+capability. BMC chọn cover target có tên đăng ký/còn mở/preflight OK; DRVFuzz/Cascade chỉ có control thật đã công bố. Khi PyFlow đủ điều kiện thì cho chọn cả RISCV_DV; nếu hiệu quả cao hơn, scheduler tăng phân bổ hoặc quay RANDOM.

Cost-aware sliding-window UCB là ứng viên đầu tiên dễ audit: trong cửa sổ gần đây, ước lượng gain và thời gian **riêng**, thiết lập score optimistic gain / conservative positive cost, mask backend không khả dụng; exploration và GPT có ngân sách riêng. Phải xử lý ít mẫu, cost variance, action bị timeout/censored, và arm stale chưa được thăm dò. Đây là **heuristic cần thực nghiệm**, không tự nhận công thức UCB hiện tại hoặc tỷ số confidence bất kỳ có bảo đảm regret.

Contextual bandit là ứng viên tiếp theo khi có đủ dữ liệu: context trước quyết định gồm phân bố hole theo capability/oracle, gain/time gần đây, gate/failure rates, remaining budget và core profile. Context phải portable giữa core, không dùng id-bin hoặc thông tin sau action làm feature rò rỉ. LinUCB/GLM có giả định mô hình, dimensionality và cold start cần kiểm tra. Tránh triển khai mô hình phức tạp trên vài chục action rồi suy ra tốt hơn.

Cơ sở nghiên cứu: discounted/sliding-window UCB xử lý lịch sử cũ trong môi trường biến đổi; change-detection+UCB đã có nghiên cứu M-UCB; budget-limited bandit nhấn mạnh chi phí action; contextual GLM non-stationary có hướng window/discount. Các bảo đảm của những bài này không tự chuyển sang bài toán depletion coverage/action thời lượng khác nhau của FusionDV. [Garivier–Moulines](https://arxiv.org/abs/0805.3415), [Cao et al.](https://proceedings.mlr.press/v89/cao19a.html), [Tran-Thanh et al.](https://arxiv.org/abs/1204.1909), [Russac et al.](https://arxiv.org/abs/2003.10113).

Lộ trình kiểm chứng (chưa thực hiện): simulation có abrupt/gradual/no-change, sparse gains, heterogeneous cost và failures → replay log để kiểm tra tính toán/logging (không dùng làm bằng chứng counterfactual policy) → PyFlow reliability pilot và Hybrid live → thử nhỏ trên development seeds → freeze thuật toán → đánh giá độc lập. Ablation: discounted UCB cũ, SW-UCB không detector, detector+SW-UCB, và contextual variant chỉ nếu dữ liệu đủ. Chưa có lý do thay kiến trúc sản xuất trước các bước này.

## 3. Kế hoạch benchmark công bằng — chưa chạy

### Hai cấp câu hỏi

**Nội bộ closure**: GPT-only, Hybrid GPT, UCB, Round-robin, DRVFuzz-only, Cascade-only, BMC-only; thêm RISCV_DV-only sau khi backend đạt điều kiện. Bảng ba-backend hiện tại và bảng bốn-backend mới tách version, mọi planner trong cùng bảng có cùng tập backend/knob. GPT-only là planner thuần GPT; khi hết cap phải ghi early stop, không đổi nhãn thành UCB.

**Toàn hệ thống**: cùng engine closure được freeze, thay duy nhất chính sách chiến lược:

| Policy | Định nghĩa trước đánh giá |
|---|---|
| Random-only | PyFlow với tập test và sampling policy freeze, toàn ngân sách |
| Fixed Switching | Random tới mốc thời gian/ngân sách chọn từ development data rồi closure; một chiều, không tune bằng test seeds |
| Always FusionDV | Scheduler backend hoạt động ngay từ đầu, PyFlow nằm trong tập ứng viên nếu đã tích hợp |
| Adaptive FusionDV | Khởi đầu ưu tiên random, detector/probes quyết định chuyển và cho quay lại; cùng inner scheduler/cap với nhóm so sánh |

Cần một ablation Always FusionDV không có PyFlow nếu muốn so với kiến trúc cũ, không lẫn vào so sánh chính bốn-backend. Có thể khảo sát fixed coverage threshold như baseline phụ, không dùng 70/80 để định nghĩa Adaptive.

E0 tái dựng đã chứa arch-test+riscv-dv; R7 đã qua nhiều bước closure. Hai checkpoint phù hợp so closure, **không đủ để chứng minh thời điểm chuyển từ regression ban đầu**. Cấp toàn hệ thống cần checkpoint khởi đầu chung từ giai đoạn sớm hơn, tạo artifact mới có audit/pins và được duyệt riêng; không sửa E0/R7. Tránh chọn một core/checkpoint thuận lợi rồi khái quát mọi core.

### Kiểm soát và đo lường

- Cùng DUT/Spike/ISA, coverage denominator/oracle/KI, checkpoint, knowledge, CPU affinity, one-job execution, tool versions và ngân sách wall. Runtime gồm sinh/compile, validation, planner/detector, chuyển chiến lược và lỗi. Pin model/effort nếu có; lưu CLI version, source/config SHA và usage; không tính token theo giá API cho ChatGPT.
- Tách development/smoke seeds (đã dùng 101, dự kiến 102 và dữ liệu main1/ext1 cũ) khỏi seeds đánh giá mới. Sau freeze mới chọn tập seed độc lập, ghép cặp theo checkpoint+seed, randomize/block thứ tự chạy để giảm thiên lệch nhiệt/máy/quota. Không tái chạy ext1.
- `seed_for(campaign_seed, backend, backend_index)` cho common random numbers khi backend hỗ trợ. DRVFuzz hiện không hỗ trợ seed nên seed campaign không bảo đảm cùng chương trình; ghi ELF hash và lặp độc lập, không gọi đây là thí nghiệm hoàn toàn deterministic.
- Cùng max_gpt_calls công bố cho các arm GPT trong một bảng; cap là ràng buộc quota thật, không tính là thành công của Agent. Báo allocated/used wall, stop reason, calls used, unused budget. Bảng sensitivity theo cap và equal-wall/equal-attempt là phân tích riêng, không cherry-pick. Không so benchmark cũ không cap với mới có cap như cùng treatment.
- PyFlow generation fail vẫn tốn thời gian và mẫu attempted; không bỏ lỗi chỉ ở Random-only. BMC hết cover thì ghi exhausted/stop và unused budget. Giữ native Mode B tách Mode A; mọi credit qua common validator.

| Tiêu chí | Định nghĩa và hạn chế |
|---|---|
| Validated gain | Unique validated mới so cùng checkpoint; observed-only không cộng |
| Bin/testcase | Tổng unique validated gain / số attempted testcase; báo thêm generated/replayed/PASS_SCOPED counts, tránh bỏ failure khỏi mẫu số |
| Gain/time | Gain / wall thực dùng, kèm gain / wall được cấp và coverage-time curve/AUC để thấy early stop; overhead không bỏ ra |
| Time-to-target | Mốc gain/coverage đích freeze từ development data; chưa đạt là right-censored, báo success rate và thời gian, không chỉ trung bình nhóm đạt |
| Confirmed RTL bugs | Unique root cause có reproducer/independent evidence và triage chung; tách known rediscovery/config/template/unconfirmed; không dùng signature count thay bug count |
| Agent overhead | Wall planning và %wall; calls/adapter invocations/retries/tokens nếu có; detector/scheduler overhead riêng |
| Compute cost | Wall, CPU-seconds cây process, peak RSS/swap, disk; quota tokens riêng; không suy ra USD ChatGPT từ list API price |
| Engineer effort | Nhật ký phút/giờ setup/core port/config/debug/triage; phân biệt công sức một lần và mỗi campaign. Chưa đo thì ghi unknown, không suy từ thời gian model |

Báo median/IQR, per-seed paired differences và confidence interval phù hợp; số seed tối thiểu chốt theo variance pilot và ngân sách được duyệt, không tự tạo hàng trăm call. Time-to-target có censoring; bug hiếm cần nêu độ bất định. Chỉ nhìn một core không kết luận core-agnostic. Xem Pareto trade-off và điều kiện dùng: quota hạn chế, ngân sách ngắn/dài, mức bão hòa, tỉ lệ tool failure, backend support. Không chọn “thắng” chỉ vì bin/testcase tốt nhưng wall/compute/effort kém.

### Cổng tiếp theo

Hiện chỉ xin phép **một Hybrid smoke theo lệnh ở Phần 1**. Sau đó xem bằng chứng trigger/call/backend và tài nguyên; không tự nâng quota hoặc chạy lại. Phần 2 cần duyệt triển khai PyFlow reliability/capability và scheduler trước; Phần 3 cần freeze manifest/protocol, pilot nhỏ được duyệt, rồi mới xin phép benchmark. Mọi kết quả mới vào thư mục mới, không cộng benchmark vào ledger R7.
