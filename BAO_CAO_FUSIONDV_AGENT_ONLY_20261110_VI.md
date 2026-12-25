# FusionDV R7 — đánh giá Agent-only và kế hoạch benchmark

Ngày 10/11/2026. Ưu tiên hiện tại theo người dùng/mentor: GPT Agent-only qua Codex CLI/ChatGPT. Hybrid giữ trong mã cho tương lai; kế hoạch Hybrid smoke trước đây được hoãn. Phiên này chỉ đọc dữ liệu, tái hiện lỗi bằng mock, sửa hai thiếu sót có bằng chứng và kiểm thử offline. Không gọi GPT/Claude/OpenAI API, không chạy benchmark, không khởi động ext1.

## 1. Kết luận về mức độ hoàn thiện

**Đủ để chạy một pilot Agent-only nhiều vòng có giới hạn và được duyệt. Chưa đủ bằng chứng về hiệu quả tổng quát hoặc để công bố thắng UCB/RR/Claude.** Đường lập kế hoạch → validate → backend tự sinh → DUT/Spike → credit validated đã có, được kiểm thử offline; smoke GPT-only đã chạy một testcase thật. Khả năng dùng feedback để chọn cấu hình ở vòng sau chưa được xác minh live bởi smoke một vòng.

Bằng chứng smoke: `runs/gpt-codex-smoke-20261110-063828/{summary.json,campaign_config.json,round_001/context.json,round_001/decision.json}`. E0 **tái dựng**, seed 101, DRVFuzz, observed 812→840 (+28), validated 621→637 (+16), một attempt, 22.474 s tổng, 19.125 s planning, một call, không validator rejection/failed attempt. Planning chiếm khoảng 85.1% wall ở mẫu này, không dùng làm ước lượng overhead chung. `CSR_STATE:0x300` được phân loại CONFIG_OR_REFERENCE, không phải confirmed RTL bug. Không gộp gain vào ledger/checkpoint.

Rationale của Agent nói sẽ dùng GENERAL, SDModel p=1 và giới hạn instruction an toàn để thăm dò rộng; không mâu thuẫn registry ở mức control, nhưng không chứng minh đây là lựa chọn tốt nhất. History vòng đầu rỗng; không có phép so counterfactual cùng coverage state với Cascade/BMC. “Agent trả quyết định hợp lệ” khác với “Agent suy luận tốt”.

## 2. Agent thật sự nhận gì?

Nguồn: `fusiondv_orchestrate.py:route/hole_summary/backend_stats/build_context/AgentPlanner.packet`. Đã dựng packet thật từ checkpoint, không gọi model; lưu tại `r7/review/agent_only_review_20261110/packet_{E0,R7}_offline.json`.

| Dữ liệu | Có trong request | Giới hạn cần hiểu |
|---|---|---|
| Coverage state | Checkpoint name, denominator, observed/validated/start counts | Không gửi toàn bộ raw coverage DB |
| Validated holes | Route trên `scope - val`, gom nhóm: open, observed_unvalidated, routable, plausible backend counts, no_backend reasons | Tối đa 3 ví dụ routable/nhóm, không phải toàn bộ ID hole; routing là khả dĩ, không chứng minh reachability |
| Backend history | Tổng attempts, PASS_SCOPED, voided/error reasons, new_validated/new_observed, tổng seconds, mean seconds/attempt | Chỉ campaign hiện tại; không tự tải history benchmark cũ hay cross-campaign memory |
| History gần đây | 4 attempts gần nhất mỗi backend: knobs/gate/error, số gain, tối đa 4 ví dụ validated mới; 6 vòng gần nhất: backend/knobs/executed/gain | Không có runtime của từng cấu hình trong các dòng last; chưa có uncertainty/per-knob success model |
| Gain/time | Numerator và denominator tổng theo backend, cùng mean duration | Chưa có trường throughput tường minh; Agent có thể tính ratio. Không nên giả gain còn stationary khi coverage cạn dần |
| Capabilities | Algorithm, knob types/ranges/defaults/mapping/evidence trong knob spec, unsupported controls, benchmark_controls cho 3 backend | Packet không copy nguyên registry: không gửi mọi trường routing/output/native_mode/evidence cấp backend; route đã tóm tắt riêng |
| BMC | Tên cover target mở/preflight OK và lý do target khác bị loại | Chỉ BMC có target thực thi cụ thể; focus_groups không biến thành target cứng cho DRVFuzz/Cascade |
| Known bugs | Ghi chú theo checkpoint; known-issue blocking thể hiện ở hole routing/no_backend | Không gửi toàn bộ known_issues.json, raw RTL hay tất cả bug mới trong triage. E0 dùng knowledge hạn chế theo thiết kế, không tự thêm tri thức R7 vào E0 |
| Ngân sách | seconds_total/used/left, attempts_used, planning_seconds_used, mean planning/round; call limit/used/remaining | Sau sửa có attempts_total/left. seconds_left là snapshot, có rounding; generation/replay timeout chi tiết nằm config, không có trong packet |
| Mục tiêu | SYSTEM ưu tiên newly validated trong wall budget, có tính planning time; giải thích backend tự sinh và STOP | Không có độ tin cậy của “không backend hỗ trợ”; rationale và STOP là lời đề xuất của Agent |

