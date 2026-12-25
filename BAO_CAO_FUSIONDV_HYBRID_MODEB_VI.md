# FusionDV: Hybrid UCB+Claude, Mode A/Mode B, triage FPU và benchmark mở rộng

Ngày 08/11/2026 (phiên 2, sau khi khôi phục WSL). Làm trực tiếp trên `~/fusiondv-r7-wip`, không đóng gói ZIP/release.

> **Trạng thái tài liệu:** bản này viết lúc benchmark mở rộng `ext1` đang chạy (bắt đầu 20:45). Các phần pilot, Mode A/B,
> Hybrid, triage FPU là kết quả cuối. Phần `ext1` (§4.2, §5, §6) sẽ được cập nhật khi hàng đợi chạy xong.

**Phạm vi giữ nguyên:** scope R7 1935 bin; checkpoint R7 1539 validated; 85 PENDING tách riêng; R6 baseline và evidence bất
biến (`check_r7_offline.py`: R6 2020/1664/1623, R7 1539, pin DUT/Spike khớp, `protected_changed=[]`); không cộng DirectedFP +4;
không gộp bin benchmark vào checkpoint; không sửa RTL, oracle, scope, DUT/Spike, nguồn upstream, `known_issues.json`.

---

## 0. Kết luận ngắn

1. **Hybrid UCB+Claude đã hoàn thiện và kiểm chứng.** Phiên trước để lại code dở và một lỗi: packet gửi Claude không chứa
   trường `invocation`, nên Claude không biết mình đang ở chế độ Hybrid. Tôi sửa lỗi, thêm quy tắc backoff cố định từ dữ liệu
   phát triển, và 3 test. Ở pilot R7, Hybrid gọi Claude 4 lần (Claude-only: 10), tốn 61 s suy luận (Claude-only: 132 s) và
   $0,36 (Claude-only: $0,71), cùng đạt +4 bin.
2. **Mode B chỉ chạy được thật với DRVFuzz**, và cần một trace adapter vì tracer của DUT WT khác định dạng tracer CVA6 đã vá
   của DRVFuzz. Đã chứng minh DUT chạy qua shim **giống hệt** DUT chạy bởi common runner. Cascade và BMC:
   `NATIVE_MODE_UNSUPPORTED`, có bằng chứng.
3. **Triage FPU:** 9 root cause (root cause thứ 9, FMA thiếu UF, bổ sung ngày 09/11), **14/14 reproducer tối thiểu tái hiện**
   trên DUT + Spike. Tham chiếu IEEE độc lập đồng ý với Spike ở 100% trong 2150 trường hợp của main1. Phần lớn root cause **đã được công bố upstream** (CVE-2023-34904/34905, các issue cvfpu),
   nên xếp `KNOWN_BUG_REDISCOVERED`. Chỉ một root cause là `NEW_BUG_CONFIRMED` trong phạm vi dự án và các báo cáo upstream tôi
   tìm thấy: bộ chia div_sqrt_mvp cắt thương ở 26/55 bit và bỏ phần dư khi tính sticky, gây lệch 1 ULP ở RNE và thiếu cờ NX.
4. **Pilot (seed 1, 300 s) PASS về tính đúng và tài nguyên:** 18/18 job xong, RAM đỉnh mỗi job ≤ 437 MB, RAM khả dụng không
   xuống dưới ~3,2 GB. Pilot phát hiện và tôi đã sửa một lỗi phân loại điểm dừng (lần gọi Claude bị chặn bởi ngân sách còn lại bị
   ghi là `AGENT_UNAVAILABLE`).
5. **Benchmark mở rộng `ext1`** (5 seed mới × 1800 s × E0/R7 × 8 nhánh, tối đa 2 job song song): đang chạy — §4.2.

---

## 1. File đã tạo / sửa

**Tạo mới**

| File | Vai trò |
|---|---|
| `fusiondv-cva6-integration-v110/tools/fusiondv_modeb.py` | Mode B cho DRVFuzz: shim DUT, trace adapter, runner native, quy đổi coverage bằng common validator (`validate`), view `summary.json`/`events.jsonl` tương thích với phân tích Mode A |
| `fusiondv-cva6-integration-v110/tools/fusiondv_modeb_cva6_shim` | File thực thi đặt vào `RISCV_WRAPPER_CVA6_RV64_BIN` cho DRVFuzz |
| `fusiondv-cva6-integration-v110/tools/test_fusiondv_modeb.py` | 3 test: adapter store/exception; vòng native chạy được; **DUT chạy qua shim = DUT chạy bởi common runner** (trace, commit log, coverage DB, hits, gate, oracle) |
| `r7/bench/run_queue.py` | Driver benchmark mới: tuần tự hoặc tối đa 2 job, watchdog RAM, resume, ghi tài nguyên từng job, dừng cả cây tiến trình |
| `r7/bench/triage_modeb.py` | Triage Mode B: quy tắc `triage_bench` trên các run đã validate + phân loại/xác nhận phát hiện native của DRVFuzz |
| `r7/bench/derive_hybrid_trigger.py`, `r7/bench/hybrid_trigger.json` | Dẫn xuất ngưỡng Hybrid từ dữ liệu phát triển (main1, nhánh UCB) |
| `r7/bench/ext1_plan.json` | Kế hoạch benchmark mở rộng, ghi trước khi chạy |
| `r7/bench/modeb/MODEB_AUDIT.json`, `r7/bench/modeb/drvfuzz/probe*` | Audit Mode B ba backend + bằng chứng probe |
| `r7/triage/fpu/` (`ieee_ref.py`, `fpu_triage.py`, `fma_check.py`, `sticky_fit.py`, `make_repro.py`, `make_repro_fma.py`, `FPU_TRIAGE.json`, `instances_*.json`, `groups_*.json`, `fma_*_*.json`, `repro/`) | Triage FPU với tham chiếu IEEE độc lập (div/sqrt/fcvt và, từ 09/11, FMA), fit mô hình, reproducer tối thiểu |
| `r7/review/CLAUDE_md_before_20261108_session2.md` | Bản CLAUDE.md trước khi sửa |

