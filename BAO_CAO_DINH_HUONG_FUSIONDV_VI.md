# Rà soát kiến trúc và định hướng nghiên cứu FusionDV (bản R7 local)

Ngày 08/11/2026. Thư mục `~/fusiondv-r7-wip`.

**Phạm vi.** Chỉ phân tích và đề xuất. Tôi không sửa code, không chạy campaign hay benchmark, không đổi checkpoint, coverage scope hay baseline. Các con số hiện hành vẫn giữ nguyên: R6 là 2020/1664/1623, R7 là 1935/1664/1539.

**Cách làm**
- Năm audit code độc lập (DRVFuzz, Cascade, BMC, DirectedFP + đường đi của Agent, điều phối + lịch sử), đọc trực tiếp source upstream, adapter FusionDV và artifact của các run.
- Hai lượt tra cứu tài liệu.
- Hai lượt kiểm chứng đối kháng:
  - 50 claim về code: 41 xác nhận, 9 hiệu chỉnh, 0 bác bỏ. Các hiệu chỉnh đã đưa vào báo cáo.
  - 55 trích dẫn: 45 xác nhận, 10 hiệu chỉnh.
- Mỗi kết luận đều kèm `file:dòng` hoặc đường dẫn artifact. Những điểm chỉ là suy luận được ghi rõ là **(suy luận)**.

**Giới hạn.** File `tools/cva6_campaign_wt.py` hiện tại (sha `b1fa5c77`) không trùng byte với các bản đã chạy:

| Run | Hash |
|---|---|
| scope_r7 | `4bd9af36` |
| fair_r7 | `8a7c3a00` |
| fair_stimulus | `aefcd9cc` |

Sau khi chạy chỉ có thay đổi sửa resume. Vì vậy các kết luận hành vi dựa trên code hiện tại và được đối chiếu với artifact; chúng không dựa trên việc chạy lại. Hash từng run nằm trong `r7/runs/*/campaign_config.json` (`source_sha256`).

---

## 0. Kết luận chính

1. **Lo ngại của bạn là đúng.**
   - Ở chế độ đang dùng cho mọi run R6/R7 (`--wt-evidence`), FusionDV chỉ tạo binding thực thi cho DirectedFP và BMC (`cva6_campaign_wt.py:303-328`).
   - DRVFuzz và Cascade không bao giờ được thực thi ở chế độ này; Agent chỉ thấy chúng dưới dạng văn bản mô tả.
   - BMC cũng không có target mở nào bind được.
   - Kết quả: cả 108/108 slot target trong 36 `selector_context.json` của scope_r7, fair_r7 và fair_stimulus đều là DirectedFP.
2. **Claude chưa từng điều phối DRVFuzz, Cascade hay BMC trong bất kỳ run nào được ghi lại.**
   - Mọi vòng DRVFuzz, Cascade và STATE (R2–R5) do Qwen3:4B (windows-ollama) hoặc bộ xếp hạng deterministic chọn, và chỉ chọn `action_id`.
   - Ở R5, lựa chọn của Qwen trùng hoàn toàn với ranker: SEQ, DATA, SEQ, DATA.
3. **Kết quả "Claude +4 bin" là LLM-directed stimulus đi qua template riêng của FusionDV (DirectedFP), không phải bằng chứng của intelligent backend selection.**
   - DirectedFP là một phương pháp thứ tư. Nó không gọi code hay thuật toán nào của ba backend.
   - Nhánh deterministic là negative control (1 case, operand `0x1` hoặc `1.0`, RNE), không phải baseline cạnh tranh.
4. **"BMC" trong FusionDV không phải BMCFuzz.**
   - Đó là 7 harness proxy do FusionDV tự viết, chạy `yosys-smtbmc -t 2` trên các module CVA6 tách rời.
   - BMCFuzz upstream chưa từng chạy trên CVA6. Adapter của nó chỉ nhận rocket/boom/nutshell, và trên máy này BMCFuzz không chạy được.
5. **Adapter chỉ dùng một phần rất nhỏ tham số thật của backend, và Agent không điều chỉnh tham số nào.**
   - DRVFuzz: chỉ gọi `generate` một testcase/vòng; không có seed, không dùng vòng diff hay transition-guided.
   - Cascade: chỉ có seed, tính bằng hash; `nmax_bbs=8`, `memsize=65536`, không có privilege.
6. **Đóng góp coverage của ba backend rất nhỏ.**
   - Trong 1539 bin đã chứng minh, chỉ 8 bin đến từ công cụ upstream (Cascade 7, DRVFuzz 1).
   - 1 bin từ BMC proxy và 2 bin từ DirectedFP (template cố định +1.5).
   - Khoảng 1527 bin còn lại đến từ test truyền thống/directed, cộng 1 bin promote thủ công.
   - Các ELF riscv-dv (constrained-random) đóng góp 0 bin validated.
7. **Chưa có thí nghiệm công bằng nào** so sánh single-backend, scheduling theo luật cố định, AI-selected và constrained-random trên cùng checkpoint WT với oracle per-bin.
8. **Tài liệu.**
   - Lựa chọn chiến lược thích nghi bằng RL/bandit đã được nghiên cứu nhiều, nhưng bên trong một fuzzer: chọn seed, mutator hoặc test (MABFuzz, RLFuzz, ReFuzz, PSOFuzz).
   - Lai fuzz–formal trên CPU dùng luật chuyển đổi viết tay (HyPFuzz, BMCFuzz).
   - Phần mềm đã có meta-fuzzer chọn giữa nhiều fuzzer (autofz, CAROL, Legion, Cupid).
   - **Trong phạm vi tìm được**, chưa thấy công trình nào dùng LLM agent chọn giữa nhiều backend CPU fuzzing và formal. Đây là khoảng trống có thể khai thác, nhưng chưa đủ cơ sở để tuyên bố tính mới.
   - Ngược lại, Hướng B (LLM tự sinh test) đã có kết quả mạnh trên chính CVA6: ChipFuzzer 2026 vượt Cascade và BMCFuzz.

**Tôi cũng phải nhận phần trách nhiệm của mình.**
- Việc mở rộng DirectedFP để nhận `stimulus_plan` của Agent do tôi làm ở phiên trước, khi thực hiện yêu cầu "stimulus của Agent phải thực sự vào ELF".
- Tôi đã chọn con đường viết template riêng thay vì truyền tham số vào backend, và không nói rõ hệ quả này trong `BAO_CAO_R7_VI.md` và `BAO_CAO_R7_SCOPE_VI.md`.
- Hai chỗ cần đính chính trong báo cáo và tin nhắn trước:
  - Câu "nhánh deterministic cùng checkpoint và ngân sách" đúng về cấu hình, nhưng nhánh đó không có cùng quyền điều khiển stimulus. Câu "cả 6 vòng chạy PASS" là sai: gate là WITHHELD `[TARGET_NOT_HIT]`.
  - +4 phải được gán cho DirectedFP (LLM-directed), không phải cho việc Claude điều phối.

---

## 1. Kiến trúc FusionDV hiện tại thực sự hoạt động thế nào

### 1.1 Luồng dữ liệu R7

`run_fresh_r7.sh` luôn chạy với `--post-r7 --wt-evidence ... --plateau 0`.

| Bước | Hàm (file:dòng) | Ghi chú |
|---|---|---|
| Coverage DB / checkpoint | `checkpoint()` `cva6_campaign_wt.py:79`; `baseline_r6()` / `baseline_r7()` `cva6_hole_analysis.py:142/177` | `.dat` native, `configs/wt_r7_checkpoint.json`, `wt_scope_r7.json` |
| Hole inventory | `inventory()`, `candidates()`, `backend_opcodes()` `cva6_hole_analysis.py:308/388/89` | Đóng băng ở 399 hole của R3. 85 bin pending không nằm trong index |
| Evidence index | `cva6_wt_evidence.compile_index` (offline) | `wt_evidence.json` |
| **Binding** | `plan_evidence_round()` `cva6_campaign_wt.py:303-328` | **Chỉ DirectedFP và BMC** |
| Packet | `planner.packet()` `cva6_wt_planner.py:93-125` | Tối đa 3 target, **target có binding được xếp trước** (`bound[:3]`, dòng 121-122) |
| Quyết định | `agents.select()` → `claude_code_choose()` (`claude -p --json-schema`); `planner.validate()` `:280-293` | EXECUTABLE chỉ hợp lệ khi có binding và `constraints == []` |
| Sinh ELF | `directed_fp.generate()` `cva6_wt_directed_fp.py:210-236` (hoặc `generators.generate()` cho DATA, SEQUENCE, STATE) | R6/R7 chỉ chạy DirectedFP |
| DUT + Spike | `replay()` `cva6_campaign_wt.py:387` | Verilator WT sha `62842db5…`, Spike `--pmpregions=8` |
| Gate / credit | `evaluate_round()` `:372`, `credit_bins()` `:435` | Oracle per-class, per-bin |
| Feedback | history row → packet vòng sau; `no_progress()` `:459` | Packet loại target đã thử; plateau bị tắt (`--plateau 0`) |

