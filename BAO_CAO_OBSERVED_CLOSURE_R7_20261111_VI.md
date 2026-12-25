# FusionDV R7 — observed functional coverage, GPT results và closure >90%

Ngày 11/11/2026. Mục tiêu mới: tăng **observed functional coverage được testcase PASS/self-check và sampling hợp lệ hỗ trợ**, đồng thời giữ validated là metric riêng. Agent-only ưu tiên; Hybrid để sau. Đây là báo cáo offline: không chạy model/solver/testcase/benchmark, không sửa production logic, sampler, DUT/Spike, checkpoint hoặc dữ liệu lịch sử.

## 1. Kết luận và việc cần chốt trước triển khai

- R7 lưu observed1664/1935 ≈86% và validated1539/1935 ≈79.53%. Để tập observed đạt >90%, mốc nhỏ nhất1742, cần thêm78 ID ngoài observed R7. Có271 ID chưa observed;125 đã observed nhưng chưa validated không phải generation holes.
- **Thiếu independent per-bin Spike oracle không làm coverpoint không hit.** Trần1620 nêu trong báo cáo trước chỉ áp dụng cho validated theo hợp đồng FusionDV cũ, không phải trần observed generation; không dùng315 no-reference để chặn mục tiêu observed mới.
- **Nhưng observed đang lưu chưa đồng nghĩa toàn bộ là observed từ testcase PASS/self-check theo protocol mới.** Mã hiện tại cập nhật observed kể cả khi run-level gate bị WITHHELD, miễn replay trả được counts. Gate PASS_SCOPED cũng không đòi mọi checker class PASS. Cần kiểm admission của testcase và sampling, không chỉ đổi tên metric hoặc tắt Spike.
- Pilot102 +47 observed/+48 validated là đúng theo hai tập nền khác nhau:21 bin mới ở cả hai metric,27 bin đã observed ở E0 nay mới validated,26 bin mới observed chưa validated. Đã đối chiếu13 testcase của cả hai campaign bằng native coverage và tái tính oracle từ trace lưu sẵn; không replay CPU mới.
- Hai GPT campaign có unique union +49 observed/+48 validated từ E0. **Không có observed bin mới nào ngoài observed R7**. Chưa có tiến bộ thực đo nào của GPT đối với271 generation holes của R7.
- Bước đầu nên là phân loại/admission observed theo verification plan và một contract self-check rất nhỏ cho CSR fence_t_pad. Không sửa production trước khi người dùng duyệt findings/proposal này.

Artifact đầy đủ: `r7/review/observed_metric_audit_20261111/results_final/`. Bản `results/` là output trung gian; dùng **results_final**.

## 2. Hiện observed/validated được tính chính xác thế nào?

### Các lớp bằng chứng cần phân biệt

| Lớp | Ý nghĩa được nguồn hiện tại hỗ trợ | Không được suy ra |
|---|---|---|
| Raw sampler HIT | Counter native đúng ID >0; có thể gồm boot, mismatch, timeout/failed run nếu collector vẫn đọc DB | Test PASS, sampling đúng intent, architectural correctness |
| Observed lưu ở checkpoint/campaign | Union ID theo đường thu thập đang triển khai; không phải số lần hit | Mọi supporter đều qua PASS/self-check của verification plan |
| Hit trong PASS_SCOPED run | DUT/Spike completed, COMMIT_FLOW PASS, monitor đọc được, không non-TVAL deviation/diagnostic blockers | Mọi GPR/FPR/FFLAGS/CSR/trap checker PASS; microarchitectural effect đúng |
| Hit từ testcase self-check PASS | Chỉ khi expected checks, completion và phạm vi được ghi rõ theo testplan | DUT tohost completion đơn thuần tự biến thành self-check của mọi feature |
| Validated FusionDV | Run gate đủ điều kiện **và** các required oracle classes của bin thỏa, ngoài boot/compare-window rule | Chính là observed functional coverage hoặc yêu cầu bắt buộc cho mọi coverpoint |

Tên RAW/PASS_SCOPED-supported/plan-admitted trong phân tích này là nhãn phân biệt evidence, **không đổi tên field hoặc công thức số liệu cũ**. Tập functional observed hợp lệ cần policy admission được duyệt; chưa tạo một numerator thay thế chính thức.

### Công thức thực thi

`cva6_campaign_wt.native()` đọc counter, không kiểm PASS. `credit_bins()` hiện làm:

```
applicable = set(counts) ∩ scope
new_observed = applicable − observed_before
eligible = applicable − validated_before  nếu passed, ngược lại rỗng
new_validated = eligible mà oracle.unmet(...) rỗng
observed_after = observed_before ∪ new_observed
validated_after = validated_before ∪ new_validated
```