Dựng packet offline hiện tại:

| Checkpoint | Denominator | Observed | Validated | Hole còn mở | Observed chưa validated | Routable theo registry | Target BMC mở |
|---|---:|---:|---:|---:|---:|---:|---:|
| E0 tái dựng | 1935 | 812 | 621 | 1314 | 191 | 388 | 3 |
| R7 audit | 1935 | 1664 | 1539 | 396 | 125 | 23 | 0 |

85 PENDING trong `r7/audit_result/credit_ledger.json` là trạng thái bằng chứng audit, không phải toàn bộ 125 observed-unvalidated ở R7. Không cộng pending vào validated; không xóa chúng khỏi denominator. Nếu testcase mới thỏa gate/oracle, campaign có thể đo gain trên hole đó; việc cập nhật ledger chính thức vẫn cần phê duyệt riêng. Các nhóm non-routable/KI vẫn ở denominator.

**Đủ dữ liệu cho lựa chọn sơ bộ?** Có: Agent biết backend nào có control thật, phần hole khả dĩ, BMC target và feedback chi phí/gain khi đã chạy. **Thiếu dữ liệu thực sự:** đầu campaign chưa có outcome backend; chưa có live multi-round cho thấy GPT sử dụng feedback; per-knob cost/reliability chưa đủ để tối ưu knobs chắc chắn. Không tạo số đo giả để lấp khoảng trống này.

Các cải thiện có thể làm sau, chưa phải lý do trì hoãn pilot: ratio gain/time tường minh, phân tầng theo knob, runtime từng attempt trong last, hole ID đầy đủ có chọn lọc, per-bin withheld/oracle diagnosis, calibrated uncertainty và versioned cross-campaign priors. Mỗi cải thiện phải giữ protocol knowledge giống nhau giữa các arm; không đưa lịch sử kết quả chỉ cho GPT.

## 3. Agent quyết định, validate và thực thi

`SCHEMA`: action RUN/STOP; backend DRVFUZZ/CASCADE/BMC_PROXY/NONE; knobs allowlist; attempts số nguyên 1–10; focus_groups tối đa 8; no_backend entries; rationale. Không có trường instruction/program/operand/seed. Rationale giới hạn dưới 500 ký tự ở prompt, chưa có maxLength trong schema: không tuyên bố validator cưỡng chế độ dài này.

Codex sử dụng strict schema với null cho knob bỏ qua; validate wire response → bỏ null → validate SCHEMA; `GPTPlanner.choose` kiểm tra schema lần nữa. `validate_decision` kiểm tra semantics RUN/STOP và `fb.validate_knobs` kiểm tra đúng backend/range/profile/cross-field/BMC target còn mở. Capability sai có tối đa một retry nếu còn call budget. JSON/schema/CLI/quota/timeout lỗi dừng rõ ràng; không fallback UCB, Claude hoặc API. STOP cần backend NONE, knobs rỗng và no_backend không rỗng; validator **không chứng minh STOP đúng về khả năng tiến bộ**, nên cần audit lý do STOP.