### 1.2 Các chế độ planner

| Chế độ | Kích hoạt | Backend thực thi được | Agent quyết định gì |
|---|---|---|---|
| Legacy A1/A2 (`plan_round`) | không có `--wt-evidence` (R2–R5) | DRVFuzz, Cascade, BMC proxy (qua preflight) | Chỉ `{action_id, reason, first_check}`, trong đó `first_check` là hằng số (`cva6_agent.py:133-138`). Target STATE do code chọn. Không có tham số, seed hay ngân sách |
| Evidence B (`plan_evidence_round`) | `--wt-evidence` (R6/R7) | DirectedFP; BMC trên lý thuyết (thực tế không bind được) | `target_id`, `status`, và với DirectedFP thêm `stimulus_plan` (operand, boxed, rm, frm, 1–8 case). Các trường còn lại chỉ được lưu hoặc kiểm hợp lệ |
| Deterministic | `--provider deterministic` | như chế độ tương ứng | Legacy: `candidates[0]`. Evidence: binding đầu tiên cộng `default_stimulus` |

### 1.3 Feedback và chi phí

- **Legacy:** priority dùng `attempts` và `validated_gain`. Một backend "stalled" sau 2 lần không có delta thì bị hoãn, nhưng chỉ khi không có `--post-r3`.
- **Evidence mode:** feedback chỉ là loại bỏ target đã thử, lịch sử 2 vòng gần nhất và lỗi validator khi retry.
- Plateau tắt trong mọi run R7.
- `fusiondv_experience_memory_v1.py` chỉ dùng trong luồng Round1G cũ, không nối vào campaign WT.
- Mô hình chi phí duy nhất là `relative_cost` tĩnh 1/1/3.
- Agent **không** được biết ngân sách wall, cycle hay số vòng còn lại, cũng không biết chi phí token. Chi phí token chỉ được ghi vào `decision_*_metrics.json`.

### 1.4 Lịch sử campaign

| Run | Chế độ | Agent | Backend có thể chọn | Validated gain |
|---|---|---|---|---|
| R2 `auto-r2` | legacy | Qwen | chỉ Cascade | **Cascade +7** (1612→1619) |
| R3 `auto-final` | legacy | Qwen | DATA, Cascade, BMC (vòng 1) | **BMC proxy +1, DRVFuzz +1** (→1621), Cascade 0 |
| R4, R5 | legacy | ranker / Qwen | DATA, Cascade | 0 (R5: hai bên chọn giống hệt nhau) |
| R6 | evidence | ranker / Qwen | DirectedFP (cố định +1.5) | +2 / +2, cùng 2 bin (→1623) |
| `r7/runs/claude_live_1` | evidence | Claude | DirectedFP | +1. Template cố định; Claude không viết stimulus |
| `fair_stimulus` (scope R6) | evidence | Claude / det | DirectedFP | +5 / 0 |
| `fair_r7` (2020) | evidence | Claude / det | DirectedFP | +4 / 0 |
| `scope_r7` (1935) | evidence | Claude / det | DirectedFP | +4 / 0 |
| Benchmark E1–E4 (bản cũ, Round1G 2275 bin) | — | none / ranker / Qwen | DATA, SEQ | 174 / 153 / 198 / 128 HIT_CANDIDATE. **Không validated, mỗi arm chỉ 1 trial, khác universe** |

### 1.5 Nguồn gốc của 1539 bin đã chứng minh

Nguồn: `r7/provenance/credit_provenance.json` và `r7/audit_result/credit_ledger.json`.

| Lớp | Số bin | Nguồn |
|---|---:|---|
| C70 truyền thống | 1147 | riscv-arch-test + directed tests. Các ELF riscv-dv credit 0 bin |
| Directed WT (wt_b…wt_f, FP, irq, traps, hpm, selfcheck, reaudit…) | ~380 | Test directed. Tác giả không được ghi lại |
| R2 Cascade | 7 | Cascade upstream, Qwen chọn. 2 bin chỉ còn giữ nhờ oracle directed R7 |
| R3 | 2 | BMC proxy 1 (FCVT_D_W_x_min_in_range), DRVFuzz 1 (FCVT_WU_D_x_min_in_range) |
| R6 | 2 | DirectedFP với binding cố định +1.5 |
| R7 promote | 1 | Oracle thủ công `promote_fcvt_s_wu_max.py` |

---

## 2. Input/output và tham số điều khiển của DRVFuzz, Cascade, BMC

### 2.1 Bảng tổng hợp mức điều khiển

| Tham số | DRVFuzz upstream | FusionDV DATA | Cascade upstream | FusionDV SEQUENCE | BMCFuzz upstream | FusionDV STATE proxy |
|---|---|---|---|---|---|---|
| Seed | **Không** (`rand::rng()`) | Không | **Có** (`randseed`) | Hash của `plan.json` + đường dẫn + tên vòng | Không (`current_nanos`) | Không (z3 deterministic) |
| Budget | `--max-runs`, `max_iterations` (chỉ diff) | 1 `generate` mỗi vòng + timeout | Gián tiếp (saturation, 2 h) | 1 chương trình mỗi vòng + timeout | Hard-code (`max_runs=3000`, depth/timeout theo CPU) | Timeout; depth cố định `-t 2` |
| Số lệnh | Gián tiếp (số lệnh mỗi extension) | Cố định theo TOML đã pin | **Có** (`max_num_instructions`) | Không truyền | Gián tiếp (`-I` là giới hạn thực thi) | Template cố định |
| Basic block / control flow | **Không** (branch/jump bị xóa, chương trình thẳng) | — | **Có** (`nmax_bbs`) | Cố định 8 (upstream ngẫu nhiên 20–99) | Không | Không |
| Phân bố opcode | Gián tiếp (tập extension, CSR toggle) | Cố định + bộ lọc `fp_conversions_only` của FusionDV | Không có tham số (hằng số trong module, trọng số ngẫu nhiên theo seed) | Không | Không (havoc theo byte) | Không |
| Operand | Gián tiếp (SDModel: bảng biên cố định, xác suất p) | SDModel `p=0.5` mặc định | Không (ngẫu nhiên) | Không | Gián tiếp (BMC chọn giá trị bộ nhớ symbolic) | Solver điền 1–2 scalar trong cửa sổ do hash chọn |
| Coverage target | Không | Không | Không | Không | Có, nhưng PointSelector tự chọn ≤250 điểm | Chỉ một khóa trong 7 target đã đăng ký |
| Formal property | Không | — | Không | — | Tự sinh assert/cover cho mỗi điểm FIRRTL | Viết tay cho từng target |
| Nhận stimulus từ ngoài | `exec --asm`, `diff-testcase` (chạy trên wrapper của DRVFuzz, không phải sinh test) | Không dùng | **Không** (chỉ nhận descriptor) | Không | Corpus/ảnh bộ nhớ (seed để mutate) | Không |

### 2.2 DRVFuzz (DATA)

**Thuật toán gốc**
- Với mỗi ISA extension: lấy mẫu ngẫu nhiên các lệnh và trộn thứ tự; xóa branch, jump và lệnh system; khởi tạo thanh ghi ngẫu nhiên (`riscv_impls_vec.rs:556-760`, `instruction.rs:28-200`).
- **SDModel** thuộc DRVFuzz, không phải của FusionDV (`data_sensitive.rs:147-283`). Nó chèn theo xác suất p:
  - giá trị biên số nguyên;
  - lớp operand FP: ±0, ±Inf, qNaN/sNaN, subnormal, Max/MinNormal;
  - rounding mode;
  - địa chỉ lệch hoặc ở biên;
  - div-by-0 và INT_MIN/−1.
- Feedback của chính DRVFuzz (`transition-guided` / `mode-guided`, ghép prefix từ seed pool) chỉ có trong `diff` / `diff-spike` (`sd_model.rs`, `transition_guidance.rs`).
- Paper: Yu et al., *DRVFuzz: Data-Sensitive RISC-V CPU Fuzzing*, USENIX Security 2026.

**Tham số thật**
- Các subcommand `exec`, `diff`, `diff-testcase`, `diff-spike`, `generate`.
- Cờ `--sdmodel`, `--sdmodel-probability`, `--max-runs`, `--concurrency`, `--transition-guided`, `--mode-guided`, cùng pool limit và window.
- TOML `[testcase_config]`: `extension_insts_count`, `extension_inst_scaling`, `mem_size`, `mem_access_offset`, dải thanh ghi, `data_sensitive_*`, `capture_fflags`, các nhóm CSR.
- **Không có seed.** Khóa `excluded_instruction_patterns` là cấu hình chết: không có source nào đọc nó.