**Sửa**

| File | Thay đổi |
|---|---|
| `tools/fusiondv_orchestrate.py` | Hoàn thiện `HybridPlanner` (phần đã viết dở trước khi WSL treo): thêm backoff cooldown, ghi trạng thái trigger; **sửa lỗi**: packet gửi Claude trước đây không chứa trường `invocation` nên Claude không biết mình ở chế độ Hybrid; ghi `hybrid_source` vào mỗi attempt; ghi tham số Hybrid và phiên bản Claude CLI vào `campaign_config.json`; **sửa lỗi phát hiện ở pilot**: lần gọi Claude có timeout bị chặn bởi ngân sách còn lại bị ghi điểm dừng `AGENT_UNAVAILABLE`, nay là `WALL_BUDGET` (timeout ở mức `--llm-timeout` đầy đủ vẫn là `AGENT_UNAVAILABLE`, không fallback) |
| `tools/test_fusiondv_orchestrate.py` | +3 test: trigger/backoff Hybrid, campaign Hybrid đầu-cuối trên DUT, phân loại điểm dừng (13 → 16) |
| `configs/backend_capabilities.json` | Thêm `native_mode` cho từng backend (không đi vào packet của planner) |
| `r7/bench/analyze_bench.py` | Nhánh hybrid/Mode B, CPU/RAM từ `job.json`, số lần gọi Claude, số đợt plateau, bins/giây, so sánh cặp theo seed + sign test |
| `r7/bench/triage_bench.py` | Bỏ qua campaign Mode B (để không ghi đè `triage.json` của `triage_modeb.py`) |
| `CLAUDE.md` | Viết lại (xem §11) |
| `r7/bench/analysis/main1/{tables.md,metrics.json}` | Được tạo lại với cột mới khi thử `analyze_bench.py`; các số cũ giữ nguyên (đã đối chiếu) |

Không sửa RTL, oracle, scope, checkpoint, DUT/Spike, nguồn upstream, `known_issues.json`, `evidence/`.

---

## 2. Mode A và Mode B: cái nào chạy thật

Nguồn: `r7/bench/modeb/MODEB_AUDIT.json`, registry `configs/backend_capabilities.json` (trường `native_mode`).

| Backend | Mode A (GENERATOR_ONLY) | Mode B (NATIVE_END_TO_END) |
|---|---|---|
| DRVFuzz | Chạy (`generate`) | **Chạy, nhãn `NATIVE_WITH_TRACE_ADAPTER`**: `DRVFuzz diff-spike --riscv-impl cva6` trên chính DUT WT và Spike đã pin |
| Cascade | Chạy (generator upstream + handoff v2) | `NATIVE_MODE_UNSUPPORTED` |
| BMC proxy | Chạy (witness của proxy) | `NATIVE_MODE_UNSUPPORTED` (proxy không phải BMCFuzz) |

### 2.1 DRVFuzz Mode B — đã chạy end-to-end thế nào

Workflow native của DRVFuzz gồm: sinh chương trình, chạy trên CVA6 và Spike, so khác biệt exception / ghi thanh ghi / ghi bộ
nhớ, các vòng loại bỏ lệnh gây khác biệt, minimization lịch sử (testcase reduction), report có tag bug đã biết của chính DRVFuzz
(`src/diff_analysis/write_tags.rs`), và tùy chọn feedback `--transition-guided` (seed pool 64, cửa sổ 16 — mặc định upstream).

Ba trở ngại thực tế, mỗi cái có bằng chứng:

1. **DUT thoát rc=1** vì model WT ghi coverage vào `./logs/round1b/coverage_smoke.dat` mà thư mục chạy của DRVFuzz không có
   (`r7/bench/modeb/drvfuzz/probe1`). Shim `fusiondv_modeb_cva6_shim` tạo thư mục này và thêm đúng các tham số harness của common
   runner (`--seed=20261028 --max-cycles=200000 ... +time_out=200000 +cov_log`). Shim không đổi DRVFuzz, binary DUT hay tham số
   DRVFuzz truyền vào.