`run_attempt` chuẩn hóa/default/sample knobs qua backend adapter, dùng `seed_for(campaign_seed,backend,backend_index)`; backend tự sinh ELF. Cascade có seed, DRVFuzz không seed được ở upstream này. `applied` lưu argv/env/config/tool echo tùy backend; ELF hash cho biết artifact thật. BMC witness gắn cover property, không phải thay thế BMCFuzz đầy đủ.

Replay cùng ELF trên CVA6 WT Verilator và Spike đã pin; kiểm tra coverage metadata với checkpoint. `credit_bins` luôn phân biệt observed hit với validated: validated mới chỉ khi PASS_SCOPED và oracle của từng bin PASS/VACUOUS, không còn unmet reasons. Failure/withheld không biến observed thành validated. `native_bins.json`, `attempt.json`, trace/coverage/oracle và events tạo đường truy vết. Đây là Mode A; không trộn Mode B native hay DirectedFP vào nhóm so sánh.

Max-gpt-calls mặc định 3, tính reserve invocation/lời gọi lỗi và retry; GPT-only hết trần sau batch hợp lệ thì dừng AGENT_CALL_BUDGET. Trần là số adapter invocations/exec launches tối đa, không đảm bảo số HTTP reconnect/token của CLI. Agent không chọn backend thay thế khi hết suất. Scheduler wall budget bao gồm planning từ khi campaign Clock bắt đầu, không bao gồm preflight/load checkpoint/config trước đó; phép đo toàn process phải ghi riêng. Wall budget là soft scheduling limit, các thao tác đang chạy có thể overshoot.

## 4. Telemetry, vấn đề có bằng chứng và sửa nhỏ

### Đã sửa

1. **Packet thiếu attempts_total/attempts_left.** Mã cũ chỉ có attempts_used; smoke thực tế Agent đề xuất 5 nhưng max-attempts=1 chỉ thực thi 1. Scheduler cắt batch đúng, nhưng Agent không được biết trước giới hạn để lập kế hoạch. Đã thêm hai trường ngân sách, không sửa cách batch/credit hoạt động.
2. **Timeout mất bằng chứng CLI.** Mã cũ kill/communicate rồi raise trước khi ghi stdout/stderr; raw answer cũng chỉ còn trong thư mục tạm và mất khi parse lỗi. Đã ghi `.request.json` chứa argv/stdin/schema/timeout (không log environment/credential), `.answer.txt` trước validate, giữ events/stderr kể cả timeout, metrics timed_out/exit_code. Xử lý ProcessLookupError nếu process vừa thoát lúc kill. Không đổi prompt instruction, model, backend hay retry policy; packet có thêm thông tin budget kể trên.

Test tái hiện trước sửa: 5 tests audit thất bại; sau sửa, tổng **37/37 PASS**, 7.513 s. Gồm 5 audit mới + 32 regression cũ, không gọi model/backend/DUT. Các script kiểm tra chỉ đọc checkpoint và file run, ghi artifact review mới. Không chạy integration suite sinh testcase.

Hiện truy vết được: packet → exact CLI request contract → raw events/answer → validated decision+rationale → applied backend configuration → ELF → DUT/Spike+oracle → per-attempt delta. Rationale là lời giải thích trả về, không phải bằng chứng độc lập về cơ chế suy luận bên trong. Có thể đối chiếu claim với packet và outcome, không kết luận causal superiority từ lời giải thích hay một lần gain.

Metrics sẵn có: provider, requested/default model và model event nếu CLI báo, usage token nếu có, adapter seconds, plan_seconds/packet_bytes, agent_calls (vòng), agent_request_attempts và gpt_calls_used (invocations kể cả retry), calls limit, exit/error/stop reason. Cost Codex là null, không đổi thành USD=0 hoặc suy ra quota ChatGPT.

### Việc cần xử lý trước benchmark so sánh chính thức