**FusionDV truyền gì**
- `cva6_generators_v116.py:55-61` chạy đúng một lệnh: `DRVFuzz-wt-fp generate --config rv64_fusiondv_wt_fp.toml --riscv-impl cva6 --isa rv64 --run-dir <gen> [--sdmodel]`.
- `seed=None`. TOML được pin sha, nên không đổi được giữa các vòng.
- Bản R7 có thêm bản vá FusionDV `random_config.fp_conversions_only`, chỉ giữ lại 16 lệnh fcvt int↔F/D, và bỏ sót fcvt.d.s/fcvt.s.d.
- Bản port CVA6 là một git worktree có chỉnh sửa chưa commit ở `src/impls/cva6/config.rs`, cắt RV64 còn I/M/F/D/C/Zicsr/Zifencei. Không xác định được ai sửa.

**Trường nào của Claude/Agent có tác dụng**
- Legacy: chỉ `action_id`. FusionDV, không phải Agent, tự đặt `data_mode=WT_FP_CONVERSIONS`.
- Danh sách `ranked_holes` không bao giờ đến DRVFuzz. Bin được credit ở R3 vòng 8 thậm chí không nằm trong danh sách hole đã đưa cho Qwen.
- Evidence mode: DATA không có binding, nên không thể thực thi.

**Ai sinh testcase:** khi DATA chạy (R2–R5), chính thuật toán random + SDModel của DRVFuzz sinh testcase, trong profile do FusionDV pin và vá. DATA chưa từng chạy ở R6/R7.

### 2.3 Cascade (SEQUENCE)

**Thuật toán gốc**
- `random.seed(randseed)`.
- Trọng số 27 lớp ISA được ngẫu nhiên hóa theo seed (`fuzzerstate.py:154-184`). Basic block được sinh lần lượt, opcode chọn đều trong lớp (`basicblock.py:31-268`, `pickinstrtype.py`).
- Operand, immediate và rounding mode đều ngẫu nhiên.
- Bước "spike resolution" (`spikeresolution.py`) điền giá trị sao cho control flow và địa chỉ hợp lệ.
- Không có coverage feedback. Code có ghi chú "FUTURE: Use coverage metrics" (`pickisainstrclass.py:61`).
- Paper: Solt, Ceesay-Seitz, Razavi, USENIX Security 2024.

**Tham số thật**
- Descriptor gồm `memsize`, `design_name`, `randseed`, `nmax_bbs`, `authorize_privileges`, và tùy chọn `max_num_instructions`, `no_dependency_bias`.
- Tỷ lệ opcode, xác suất branch và các cờ `__TOLERATE_*` là hằng số trong module, chỉ đổi được bằng cách sửa source hoặc monkeypatch.

**FusionDV truyền gì**
- `cascade_cva6_handoff_v1.py:274-281` gọi `gen_fuzzerstate_elf_expectedvals(memsize=65536, design_name='cva6', randseed=SEED, nmax_bbs=8, authorize_privileges=False)`.
- SEED đến từ `cva6_generators_v116.py:90`: `1 + sha256(str(gen_dir.resolve()) + sha(plan.json) + round_name)[:8] mod (2^31−1)`.
- Thứ duy nhất của Agent đến được Cascade là **văn bản `reason` làm nhiễu seed qua hash**: giả ngẫu nhiên, không có điều khiển ngữ nghĩa nào.
- FusionDV chỉ sửa layout tohost và block cuối.

**Sai lệch trong bản đồ năng lực**
- Với `design_name='cva6'`, Cascade upstream đặt trọng số 0 cho fcvt.d.s, fcvt.s.d và fcvt.wu.d (`pickinstrtype.py:133-148`). fsqrt.d bị loại vô điều kiện.
- `cfg.json` dùng `rv64g`, nên không có lệnh nén.
- Dù vậy, `cva6_hole_analysis.backend_opcodes()` vẫn route FCVT_D_S/S_D sang SEQUENCE, và `cva6_wt_capabilities.sequence_candidate` vẫn route `cg_compressed.*` sang Cascade. README cũng quảng cáo khả năng này.
- Spike log của cả 42 vòng Cascade không có fcvt.d.s, fcvt.s.d, fcvt.wu.d, và cũng không có lệnh nén.

**Kết quả:** 42 vòng Cascade, đều do Qwen hoặc deterministic chọn. Hợp các bin validated là đúng 7 bin, tất cả ở R2. Từ R3 trở đi: 0 bin.

### 2.4 BMC / BMCFuzz (STATE)

**BMCFuzz gốc** (Shen et al., ICCAD 2025)
- Lai hai chiều giữa fuzzer LibAFL/DiffTest và BMC.
- Snapshot trạng thái được lấy khi CSR chuyển trạng thái.
- Mỗi điểm coverage FIRRTL được instrument thành assert/cover; PointSelector chọn tối đa 250 điểm chưa phủ.
- SymbiYosys với rIC3, depth 75–90, chạy trên toàn bộ core với bộ nhớ symbolic.
- Witness được đổi thành ảnh bộ nhớ làm seed cho fuzzer. Scheduler chuyển giữa fuzz và BMC theo tốc độ tăng coverage.
- Chỉ hỗ trợ NutShell, Rocket, BOOM.

**Trên máy này**
- `src/backends/state/bmcfuzz_adapter_v110.py` từ chối mọi CPU ngoài rocket/boom/nutshell và không được campaign WT import.
- Mọi run v110 đều có trạng thái `NOT_RUN`.
- Thiếu `SimTop_toggle.sv` và `reset_toggle.vcd`. `firrtl-cover.cpp` có tồn tại nhưng chưa được chép vào thư mục Formal.
- Build fuzzer rocket-chip-bmc thất bại (`time.log`: exit 1 ở verilator).

**"BMC" FusionDV thực tế** (`cva6_state_proxy_v120.py:137-145`)
- 7 harness SV viết tay trên các module tách rời (branch_unit, pmp, fpnew_cast_multi).
- Chạy `yosys -m slang` → `yosys-smtbmc -s z3 -t 2`. Solver điền 1–2 scalar trong cửa sổ do FusionDV đặt; cửa sổ được chọn bằng `sha256(plan.json) mod 8` (`:229-234`). Giá trị đó được đưa vào template assembly viết tay.
- Với FpCastMinWord, witness đã được định sẵn: `base=INT32_MIN`, `offset=1`.
- Code tự ghi "not a CVA6 BMCFuzz port".

**Phạm vi thực tế**
- 6/7 property là auto-eligible, và target của cả 6 đều đã validated.
- Trong 396 hole mở của R7, chỉ 1 hole có property: `LR_Ronly_allow`. Nó có `auto_eligible=False` và thuộc diện BLOCKED_KNOWN_BUG. **Vậy 0 hole bind được.**
- STATE chạy 9 lần, đóng góp đúng 1 bin.
- **BMC không được trình bày như một backend BMCFuzz tổng quát.**

### 2.5 Những trường Claude xuất ra và tác dụng thật

| Trường | Legacy | Evidence | Có ảnh hưởng tới testcase? |
|---|---|---|---|
| `action_id` | chọn DATA / SEQ / STATE | — | **Có**: chỉ chọn backend |
| `reason` / `interpretation` | lưu | lưu (`decision.reason`) | Không về ngữ nghĩa. Có làm nhiễu seed Cascade và cửa sổ BMC qua hash |
| `target_id` | — | chọn binding DirectedFP/BMC | **Có** |
| `status` | — | EXECUTABLE hoặc BLOCKED_* | **Có**: chạy hay không chạy |
| `stimulus_plan` (operand, rm, frm, boxed, số case) | — | chỉ với DirectedFP | **Có**: thành ELF qua template FusionDV |
| `backend`, `oracle` | — | phải khớp chính xác | Chỉ kiểm hợp lệ |
| `constraints` | — | không có trong schema, bị ép `[]` | Không, trường chết |
| `strategy`, `stimulus`, `expected_hit`, `tradeoff`, `citations` | — | lưu hoặc kiểm | Không |

### 2.6 Khi không backend nào hỗ trợ target

**Hiện tại**
- Legacy: backend không có hole được phân loại thì là UNAVAILABLE. Nếu không còn backend nào, campaign dừng với `NO_ACTIONABLE_BACKEND`.
- Evidence mode: Agent trả về BLOCKED_* / NEEDS_*. Vòng đó được ghi `ENHANCEMENT_PLAN`, không sinh gì, ghi chú chỉ được lưu lại; không tạo ticket nào và không thay đổi backend nào. Riêng target FCVT boundary thì thay vào đó đi qua DirectedFP.

**Nên làm (suy luận)**
- Ghi một bản ghi rõ ràng `NO_BACKEND_SUPPORTS_TARGET`, kèm loại năng lực còn thiếu (generator, harness, oracle, property).
- Tổng hợp thành báo cáo capability gap.
- Không tốn thời gian DUT.
- **Không** mặc định chuyển sang để AI tự viết stimulus.