2. **Mọi testcase dừng ở "initialization mismatch"** (`probe2`). Bộ parse RVFI của DRVFuzz (`src/impls/cva6/execute.rs:787-797`)
   cần dòng store có `wmask` và các lane byte, dòng exception có mã lệnh — đó là định dạng tracer CVA6 đã vá của tác giả DRVFuzz.
   Tracer của DUT WT (`corev_apu/tb/rvfi_tracer.sv:83-105`) chỉ in `mem <addr> <wdata>`. Bản wrapper CVA6 của DRVFuzz upstream không
   có trong máy, và dù có thì đó là một DUT khác.
   → **Trace adapter** (`fusiondv_modeb.adapt_trace`): thêm lane theo độ rộng suy từ opcode store, với địa chỉ và `wdata` do chính
   DUT in ra (đã đo: `wdata` là giá trị rs2 chưa dịch — `probe_storefmt`); thêm mã lệnh vào dòng exception (từ disassembly ELF).
3. **Artefact của tracer 2 commit-port**: khi trap, port 1 in thêm một dòng exception cho PC lệnh kế tiếp. Lệnh đó thực ra commit
   bình thường sau handler, và Spike chỉ báo một trap (`main1/E0/drvfuzz/seed2/round_001/attempt_1`). Adapter bỏ dòng này.

**Giới hạn:** adapter suy byte-enable từ độ rộng kiến trúc, nên checker native **không thấy được lỗi byte-enable**. Giá trị, địa
chỉ và exception thì vẫn so được.

**Kiểm chứng tính nhất quán của runner native và common runner**
(`test_fusiondv_modeb.NativeCampaign`, đạt): cùng một ELF, DUT chạy qua shim và DUT chạy bởi common runner cho **trace RVFI,
commit log, coverage DB, tập hit, gate và trạng thái từng oracle class giống hệt nhau**. Vì vậy việc quy đổi coverage native
không cần chạy lại DUT: `fusiondv_modeb.validate` lấy coverage DB của từng run, chiếu lên đúng universe 1935 bin của checkpoint,
rồi đưa ELF qua common validator (Spike + oracle + `credit_bins`) theo thứ tự thời gian.

**Phát hiện cấu hình cần biết (không phải bug DUT):**
- Ở chế độ diff, DRVFuzz đưa **Zfa** vào ISA giao nhau Spike∩CVA6 (`-march=..._zfa_...`). CVA6 WT không có Zfa nên trap
  illegal-instruction, còn Spike của DRVFuzz chạy được. Trong pilot có ≈460 khác biệt như vậy mỗi campaign → `CONFIG_OR_REFERENCE`.
  Spike của common runner không bật Zfa, nên cũng trap giống DUT.
- DRVFuzz luôn nối `_Zicntr` vào ISA của Spike; CVA6 WT không có CSR `time` → khác biệt khi đọc `time` cũng là cấu hình.
- Chỉ khoảng 1/4 số lần chạy DUT là chương trình mới (PRIMARY). Phần còn lại là các vòng loại bỏ/minimization của DRVFuzz. Ví
  dụ pilot E0: 270 lần chạy DUT, 58 PRIMARY.

**Xác nhận phát hiện native bằng common validator** (`r7/bench/triage_modeb.py`). Mỗi khác biệt ghi do DRVFuzz báo được đối
chiếu với kết quả common validator trên ELF CVA6 của đúng vòng DRVFuzz đó, theo quy tắc `triage_bench`. Quy tắc "chỉ tính điểm
phân kỳ đầu tiên" chỉ dùng để đếm. Vì vậy, khi mismatch cùng mnemonic bị xếp DERIVED, tôi triage riêng class đó để quy root cause.
Pilot: mọi khác biệt ghi native đều được xác nhận và quy về KI-DIVSQRT-RM, KI-DIVSQRT-BOX hoặc các RTL candidate FPU của §7.

### 2.2 Vì sao Cascade và BMC không có Mode B

- **Cascade:** để chạy native, Cascade cần `build/run_vanilla_notrace_0.1/default-verilator/V<toplevel>`, tức bản Verilator
  instrument riêng của Cascade cho fork CVA6 của họ. Nó cũng cần giao thức "Found a stop request" / "Dump of reg" để so thanh ghi
  cuối với Spike, và `reduce_program` dùng chính oracle đó. Không có bản build nào trên máy. Fork CVA6 của Cascade là commit
  `c1dd64b2` (10/2023), còn DUT đã pin là `9338c2ca` (02/2024), nên tự dựng sẽ ra **một DUT khác**, không gộp được vào universe
  1935 bin. Script `do_reducesingle_cva6_upstream.py` gọi một hàm không tồn tại trong bản Cascade đã pin.
- **BMC:** proxy là 7 harness ở mức module giải bằng `yosys-smtbmc -t 2`, không phải BMCFuzz. BMCFuzz upstream chỉ hỗ trợ
  NutShell/Rocket/BOOM qua difftest Chisel (README; `--cpu` mặc định rocket). Không có đường nào cho CVA6, và bản build Rocket thử
  trước đây cũng không biên dịch được (`modeb_probe/bmc/rocket_compress_syntax.log`: thiếu `zstd.h`).

Không có fallback âm thầm: nếu runner native không khởi động được, campaign dừng với `NATIVE_RUN_FAILED`.

---

## 3. Hybrid UCB+Claude: cơ chế và cách kiểm chứng