Như vậy passed=False **không chặn observed**. Main `replay()` chỉ trả counts sau DUT_COMPLETED và coverage metadata khớp; DUT chưa completed thì trả counts rỗng. Sau đó Spike mismatch hoặc oracle FAIL vẫn có thể giữ counts/observed. Riêng `r7/tools/audit_run.py` đọc DB bất kể DUT success nên raw audit có thể chứa thêm hit từ failed run. Không đồng nhất hai collector.

R7 observed1664 được kế thừa từ scoped Stage-F native observed.dat, qua baseline reconstruction R3/R6 rồi trừ scope exclusions; không được xây lại từ union chỉ PASS_SCOPED audit. E0 tái dựng observed812 là union audit hits của arch-test/riscv-dv corpus được chọn **trước** bước lọc run blockers; validated621 mới qua per-bin oracle và giới hạn ledger R7. Các baseline là các tập recorded có provenance, không phải chứng nhận self-check cho mọi hit.

Không cộng số counter hoặc số hit qua testcase thành số bin; observed numerator là unique bin IDs trong denominator1935. Snapshot thiếu bin baseline không phải cumulative regression: campaign lấy set union, không thay baseline bằng snapshot cuối.

### Đối chiếu verification plan, không áp luật Spike cho mọi coverpoint

Nguồn `r7/index/index_2.json:documents` và `evidence/r6/inputs/`:

- COV-085: custom0 cần retire/decode như fence.t, không Illegal Instruction; field pattern phải thật sự được lấy từ raw instruction hợp lệ.
- COV-086/TP-044: drain/flush/completion phải có tín hiệu tương ứng và timing/setup đúng; không suy chỉ từ opcode retire.
- COV-087/TP-045: CSR readback self-check và trigger/timing monitor; pad low32 zero-extend, ceil high bits0, running-max/trigger theo project. Không yêu cầu Spike có implementation riêng cho từng coverpoint; timing-dependent ceil không exact-compare như giá trị ISA ổn định.
- COV-004: issue/retire/branch/mispredict cần đúng event signals. Không đòi Spike mô hình predictor; không giả flush là mispredict.
- COV-050/054: address/access/retire-or-trap và outcome phải hợp scenario áp dụng. Hitting một địa chỉ matrix không chứng minh peripheral thật tồn tại hay hoàn thành toàn feature testplan.

Các tài liệu gốc mô tả VtCPU WB; native DUT là CVA6 PULP WT. Crosswalk hiện có0 verified equivalence. Phải kiểm predicate/config áp dụng, không copy nguyên mọi closure claim của tài liệu sang DUT. Không đổi denominator hoặc sampler trong audit này.

**Đề xuất chính sách cần duyệt:** giữ raw hit diagnostic; chỉ admit functional observed từ testcase có loại PASS/self-check được định nghĩa, đúng sampling window/trigger và không có lỗi bất ngờ liên quan. Expected traps/custom behavior/known-issue tests phải có contract riêng. Mismatch do Spike không mô hình custom CSR không tự loại mọi functional hit, nhưng cũng không tự được bỏ qua. Unknown/unexpected mismatch để quarantine đến khi phân loại; validated tiếp tục theo quy tắc cũ.

### Kiểm chứng audit hiện hữu, không thay baseline

Đọc829 audit summaries: union raw1668;643 run qua PASS_SCOPED hỗ trợ union1604; có60/1664 recorded observed không có supporter PASS_SCOPED trong tập audit này. Điều đó **không chứng minh cả60 invalid về functional coverage**, vì có thể cần self-check contract thay cho Spike; cũng chưa chứng minh cả60 có self-check PASS hợp lệ. Tập diagnostic không có class FAIL hỗ trợ1546 bin, nhưng PARTIAL/UNAVAILABLE vẫn có thể tồn tại và đây không phải policy admission mới. Không thay observed1664 bằng1604 hoặc1546.

Bốn ID ngoài observed R7 chỉ có raw audit hits từ các run bị DUT_NOT_COMPLETED/COMMIT_FLOW_MISMATCH/DEVIATION_REVIEW: LR_R_denied, LR cause4, LR cause5, LR_Ronly_allow. Chúng còn trong271 hole và không được cộng thành closure thành công.

## 3.125 observed-but-unvalidated: đã hit, thiếu gì?

Đã có bảng riêng `observed_unvalidated_125.json` cho từng ID với run supporters, blocker/class status, boot-window và ledger reasons. Có65 bin có hit trong ít nhất một PASS_SCOPED run,60 chỉ có hit ở void runs trong audit đã đọc.95/125 cần MICROARCH hoặc SAMPLER_ONLY theo validated contract cũ; đây là lý do chưa validated, **không phải lý do chưa hit**.

85 PENDING audit là một subset của125. Phân rã reason của85 theo ledger:41 MICROARCH;36 ONLY_IN_VOID_RUNS;5 MICROARCH+OUTSIDE_COMPARE_WINDOW;2 OUTSIDE_COMPARE_WINDOW;1 MIP_READ+OUTSIDE_COMPARE_WINDOW.40 còn lại không phải credit cũ được giữ pending; dùng từng row audit để phân loại, không gán mặc định cùng reason. Các tập reason và “95 no-reference” có chồng lấp.