- **Pin model.** Smoke cũ chỉ lưu “CLI default”, chưa xác định được model thực tế. Pilot đề xuất `gpt-6.1-sol`, tên có trong models_cache local và medium được cache liệt kê; chưa gọi model để xác minh tài khoản có quyền thực thi hiện tại. Nếu CLI từ chối thì dừng và báo, không đổi model/provider. Ghi đây là requested identifier, không hứa alias bất biến qua thời gian. Smoke cũ không tự trở thành mẫu của model được pin mới.
- **Analyzer/runner cũ không hỗ trợ GPT đầy đủ.** Tái hiện read-only `analyze_bench.campaign_metrics` trên smoke thật: TypeError ở null API-cost chia cho gain; ORDER/LABEL/PAIRS chưa có GPT. `run_queue.py` cũng chưa có arm GPT và không chuyển các flag max-gpt-calls của pilot. Chưa sửa các công cụ này trong phiên review; pilot duy nhất dùng orchestrator trực tiếp, đọc JSON/events, không chạy analyzer ghi đè analysis cũ. Trước bảng so sánh mới phải sửa/test trên fixture GPT null-cost và legacy, xuất vào phase mới, thêm request counts và resource telemetry; không tái sinh báo cáo phase cũ.
- **Resource telemetry:** generator/replay wall+CPU có, nhưng thiếu peak RAM toàn process tree của Codex trong run trực tiếp. `/usr/bin/time -v` chỉ bổ sung max RSS theo công cụ, không đồng nghĩa peak tổng cây. Chuẩn hóa watchdog/cây process trước chạy nhiều seed; không lấy tổng tool CPU làm toàn bộ compute cost.
- **Budget censoring:** tiêu chí chính dùng attempts hoàn tất trong wall budget; summary.final có thể chứa gain overshoot, phải đối chiếu final_at_budget và event timestamps. Agent overhead sau lỗi có thể khác plan_seconds vì packet/pre-call cost; báo cả adapter seconds lẫn full plan/process thời gian, không âm thầm bỏ lỗi. Có thể cải thiện schema telemetry ở vòng sau nếu cần precision cao hơn.

Không cần thêm thuật toán planner/hole model mới trước một pilot. Không cần nâng PyFlow thành backend chính hoặc triển khai Hybrid để đánh giá Agent-only hiện tại.

## 5. Khả năng so sánh Claude-only cũ

Đã đọc config/summary đại diện cho hai checkpoint từ pilot1 seed1, main1 seed2, pilot2 seed1, ext1 seed5; manifest tại `r7/review/agent_only_review_20261110/historical_claude_comparison.json`. Không chạy Claude hay cập nhật kết quả cũ.

| Nhóm cũ | Khác biệt được xác nhận | Cách dùng |
|---|---|---|
| pilot1/E0 | summary.start validated=682, observed=846; khác E0 hiện 621/812; registry và backend source hash khác | Không ghép trực tiếp chỉ dựa tên E0 |
| main1/E0,R7 | start 621/1539; 600 s, seeds 2–4; Claude opus-5-5/high; registry hash khác hiện tại; orchestrator khác; trước đây chạy nhiều arm đồng thời | Reference lịch sử có điều kiện, không A/B model thuần |
| pilot2/E0,R7 | start 621/1539; seed1, 300 s; registry hiện tại khớp; backend/checkpoint/validator source hash đại diện khớp; queue tối đa 2 job | Gần hơn về pipeline, nhưng khác budget/seed/provider/call cap/timing |
| ext1/E0,R7 | 1800 s, seeds 5–9; registry/backend/checkpoint/validator source hash đại diện khớp; queue log đổi từ 2 sang 1 job theo lần resume | Historical reference; không chạy lại, không so trực tiếp với pilot 120 s |

Tất cả run Claude đại diện yêu cầu `claude-opus-5-5`, effort high; pilot2/ext1 có CLI 2.1.319 trong config. GPT pilot medium, CLI/model khác, thời điểm server/quota/network khác; “high” giữa model/provider không là cùng lượng compute. Claude cũ không có cap GPT 3: ext1 seed5 E0 có 44 planning rounds, R7 có 46; không coi trần 3 tương đương budget suy luận cũ.

Cần kiểm tra **mọi cặp dự định dùng**, không suy từ một seed đại diện: checkpoint input/hash và start sets; DUT/Spike/oracle pins; schema/prompt/knowledge/registry controls; timeout/gen/maxcycles; Mode A/B; seed/cpu/concurrency; actual used/budget wall; STOP/error/retry; model thật nếu log có. Main1 registry hash khác chưa tự chứng minh capabilities đã đổi về semantics, nhưng cần diff có bằng chứng trước khi nhận là tương đương.