**Cơ chế** (`fusiondv_orchestrate.HybridPlanner`):
- Discounted UCB (giống nhánh `ucb`) chọn ở các vòng thường.
- Gọi Claude khi đã có **10 testcase liên tiếp không có bin validated mới** và đã qua ít nhất `cooldown` testcase kể từ lần gọi
  trước. `cooldown` bắt đầu ở 10.
- Nếu từ lần gọi trước đến nay không có bin validated nào, `cooldown` nhân đôi (tối đa 160). Có gain thì đặt lại về 10.
- Claude chọn backend, knob và số attempt trong phạm vi registry, hoặc STOP. Cấu hình của Claude chạy đủ số attempt nó yêu cầu,
  sau đó trở thành một arm của UCB. Claude thấy thống kê các arm (`invocation.scheduler_arms`) và lý do được gọi.
- STOP của Claude kết thúc campaign, như ở nhánh Claude-only. Claude lỗi thì `AGENT_UNAVAILABLE`, không fallback.

**Ngưỡng cố định trước khi chạy Hybrid, từ dữ liệu phát triển** (`r7/bench/derive_hybrid_trigger.py` → `hybrid_trigger.json`):
- Nguồn: chỉ nhánh UCB của main1, seed 2–4. Benchmark mở rộng dùng seed mới 5–9.
- Ở E0, số testcase tới lần gain kế tiếp có median 2, p90 9, p95 13. Vậy 10 testcase liên tiếp không gain là hiếm khi coverage
  còn tăng bình thường.
- Ở R7 trung bình ~70 testcase mới có một gain. Không có backoff thì Claude sẽ bị gọi ~10 testcase một lần, gần như Claude-only.
  Backoff giới hạn một campaign 1800 s đã bão hòa ở khoảng 7 lần gọi.

**Kiểm chứng**
- `HybridRule.test_plateau_trigger_backoff_and_reset` (không cần DUT): kiểm tra trigger, batch được tính cho arm của Claude,
  cooldown nhân đôi, chặn ở mức tối đa, và đặt lại khi có gain.
- `OrchestratedCampaign.test_hybrid_calls_agent_only_on_plateau` (trên DUT, Claude giả lập): UCB chạy trước; Claude chỉ được
  gọi khi plateau; lý do ghi đủ các bộ đếm; packet có `invocation`; knob Cascade `nmax_bbs=7` tới được metadata của Cascade; lần
  gọi sau thấy arm `CLAUDE#1` trong thống kê scheduler.
- Run thật (pilot R7, `r7/bench/runs/pilot2/R7/hybrid/seed1`): 4 lần gọi ở t = 52/109/151/218 s. Cooldown 10 → 10 (lần 1 đem lại
  3 bin nên đặt lại) → 20 → 40. Cấu hình Claude đề xuất đầu tiên (DRVFuzz FP_CONVERSIONS, p=1,0, 100 lệnh/ext) cho 3 bin
  `FCVT_S_WU_x_min_in_range`, `FCVT_S_WU_x_zero`, `FCVT_S_W_x_max_in_range`. UCB về sau còn kéo lại các arm của Claude 16 lần.
- Mọi quyết định của Claude đều được backend thực thi: DRVFuzz tự ghi `data_sensitive_probability=1.0` và đủ 3 nhóm CSR trong
  `testcase.json` (pilot E0, batch `CLAUDE#1`).

---

## 4. Pilot và benchmark mở rộng

### 4.1 Pilot `pilot2` (seed 1 = seed phát triển, 300 s, E0 và R7, 9 nhánh)

Dữ liệu: `r7/bench/runs/pilot2/`. Phân tích: `r7/bench/analysis/pilot2/tables.md`. Chỉ một seed, nên đây là kiểm tra tính
đúng, không phải so sánh phương pháp.

| Nhánh | E0 mới validated | E0 testcase | R7 mới validated | Claude (s / USD), E0 · R7 |
|---|---|---|---|---|
| Claude-only | 147 | 55 | 4 | 139,6 / 0,92 · 132,3 / 0,71 |
| Hybrid UCB+Claude | 158 | 101 | 4 | 24,1 / 0,09 (2 lần gọi) · 60,6 / 0,36 (4 lần gọi) |
| UCB | 163 | 110 | 4 | — |
| Round-robin | 160 | 96 | 3 | — |
| DRVFuzz Mode A | 88 | 165 | 1 | — |
| DRVFuzz Mode B (không guided) | 66 | 270 lần chạy DUT (58 PRIMARY) | 1 | — |
| DRVFuzz Mode B + guided | 100 | 263 (64 PRIMARY) | 1 | — |
| Cascade | 137 | 65 | 2 | — |
| BMC proxy | 21 | 3 | 0 (không có target) | — |

**Pilot kiểm tra được gì**
- **Mode A và Mode B cho DRVFuzz** đều chạy hết ngân sách: 0 lỗi validate, 0 lỗi adapter, 0 initialization mismatch.
- **Hybrid** gọi Claude đúng quy tắc. Lần gọi thứ hai ở E0 (t≈288 s) làm lộ lỗi phân loại điểm dừng; đã sửa và thêm test. Lỗi
  này chỉ làm sai nhãn điểm dừng ở giây 299,3/300, không ảnh hưởng coverage.