| Group đã observed, chưa validated | Số bin |
|---|---:|
| cg_csr | 19 |
| cg_exception | 4 |
| cg_f_ext_conv | 4 |
| cg_fence | 1 |
| cg_fence_t | 1 |
| cg_fp_ctrl | 10 |
| cg_interrupt | 9 |
| cg_memory_map | 17 |
| cg_perf | 22 |
| cg_pmp | 3 |
| cg_reset_boot | 4 |
| cg_superscalar | 9 |
| cg_sv39 | 21 |
| cg_trap_context | 1 |

## 4. Tất cả campaign GPT-only hiện có từ E0

Đã tìm config trong runs/, r7/runs/ và r7/bench/runs/; xác định đúng2 campaign gpt. Không tính archive/review copies thành campaign, không gán các arm Claude/directed/UCB cho GPT.

| Seed | Start O/V | Final O/V | Gain O/V | Testcase | Round | GPT invocations | Total s | Agent s | Stop |
|---:|---|---|---|---:|---:|---:|---:|---:|---|
| 101 | 812/621 | 840/637 | +28/+16 | 1 | 1 | 1 | 22.474 | 19.125 | ATTEMPT_BUDGET |
| 102 | 812/621 | 859/669 | +47/+48 | 12 | 3 | 3 | 89.601 | 54.052 | ATTEMPT_BUDGET |

Seed101 source: `runs/gpt-codex-smoke-20261110-063828/`; seed102: `runs/gpt-agent-pilot-E0-s102-20261110-090357/`. Cả hai config model=null/CLI default, effort medium; không tự nhận model được đề xuất trong báo cáo trước là model thực tế. Mọi testcase là DRVFuzz do GPT orchestration; không phải GPT viết instruction.

### Seed102: vì sao +47 observed nhưng +48 validated?

| Phần tập delta | Số bin |
|---|---:|
| ΔO ∩ ΔV | 21 |
| ΔV − ΔO, tất cả đã có trong O_E0 | 27 |
| ΔO − ΔV | 26 |

47=21+26;48=21+27. Với mỗi testcase, code trừ observed_before và validated_before riêng. Một bin cũ đã hit nhưng chưa đủ validation có thể thêm validated mà không thêm observed. Không có phép cộng counter sai hoặc yêu cầu ΔV luôn ≤ΔO. Danh sách exact IDs nằm campaigns.json:decomposition.

| Seed102 round | Profile | Executed | ΔO | ΔV | Planning s |
|---:|---|---:|---:|---:|---:|
| 1 | GENERAL | 4 | 40 | 27 | 17.313 |
| 2 | FP_CONVERSIONS | 4 | 1 | 19 | 17.434 |
| 3 | GENERAL | 4 | 6 | 2 | 19.305 |

### Kiểm tra bằng chứng replay và PASS của GPT

Đã parse native coverage của13 attempts, kiểm universe/key mapping với frozen scope, counts/hit sets so native_bins.json; tái tính oracle từ RVFI/Spike/commit logs lưu sẵn (kể cả gzip), tái tính gate theo evidence, chạy lại **hàm tính credit thuần offline** rồi đối chiếu delta/cumulative/events/summary. ELF hashes đối chiếu replay_inputs và attempt. Không thực thi lại binary hoặc khẳng định tái đo process exit code: completion/exit basis dựa historical gate và stored trace/log.

Cả13 attempts ghi PASS_SCOPED, failed_attempts=0. Nhưng seed102 có CSR_STATE FAIL ở12/12 attempts, FPR_RESULT FAIL4, FFLAGS FAIL2, GPR_RESULT FAIL1, STORE_MEM FAIL1, TRAP_TVAL FAIL5; ngoài ra có PARTIAL/UNAVAILABLE. Seed101 có CSR_STATE FAIL và FFLAGS PARTIAL. Class failures có thể do known/config/reference/model limitation hoặc DUT; audit này không tự adjudicate root cause. Bởi vậy không gọi “mọi testcase/mọi checker đều PASS”, và chưa gán toàn bộ raw observed gain thành functional-plan-admitted gain. Từng attempt giữ class status và evidence để review.

### Unique union, không cộng trùng và không gán nhầm E0→R7

| Phép so set | Observed | Validated |
|---|---:|---:|
| Giao gains seed101 và102 | 26 | 16 |
| Unique union gains từ cùng E0 | 49 | 48 |
| E0 ∪ union gains, tổng hypothetical offline | 861 | 669 |
| Union gains ngoài tập R7 cùng metric | 0 | 3 |

Naive +28+47=75 overcount26; +16+48=64 overcount16.16 validated của seed101 là subset48 của seed102. Hai campaign đều reset từ E0, không phải seed102 tiếp tục sau seed101. Hypothetical union không là campaign mới hoặc checkpoint update.