Có thể tính prefix t≤120 s từ events Claude cũ vào artifact phân tích mới, cùng checkpoint/seed tương ứng, để tham khảo phân bố gain/time. Prefix không tái tạo quyết định: Claude biết budget gốc 300/600/1800 s, có thể chọn batch khác so budget 120 s và không có cap 3. Không gọi prefix là fair rerun. Không ghép seed102 với seed2 rồi gọi paired comparison, không gộp tất cả phase thành một trung bình. Kết luận tốt nhất có thể là “so với historical reference dưới các khác biệt đã nêu”, chưa thể quy lợi thế cho model GPT.

## 6. Thiết kế benchmark Agent-only theo từng bước

### Bước A — đã hoàn tất offline

Kiểm tra contract/coverage pins/budget/failure/telemetry; 37 tests pass. Chỉ số đọc từ JSON/events; không có thêm kết quả hiệu quả GPT. Dừng ở lệnh đề xuất dưới đây.

### Bước B — đúng một pilot GPT-only, chờ duyệt

E0 tái dựng, seed **102** (development), 120 s scheduler, tối đa 12 attempts, **3 calls gồm retry**, llm timeout 45 s. Không dùng seed101 như dữ liệu độc lập vì đã smoke và đã được xem; seed102 từng đề xuất Hybrid nhưng Hybrid chưa live. E0 còn 388 routable holes và 3 BMC targets nên có không gian lựa chọn/feedback rộng hơn R7; không chọn E0 vì kỳ vọng buộc GPT thắng. Một batch tối đa 10, nên 12-attempt cap cho phép ít nhất một cơ hội vòng sau nếu chưa STOP/lỗi/hết thời gian; không bảo đảm thực tế có 2–3 decisions.

Mục đích: kiểm tra nhiều vòng dùng feedback thật, packet budget/rationale/config khớp, timeouts/RAM, thời lượng batch và mức độ cap đang bind. Chưa xếp hạng phương pháp từ pilot. Nếu chỉ có một call hoặc chưa có testcase sau feedback, ghi thiếu bằng chứng và xin phép lượt kế tiếp, không tự tăng cap hoặc chạy lại.

Chỉ có **một lệnh benchmark đề xuất**, CHƯA thực thi, từ workspace root:

```bash
out="runs/gpt-agent-pilot-E0-s102-$(date -u +%Y%m%d-%H%M%S)"
/usr/bin/time -v -o "${out}.resources.txt" taskset -c 0,1 \
  python3 fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py \
  --arm gpt --provider codex_cli --model gpt-6.1-sol --effort medium \
  --checkpoint E0 --seed 102 --seconds 120 --max-attempts 12 \
  --max-gpt-calls 3 --llm-timeout 45 --gen-timeout 45 --timeout 30 \
  --max-cycles 200000 --out "$out"
```

Một job, hai cores (0,1 hiện thuộc affinity được phép), không build/rebuild, không gọi Claude/API và không dùng queue ext1. Chỉ bắt đầu khi không có campaign/build khác và MemAvailable≥2 GiB; theo dõi MemAvailable/RSS, dừng cây job nếu dưới 0.9 GiB. Chưa có hard RAM cap trong lệnh; không tuyên bố max RSS đơn tiến trình là toàn RAM cây. Mốc 120 s là soft scheduler budget: per-process timeout và parse/compress đang chạy có thể làm tổng process vượt mốc; overhead preflight/load cũng phải báo riêng từ time. Không dùng timeout shell đơn giản rồi mặc định đã kill được các process group con.

Mọi output vào tên mới; orchestrator từ chối out đã tồn tại. Model cache không phải online entitlement check: nếu model/effort không dùng được, ghi lỗi và dừng, không tự chọn model khác. Trần ba exec invocations không tự động tăng khi quota/validation lỗi.

### Bước C — pilot so sánh nhỏ, cần duyệt riêng

Sau khi xem B, đề xuất sáu arm **gpt, ucb, round_robin, drvfuzz, cascade, bmc** với checkpoint E0/R7 và cùng seed102 trong từng checkpoint, 120 s, generation/replay/maxcycles thống nhất như pilot. Một job tại một thời điểm. Không đưa Hybrid/PyFlow/native Mode B vào ma trận chính.