- **Quyết định của agent được thực thi**: thấy trong `tool_echo` của DRVFuzz/Cascade và `hybrid_source`/`ucb_arm` của từng attempt.
- **Bằng chứng coverage và bug đầy đủ**: mỗi campaign có `triage.json`; Mode B có thêm `native_findings.json`. Các nhóm root cause
  FPU của main1 lặp lại ở pilot.
- **Tài nguyên** (`progress.json`, `job.json`): RAM đỉnh của cả cây tiến trình mỗi job 290–437 MB; RAM khả dụng thấp nhất 3249 MB;
  không job nào bị watchdog dừng; không có tiến trình sót sau khi xong.
- **Chi phí Mode B**: bước validate mất 278–291 s cho 300 s native, vì ở E0 và R7 hầu như run nào cũng chạm bin còn mở. Bước này
  tính riêng, ngoài ngân sách campaign, và được báo cáo như "chi phí common runner".

### 4.2 Benchmark mở rộng `ext1`

Kế hoạch ghi trước khi chạy: `r7/bench/ext1_plan.json`.
- Seed 5–9 (chưa từng dùng), E0 và R7, 1800 s mỗi campaign.
- 8 nhánh: claude, hybrid, ucb, round_robin, drvfuzz, cascade, bmc, drvfuzz_native_guided.
- Tối đa 2 job song song, 2 core mỗi job, có resume.
- Biến thể Mode B chọn theo nguyên tắc trước khi có kết quả pilot: workflow native đầy đủ, tức có feedback nội bộ.

**[ĐANG CHẠY — kết quả cuối sẽ được điền khi hàng đợi xong]**

Trạng thái tạm (09/11 03:10, chưa phải kết luận):
- 26/80 campaign xong, tất cả rc=0, không có job lỗi, bị ngắt hay chạy lại. Seed 5 xong đủ 16/16 lúc 01:01. Seed 6: E0 đủ
  8/8, R7 xong 2/8.
- Chi phí Claude Agent đến lúc này: $22,12 cho 8 campaign có agent.
- Bin validated mới ở E0 — seed 5 / seed 6:
  - Hybrid 205 / 193
  - UCB 195 / 195
  - Round-robin 190 / 196
  - Claude-only 185 / 199
  - Cascade 163 / 160
  - DRVFuzz Mode A 117 / 111
  - DRVFuzz Mode B 127 / 108
  - BMC 21 / 21
- Thứ hạng giữa các bộ điều phối đổi chỗ giữa hai seed. Chênh lệch giữa chúng (5–14 bin) nhỏ so với dao động giữa các seed.
- R7: mọi bộ điều phối đạt +3–4 bin.
- Ở R7 seed 6, Claude trong Hybrid trả về STOP (`NO_BACKEND_SUPPORTS_TARGET`) ở giây 1558, bỏ trống 13% ngân sách. Đây là
  hành vi đã thiết kế (§3: STOP của Claude kết thúc campaign). Không đổi code giữa chừng benchmark.
- Số liệu tạm của seed 5: `r7/bench/analysis/ext1_seed5_interim/metrics.json`.

---

## 7. Lỗi RTL: triage FPU

Nguồn: `r7/triage/fpu/FPU_TRIAGE.json`.

**Phương pháp**
- Lấy mọi mismatch FPR_RESULT/FFLAGS trên fdiv/fsqrt/fcvt.d.s/fcvt.s.d của 36 campaign main1 (`fpu_triage.py`).
- Operand, chế độ làm tròn, kết quả và cờ của DUT lấy từ commit log của DUT; của Spike lấy từ `spike.log`.
- Tham chiếu IEEE-754 độc lập (`ieee_ref.py`): số hữu tỉ chính xác, quy ước RISC-V (NaN chuẩn, NaN-boxing, tininess sau làm
  tròn). Nó vượt self-test và khớp binary64 RNE của máy ở mọi phép thử ngẫu nhiên.
- **Spike khớp tham chiếu ở 2150/2150 trường hợp; DUT sai ở tất cả.**
- Root cause: đọc RTL cvfpu đã vendor (không sửa), cộng fit mô hình số học khi cần.
- Mỗi root cause có một reproducer tối thiểu (1 lệnh, operand lấy từ testcase thật), chạy qua common runner trên DUT + Spike:
  **12/12 tái hiện** (`repro_results.json`).
- Đối chiếu Known Issues của dự án và các báo cáo upstream (tìm kiếm web 08/11; chỉ đọc đoạn tóm tắt, không đọc hết thread).