Ba validated IDs ngoài V_R7: store_cause6_misaligned, FCVT_S_WU_x_min_in_range, FCVT_S_WU_x_zero. Chúng đã observed trong R7, không đóng generation holes. Không tự promote chúng.

E0→R7 có recorded observed +852 và validated +918, đến từ lịch sử arch/regression/directed/FusionDV cũ cùng quy trình audit/credit. Nó không phải kết quả hai GPT campaign. Nguồn E0 tự loại FusionDV-written directed programs trong corpus arch/riscv-dv đã chọn; nguồn R7 gồm nhiều lớp lịch sử/provenance. Các backend-only, Claude-only hoặc directed results chỉ là evidence tái sử dụng, không được đổi nhãn GPT.

Seed102 Planning54.052/89.601≈60.33%; seed101≈85.10%. Hai samples chưa đủ kết luận hiệu quả/overhead tổng quát. Cũng chưa có GPT observed gain ngoài R7 để coi là tiến triển tới1742.

## 5.271 generation holes: điều kiện, khả năng và những phần còn thiếu

Tập này là scope−O_R7, không phải scope−V_R7. Bảng unobserved_271.tsv/JSON có exact ID, source/hash, sampler declaration/functions/calls, known issues, historical targets/hits, current routes và phương pháp triển khai. Chuyển classification chính sang generation/scenario; giữ validated-gap cũ ở trường phụ để không nhầm thiếu oracle với thiếu HIT.

| Group | Chưa observed |
|---|---:|
| cg_atomic | 9 |
| cg_atomic_permission | 1 |
| cg_compressed | 3 |
| cg_csr | 2 |
| cg_d_ext_conv | 11 |
| cg_exception | 8 |
| cg_extra_isa | 2 |
| cg_f_ext_conv | 6 |
| cg_fence_t | 68 |
| cg_interrupt | 6 |
| cg_memory_map | 134 |
| cg_pmp | 8 |
| cg_privilege | 5 |
| cg_sv39 | 1 |
| cg_trap_context | 1 |
| cg_trap_vector | 6 |

| Rào cản generation/qualification cần xem xét | Số bin |
|---|---:|
| SOURCE_SCENARIO_OR_ENVIRONMENT_NOT_YET_ESTABLISHED | 22 |
| KNOWN_ISSUE_EXPECTATION_OR_SAMPLER_MODE_BARRIER | 15 |
| EXACT_ENCODING_AND_TRAP_SAMPLING_REVIEW | 1 |
| SAMPLER_PREDICATE_OR_NATIVE_SEMANTICS_REVIEW | 10 |
| FP_OPERAND_ROUNDING_AND_REPRESENTABILITY_CONSTRAINT | 10 |
| CUSTOM_CSR_PATTERN_STIMULUS_MISSING | 36 |
| FENCE_T_DECODE_SEQUENCE_OR_TRIGGER_MISSING | 32 |
| IRQ_SOURCE_PRIVILEGE_OR_TRAP_SEQUENCE_MISSING | 11 |
| ADDRESS_ACCESS_SCENARIO_AND_DUT_MAP_REVIEW | 134 |

### Diễn giải271 theo khả năng DUT/testbench

- **Custom fence.t68:**36 chỉ cần CSR stimulus (35 pad-pattern bins và một ceil-high read bin);32 còn lại cần custom0 retire, field patterns, padding/activity/effect/trigger scenarios. RTL có custom CSR0x7C3/0x7C4 và field-blind FENCE_T; DRVFuzz/Cascade hiện không cung cấp contract này. Existing observed chỉ có MTIP_edge, không đại diện phần còn lại. TP-045 self-check phù hợp CSR patterns; effect/timing phải checker riêng theo plan. Spike không hỗ trợ custom behavior không làm counter không hit.
- **Memory-map134:**63 boundary-access cross,54 window-boundary-access cross,8 boundary-address,4 special-region,3 region-window,1 bus-error,1 outcome. Cần effective address/size/access type, translation mode, retire/trap record đúng. Matrix vs DUT map khác, không giả device tồn tại. Ưu tiên R/W với expected outcome kiểm được; PMP-denied trap là phương án kiểm access request chỉ khi scenario/plan cho phép, không thay cho kiểm peripheral side effects. Debug, bus-error, MMIO completion và fetch ngoài RAM có rủi ro/harness cost cao hơn.
- **FP17:**11 D và6 S chưa hit.7 S↔D boundary cross có sampler mask không emit; các extrema còn lại cần xét representability/rm/NV, không đơn giản thiếu random samples. DRVFuzz FP/Cascade chỉ exploration, không exact operand targeting; directed/SMT phù hợp kiểm predicate. Không tiếp tục nhắm các FP bin đã observed chỉ vì chưa validated nếu mục tiêu là generation gain.
- **IRQ/trap:**6 interrupt+6 trap-vector. MEIP source injection hiện thiếu support phù hợp; source writable/delegation/vector alignment cần check riêng. Một Direct×BASE+4cause cross có mâu thuẫn classifier, không lấy absence of route làm proof unreachable. Legacy IRQ tests chủ yếu đã phủ software sources; reuse setup/handler, không coi nó đã tạo được MEIP.
- **PMP8, exception8, privilege5, atomic-permission1, Sv39noncanonical1:** fault combinations cần simultaneously true preconditions, correct priority and observation; known LR/MPRV/noncanonical deviations cản testcase admission hoặc expected predicate. Bốn raw failed-run hits đã nói ở trên không là coverage hợp lệ. Constraint solver có thể tìm address/PTE/config, nhưng replay phải xác nhận expected trap và test PASS.
- **Atomic9:** region semantics MMIO/CC/BootROM và AMO/LRSC; DRVFuzz/Cascade current port thiếu A workflow này, PyFlow AMO/architectural templates chỉ là cơ hội sau integration. Một access-fault đúng không tự chứng minh device hỗ trợ atomic operation.
- **Compressed3:** C.EBREAK exact encoding/trap cần target sampling và expected trap handler;2 C.NOP min/max có ignore/classifier conflict. Có6 historical requested C.EBREAK tests nhưng chưa có audited raw hit; source-level feasibility cao hơn registry gap, vẫn chưa execution proof.
- **CSR2, extraISA2, trap-contextPC1:** WARL_noop illegal/MPP2, ZEXT.H decode và TVAL-PC classifier/known issue cần source reasoning. Không xếp vào nhóm dễ đóng bằng tăng quota.