---

## 3. Vai trò thực tế của DirectedFP và ý nghĩa của +4 bin

### 3.1 Thời điểm tạo và mục đích

- DirectedFP không có trong bản pre-R6 (`~/fusiondv-cva6-integration-v110`) hay `~/fusiondv-wt-r4-work`.
- **R6** (06/11/2026, khoảng 00:08–03:11 theo mtime; sha `445cd37f`, 82 dòng):
  - 2 binding cố định FCVT.D.S/FCVT.S.D với +1.5 (số biểu diễn chính xác ở cả hai định dạng).
  - Lý do theo `BAO_CAO_R6_VI.md:21`: DRVFuzz và Cascade không có binding điều khiển operand cho bin biên.
  - Có lý do cấu trúc: bản vá DRVFuzz của FusionDV và Cascade-on-cva6 đều không thể phát ra hai opcode này.
- **R7** (06/11 08:01; sha `c1f6ceaf`, 236 dòng): thêm chế độ `agent_stimulus` cho 23 bin boundary FCVT, gồm:
  - văn bản PREDICATE viết tay;
  - schema và validator;
  - template từng case;
  - reference `cva6_fp_ref.py` tự viết bằng `Fraction`.
  
  Đây là "Yêu cầu 5: Agent quyết định stimulus" (`BAO_CAO_R7_VI.md:163`), do tôi triển khai.

### 3.2 Có dùng thuật toán của ba backend không?

**Không.**
- DirectedFP chỉ import `re`, `shutil`, `pathlib`, `cva6_fp_ref`.
- Tiến trình ngoài duy nhất là gcc, readelf và nm.
- Việc gọi `generators.elf_check(elf, generators.DATA)` (`cva6_wt_directed_fp.py:228`) chỉ để lấy địa chỉ tohost; nó không gọi DRVFuzz.

### 3.3 Claude quyết định gì, DirectedFP tự quyết định gì

| Claude quyết định | DirectedFP / FusionDV cố định |
|---|---|
| Target (1 trong 3 target của packet) | Lệnh: bị ép theo target |
| EXECUTABLE hay BLOCKED | HEADER: `norvc`, bật FS (`csrs mstatus 0x6000`), `fcsr=0` |
| 1–8 case: operand hex, boxed, rm (RNE/RTZ/RDN/RUP/RMM/DYN), frm | Từng case: ghi frm, xóa fflags, `li a7`, rồi `fmv.*` → lệnh → readback |
| | Thanh ghi cố định a7/fa5/fa4/a0/t2/t3 |
| | Kết quả mong đợi tính bằng `cva6_fp_ref`; `bne` → fail; **dừng ở case lỗi đầu tiên** |
| | tohost, linker 0x80000000, gcc `rv64imafd_zicsr` |
| | Gate DUT + Spike, `TARGET_NOT_HIT`, credit per-bin |

**Testcase cuối cùng sinh từ template assembly riêng của DirectedFP**, không từ thuật toán nào của DRVFuzz, Cascade hay BMC.

### 3.4 Ý nghĩa chính xác của +4

- **Đây là LLM-directed stimulus generation** cho một lệnh FCVT duy nhất trong template cố định, không phải backend selection.
- Tập lựa chọn mỗi vòng chỉ là {1 trong 3 target DirectedFP} × {EXECUTABLE kèm stimulus, hoặc BLOCKED}.
- Cả 4 bin **đều đã observed** tại checkpoint: observed delta = 0, chỉ có validated tăng.
- 2 trong 4 bin (FCVT_S_WU_x_min_in_range, FCVT_S_WU_x_zero) đã được DRVFuzz hit trong smoke R3 off-chain (`evidence/r3/data-fp-smoke`). Smoke đó dùng baseline khác và quy tắc run-level cũ, nên không được tính.
- FCVT_S_WU_x_zero là bin phụ: nó được hit cùng predicate `src==0` với bin min.
- **Yếu tố gây nhiễu**
  - Với các bin int→FP, văn bản PREDICATE (`cva6_wt_directed_fp.py:21-33`) nêu thẳng operand cần dùng, ví dụ `src[31:0]==0x7FFFFFFF`.
  - Trong scope_r7, các quyết định BLOCKED ở vòng 4 và 6, và lựa chọn target cùng operand ở vòng 5, đều được gợi ý trực tiếp bởi dòng `SN-FCVT-REACH` trong `dut_knowledge`, một dòng do tôi viết.

### 3.5 Nhánh deterministic có công bằng không?

| Hạng mục | Claude | Deterministic | Giống nhau? |
|---|---|---|---|
| `campaign_config` (6 vòng, 1500 s, 30000 cycle, timeout, retry) | ✓ | ✓ | Giống (chỉ khác provider và model) |
| Packet vòng 1 (`packet_sha256`) | ✓ | ✓ | Giống |
| Generator | DirectedFP | DirectedFP | Giống |
| Chọn target | bất kỳ trong 3 | luôn target đầu tiên | **Khác** |
| Được từ chối (BLOCKED) | có | không | **Khác** |
| Số case | 1–8 | đúng 1 | **Khác** |
| Operand / rm | LLM viết | `0x1` hoặc `1.0`, RNE (`cva6_wt_directed_fp.py:96-100`) | **Khác** |
| Kết quả scope_r7 | +4, 138 s, $0.68, 27 case | 0, 10.5 s, 6 case, 6/6 WITHHELD `[TARGET_NOT_HIT]` | |

- Theo PREDICATE, operand `0x1`/`1.0` **không thể** thỏa bất kỳ bin mở nào. Do đó nhánh này **chỉ là negative control**, cho thấy "operand có quan trọng", và không phải baseline cạnh tranh (18/18 vòng trượt qua 3 run).
- Một baseline công bằng cần:
  - Một bộ giải quy tắc hoặc bộ liệt kê giá trị biên trên cùng template, schema và ngân sách 8 case. **(Suy luận, chưa chạy:)** với bin int→FP, bộ giải như vậy nhiều khả năng đạt 3–4 bin.
  - Ablation bỏ PREDICATE và bỏ gợi ý knowledge.
  - Danh sách target cố định giống nhau cho mọi arm.
  - Nhiều lần lặp.

### 3.6 Phân loại đề xuất

- Báo cáo DirectedFP như **phương pháp riêng thứ tư**: "LLM-directed template test (DirectedFP)", tách thành hai biến thể FIXED (R6) và LLM (R7).
- Không gán bin của nó cho DRVFuzz, Cascade hay BMC.
- Giữ DirectedFP làm công cụ hỗ trợ và baseline cho Hướng B. Tiền lệ: `docs/FUSIONDV_CODEBASE_GUIDE_VI.md:196-198` đã gọi `fusiondv_directed_worker_v06.py` là "baseline thử nghiệm riêng, không phải DRVFuzz".
- Lỗi provenance nhỏ:
  - `testcase.json` của nhánh deterministic cũng ghi `source='AGENT_STIMULUS'` (`cva6_wt_directed_fp.py:233`).
  - Comment trong `with_pinned_controls` đã lỗi thời.

---

## 4. Những điểm đang lệch khỏi mục tiêu nghiên cứu ban đầu

| # | Điểm lệch | Bằng chứng | Mức độ |
|---|---|---|---|
| 1 | Chế độ hiện hành không thể thực thi DRVFuzz/Cascade; Agent chỉ thấy chúng dưới dạng văn bản | `cva6_campaign_wt.py:303-328`; `cva6_wt_planner.py:283-286` | Nghiêm trọng |
| 2 | BMC không bao giờ bind được; STATE là proxy FusionDV, không phải BMCFuzz | `cva6_state_proxy_v120.py:137-145`; 0/396 hole bind được | Nghiêm trọng |
| 3 | Packet xếp target có binding (DirectedFP) lên trước và lấp kín 3 slot | `cva6_wt_planner.py:121-122` | Cao |
| 4 | Công sức nghiên cứu chuyển sang một generator mới (DirectedFP + `fp_ref`) | §3 | Cao |
| 5 | Agent không có tham số backend thật trong cả hai chế độ (legacy: `action_id`; evidence: target + operand) | §2.5 | Cao |
| 6 | Adapter chỉ dùng phần nhỏ của upstream: DRVFuzz chỉ `generate`, không diff/transition-guided, không seed; Cascade 1 chương trình, descriptor nhỏ cố định; có bản vá FusionDV chưa công bố | §2.2, §2.3 | Cao |
| 7 | Bản đồ năng lực phóng đại (Cascade ↔ FCVT_D_S/S_D, `cg_compressed`) | `cva6_hole_analysis.py:89-105, 399-403`; `pickinstrtype.py:133-148` | Trung bình |
| 8 | Kênh ẩn không ngữ nghĩa: văn bản LLM → seed Cascade và cửa sổ BMC qua hash | `cva6_generators_v116.py:90`; `cva6_state_proxy_v120.py:233` | Trung bình (hại tính tái lập) |
| 9 | Feedback và chi phí yếu: plateau tắt; Agent không biết ngân sách; experience memory không nối; chi phí tĩnh | §1.3 | Trung bình |
| 10 | Thí nghiệm chưa công bằng: deterministic là negative control; mỗi arm 1 run; E1–E4 ở universe cũ với HIT_CANDIDATE; prompt có gợi ý gây nhiễu | §1.4, §3.5 | Cao |
| 11 | Hole inventory đóng băng ở 399 hole R3; 85 bin pending không có trong index | `plan_evidence_round`: `open_without_plan_evidence=85` | Trung bình |
| 12 | Báo cáo (kể cả của tôi) trình bày kết quả Claude mà không nêu tập lựa chọn thực tế | `BAO_CAO_R7_SCOPE_VI.md` | Cần đính chính |
| 13 | Lỗi tiềm ẩn: `hole_analysis.candidates` dùng `prop.auto_eligible` không qua `getattr`, chỉ `PmpTorLoadReserved` có thuộc tính này | `cva6_hole_analysis.py:405` | Thấp (chưa kích hoạt) |