| Root cause | Triệu chứng (danh sách của bạn) | Trường hợp (main1) | RTL (cvfpu vendored) | Phân loại |
|---|---|---|---|---|
| RC-DIVSQRT-RM: mã rm 2/3 bị đảo, RMM bị cắt | (1) FSQRT/FDIV rounding mismatch | 728 | `defs_div_sqrt_mvp.sv:17-21`, `fpnew_divsqrt_multi.sv:278-285`, `norm_div_sqrt_mvp.sv:403-414` | **KNOWN_BUG_REDISCOVERED** (KI-DIVSQRT-RM; CVE-2023-34904; cvfpu #112) |
| RC-DIVSQRT-STICKY: thương cắt ở 26 bit (FP32) / 55–56 bit (FP64), sticky bỏ phần dư | (2) FDIV.S RNE lệch 1 ULP; kèm **thiếu NX** với kết quả thường | 14 lệch kết quả + 62 thiếu NX | `norm_div_sqrt_mvp.sv:376,382` (sticky chỉ từ bit thương), `:467` (NX từ cùng các bit), `nrbd_nrsc_mvp.sv` (chỉ xuất thương) | **NEW_BUG_CONFIRMED** trong phạm vi dự án và các báo cáo upstream tìm thấy; thiếu NX = DUPLICATE_ROOT_CAUSE |
| RC-DIVSQRT-OVERFLOW: nhánh tràn số mũ gán cứng ±∞ và xóa bit làm tròn | (3) FDIV RTZ tràn trả ∞; (5) FDIV tràn thiếu NX | 116 | `norm_div_sqrt_mvp.sv:286-295` | **KNOWN_BUG_REDISCOVERED** (cvfpu #139 cho NX); (5) = DUPLICATE_ROOT_CAUSE của (3) |
| RC-DIV-0-0-DZ | (4) 0/0 bật thêm DZ | 71 | `norm_div_sqrt_mvp.sv:188-197` (`Div_Zero_S=1` và `NV_OP_S=1`) | **KNOWN_BUG_REDISCOVERED** (CVE-2023-34905); mới đối với danh sách KI của dự án |
| RC-FCVT-INF: ∞ đi qua nhánh overflow của bộ cast | (6) FCVT.D.S(∞) bật NX; kèm fcvt.s.d(±∞) với RTZ/RDN/RUP ra ±MAX | 17 | `fpnew_cast_multi.sv:454-458, 656, 722, 724-725` | **KNOWN_BUG_REDISCOVERED** (cvfpu #138, #69); triệu chứng ±MAX = DUPLICATE_ROOT_CAUSE |
| RC-DIVSQRT-BOX | (ngoài danh sách) toán hạng single không NaN-box | 1113 | `fpnew_divsqrt_multi.sv:33` | **KNOWN_BUG_REDISCOVERED** (KI-DIVSQRT-BOX); nay xác nhận cả cho fdiv.s |
| RC-DIVSQRT-INF-OF | (ngoài danh sách) toán hạng ∞ bật OF | 18 | `norm_div_sqrt_mvp.sv:140-184` | **KNOWN_BUG_REDISCOVERED** (SI-DIVSQRT-FLAGS, nay đã được phân xử; cvfpu #111, #120) |
| RC-DIVSQRT-UNDERFLOW-NX | (ngoài danh sách) về 0: có UF, thiếu NX | 11 | `norm_div_sqrt_mvp.sv:274-283` (comment `//??` của tác giả) | **BUG_CANDIDATE** (tái hiện được, nhưng chưa lần tới đúng bit bị mất) |
| RC-FMA-UF-MINNORMAL (bổ sung 09/11) | (ngoài danh sách) fmadd/fnmadd/fmsub: kết quả chính xác nhỏ hơn min normal nhưng làm tròn (RDN/RUP) lên đúng ±min normal → DUT chỉ bật NX, IEEE/Spike bật UF\|NX; giá trị kết quả đúng | 7 (main1), 2 (pilot2), 42 (ext1 seed 5) | `fpnew_fma_multi.sv:752` (`uf_after_round` = số mũ của kết quả **đã làm tròn trong miền số mũ giới hạn** bằng 0), `:782` | **KNOWN_BUG_REDISCOVERED** (cvfpu #94: thiếu UF ở biên subnormal/normal cho MUL/FMADD/FMSUB; fork MR #95). Mới đối với KI của dự án |

**Chi tiết các kết luận quan trọng**
- **RC-DIVSQRT-STICKY** — tôi chứng minh bằng số, không chỉ suy luận. Mô hình H(k): "bộ chia chỉ có k bit phân số của thương,
  làm tròn với guard/sticky lấy từ chính các bit đó". Với k=26 (fdiv.s) và k=55/56 (fdiv.d), mô hình tái tạo đúng kết quả **và**
  cờ NX của DUT ở **toàn bộ 48 ca fdiv.s và 25 ca fdiv.d** của main1 (`sticky_fit_main1.json`). Kiểm tra ngoài mẫu trên dữ liệu
  pilot mới (kể cả run Mode B): cùng k giải thích 29/29 và 11/11 ca (`sticky_fit_pilot2.json`).
  Reproducer `repro/A1_fdiv_s_rne_1ulp`: DUT `0x36929e98`, Spike = IEEE `0x36929e99`.
  Chưa xác nhận bằng waveform. fsqrt chỉ có 2 ca nên chưa fit.
- **RC-FCVT-INF** — từ RTL tôi dự đoán: với chế độ làm tròn hướng về 0, ∞ sẽ thành ±MAX. Dữ liệu pilot cho đúng như vậy:
  `fcvt.s.d(+∞, RTZ) → 0x7f7fffff` 20 lần, `fcvt.s.d(−∞, RUP) → 0xff7fffff` 6 lần.
- **RC-FMA-UF-MINNORMAL** — sót ở lần triage đầu, phát hiện khi kiểm tra giữa chừng seed 5 của `ext1`.
  - Lần triage 08/11 (`fpu_triage.py`) chỉ xét fdiv/fsqrt/fcvt. Các mismatch FFLAGS trên lệnh FMA đã nằm trong danh sách
    RTL candidate từ main1 nhưng chưa được phân xử.
  - Đã bổ sung `fma_check.py`: tính a·b±c chính xác bằng số hữu tỉ, rồi làm tròn bằng cùng `ieee_ref.round_fraction`
    (tininess sau làm tròn).
  - Kết quả: cả 51 trường hợp (main1 7, pilot2 2, ext1 seed 5 42) cùng một mẫu, Spike = IEEE 51/51, chỉ gặp ở RDN/RUP.
  - Ví dụ: `fnmadd.s(0x007fffff, 0x00000001, 0x007fffff, RDN)` cho kết quả `0x80800000`. Làm tròn với miền số mũ không giới
    hạn cho |x| < 2⁻¹²⁶, nên phải bật UF. RTL chỉ kiểm tra số mũ của kết quả cuối (đã thành min normal) nên bỏ sót UF.
  - Reproducer `repro/G1_fnmadd_s_rdn_uf_missing` và `repro/G2_fmadd_d_rup_uf_missing`: **2/2 tái hiện**
    (`repro_fma_results.json`).
  - `fmul` đi qua cùng RTL nhưng chưa gặp trường hợp nào.
- Trên seed 5 của `ext1`, mọi mismatch fdiv/fsqrt/fcvt (4.749 trường hợp, `groups_ext1.json`) rơi vào đúng các nhóm đã biết.
  Spike = IEEE ở 4.746/4.749. Ba ca còn lại không phải lỗi Spike: toán hạng của Spike đã khác toán hạng của DUT do một lệch
  FPR_RESULT trước đó (ca DERIVED). Ở các ca đó chỉ phép so DUT với IEEE trên toán hạng của DUT là có giá trị.
- Mỗi root cause chỉ đếm một lần, dù có bao nhiêu testcase kích hoạt.
- **Tổng: 9 root cause = 7 KNOWN_BUG_REDISCOVERED + 1 NEW_BUG_CONFIRMED + 1 BUG_CANDIDATE.** Bản trước khi bổ sung FMA:
  `r7/review/FPU_TRIAGE_before_fma_20261109.json`.
- **Đề xuất cần bạn duyệt** (tôi chưa sửa `known_issues.json`):
  - nâng phần "toán hạng vô cực" của SI-DIVSQRT-FLAGS lên VERIFIED;
  - thêm RC-DIVSQRT-STICKY, RC-DIVSQRT-OVERFLOW, RC-DIV-0-0-DZ, RC-FCVT-INF, RC-FMA-UF-MINNORMAL thành KI.

Nguồn upstream (từ tìm kiếm web, chỉ thấy đoạn tóm tắt):
[cvfpu #111](https://github.com/openhwgroup/cvfpu/issues/111),
[#112](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/112),
[#120](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/120),
[#121](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/121),
[#138](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/138),
[#139](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/139),
[#69](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/69),
[#155](https://gitlab.eclipse.org/openhw-group/backup-20251130/cvfpu/-/issues/155),
[#94](https://gitlab.eclipse.org/openhw-group/backup-20251026/cvfpu/-/issues/94),
[MR #95](https://gitlab.eclipse.org/openhw-group/backup-20241120/cvfpu/-/merge_requests/95),
[o-riscv.com/research (CVE-2023-34904, CVE-2023-34905)](https://o-riscv.com/research),
[TurboFuzz arXiv 2509.10400](https://arxiv.org/pdf/2509.10400).

---

## 8. Hạn chế

1. **Không có VCS.** Không chạy được UVM/testlist VCS. riscv-dv chỉ ở mức PyFlow. Baseline (arch-test + riscv-dv + directed) không
   phải một chiến dịch constrained-random đầy đủ. R7 gần bão hòa nên dư địa cho backend rất nhỏ.
2. **Chỉ Verilator + Spike.** Oracle là so sánh với Spike cấu hình `rv64gc_zba_zbb_zbs_zbc` (không có Zfa, Zicond, Zcb). Mọi
   kết luận về bug dựa trên tham chiếu IEEE độc lập cộng việc đọc RTL, chưa xem waveform.
3. **Mode B DRVFuzz có trace adapter.** Không thấy được lỗi byte-enable. Khoảng 3/4 số lần chạy DUT là vòng minimization nội bộ,
   nên số testcase của Mode A và Mode B không cùng nghĩa (báo cả số PRIMARY). Bước validate tính ngoài ngân sách.
4. **E0 là checkpoint dựng lại**, không phải snapshot lịch sử.
5. **Đồng hồ:** trong WSL này `CLOCK_MONOTONIC` chạy nhanh hơn đồng hồ thực ~3,5–7%, vì đồng hồ thực được đồng bộ theo bước với
   Windows. Ngân sách mọi nhánh đều đo bằng cùng đồng hồ monotonic, nên so sánh tương đối không bị lệch; giây tuyệt đối có thể cao
   hơn thời gian thực vài phần trăm.
6. **Thống kê:** n=5 seed thì sign test hai phía nhỏ nhất chỉ đạt p=0,0625, nên không so sánh nào đạt p<0,05. Tôi báo độ phân tán
   và không tuyên bố có ý nghĩa thống kê.
7. **Môi trường sau khi khôi phục WSL:** gói Python `requests` không còn, nên 2 module test Ollama trong `tests/`
   (`test_model.py`, `test_tool_calling.py`, không liên quan R7) không import được. 77 test còn lại đạt. Tôi không tự cài gói.
8. **DRVFuzz không có seed**, ở cả Mode A và Mode B, nên không tái lập được chính xác từng testcase.
9. **Tìm kiếm upstream để đánh giá "mới":** chỉ một lượt tìm web và chỉ thấy đoạn tóm tắt. `NEW_BUG_CONFIRMED` nghĩa là "chưa có
   trong KI của dự án và chưa thấy trong các báo cáo tìm được", chưa đối chiếu RTL cvfpu mới nhất.

---

## 9. Lệnh tái lập

```bash
cd ~/fusiondv-r7-wip
python3 check_r7_offline.py
cd fusiondv-cva6-integration-v110/tools && python3 -m unittest test_fusiondv_orchestrate test_fusiondv_modeb && cd ~/fusiondv-r7-wip
python3 r7/bench/derive_hybrid_trigger.py                       # hybrid_trigger.json từ main1/UCB
python3 r7/bench/run_queue.py --phase pilot2 --checkpoints E0 R7 --seeds 1 --seconds 300 --max-parallel 2 \
   --arms bmc drvfuzz cascade round_robin ucb claude hybrid drvfuzz_native drvfuzz_native_guided
python3 r7/bench/run_queue.py --phase ext1 --checkpoints E0 R7 --seeds 5 6 7 8 9 --seconds 1800 --max-parallel 2 \
   --arms claude hybrid ucb round_robin drvfuzz cascade bmc drvfuzz_native_guided    # chạy lại đúng lệnh này để resume
python3 r7/bench/triage_bench.py ext1 && python3 r7/bench/triage_modeb.py ext1
r7/bench/.venv-plot/bin/python r7/bench/analyze_bench.py ext1
python3 r7/triage/fpu/fpu_triage.py 'r7/bench/runs/main1/*/*/seed*' && python3 r7/triage/fpu/sticky_fit.py r7/triage/fpu/instances_main1.json
python3 r7/triage/fpu/make_repro.py                             # 12 reproducer qua common runner
python3 fusiondv-cva6-integration-v110/tools/fusiondv_modeb.py status
```

---

## 11. Bảo vệ môi trường và CLAUDE.md

**Bảo vệ môi trường WSL**
- `r7/bench/run_queue.py` thay cho `run_bench.py`. Driver cũ chạy cả 6 nhánh cùng lúc — đúng tình huống trước khi WSL treo.
- Tối đa 2 job, mỗi job 2 core. Không khởi động job khi RAM khả dụng < 1,8 GB. Dừng job mới nhất khi < 0,9 GB.
- Từ chối chạy nếu còn tiến trình benchmark khác.
- Khi dừng, dừng **cả cây tiến trình**. Thử nghiệm đầu tiên phát hiện DRVFuzz có thể sống sót sau khi job bị dừng vì nằm ở
  session riêng; đã sửa ở cả driver lẫn `fusiondv_modeb.py` (`PR_SET_PDEATHSIG`).
- Ghi `progress.json` sau mỗi thay đổi trạng thái. Resume bằng cách chạy lại đúng lệnh; job dở được giữ lại dạng
  `.incomplete-<thời gian>`, không bị xóa. Đã thử: dừng giữa chừng hai lần rồi resume đến hết.
- Mỗi job ghi command, core, wall, CPU của cây tiến trình, RAM đỉnh và RAM khả dụng thấp nhất (`job.json`).
- Không chạy build, regression hay simulation nặng song song với hàng đợi. Regression đầy đủ chạy giữa pilot và `ext1`.
- Không xóa dữ liệu benchmark cũ (~8 GB).

**CLAUDE.md** (bản cũ lưu ở `r7/review/CLAUDE_md_before_20261108_session2.md`)
- Sửa các chỗ sai:
  - nhắc `r7/triage/fpu/` và `r7/bench/modeb/` khi chưa tồn tại;
  - số test;
  - "≤6 nhánh đồng thời".
- Bổ sung:
  - §0 kiểm tra an toàn đầu phiên và cách resume sau khi WSL khởi động lại;
  - phân biệt **Claude Agent** (planner trong FusionDV, gọi qua `claude -p`, tính vào ngân sách) với **Claude Code** (trợ lý
    phát triển, không phải một nhánh benchmark);
  - Hybrid; Mode A/B và giới hạn của từng backend;
  - giới hạn DUT/Spike/GCC;
  - quy tắc đếm bug và xác nhận phát hiện native;
  - kết quả triage FPU;
  - vị trí log, plots, triage;
  - lệnh `run_queue`.
- Không đổi định hướng nghiên cứu.