Các row có historical_requested_tests và audit_runs; planned/requested khác actual hit. Trong tập271 chỉ4 ID có raw audit hit, đều failed/void nên vẫn giữ chưa observed theo frozen baseline. Không gán “NO_REFERENCE” làm primary HIT blocker cho bất kỳ row nào.

## 6.30 targets ưu tiên có điều kiện

20 target đầu là software CSR patterns/readback, không cần thực thi fence.t hoặc điều khiển external IRQ. Chúng có exact predicate và implementation storage rõ, nên là hypothese chi phí thấp nhất **sau khi duyệt TP-045 self-check admission**.10 target sau là boundary R/W requests, cần chốt outcome semantics/map và scenario admission. Không tuyên bố một xác suất thành công số học hoặc30 gain chắc chắn.

| # | Exact target | Cách tạo và kiểm |
|---:|---|---|
| 1 | `cg_fence_t.cp_pad_pattern.pattern_0x00000000` | CSR0x7C3 write/read0; walk_code0 |
| 2 | `cg_fence_t.cp_pad_pattern.pattern_0x00000001` | CSR0x7C3 write/read1; walk_code2, cùng value còn hit walking[0] |
| 3 | `cg_fence_t.cp_pad_pattern.pattern_0xFFFFFFFF` | CSR0x7C3 write/read0xffffffff; walk_code1 |
| 4 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[0]` | CSR0x7C3 write/read low32=1<<0; walk_code=2; expected readback zero-extended |
| 5 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[1]` | CSR0x7C3 write/read low32=1<<1; walk_code=3; expected readback zero-extended |
| 6 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[2]` | CSR0x7C3 write/read low32=1<<2; walk_code=4; expected readback zero-extended |
| 7 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[3]` | CSR0x7C3 write/read low32=1<<3; walk_code=5; expected readback zero-extended |
| 8 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[4]` | CSR0x7C3 write/read low32=1<<4; walk_code=6; expected readback zero-extended |
| 9 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[5]` | CSR0x7C3 write/read low32=1<<5; walk_code=7; expected readback zero-extended |
| 10 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[6]` | CSR0x7C3 write/read low32=1<<6; walk_code=8; expected readback zero-extended |
| 11 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[7]` | CSR0x7C3 write/read low32=1<<7; walk_code=9; expected readback zero-extended |
| 12 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[8]` | CSR0x7C3 write/read low32=1<<8; walk_code=10; expected readback zero-extended |
| 13 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[9]` | CSR0x7C3 write/read low32=1<<9; walk_code=11; expected readback zero-extended |
| 14 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[10]` | CSR0x7C3 write/read low32=1<<10; walk_code=12; expected readback zero-extended |
| 15 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[11]` | CSR0x7C3 write/read low32=1<<11; walk_code=13; expected readback zero-extended |
| 16 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[12]` | CSR0x7C3 write/read low32=1<<12; walk_code=14; expected readback zero-extended |
| 17 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[13]` | CSR0x7C3 write/read low32=1<<13; walk_code=15; expected readback zero-extended |
| 18 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[14]` | CSR0x7C3 write/read low32=1<<14; walk_code=16; expected readback zero-extended |
| 19 | `cg_fence_t.cp_pad_pattern.walking_1_each_of_32_bits[15]` | CSR0x7C3 write/read low32=1<<15; walk_code=17; expected readback zero-extended |
| 20 | `cg_fence_t.cp_ceil_high_zero.bits63_33_all_zero` | CSR0x7C4 legal read; check high31bits=0, không exact-compare timing-dependent low32 |
| 21 | `cg_memory_map.cross_boundary_access.CC_start_x_R` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 22 | `cg_memory_map.cross_boundary_access.CC_start_x_W` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 23 | `cg_memory_map.cross_boundary_access.UART_start_x_R` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 24 | `cg_memory_map.cross_boundary_access.UART_start_x_W` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 25 | `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_R` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 26 | `cg_memory_map.cross_window_boundary_access.clock_0x00100000_x_start_base_x_W` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 27 | `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_R` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 28 | `cg_memory_map.cross_window_boundary_access.peripheral_0x00001000_x_start_base_x_W` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 29 | `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_R` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |
| 30 | `cg_memory_map.cross_window_boundary_access.reset_0x00110000_x_start_base_x_W` | MMU off; byte R/W đúng boundary; expected completion/trap + cause/EPC; PMP-denied option cần plan admission, không giả device tồn tại |

Nguồn chính cho20 CSR: `fence_t_cov.sv:145–149`, `cva6_cov_pkg.sv:815–822`, `csr_regfile.sv:801–802,1588–1589`, COV-087/TP-045. walking[0..31] nhận code2..33; value1 cố ý overlap pattern_0x00000001 và walking[0], vẫn là2 bin IDs khác nhau trong denominator cố định, không phải2 testcase.

Nguồn10 boundary: memory_map_cov.access/do_rec và map REG_BASE/REG_SIZE; source row JSON ghi lines. CC/UART/window trong sampler khác actual DUT devices; cần xác nhận interpretation “request + expected fault” được chấp nhận. Nếu testplan đòi allowed device transaction thì PMP-denied không đủ và target đó không được tính qualified, phải chuyển sang target khác.

Các methods là proposal, **không phải backend đã tích hợp**. Agent không được tự chọn DirectedCSR/SMT/MicroTESK hoặc target BMC chưa đăng ký. Runtime/generation success chưa đo. Ước lượng engineering:1–3 ngày cho CSR generator+self-check+audit contract;2–5 ngày cho một reusable boundary/PMP expected-trap family, chưa tính external-device/TB work.

## 7. Roadmap từ≈86% tới>90%, không cam kết kết quả

### Cổng0: chốt testcase acceptance và baseline evidence

Giữ nguyên1664/1539 lịch sử. Lập sidecar `observed_admission` có test class, expected results, completion, mismatch classification, sampler/epoch validity và evidence IDs. Review60 bin chưa có PASS_SCOPED witness để tìm self-check hợp lệ thay vì mặc định loại hoặc mặc định chấp nhận. Target arithmetic +78 đúng với recorded baseline1664; nếu qualified baseline khác thì phải báo phần chưa xác minh, không âm thầm lấy1664 làm certified numerator. Đây không phải nới validated.

### Cổng1: nhóm CSR nhỏ, rồi mở rộng

PoC5 values 0,1,2,0x80000000,0xffffffff trên fence_t_pad có thể nhắm6 distinct IDs vì1 overlap hai bins. Readback zero-extend low32, legal CSR commit, no unexpected trap, PASS/fail handler/tohost và sample linkage phải được kiểm chứng. Không chạy fence.t nên tránh pad lớn gây chờ lâu. Nếu PoC đạt, mở rộng32 one-hot + constant patterns, ceil-high check: pool36 unobserved IDs. Đây là pool nguồn, chưa là36 gain.

### Cổng2: custom0 field/decode và sequence

Pool20 field-pattern bins (8 funct3,9 rd/rs1/rs2 classes, all0/all1, ≥16 unique patterns), rồi opcode/pad/activity/effect/trigger groups. Tổng nhóm fence.t hiện còn68, nên riêng fence.t dù đạt hết vẫn thiếu10 để+78. Many bins có thể hit trong cùng testcase, nhưng đếm unique IDs, không cộng lại gain giữa các test. Required effect/timing phải quan sát đúng tín hiệu; opcode retire không thay drain/flush proof.

### Cổng3: ít nhất10 target ngoài fence.t và pool dự phòng

10 boundary requests ở bảng là candidates để đủ pool68+10=78 về số lượng; không phải phép chứng minh đạt1742. Các middle/end R/W còn lại tạo pool dự phòng nếu semantics chấp nhận expected fault và source có sample record đúng. Nếu map/device behavior không phù hợp, dừng target đó, không sửa sampler hoặc giả device response; chuyển nhóm constraint-directed/trap/atomic sau khi có protocol/backend phù hợp. No-route khác với unreachable.

Giữ các tầng confidence: SOURCE_FEASIBLE → TEST_GENERATED → TEST_PASS → SAMPLE_VALID → QUALIFIED_OBSERVED; một target chỉ đạt tầng đầu chưa được forecast như gain chắc chắn. Không dựa việc review125 validated-gap để tuyên bố đã đóng78 generation holes.

### SMT/formal chỉ cho predicate khó

Pattern CSR rõ ràng chỉ cần deterministic constrained enumeration, không cần solver. SMT phù hợp PMP range/perms+alignment, page-table/fault combinations, FP representability/rm. Targeted RTL cover phù hợp decoder/PMP/cast/controller slice; SAT witness chỉ là đầu vào cho test PASS và sampling. UNSAT trong mô hình/depth không là whole-core unreachable. Không port BMCFuzz trước PoC/resource evidence; không whole-core formal trên máy8GB. Mọi testcase future một job/two cores, bound time/memory rõ, không inference tự động vô hạn.

## 8. Điều chỉnh Agent-only và saturation — đề xuất, chưa sửa production

### Hiện trạng xác minh từ mã và seed102

- SYSTEM đang yêu cầu maximize **newly validated**. build_context tạo holes bằng scope−validated và route loại bin thiếu reference; đây không phù hợp mục tiêu generation observed mới nếu giữ nguyên.
- backend_stats gửi cả observed gain, validated gain, tổng/mean attempt seconds và gate/error; recent rounds cũng có cả hai. Không có `qualified_observed` hoặc per-class mismatch summary đầy đủ trong packet. Agent thấy PASS_SCOPED counts nhưng không thấy toàn bộ FAIL/PARTIAL/UNAVAILABLE của từng testcase.
- Seed102 round2 nhận history round1: observed+40, validated+27; chọn FP_CONVERSIONS cho round2, chỉ +1 observed nhưng +19 validated. Round3 nhận tổng+41/+46 rồi trở lại GENERAL, +6/+2. Đây là feedback thật được nạp và profile thay đổi; không chứng minh GPT tối ưu hóa tốt hay tạo closure ngoài R7.
- GPT-only không có statistical saturation detector. STOP/no_backend là model decision, wall/attempt/call caps không phải plateau. UCB reward=(ΔV+0.2ΔO)/attempt_time và Hybrid plateau theo validated thuộc arm khác, không tự là scoring rule của GPT-only.

### Thiết kế cần duyệt

Giữ raw/recorded history để truy vết. Sau khi policy accepted, primary generation signal là:

```
ΔOq_t = qualified_sample_hits_t − Oq_before   nếu testcase được admit
R_generation(window) = sum(|ΔOq_t|) / sum(generation + replay + checks + planning cost)
```

Đây là đề xuất metric sidecar, chưa thay field observed cũ. Chi phí planning chỉ tính một lần, phân bổ theo executed batch hoặc giữ ở decision-level; retries/timeouts vẫn tiêu budget. Giữ riêng rawΔO, recordedΔO, Δvalidated, PASS class, self-check result, mismatch/oracle status. Không dùng number of validated gain như thay thế observed generation.

Hai queue đề xuất: generation=`scope−Oq` (kèm recorded-unobserved271 và admission debt riêng), validation=`recorded_observed−validated`. Required oracle class chỉ ảnh hưởng validation queue; khả năng tạo HIT cần capability/scenario và testcase acceptance riêng. Không cho missing independent per-bin Spike chặn microarchitectural generation khi testplan đã có checker/self-check phù hợp.

Detector dùng windows theo actual cost và tối thiểu mẫu, comparison với hiệu suất trước/cấu hình tương đồng, confidence/persistence và cooldown. Không dùng coverage80/90% làm điều kiện chuyển;90% chỉ là goal completion. Threshold/window/min-samples phải calibrate trên development data, không gọi “tự thích nghi” khi chưa thử.

| Trạng thái phải tách | Dấu hiệu | Phản ứng |
|---|---|---|
| Generation plateau | Supported backend đã có đủ accepted attempts, qualified/raw novelty thấp kéo dài theo chi phí | Agent xem evidence và đổi knob/backend đã admit hoặc xin probe có trần |
| Generation tiến bộ, validation hạn chế | Có qualified observed mới nhưng ΔV thấp/0, ví dụ microarchitectural bin | Không kết luận generation bão hòa; giữ validation status riêng |
| Test qualification issue | Raw mới nhưng test fail/mismatch chưa adjudicate, qualified không tăng | Sửa/triage testcase; không coi raw diagnostic là closure hoặc quy lỗi generation |
| Unsupported scenario | Chưa có generator/harness binding, không có attempt có khả năng tạo setup | Engineering request, không lặp model calls để tìm backend không tồn tại |
| Infeasible/unknown target | Predicate conflict/finite proof/unknown config or sampling | Ghi phạm vi proof hoặc thiếu thông tin; không tự loại denominator |

Context cần thêm objective/protocol version, observed-hole queue, current sampling+test acceptance status, per-class mismatches, gain/time theo backend+knob family và evidence citations. STOP reasons nên tách NO_INTEGRATED_BACKEND, GENERATION_PLATEAU, QUALIFICATION_BLOCKED, TARGET_REVIEW; validator vẫn strict allowlist, không cấp quyền backend mới. Giữ max-gpt-calls/time bound và Agent-only quyết định backend; không đưa UCB/Hybrid thành trọng tâm qua thay đổi này.

## 9. Dữ liệu Agent “học” thật sự là gì?

| Nguồn | Dữ liệu có | Main GPT-only hiện nạp |
|---|---|---|
| E0/R7 checkpoint | Historical observed/validated sets | State counts, holes/route summaries; không mọi original testcase |
| Corpus/provenance/audit | ELF hashes, test→bin supporters, raw hits, classes;829 replays | Không tự truy hồi toàn corpus vào mỗi request |
| Directed/architectural result files | Target/requested bins, run/hit, một số runtime/ELF metadata | Không tự đưa toàn bộ test cũ vào main packet |
| Campaign attempts/events | Backend/knobs, executed cases, gain, runtime, gate; applied config/ELF | Tổng per backend, last4 attempts/backend, recent6 rounds của campaign hiện tại |
| Persistent legacy memory | Collector/index/history artifact; có raw-coverage semantics của phiên cũ2275-bin | Không được main orchestrator tự dùng làm cross-campaign effectiveness memory |
| Model weights | Không có fine-tune/training pipeline trong đường chạy này | Không cập nhật |

Seed102 request/context lưu history vòng trước, nên có reasoning từ feedback trong context. Seed102 không tự nạp seed101 như prior hiệu quả backend; hai run cùng bắt đầu E0 với history rỗng. Không gọi quá trình này model training. `cva6_wt_planner.py` cũ có dataset retrieval/exact-target/DirectedFP contract khác, không đồng nhất với main GPT-only.

Persistent store đề xuất sau: version theo DUT/Spike/sampler/denominator/acceptance/validator/registry; target→actual samples→test PASS→qualified gain, raw/validated giữ riêng; runtime cost/knobs và source hashes; các prior obsolete hoặc khác model không tự trộn vào evaluation. Chưa triển khai.

## 10. Bước nhỏ đầu tiên xin duyệt

Đề xuất **triển khai offline sidecar qualification/admission + contract TP-045 cho fence_t_pad**, chưa sửa số liệu cũ:

1. Schema phân loại RAW_HIT / RECORDED_OBSERVED / PLAN_ADMITTED_OBSERVED / VALIDATED; mỗi testcase có expected checks, completion, mismatch reason, sampling epoch và evidence IDs. Unknown không được tự pass.
2. Áp dụng vào13 GPT attempts và125 observed-unvalidated để thấy admission debt; dùng fixture expected-mismatch/failed-self-check để kiểm negative cases. Không đòi Spike làm oracle mỗi microarchitectural coverpoint, không nới validated.
3. Chuẩn bị specification cho test5 patterns ở Cổng1, expected readback và6 target IDs, sampling-trace audit và negative self-check mutation. **Chưa compile/replay/chạy case** trong bước offline này.
4. Sau review protocol/tool mới xin phép đúng một DUT-only/self-check PoC có timeout/resource bound; không tự gọi nó qualified functional gain trước kết quả và acceptance. Không tự đưa DirectedCSR vào schema Agent.

Không đề xuất chạy thêm GPT E0 pilot ngay lúc này vì hai campaign cũ chưa mở thêm observed bin nào ngoài R7 và objective/routing hiện vẫn ưu tiên validated. Chốt metric/admission và một generator contract cụ thể tạo nhiều value hơn tăng call quota.

## 11. Kiểm thử và bảo toàn

Chỉ thêm script/test/report trong `r7/review/observed_metric_audit_20261111/` và báo cáo mới. Không sửa CLAUDE.md, production logic, DUT/Spike, sampler, checkpoint, oracle table hoặc kết quả cũ. Báo cáo validated cũ được giữ như tài liệu của mục tiêu cũ; trần validated không được áp sang observed.

**12 tests offline PASS**: ΔV có thể lớn hơnΔO; passed=False vẫn thêm recorded observed theo code cũ; validate bin đã observed; exact271/125 sets; classification không dùng missing oracle làm HIT blocker; seed102 decomposition; union/attribution; PASS_SCOPED khác blanket checker PASS;13 archived attempts recomputed;30 priority targets unique/unobserved; raw audit diagnostics không sửa baseline. Tái tính oracle/credit chỉ đọc trace/count, không gọi simulator.

`check_r7_offline.py` PASS: R6 2020/1664/1623, R7 audited1539, DUT/Spike pins match, protected_changed=[]. `input_sha256.json` và protected-before/final-integrity ghi input hashes. Bản script trước thay đổi của chính công cụ mới lưu `.v0.bak`; output trung gian riêng, không overwrite input. Không có production change để rollback.

Trạng thái cuối: báo cáo findings và proposal để người dùng duyệt; chưa triển khai acceptance policy, sửa Agent objective/routing, saturation detector, formal hoặc testcase mới.