Để khảo sát throughput wall, attempts cap cần đủ cao để baseline không kết thúc sớm chỉ vì cap nhỏ; 12-attempt cap ở B là kiểm tra tích hợp, không tự dùng B làm headline cùng các run mới có cap khác. Quy định này phải chốt trước khi chạy C. Chỉ có tối đa hai campaign GPT trong ma trận một seed × hai checkpoint, dự kiến ≤6 invocations nếu cap3 được duyệt; không tự chạy cả ma trận sau approval chỉ cho B. BMC ở R7 dự kiến stop vì không target: báo không có khả năng áp dụng/exhausted, không thay testcase hay fallback. R7 vẫn cần đánh giá để thấy hành vi gần bão hòa và STOP.

Khi cap3 hết trước wall: báo rõ Agent-only **dưới ràng buộc quota**, unused budget và reason. Không cho GPT mượn UCB để lấp thời gian. So cả gain ở wall được cấp và wall thực dùng; không kết luận “GPT nhanh hơn” từ gain/actual time của một campaign dừng sớm. Nếu cần cap lớn hơn để đo sustained planning, phải có proposal và quota duyệt riêng dựa trên C, không tự tăng.

### Bước D — mở rộng độc lập sau freeze, cần duyệt riêng

Freeze model/effort/CLI, source/schema/registry/knowledge, backend presets, budget/timeouts/cap và phương pháp phân tích. Dự kiến bắt đầu **3 seed mới 201–203**, mỗi checkpoint và sáu arm như nhau; kiểm tra manifest chưa dùng seed trước khi chạy. Đây là seed candidates, chưa phải hàng đợi được cấp quyền. Tập thêm 204–205 chỉ xem xét sau khi đánh giá variance/ngân sách và được duyệt; 3 seed không tự bảo đảm đủ statistical power.

Ngân sách dài hơn (ví dụ 300 s/campaign) chỉ chọn sau pilot: 120 s có thể bị latency chi phối, nhưng tăng wall khi cap vẫn bind không tạo thêm quyết định. Chốt đồng thời wall và call cap hữu hạn, công bố trước; không tự động chuyển 120→300 hay cap3→nhiều hơn. Với 3 seeds × 2 checkpoint, riêng GPT có 6 campaign; nếu giữ cap3, tổng trần 18 calls, chia thành các đợt nhỏ được duyệt, không cấp quyền chạy hàng trăm calls.

Mọi arm mới trong cùng bảng dùng cùng checkpoint/state, DUT/Spike/ISA, denominator1935, oracle/bootbaseline, tool versions, preset semantics, wall và timeouts. Seed_for giữ paired backend attempt seed với Cascade/BMC; DRVFuzz không seed được nên same campaign seed không là same ELF. Ghi ELF/config hashes và dùng lặp độc lập; không tuyên bố fully deterministic paired trials. Shuffle/block thứ tự arm sau khi freeze để giảm ảnh hưởng máy/thời gian/quota; một job/2 cores cho mọi run mới.

### Chỉ số và cách đọc

- **Validated gain**: unique credit mới; headline chỉ attempts hoàn tất t≤budget. Báo final_at_budget và full final/overshoot riêng. **Observed gain** là cột riêng; pending audit và confirmed bugs không nhập vào số validated.
- **Gain/time**: gain/budget được cấp và gain/wall thực dùng cùng coverage-time curve. **Bin/testcase**: gain/attempted testcase, kèm số generated/replayed/PASS_SCOPED; failure không biến mất khỏi mẫu số. Không dùng số testcase Agent yêu cầu thay số executed.
- **Agent overhead**: full planning seconds/%wall, adapter seconds, calls/requests/retry/token usage/stop reason, không gọi ChatGPT quota là API cost. Tổng process wall/CPU và RSS bổ sung riêng, RAM tree nếu runner có đo.
- **Bugs**: chỉ unique confirmed RTL root cause theo cùng triage/reproducer/independent evidence; tách known rediscovery, unconfirmed, config/reference/template. `bugs_preliminary` và oracle signatures chưa là confirmed bug count.
- Per-checkpoint/per-seed results, paired differences khi hợp lệ, median/IQR và khoảng bất định; không cộng union bins của nhiều seeds rồi so với mean một seed. Với gain=0 báo rõ, không chia thành vô hạn có vẻ tốt/xấu giả. Báo trade-off thay vì chọn một chỉ số thuận lợi.