---

## 5. Các nghiên cứu RL/LLM liên quan và khoảng trống

Cột "KC" là trạng thái kiểm chứng: ✓ = đã đọc trang hoặc paper và lượt kiểm chứng xác nhận; (đ) = đã hiệu chỉnh theo lượt kiểm chứng; ⚠ = chỉ thấy trong kết quả tìm kiếm. Mọi số liệu là số tác giả công bố. Metric coverage giữa các paper **không so sánh trực tiếp được**: branch, condition, control-register, toggle, state…

### 5.1 RL trực tiếp sinh stimulus

| Công trình | Năm, venue, link | Phương pháp | Input → Output | Kết quả công bố | KC |
|---|---|---|---|---|---|
| Ohana, *Closing Functional Coverage With Deep RL: A Compression Encoder Example* | DVCon (năm 2023 chưa chắc). [PDF](https://dvcon-proceedings.org/wp-content/uploads/1046-Closing-Functional-Coverage-With-Deep-Reinforcement-Learning-A-Compression-Encoder-Example.pdf) | DQN đồng mô phỏng với môi trường CRV SV, mỗi action là một ký hiệu đầu vào | trạng thái DUT + reward coverage → giao dịch tiếp theo | LZW encoder: CR tối đa 28/136 bin; DQN 133/136 sau 500 episode, 136/136 ở lần chạy 750 episode | (đ) |
| Gadde et al., *Efficient Stimuli Generation using RL in Design Verification* | SMACD 2024. [arXiv 2405.19815](https://arxiv.org/abs/2405.19815) | A2C/PPO/DQN (SB3) đặt giá trị cổng vào mỗi chu kỳ | điểm coverage → giá trị cổng | 6 thiết kế: JTAG 94.39%, ALU 90.91%, CORDIC 99.72%, RISC-V nhỏ 84.58%, FIR/FIFO 100% | ✓ |
| Wu et al., *HFL: Hardware Fuzzing Loop with RL* | DATE 2025. DOI 10.23919/DATE64628.2025.10993080 | LSTM sinh assembly + bộ dự đoán coverage + RL | coverage dự đoán và thật → chuỗi lệnh RISC-V | 3 core RISC-V; dùng <1% số test của các fuzzer hàng đầu; 4 lỗi mới | ✓ |
| Wu et al., *GenHuzz* | USENIX Security 2025. [link](https://www.usenix.org/conference/usenixsecurity25/presentation/wu-lichao) | Mô hình ngôn ngữ sinh assembly, tinh chỉnh bằng PPO (HGRL) theo coverage | coverage RTL, trace Spike → chương trình | Rocket/BOOM/CVA6; vượt Cascade ở condition/line/FSM (trừ FSM trên Rocket: hòa); 10 lỗi mới | ✓ |
| Rostami et al., *ChatFuzz* | DATE 2024. [arXiv 2404.06856](https://arxiv.org/abs/2404.06856) | GPT-2 + PPO (reward disassembler, rồi reward coverage). Vừa là LLM vừa là RL | corpus mã máy, coverage VCS → mã máy | RocketCore: 75% condition coverage trong 52 phút so với ~30 giờ của TheHuzz; BOOM 97.02% trong 49 phút | (đ) |

### 5.2 RL điều chỉnh constraint hoặc phân bố của generator có sẵn

| Công trình | Năm, venue, link | Phương pháp | Input → Output | Kết quả | KC |
|---|---|---|---|---|---|
| Hughes et al., *Optimizing Design Verification using ML: Doing better than Random* | 2019. [arXiv 1909.13168](https://arxiv.org/abs/1909.13168) | NN surrogate + DQN chọn knob cho **riscv-dv trên CVA6** | knob CR + metric → knob mới | Victim-buffer occupancy của CVA6 tăng 0.95 → 1.471 (~55%) sau 3 vòng lặp (chỉ một metric) | ✓ |
| Pfeifer et al., *A RL Approach to Directed Test Generation for Shared Memory Verification* | DATE 2020. [link](https://past.date-conference.com/proceedings-archive/2020/html/0851.html) | RL áp dần constraint cho engine CR, thay vì học sự kiện thô | trạng thái coverage → lựa chọn constraint | MESI 3 tầng 32 core: 95.81%; đạt mức tối đa của baseline GP nhanh hơn 2.4× | ✓ |
| Misic, *Accelerating Coverage Closure with RL: FSM case study* | DVCon EU 2025. [PDF](https://dvcon-proceedings.org/wp-content/uploads/DVConEU_2025_paper_130.pdf) | RL hậu xử lý chọn "selector value" của constraint | báo cáo coverage từng test → tập selector | FSM 16 trạng thái: CRV 54 vòng → RL 18/15 vòng | (đ) |
| Wang et al., *HiFuzz: Hierarchical RL for CPU Fuzzing* | ITC 2026. [arXiv 2607.06619](https://arxiv.org/abs/2607.06619) | Rainbow DQN chọn cấu hình chương trình; PPO chọn phân bố lệnh cho từng basic block | coverage + embedding BB → cấu hình và phân bố | CVA6 line+toggle 55,241 so với Cascade 51,541 (+7.2%); Rocket control-reg +48.9% so với Cascade | ✓ |

### 5.3 RL/bandit chọn chiến lược (seed, mutator, test) bên trong một fuzzer

| Công trình | Năm, venue, link | Arm/action | Kết quả | KC |
|---|---|---|---|---|
| Gohil et al., *MABFuzz* | DATE 2024. [arXiv 2311.14594](https://arxiv.org/abs/2311.14594) | Seed của TheHuzz (ε-greedy/UCB/EXP3) | Coverage nhanh hơn tới 5.38× trên CVA6; phát hiện lỗ hổng nhanh hơn tới 308.89×; một số lỗ hổng chậm hơn (V5 với cả 3 thuật toán, V2 với ε-greedy) | (đ) |
| Goetz et al., *RLFuzz* | HOST 2025. DOI 10.1109/HOST64725.2025.11050051 | DQN chọn mutation (dựa trên TheHuzz) | Rocket/CVA6/BOOM: coverage cao hơn tới 1.77%, nhanh hơn trung bình 2.35× | ⚠ (chỉ abstract) |
| Chen et al., *ReFuzz* | NDSS 2026. [arXiv 2512.04436](https://arxiv.org/abs/2512.04436) | Contextual bandit chọn test cũ của CVA6/Rocket/BOOMv3 để tái dùng | So với Cascade trên BOOMv4: +0.63%, nhanh hơn 10.90× | ✓ |
| Chen et al., *PSOFuzz* (không phải RL) | ICCAD 2023. [arXiv 2307.14480](https://arxiv.org/abs/2307.14480) | PSO trên xác suất mutation operator | CVA6 nhanh hơn 2.22× (+1.00%) | ✓ |
| Yue et al., *EcoFuzz* (phần mềm) | USENIX Security 2020. [link](https://www.usenix.org/conference/usenixsecurity20/presentation/yue) | Adversarial MAB; arm là seed | Path coverage 214% so với AFL | ✓ |

### 5.4 Chọn hoặc lập lịch giữa nhiều backend (gần Hướng A nhất)

| Công trình | Năm, venue, link | Cơ chế | Kết quả | KC |
|---|---|---|---|---|
| Chen et al., *HyPFuzz* | USENIX Security 2023. [link](https://www.usenix.org/conference/usenixsecurity23/presentation/chen-chen) | **Luật viết tay**: chuyển TheHuzz ↔ JasperGold theo tốc độ tăng coverage; heuristic chọn điểm (MaxUncovd) | CVA6: nhanh hơn TheHuzz 41.24×, +6.84% branch | ✓ |
| Shen et al., *BMCFuzz* | ICCAD 2025. DOI [10.1109/ICCAD66269.2025.11240887](https://doi.org/10.1109/ICCAD66269.2025.11240887) | **Luật viết tay**: chuyển CGF ↔ BMC theo tốc độ; BMC xuất phát từ snapshot | NutShell/Rocket/BOOM. Slide: +12.08% reg-toggle so với HyPFuzz trên BOOM. **Không đánh giá trên CVA6** | ✓ |
| Saravanan, Manoj, *TargetFuzz* | 2025. [arXiv 2509.26509](https://arxiv.org/abs/2509.26509) | Directed fuzzing dẫn bằng SAT ở mức RTL (không lập lịch engine) | Xử lý nhiều target site hơn ~30× so với CGF | ✓ |
| Fu, Lee, Kim, *autofz* (phần mềm) | USENIX Security 2023. [link](https://www.usenix.org/conference/usenixsecurity23/presentation/fuyufu) | Meta-fuzzer chạy các fuzzer **không sửa đổi**, phân bổ CPU theo xu hướng tiến độ | Hơn fuzzer đơn tốt nhất ở 11/12 benchmark | ✓ |
| Liu et al., *CAROL* (phần mềm) | 2026. [arXiv 2609.06772](https://arxiv.org/abs/2609.06772) | Học trực tuyến theo ngữ cảnh: trend, plateau, độ bất định | +11.8% so với baseline ensemble mạnh nhất (Magma) | ✓ |
| Zhao et al., *Legion* (phần mềm) | 2025. [arXiv 2507.22442](https://arxiv.org/abs/2507.22442) | UCB phân bổ tài nguyên giữa các base fuzzer | Hơn các base fuzzer và kỹ thuật ensemble | ✓ |
| Güler et al., *Cupid* (phần mềm) | ACSAC 2020. DOI [10.1145/3427228.3427266](https://doi.org/10.1145/3427228.3427266) | Chọn tổ hợp fuzzer offline từ dữ liệu chạy đơn lẻ | Thời gian tới 95% coverage giảm 90% | ✓ |
| Chen et al., *EnFuzz*; Österlund et al., *CollabFuzz* | USENIX Security 2019; EuroSec 2021 | Ensemble và đồng bộ seed; framework chính sách lập lịch | EnFuzz: 60 lỗ hổng mới, 44 CVE | ✓ |

### 5.5 LLM trực tiếp sinh testcase (Hướng B)

| Công trình | Năm, venue, link | DUT | Kết quả | KC |
|---|---|---|---|---|
| Zhang et al., *LLM4DV* | 2023/2025. [arXiv 2310.04535](https://arxiv.org/abs/2310.04535) | 8 DUT gồm Ibex, MIPS | LLM tốt nhất: Ibex 100% so với CRT 15.31%. Không phải LLM nào cũng thắng CRT (Ibex decoder: Llama 2 70B 19.08% so với CRT 54.77%) | (đ) |
| Ma et al., *VerilogReader* | LAD 2024. [arXiv 2406.04373](https://arxiv.org/abs/2406.04373) | Benchmark tự thiết kế | Hơn random trên thiết kế trong tầm hiểu của LLM | ✓ |
| Wang et al., *ChipFuzzer* | 2026. [arXiv 2607.10340](https://arxiv.org/abs/2607.10340) | Rocket, BOOM, **CVA6** | CVA6 +7.0 điểm condition coverage so với baseline mạnh nhất trong TheHuzz/Cascade/BMCFuzz; Encarsia 61.1% so với Cascade/BMCFuzz 40% | ✓ |
| Lowe et al., *Spec2Cov* | 2026. [arXiv 2604.15606](https://arxiv.org/abs/2604.15606) | 26 thiết kế (CVDP) | 100% với thiết kế đơn giản, tới 49% với thiết kế phức tạp | ✓ |
| Vedantam, *Independent Data-Integrity Verification for LLM-Driven Coverage Closure* | 2026. [arXiv 2610.21570](https://arxiv.org/abs/2610.21570) | 3 thiết kế nhỏ | Coverage chỉ lấy từ báo cáo của simulator; không có baseline | ✓ |
| Qiu et al., *AutoBench* | 2024. [arXiv 2407.03891](https://arxiv.org/abs/2407.03891) | Testbench HDL | pass@1 tăng 57% | ✓ |
| Xia et al., *Fuzz4All*; Deng et al., *FuzzGPT* | ICSE 2024 (cả hai) | Phần mềm | Fuzz4All: 98 lỗi. FuzzGPT (tên bản ICSE: "…Edge-Case Generators…"): 76 lỗi | ✓ / (đ) |

### 5.6 LLM điều phối công cụ có sẵn

| Công trình | Năm, venue, link | Công cụ được điều phối | Kết quả | KC |
|---|---|---|---|---|
| Kumar et al., *Saarthi* | DVCon US 2025. [arXiv 2502.16662](https://arxiv.org/abs/2502.16662) | Multi-agent điều khiển **chỉ** công cụ formal (Jasper) | 15 thiết kế; hiệu quả end-to-end khoảng 40% | ✓ |
| Hu et al., *UVLLM* | 2024. [arXiv 2411.16238](https://arxiv.org/abs/2411.16238) | Lint + UVM, nhằm sửa lỗi RTL | Sửa được 86.99% lỗi cú pháp, 71.92% lỗi chức năng | ✓ |
| Meng et al., *ChatAFL* (phần mềm) | NDSS 2024. [link](https://www.ndss-symposium.org/ndss-paper/large-language-model-guided-protocol-fuzzing/) | LLM hỗ trợ AFLNet (grammar, seed, phá plateau) | +47.6% state transition so với AFLNet | ✓ |
| Google, *OSS-Fuzz-gen* (phần mềm) | 2023, tài liệu kỹ thuật. [link](https://google.github.io/oss-fuzz/research/llms/target_generation/) | LLM viết harness, fuzzer sẵn có chạy | 14/31 project tăng coverage | ✓ |
| Kim et al., *ATLANTIS* (phần mềm, AIxCC) | 2025. [arXiv 2509.14589](https://arxiv.org/abs/2509.14589) | LLM + ensemble fuzzer + phân tích chương trình | Hạng nhất AIxCC Final | ✓ |

### 5.7 ML-CDG không dùng RL, fuzzer CPU nền, và survey

- **ML-CDG không RL**
  - Fine & Ziv, Bayesian network CDG, DAC 2003 (DOI 10.1145/775832.775907).
  - Gal, Haber, Ziv, DNN + smart sampling, MLCAD 2020: tốt hơn các kỹ thuật tối ưu khác trên 2×.
  - Gogri et al., DVCon 2020: giảm ~70% thời gian kiểm chứng.
  - Design2Vec, NeurIPS 2021.
  - NOVA ([arXiv 2512.00688](https://arxiv.org/abs/2512.00688)), Bayesian optimization cho solver: tăng tốc tới 2.82×.
- **Fuzzer CPU nền**
  - DifuzzRTL (S&P 2021).
  - TheHuzz (USENIX Security 2022).
  - ProcessorFuzz (HOST 2023, tên bản HOST khác bản arXiv).
  - MorFuzz (USENIX Security 2023; CVA6: state coverage 4.4× DifuzzRTL, 1.6× riscv-dv).
  - SurgeFuzz (ICCAD 2023, ⚠).
  - Cascade (USENIX Security 2024).
  - DRVFuzz (USENIX Security 2026; CVA6: 348 transition duy nhất/1000 lệnh so với Cascade 124; 5 lỗi CVA6 về flag/NaN/NaN-boxing của FPU).
- **Survey/SoK**
  - Ioannides & Eder, TODAES 2012.
  - Bennett & Eder ([arXiv 2503.11687](https://arxiv.org/abs/2503.11687)).
  - *SoK: You Find What You Seek* ([arXiv 2609.27300](https://arxiv.org/abs/2609.27300)): hệ thống hóa 52 fuzzer phần cứng; kêu gọi báo cáo chi phí minh bạch.
  - *A Survey on LLM-Integrated Hardware Design Verification* ([arXiv 2610.10580](https://arxiv.org/abs/2610.10580)): LLM hiệu quả nhất khi làm thành phần suy luận/điều phối bên cạnh công cụ deterministic.
- **Lượt kiểm chứng gợi ý bổ sung, chưa đọc chi tiết:**
  - RFUZZ (ICCAD 2018)
  - *Fuzzing Hardware Like Software* (USENIX Security 2022)
  - DirectFuzz (DAC 2021)
  - Encarsia (USENIX Security 2025, benchmark bơm lỗi)
  - MOPT (USENIX Security 2019)
  - TitanFuzz (ISSTA 2023)
  - *Deep Reinforcement Fuzzing* (2018)
  - CVDP (arXiv 2506.14074)
- **Liền kề nhưng ngoài phạm vi:** AssertLLM (ASP-DAC 2025) và FVEval (sinh/đánh giá assertion); có thể liên quan nếu sau này sinh property cho BMC. MAGE là sinh RTL, không phải verification.

### 5.8 Khoảng trống (chỉ trong phạm vi các công trình tìm được)

1. Lựa chọn thích nghi đã học được thường nằm **bên trong một fuzzer**: arm là seed, mutator hoặc test. Chưa thấy công trình nào coi **các backend CPU khác loại** (ví dụ Cascade, DRVFuzz, BMC) là action của một chính sách học được hoặc của LLM.
2. Lai fuzz–formal trên CPU (HyPFuzz, BMCFuzz) dùng **luật chuyển đổi viết tay**. Chưa thấy công trình thay luật này bằng RL, bandit hay LLM.
3. LLM agent trong DV phần cứng chỉ điều khiển một lớp công cụ: formal (Saarthi) hoặc simulator (Spec2Cov, LLM4DV). Chưa thấy agent nào điều phối fuzzer CPU cùng BMC dưới ràng buộc ngân sách.
4. Phần mềm đã có meta-fuzzer mạnh (autofz, CAROL, Legion, Cupid). **Vì vậy chúng là baseline non-LLM bắt buộc** nếu FusionDV muốn khẳng định giá trị của LLM.
5. Đánh giá còn yếu về phương pháp luận: metric không so sánh được, ít lần lặp, chi phí không minh bạch (SoK 2026, Bennett & Eder 2025). Một benchmark tái lập trên CVA6 với **validated functional coverage per-bin** và hạch toán chi phí có thể là đóng góp.
6. Tính toàn vẹn bằng chứng khi credit coverage bằng LLM mới được chạm nhẹ (2610.21570, survey 2026). Gate per-bin hiện có của FusionDV là một điểm khác biệt.

**Cảnh báo:** Hướng B đang được nghiên cứu sôi nổi và có kết quả mạnh trên CVA6 (ChipFuzzer, GenHuzz, HiFuzz). Nếu FusionDV chỉ chứng minh "Claude đề xuất được operand", phần đóng góp mới sẽ khó bảo vệ. Trước khi tuyên bố tính mới, cần tra cứu có hệ thống thêm (IEEE Xplore, ACM DL, DVCon/DAC/ICCAD 2025–2026).

---

## 6. Hai hướng nghiên cứu và kiến trúc đề xuất

### 6.1 So sánh Hướng A và Hướng B

| Tiêu chí | A: AI điều phối backend | B: AI sinh test trực tiếp |
|---|---|---|
| Câu hỏi nghiên cứu | Với hole và lịch sử hiện có, chọn backend, tham số và ngân sách nào; khi nào chuyển; khi nào kết luận không backend nào làm được | AI có viết được stimulus đóng hole không |
| Tính mới (theo §5.8) | Khoảng trống rõ hơn (G1–G3), nhưng phải thắng baseline bandit/meta-fuzzer | Nhiều công trình mạnh, đặc biệt ChipFuzzer trên CVA6 |
| Độ phức tạp | Cao: registry năng lực, adapter mở tham số, hạch toán ngân sách, benchmark nhiều arm; backend chậm | Thấp hơn, nhưng mỗi lớp hole cần template và oracle riêng (DirectedFP chỉ phủ 25/399 hole) |
| Khả năng đánh giá | Cần nhiều arm và seed; metric hiệu quả (regret, chi phí/bin, phản ứng plateau) | Dễ đếm bin nhưng dễ nhiễu (predicate, gợi ý trong prompt); cần bộ giải quy tắc làm baseline |
| Đóng góp | Chính sách điều phối, framework, benchmark tái lập với oracle per-bin | Prompt hoặc generator directed |
| Rủi ro | Gain tuyệt đối nhỏ ở checkpoint R7 vì phần lớn hole còn lại backend không làm được | Lệch khỏi mục tiêu ban đầu; gán credit sai |

**Khuyến nghị:** lấy Hướng A làm trục chính, đúng với mục tiêu ban đầu.

Hướng B chỉ nên giữ dưới dạng **một arm đối chứng riêng có nhãn**, gồm DirectedFP-LLM và một bộ giải quy tắc trên cùng template. Có thể cân nhắc kết hợp mà không phá tính độc lập của backend theo mẫu ChatAFL: B chỉ được gọi khi bộ điều phối đã kết luận `NO_BACKEND_SUPPORTS_TARGET` cho một lớp hole có sẵn template và oracle, dùng chung pool ngân sách, và được báo cáo tách biệt. **Tôi không đề xuất triển khai việc kết hợp này ngay**, vì nó mở rộng phạm vi nghiên cứu.

### 6.2 Kiến trúc đề xuất (Hướng A)

```
 Coverage DB + per-bin ledger (gắn nhãn phương pháp)
            │
 Hole evidence (inventory làm mới cho tập mở R7, phân loại theo trục data/sequence/state, known issue)
            │
 Capability registry ── tham số thật của từng backend (kiểu, dải, nguồn file:dòng upstream),
            │           giới hạn năng lực (ví dụ Cascade-cva6 không có fcvt.d.s/s.d, không có RVC)
            │
 Claude planner ── input: hole + năng lực + lịch sử gain và chi phí theo backend + ngân sách còn lại
            │      output: {backend, knobs đã kiểm hợp lệ, ngân sách, tập hole quan tâm, lý do}
            │              hoặc NO_BACKEND_SUPPORTS_TARGET + loại năng lực thiếu
            │
 Adapter ── chạy THUẬT TOÁN GỐC của DRVFuzz / Cascade / BMC; bản vá FusionDV phải công bố và có nhãn
            │
 DUT + Spike + oracle per-bin (giữ nguyên)
            │
 Feedback: delta theo backend, chi phí (wall, cycle DUT, số ELF, token), tín hiệu plateau → vòng sau
```

**Tham số thật nên mở cho Agent, theo từng backend**
- **DRVFuzz**
  - `--sdmodel` / `--sdmodel-probability`;
  - `extension_insts_count` / `extension_inst_scaling`;
  - các nhóm CSR;
  - dải thanh ghi và bộ nhớ;
  - allowlist họ opcode, khai báo như bản vá FusionDV (tổng quát hóa `fp_conversions_only`);
  - chế độ `diff-spike` với `--max-runs` và `--transition-guided` / `--mode-guided` nếu wrapper CVA6 chạy được **(suy luận, cần kiểm)**;
  - seed qua bản vá công bố, để tái lập.
- **Cascade**
  - `randseed` tường minh (không lấy qua hash);
  - `nmax_bbs`, `memsize`, `max_num_instructions`, `authorize_privileges`, `no_dependency_bias`;
  - số chương trình mỗi vòng;
  - tùy chọn: bias trọng số lớp ISA như một extension FusionDV có nhãn.
- **BMC**
  - Nói đúng phạm vi: "7 proxy property mức module".
  - Hai lựa chọn mở rộng, cần bạn quyết:
    - (a) sinh property từ predicate của sampler cho các module, tức FusionDV-owned;
    - (b) port cơ chế BMCFuzz sang CVA6. Phương án này rất nặng vì BMCFuzz dựa trên DiffTest/FIRRTL, trong khi CVA6 là SV **(suy luận)**.
  - Knob cho Agent: tập target, depth, ngân sách solver.

**Khi không backend nào làm được:** ghi `NO_BACKEND_SUPPORTS_TARGET` kèm loại năng lực thiếu và tổng hợp thành capability-gap report. Không tốn DUT; không tự động chuyển sang LLM viết stimulus. Đánh giá Agent cả ở việc **nhận ra đúng và sớm** những hole này. Phần lớn hole còn lại ở R7 thuộc loại này: memory_map 93, fence_t 68, microarch 41.

---

## 7. Thay đổi code cần thiết và cách thực nghiệm

Tất cả đều là đề xuất, cần bạn duyệt trước khi làm.

### 7.1 P0: trung thực về attribution (nhỏ, không đổi số đếm)

1. Thêm trường `method` vào feedback và ledger, nhận một trong các giá trị DRVFuzz, Cascade, BMC_PROXY, DirectedFP_FIXED, DirectedFP_LLM, Traditional. Báo cáo +4 dưới DirectedFP_LLM.
2. Sửa nhãn `source` trong `cva6_wt_directed_fp.py:233` (nhánh deterministic không phải AGENT_STIMULUS) và comment lỗi thời trong `cva6_agent.with_pinned_controls`.
3. Sửa bản đồ năng lực trong `cva6_hole_analysis.backend_opcodes` / `candidates` và `cva6_wt_capabilities.sequence_candidate`, theo trọng số 0 của Cascade-cva6, `rv64g` và whitelist của DRVFuzz.
4. Bỏ kênh ẩn hash→seed và hash→cửa sổ (`cva6_generators_v116.py:90`, `cva6_state_proxy_v120.py:233`); dùng seed tường minh và ghi lại.
5. `getattr(prop, "auto_eligible", True)` tại `cva6_hole_analysis.py:405`.
6. Ghi đính chính vào `BAO_CAO_R7_SCOPE_VI.md` (§0).

### 7.2 P1: làm cho Hướng A khả thi

1. `configs/backend_capabilities.json`: knob có kiểu, dải và nguồn upstream.
2. Planner evidence mode:
   - binding cho DATA, SEQUENCE và STATE theo schema knob;
   - bỏ ưu tiên `bound[:3]` (`cva6_wt_planner.py:121-122`);
   - đưa vào packet gain và chi phí đo được theo backend, cùng ngân sách còn lại;
   - validator kiểm knob theo registry.
3. Adapter:
   - DRVFuzz `command()` nhận knob;
   - Cascade handoff nhận descriptor;
   - ghi knob đã dùng vào `testcase.json`.
4. Làm mới hole inventory cho 396 hole mở. 85 bin pending đặt thành nhóm riêng "chờ tái xác nhận".
5. Bản ghi `NO_BACKEND_SUPPORTS_TARGET` và capability-gap report.

### 7.3 P2: STATE

Chọn (a) sinh property có nhãn FusionDV, hoặc giữ phạm vi proxy và báo cáo đúng như vậy.

### 7.4 Thiết kế thí nghiệm

**Điều kiện cố định giữa các arm**
- DUT `62842db5…`, Spike `0b7024c8…`.
- Scope 1935, checkpoint 1664/1539, oracle per-bin.
- Cùng ngân sách: wall, cycle DUT, số ELF.
- Cùng tập seed, giao thức đăng ký trước (TESTPLAN).

**Hai bối cảnh**
- **S1, bão hòa:** checkpoint R7. Đo xem Agent có tránh lãng phí, kết luận đúng `NO_BACKEND` và dừng đúng lúc không.
- **S2, còn dư địa:** một checkpoint sớm hơn, đóng băng, giống nhau cho mọi arm. Ví dụ C70 ánh xạ về scope 1935, hoặc chỉ riscv-arch-test. **Chưa kiểm khả thi; cần bạn duyệt.** S2 đo tốc độ đóng coverage.

**Các arm**

| Arm | Mô tả |
|---|---|
| E0 | Constrained-random riscv-dv |
| E1 / E2 / E3 | Chỉ DRVFuzz / chỉ Cascade / chỉ BMC proxy |
| E4 | Round-robin cố định |
| E5 | Scheduler theo luật mạnh: luật tốc độ kiểu HyPFuzz, hoặc UCB kiểu Legion/autofz |
| E6 | Claude điều phối (Hướng A) |
| E7 (riêng, Hướng B) | DirectedFP-LLM so với bộ giải quy tắc giá trị biên trên cùng template và 8 case; ablation bỏ PREDICATE và bỏ gợi ý knowledge |

**Metric**
- Validated bin theo ngân sách (đường cong) và thời gian đạt k bin.
- Số ELF và cycle DUT cho mỗi bin validated mới.
- Chi phí LLM (token, USD).
- Regret so với backend tốt nhất nhìn lại.
- Tỷ lệ vòng lãng phí vào backend không có cơ hội.
- Thời gian phản ứng sau plateau.
- Độ chính xác của các kết luận `NO_BACKEND`.
- Observed gain và mismatch/bug tìm được.

**Lặp:** ít nhất 5 seed mỗi arm, báo cáo trung bình và khoảng tin cậy. Riêng DRVFuzz cần bản vá seed thì mới có seed để lặp.

---

## 8. Known issues mentor cung cấp (08/11/2026)

Cả 9 issue đã có trong `r7/knowledge/known_issues.json`. Dưới đây là đối chiếu với bin trong universe và trạng thái hiện tại; tôi không đổi gì.

| Issue | Nội dung mentor | KI trong tri thức | Bin trong mẫu số 1935 | Trạng thái hiện tại |
|---|---|---|---|---|
| COV-042 | MRET không clear MPRV khi RVH=0 | KI-042 VERIFIED (`csr_regfile.sv:2035-2040`, SRET `:2063`) | 5: `cp_mprv_clear.required_and_observed`, MRET_to_S/U, SRET_to_S/U | Hole. (`MRET_to_M` đã bị loại trước đó vì NA) |
| COV-017/071 | LR báo cause 6/7/15 thay vì 4/5/13 | KI-071 VERIFIED (`decoder.sv:1263-1265`) | 4: `LR_cause4/5/13`, `LR_R_denied` | Hole. Mỗi lần hit kéo theo DEV_071 nên run bị void |
| COV-060 | LR bị PMP kiểm như lệnh ghi | KI-060 VERIFIED | 1: `LR_Ronly_allow` | Hole (BLOCKED_KNOWN_BUG) |
| COV-074 | xtval chứa mã lệnh thay vì 0 | KI-074 VERIFIED | 4: `ECALL_0`, `interrupt_0`, `software_EBREAK_PC`, `cp_tval_payload_class.PC` | **3 bin observed nhưng chưa validated** (NEEDS_ORACLE); 1 hole |
| COV-082 | EBREAK vào Debug vẫn ghi mepc/mcause | KI-082 DOCUMENTED_ONLY | 0 (`cg_debug` không có trong native universe) | Không ảnh hưởng mẫu số |
| COV-083 | dcsr.prv=2 được giữ nguyên | KI-083 VERIFIED | 0 | Không ảnh hưởng |
| COV-084 | Không bảo vệ debug region ở normal mode | KI-084 DOCUMENTED_ONLY | 0 | Không ảnh hưởng |
| COV-044 | stvec vectored không căn 256B | KI-044 VERIFIED | Không bin nào bị chặn | 5 bin **đã validated** (test dùng base căn 256B); 3 bin `stvec_x_M*IP` đã loại vì NA; `Direct_x_..._4xcause` là UNREACHABLE_PROVEN vì lý do khác |
| COV-065 | VA non-canonical chỉ gây fault phía fetch | KI-065 VERIFIED | 1: `noncanonical_VA_fault` | Hole |

**Hai điểm khác với danh sách mentor**
- **COV-065:**
  - RTL (`load_store_unit.sv:163,606-625`, `mmu.sv:221-226`) cho thấy cả fetch lẫn load/store đều fault.
  - Bản đính chính trong README của sampler (`riscv-tools/cva6-pulp-v1.0.0/src/cov/README.md:107-109`) cũng ghi như vậy.
  - Sai khác thật là loại cause: access fault 1/5/7 thay vì page fault 12/13/15.
  - Câu "chỉ phía fetch" trùng với bản README cũ đã được đính chính.
- **COV-044:** không phải "không thể cover". Các bin liên quan đã được validated vì test dùng stvec căn 256B; chỉ khi base không căn thì DEV_044 mới làm void run.

**Tổng hợp**
- **15 bin** trong mẫu số 1935 bị chặn bởi các known issue này, trong đó 3 bin đã observed.
- Theo nguyên tắc bạn đặt ("không loại bin chỉ vì nghi RTL có bug"), 15 bin này **vẫn nằm trong mẫu số** và được báo cáo là KNOWN_RTL_ISSUE.
- Nếu mentor duyệt waiver cho chúng, tỷ lệ tham khảo sẽ là 1539/1920 = 80.16%. **Tôi chưa áp dụng con số này.**
- COV-082 và COV-084 vẫn là DOCUMENTED_ONLY: danh sách mentor là nguồn tài liệu, nhưng tôi chưa kiểm hai issue này trên RTL hay qua run.
- Đề xuất, cần duyệt: ghi danh sách này vào `known_issues.json` như nguồn gốc của mentor, thay cho "tài liệu gốc không tìm thấy".

---

## 9. Quyết định cần bạn đưa ra

1. Có thống nhất lấy **Hướng A làm trục chính**, giữ DirectedFP làm phương pháp riêng có nhãn và làm baseline cho Hướng B không?
2. Có duyệt **P0** không? Các mục P0 nhỏ và không thay đổi số đếm.
3. Với **BMC**: giữ phạm vi proxy và báo cáo đúng, hay đầu tư sinh property (P2-a)?
4. Thực nghiệm chỉ ở **S1** (checkpoint R7), hay thêm **S2** (checkpoint sớm hơn, cần kiểm khả thi)?
5. 15 bin known issue: giữ trong mẫu số (mặc định) hay xin mentor waiver?
6. 4 bin của DirectedFP-LLM: tiếp tục treo, hay credit dưới nhãn DirectedFP_LLM?

*Dữ liệu audit gốc (JSON) đã được lưu cùng báo cáo này trong `r7/review/direction_20261108/`.*