## 7. Khi nào đủ bằng chứng chuyển sang benchmark Hybrid?

Hybrid không cần đợi GPT thắng mọi baseline. Chỉ đưa vào benchmark khi có đủ các điều kiện sau và người dùng chấp thuận ưu tiên mới:

1. GPT-only nhiều vòng đã xác minh live: call sau nhận history chứa kết quả trước, quyết định hợp lệ tới backend, không silent fallback; lỗi/retry/cap/STOP được truy vết.
2. Protocol Agent-only đã freeze và có các cặp baseline công bằng trên cả E0/R7 với seeds độc lập; ít nhất một đợt nhiều seed đủ nhìn variability, không dựa seed101/pilot. Nếu uncertainty lớn thì ghi chưa đủ, không dùng số seed cố định như chứng nhận chất lượng.
3. Đo được Agent overhead, quota usage, zero-gain streak và gains theo testcase để đặt câu hỏi cụ thể cho Hybrid: có thể giữ chất lượng với ít call hơn không? Không suy từ 19 s của một smoke rằng Hybrid chắc chắn tốt hơn.
4. Rationale/feedback có kiểm chứng ở mức dữ liệu; nếu Agent thường chọn unsupported knobs, nhận sai budget hoặc dừng sai thì sửa Agent-only trước khi dùng Hybrid che lỗi.
5. Analyzer/runner xử lý GPT null-cost/call caps, process-tree resources và budget censoring; Hybrid trigger/cooldown được freeze trên development data, không tune bằng final seeds.
6. 37 offline regressions vẫn pass; Hybrid live smoke được duyệt riêng và phải thấy GPT thật được gọi, không chỉ UCB. Sau đó mới ma trận Agent-only vs Hybrid với cùng quota/wall/core/pins/seed policy, báo cả khi Hybrid không có lợi.

## 8. File, kiểm thử và rollback

Sửa: `fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py` (2 trường attempts budget), `tools/fusiondv_codex.py` (request/raw/timeout logs), `CLAUDE.md` (Agent-only priority). Mới: `tools/test_fusiondv_agent_audit.py`, báo cáo này và artifact review. Không sửa Hybrid/UCB algorithm, backend, registry, validator, checkpoint, audit hay run cũ. Chưa sửa analyzer/queue, ghi rõ formal-benchmark prerequisite ở trên.

Test command offline đã chạy: unittest các module `test_fusiondv_agent_audit`, `test_fusiondv_gpt_budget`, `test_fusiondv_codex` và các class Registry/Routing/Signatures/HybridRule trong test_fusiondv_orchestrate. **37/37 PASS**, không model/backend/DUT thật. `check_r7_offline.py`: R6 2020/1664/1623, R7 1539, DUT/Spike pins match, protected_changed=[]. Các file khác SHA256SUMS.R6.baseline đã có trước, không thuộc sửa đổi này.

Thư mục `r7/review/agent_only_review_20261110/` có backup trước sửa, backup_sha256.json, log tái hiện trước sửa, offline_tests.log, check_r7_offline.log, protected_before/check (47 file SHA không đổi), packet offline, historical_claude_comparison.json và legacy_analyzer_check.json. Mọi artifact mới độc lập với analysis/benchmark lịch sử.

Rollback: khôi phục `fusiondv_orchestrate.py`, `fusiondv_codex.py` từ thư mục backup vào tools, và CLAUDE.md nếu muốn rollback ghi chú. Backup giữ trạng thái đã có call budget, không quay ngược tích hợp Codex/Hybrid. Test/report/log mới có thể giữ để truy vết, không cần xóa kết quả cũ.

**Trạng thái cuối:** chờ duyệt đúng một lệnh pilot Agent-only ở Bước B. Không có quyền chạy Hybrid, ma trận C/D hoặc live benchmark nào khác từ báo cáo này.
