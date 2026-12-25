# FusionDV: khôi phục kiến trúc điều phối đa backend và benchmark thí điểm

Ngày 08/11/2026, chạy trên bản local `~/fusiondv-r7-wip`, không đóng gói ZIP hay release.

**Phạm vi.**
- Đây là nghiên cứu khả thi, kết quả chưa đủ để khái quát hóa.
- Scope R7 giữ nguyên: 1935 bin applicable, 1539 bin validated đã audit, 85 bin pending để riêng.
- Không có bin nào trong benchmark được gộp vào checkpoint chính thức, kể cả +4 của DirectedFP.
- Không sửa RTL.
- `check_r7_offline.py` sau benchmark báo: R6 vẫn là 2020/1664/1623, R7 vẫn 1539, pin DUT và Spike khớp, không file R6 nào bị thay đổi.

---

## 0. Kết luận ngắn

1. **Kiến trúc đã đi đúng hướng A.**
   - Mỗi vòng, Claude chọn một trong DRVFuzz, Cascade hoặc BMC proxy, kèm các knob mà công cụ thật sự hỗ trợ và số testcase (1–10).
   - Knob đi tới công cụ thật. Bằng chứng nằm ở cấu hình mà chính công cụ ghi lại (§2).
   - Backend sinh testcase bằng thuật toán riêng của nó. DirectedFP không tham gia benchmark.
2. **Kết hợp nhiều backend tốt hơn rõ rệt so với một backend riêng lẻ.** Ở checkpoint E0, sau 600 s:

   | Nhánh | Validated mới (TB 3 seed) |
   |---|---|
   | UCB | 173,7 |
   | Round-robin | 172,0 |
   | Claude | 169,7 |
   | Cascade riêng | 148,0 |
   | DRVFuzz riêng | 78,7 |
   | BMC riêng | 21 |

   Cả ba cách kết hợp đều hơn backend đơn tốt nhất (Cascade) khoảng 15%.
3. **Tính theo thời gian thực, Claude không tốt hơn scheduler theo luật.** Cả ở E0 lẫn R7, Claude ngang UCB và round-robin trong phạm vi dao động giữa các seed. Claude cũng chậm hơn khi đạt các mốc coverage, ví dụ cần 165 s để đạt +100 bin, so với 50 s của UCB.
4. **Tính theo số testcase, Claude chọn tốt hơn.**
   - Với cùng số testcase, Claude dẫn đầu ở cả 3 seed E0: +2 đến +16 bin so với UCB và round-robin.
   - Claude đạt 1,75 bin trên mỗi testcase, so với 0,88 (UCB) và 1,00 (round-robin).
   - Nhưng 36–42% ngân sách thời gian bị tiêu vào suy luận, khoảng 13–15 s mỗi quyết định. Phần này triệt tiêu đúng lợi thế đó.
5. **Không có bug mới nào được xác nhận đầy đủ.**
   - Mọi nhánh kết hợp đều chạm tới cùng nhóm known issue VERIFIED trên DUT mã nguồn mở: KI-074, KI-DIVSQRT-RM, KI-DIVSQRT-BOX, một số seed thêm KI-FCVT-NV.
   - DRVFuzz chạy riêng tìm ra issue đầu tiên nhanh nhất (2–7 s); Claude chậm nhất (19–38 s).
   - Có một nhóm RTL candidate ở FPU. Riêng FDIV.S ở chế độ RNE lệch 1 ulp đã được xác nhận bằng số học chính xác độc lập. Nhóm này chưa được tính là bug.
6. **Bốn bin "DirectedFP +4" trước đây được thuật toán của backend tự đạt tới.** Ở R7, thuật toán gốc của Cascade/DRVFuzz đã validated cả bốn bin mà không cần LLM viết operand.

---

## 1. File và logic đã thay đổi

Toàn bộ là file mới. Không sửa file nào của luồng R7 cũ (`cva6_campaign_wt.py`, oracle, BMC proxy, DirectedFP).

| File | Vai trò |
|---|---|
| `fusiondv-cva6-integration-v110/configs/backend_capabilities.json` | Capability registry. Mỗi knob gắn với input thật của công cụ (cờ CLI/khóa TOML của DRVFuzz, descriptor Cascade, target BMC), kèm dải giá trị, mặc định, bằng chứng `file:dòng` upstream, danh sách điều khiển không được hỗ trợ và lý do, quy tắc routing hole |
| `tools/fusiondv_backends.py` | Adapter cho cả ba backend. Kiểm hợp lệ knob theo registry (không hỗ trợ thì `KnobError`). Sinh TOML theo vòng từ base đã pin; truyền descriptor Cascade; dựng plan BMC tất định. Seed lấy từ lịch cố định. Ghi lại argv/env/TOML/`tool_echo` |
| `tools/cascade_cva6_handoff_v2.py` | Bản v1 được tham số hóa: `memsize`, `nmax_bbs`, `max_num_instructions`, `no_dependency_bias`, seed lấy từ biến môi trường. Phần sinh chương trình vẫn là Cascade upstream gốc |
| `tools/fusiondv_orchestrate.py` | Vòng campaign; các planner Claude / fixed / round-robin / discounted-UCB / riscv-dv; routing hole → backend; ngân sách thời gian thực tính cả thời gian suy luận; replay trên DUT + Spike bằng `replay()`/`credit_bins()` đã pin; `NO_BACKEND_SUPPORTS_TARGET` |
| `tools/fusiondv_checkpoints.py` | Checkpoint R7 (pin file) và E0 (dẫn xuất lại từ input đã pin mỗi lần nạp) |
| `tools/test_fusiondv_orchestrate.py` | 13 test (§2) |
| `r7/bench/build_checkpoint_e0.py`, `checkpoint_e0.json` | Dựng checkpoint E0 |
| `r7/bench/run_bench.py` | Driver: chạy các nhánh của cùng một nhóm (checkpoint, seed) song song, mỗi nhánh ghim 2 core riêng bằng `taskset` |
| `r7/bench/triage_bench.py` | Triage bug offline, cùng một quy tắc cho mọi nhánh |
| `r7/bench/analyze_bench.py` | Gom chỉ số A–D, bảng và đồ thị |

**Một số quyết định thiết kế quan trọng**
- **Không còn kênh hash từ văn bản LLM.**
  - Seed Cascade là `seed_for(campaign_seed, backend, k)`, chỉ phụ thuộc seed của campaign và số thứ tự lần chạy của backend. Nhờ đó các nhánh dùng chung chuỗi số ngẫu nhiên (common random numbers).
  - Plan BMC chỉ chứa target, `bmc{k}` và seed, không chứa văn bản của LLM.
- **`authorize_privileges` của Cascade bị đánh dấu không hỗ trợ.** Upstream cần chạy profiling `medeleg` trên chính bản Verilator riêng của Cascade (`common/profiledesign.py`), mà harness WT không có.
- **`insts_per_extension` của DRVFuzz giới hạn ≤36 với profile GENERAL.**
  - Lý do: CVA6 port đặt `.text` dưới tohost `0x80001000` vì dữ liệu test bắt đầu từ `0x80002000` (`impls/cva6/config.rs:95-115`).
  - Số đo: 36 → 8/8 chương trình vừa, 40 → 7/8, 50 → 0/8.
- **`csr_groups` bị từ chối khi dùng profile FP_CONVERSIONS**, vì bộ lọc hậu kỳ loại bỏ hết lệnh Zicsr nên knob này không có tác dụng.
- **`max_num_instructions` của Cascade theo đúng ngữ nghĩa upstream:** nếu không đặt `nmax_bbs` thì giới hạn số lệnh là giới hạn ràng buộc.
- **Không có fallback planner.** Claude lỗi thì campaign dừng với `AGENT_UNAVAILABLE`. Nếu Claude chọn knob không hỗ trợ, hệ thống báo lỗi cho Claude và cho thử lại đúng một lần.

**Kiểm thử và review**
- Bốn reviewer độc lập (công bằng, hạch toán coverage, độ trung thực của backend, triage) tìm ra 30 lỗi. Các lỗi đã sửa trước benchmark chính, trong đó có:
  - E0 vô tình chứa 2 test directed do FusionDV viết và 1 bin chưa được duyệt;
  - UCB chưa chuẩn hóa reward theo thời gian;
  - replay triage tiêu vào ngân sách;
  - DRVFuzz bị gán các nhóm bin mà nó không thể sinh;
  - knob chuẩn hóa bị bỏ qua;
  - planner không bắt hết các loại exception.
- Regression sau thay đổi: `tools` 350 test OK (3 skip; tăng 13 so với trước), `tests/` 77 test OK. Log: `r7/regression/*_bench.log`.

---

## 2. Bằng chứng Claude thực sự điều phối backend

**Integration test** (`test_fusiondv_orchestrate.py`, đều đạt):
- Hai bộ knob DRVFuzz khác nhau sinh ra argv, binary và TOML khác nhau. Cấu hình hiệu lực mà DRVFuzz tự ghi trong `testcase.json` khớp với knob: `data_sensitive_probability`, `extension_inst_scaling`, `fp_conversions_only`, nhóm CSR.
- Cascade với `nmax_bbs` = 3 và 12 cho metadata `basic_block_limit` tương ứng 3 và 12, số lệnh sinh ra khác nhau.
- Target BMC chọn đúng property, và plan không chứa văn bản của planner.
- Một campaign đầu-cuối trên DUT với planner giả lập Claude:
  - quyết định Cascade `nmax_bbs=5` đến được env và metadata;
  - DRVFuzz `FP_CONVERSIONS` với `p=0.7` đến được cấu hình DRVFuzz ghi lại;
  - packet vòng 2 chứa feedback của vòng 1;
  - STOP cho ra `NO_BACKEND_SUPPORTS_TARGET`.
- Knob không hỗ trợ (`authorize_privileges`) bị retry một lần rồi dừng, không fallback.

**Run thật** (`r7/bench/runs/main1/E0/claude/seed2`):

| Vòng | Claude quyết định | Công cụ thực sự nhận / ghi lại |
|---|---|---|
| 4 | CASCADE `nmax_bbs=95, memsize=524288, no_dependency_bias=true` ×6 | env `FUSIONDV_CASCADE_NMAX_BBS=95 …MEMSIZE=524288 …NO_DEPENDENCY_BIAS=1`, seed `629835089`; Cascade sinh 95 BB / 2640 lệnh |
| 6 | DRVFUZZ `FP_CONVERSIONS, p=1.0, 100 lệnh/ext` ×6 | argv `--sdmodel --sdmodel-probability 1.0 --config …/drvfuzz_config.toml`; DRVFuzz ghi `fp_conversions_only=true, data_sensitive_probability=1.0, min=max=100` |
| 8 | BMC_PROXY `target=…R_allow_load` ×2 | witness `pmpcfg0=153, pmpaddr0=536870982`; +2 bin validated |

**Hành vi thích nghi quan sát được** (cùng seed):
- Lúc đầu chọn DRVFuzz GENERAL. Sau 4 lần không có gain thì chuyển sang Cascade.
- Đổi knob của Cascade khi gain giảm dần.
- Thử profile FP_CONVERSIONS.
- Dùng BMC cho 2 target PMP mà chỉ BMC đạt được.
- Cuối phiên, tự quay về cách lấy mẫu descriptor như upstream sau khi thấy nó cho gain tốt hơn.

Đồ thị lựa chọn backend: `r7/bench/analysis/main1/selection_claude_E0.png`.

**Điểm hạn chế**
- Ở R7, Claude chỉ trả `NO_BACKEND_SUPPORTS_TARGET` vào giây 598/600, nên không tiết kiệm được ngân sách nào.
- Ở E0, có 6 lần Claude ghi `focus_groups` là các nhóm mà backend đã chọn không có đường route tới.

---

## 3. Khả năng và giới hạn thực tế của từng backend (trong harness Verilator này)

**DRVFuzz**
- **Knob thật:** profile GENERAL hoặc FP_CONVERSIONS; `--sdmodel` / `--sdmodel-probability`; số lệnh mỗi extension (≤36 với GENERAL); các nhóm CSR machine/floating/debug.
- **Không hỗ trợ:**
  - seed (dùng `rand::rng()`, không tái lập được);
  - trọng số opcode, operand cụ thể, coverage target;
  - control flow (chương trình thẳng);
  - atomics;
  - S/U-mode và CSR supervisor.
- **Mạnh ở:** nhóm FP (giá trị biên), lỗi FPU.
- **Chi phí:** khoảng 2 s mỗi testcase.

**Cascade**
- **Knob thật:** `nmax_bbs`, `memsize`, `max_num_instructions`, `no_dependency_bias`; seed do benchmark cấp.
- **Không hỗ trợ trong harness này:**
  - privilege (cần profiling riêng của Cascade);
  - RVC (cấu hình `rv64g`);
  - AMO (trọng số 0);
  - `fsqrt`/`fdiv`/`fcvt.d.s`/`fcvt.s.d`/`fcvt.wu.d` (trọng số 0 với cva6).
- **Mạnh ở:** coverage lệnh và FP diện rộng.
- **Chi phí:** khoảng 4–6 s mỗi testcase.

**BMC proxy**
- 7 harness ở mức module, `yosys-smtbmc -t 2`. Đây không phải BMCFuzz.
- Knob duy nhất là target. Target chỉ khả dụng khi đã đăng ký, auto-eligible, còn mở và vượt preflight.
- E0 có 3 target: PMP R/W allow và FCVT_D_W_x_min. R7 có 0 target.
- Witness kéo theo các bin phụ; tổng cộng 21 bin.

**riscv-dv PyFlow (chỉ để tham khảo)**
- Trên bản cài này, 3/5 test (`non_compressed`, `no_fence`, `illegal_instr`) lỗi ngay khi sinh.
- Mỗi test cần 40–230 s để sinh.
- Không phải constrained-random regression đầy đủ chạy trên VCS.

**Phạm vi không backend nào với tới**
- Ở R7, phần lớn 396 hole còn mở thuộc loại này: `cg_memory_map` (thiết bị VtCPU), `cg_fence_t`, nhóm microarch không có oracle, interrupt, sv39/PMP setup, privilege.
- Claude đã liệt kê đúng các nhóm này trong `no_backend` khi dừng.

---

## 4. Thiết lập benchmark và hạn chế do chỉ có Verilator

**Môi trường cố định cho mọi nhánh**
- DUT CVA6 PULP v1.0.0 WT, Verilator, sha `62842db5…`; Spike sha `0b7024c8…`.
- Oracle per-bin và scope 1935 bin đều được pin.
- Ngân sách 600 s thời gian thực mỗi campaign, tính cả thời gian suy luận của Claude.
- `max_cycles` 200000; timeout của generator và DUT bị chặn theo thời gian còn lại.
- Nhánh chỉ thấy lịch sử của chính nó.

**Hai checkpoint**
- **R7:** 1935/1664/1539, gần bão hòa.
- **E0:** 1935/812/621, dựng từ 238 lần replay của R7 audit (199 riscv-arch-test + 39 riscv-dv), cùng DUT, scope và oracle.
  - Loại 2 test directed do FusionDV viết.
  - Chỉ giữ các bin mà ledger R7 đã duyệt.
  - Mỗi lần nạp, checkpoint được dẫn xuất lại và so khớp với file đã lưu.
  - Đây là trạng thái "nếu chỉ chạy arch-test + riscv-dv", không phải một snapshot lịch sử. Thứ tự lịch sử có kiểm chứng duy nhất là C70 → R7. Còn C70 có 1365 bin, tức là ít dư địa hơn.

**Các nhánh**
- Claude (claude-opus-5-5, effort high, qua `claude -p`).
- DRVFuzz riêng: knob mặc định đúng như profile gốc đã pin, cộng SDModel với p=0,5 như bản công bố.
- Cascade riêng: lấy mẫu descriptor như upstream, `nmax_bbs` trong [20,100), `memsize` trong [2^15, 2^20).
- BMC riêng.
- Round-robin.
- Discounted UCB (γ=0,9) trên 5 preset. Reward là (validated + 0,2 × observed) chia cho số giây, chuẩn hóa. Đây là baseline không dùng AI cố ý làm mạnh, không phải baseline yếu.
- Nhánh tham khảo riscv-dv.

**Seed**
- Benchmark chính dùng seed 2, 3, 4.
- Seed 1 (pilot1) chỉ dùng để gỡ lỗi framework, chạy bằng code cũ, và không có trong bảng kết quả.
- Sau pilot, packet của Claude thay đổi ở ba điểm, đều không phải hướng dẫn chiến lược:
  - thêm thông tin "thời gian lập kế hoạch đã dùng";
  - giới hạn tri thức ở E0 chỉ còn danh sách Known Issues của mentor;
  - sửa routing theo kết quả review: loại khỏi DRVFuzz các nhóm S/U-mode, AMO và CSR không tồn tại; loại khỏi Cascade 3 bin cờ/FS không thể sinh.

**Tri thức theo từng checkpoint**
- **E0:** chỉ danh sách mentor (COV-042, 017/071, 060, 074, 065), vì inventory hole R3 và các KI xác minh trong R7 đến sau thời điểm E0.
- **R7:** đầy đủ.

**Cách chạy song song:** 6 nhánh của cùng (checkpoint, seed) chạy cùng lúc, mỗi nhánh ghim 2 core riêng. Các nhóm chạy lần lượt. Nhánh riscv-dv chạy ở phase riêng trên các core 12–13.

**Hạn chế do không có VCS**
- Không chạy được testbench hay testlist UVM cần VCS.
- riscv-dv chỉ ở mức PyFlow, nên chỉ là tập con tương thích.
- Baseline (arch-test + riscv-dv + directed) vì vậy không đại diện cho một chiến dịch constrained-random đầy đủ.
- Các hole dễ, nhất là hole nhạy dữ liệu, đã được directed test đóng trước. Vì thế dư địa của ba backend ở R7 rất nhỏ (tối đa 5 bin).
- Tôi không coi các lỗi testbench không tương thích là lỗi của FusionDV.

---

## 5. Kết quả từng nhánh

Bảng đầy đủ: `r7/bench/analysis/main1/tables.md` và `metrics.json`. Số liệu chỉ tính các testcase kết thúc trong ngân sách.

### 5.1 Coverage, checkpoint E0 (3 seed)

| Nhánh | Validated mới: TB [seed 2/3/4] | Hợp 3 seed | Observed mới TB | Testcase TB | Bin/testcase | Bin mới đầu tiên (s) | +100 bin (s) | +150 bin (s) | Chuỗi dài nhất không gain (testcase) |
|---|---|---|---|---|---|---|---|---|---|
| FusionDV + Claude | 169,7 [171/163/175] | 201 | 111,3 | 97,3 | **1,75** | 16,9 | 165,3 | 424,1 | **12,7** |
| Discounted UCB | **173,7** [170/172/179] | 202 | 92,7 | 198,3 | 0,88 | 3,9 | **49,9** | **218,0** | 34,7 |
| Round-robin | 172,0 [176/162/178] | 201 | 104,7 | 172,3 | 1,00 | 2,6 | 78,3 | 280,2 | 26,0 |
| Cascade riêng | 148,0 [147/142/155] | 173 | 64,3 | 120,3 | 1,23 | 6,6 | 72,8 | 1/3 seed | 16,3 |
| DRVFuzz riêng | 78,7 [89/104/43] | 115 | 72,0 | 315,7 | 0,25 | 2,4 | 1/3 seed | — | 87,3 |
| BMC proxy riêng | 21 (hết target sau 3 lần) | 21 | 19 | 3 | 7,0 | 4,6 | — | — | 0 |
| riscv-dv (tham khảo, 2 seed) | 0 | 0 | 2 | 5,5 (4 lỗi khi sinh) | 0 | — | — | — | — |

**Coverage tại cùng số testcase K**, với K là số testcase nhỏ nhất trong các nhánh của nhóm:

| Nhóm | K | Claude | UCB | Round-robin | Cascade | DRVFuzz |
|---|---|---|---|---|---|---|
| E0 seed 2 | 89 | **171** | 155 | 159 | 145 | 40 |
| E0 seed 3 | 94 | **163** | 159 | 158 | 138 | 89 |
| E0 seed 4 | 109 | **175** | 168 | 173 | 149 | 40 |

**Tính bổ trợ.** Hợp của mọi nhánh trong một seed là 199/214/212 bin, cao hơn bất kỳ nhánh đơn nào (tối đa 179). Claude là nhánh tìm được nhiều bin mà không nhánh nào khác tìm được nhất: 6/13/10 bin, so với UCB 4/7/9 và round-robin 1/1/3.

### 5.2 Coverage, checkpoint R7 (3 seed, đã bão hòa)

| Nhánh | Validated mới [seed 2/3/4] | Testcase TB | Ghi chú |
|---|---|---|---|
| Claude | 4,33 [5/4/4] | 130 | Seed 3 và 4 STOP ở giây 598 |
| UCB | 4,33 [4/5/4] | 217 | |
| Round-robin | 3 [3/3/3] | 190 | |
| Cascade | 2,33 [2/3/2] | 130 | |
| DRVFuzz | 2 [3/2/1] | 344 | |
| BMC | 0 | 0 | Không có target, dừng ngay với `NO_BACKEND_SUPPORTS_TARGET` |

Tại cùng số testcase, Claude đạt 5/4/4, UCB 4/4/4, round-robin 1/3/3.

Hợp lại, các nhánh đạt được 5 bin:
- `FCVT_S_WU_x_min_in_range`, `FCVT_S_WU_x_zero`, `FCVT_WU_S_x_min_in_range`, `FCVT_S_W_x_max_in_range`: đúng 4 bin "DirectedFP +4" trước đây, nay do thuật toán của Cascade/DRVFuzz đạt tới.
- `store_cause6_misaligned`: một trong 11 bin đang chờ duyệt.

Các bin này **chưa** được gộp vào ledger.

### 5.3 Bug detection

Quy tắc triage (`r7/bench/triage_bench.py`) áp dụng như nhau cho mọi nhánh:
- Mỗi lần chạy chỉ tính điểm phân kỳ đầu tiên; các mismatch sau đó là DERIVED.
- Monitor DEV_* là sự kiện riêng.
- Chỉ gán known issue khi có bằng chứng: rm, NaN-box, giá trị/exponent operand, cặp cause, field CSR, mã lệnh.
- Mismatch trong wrapper (prologue/handler của port, final block của FusionDV) được xếp TEMPLATE, không được dùng làm root.
- Ba con số báo cáo riêng và không bao giờ cộng gộp: KI VERIFIED, KI nghi ngờ, RTL candidate.

| Nhánh | E0: KI VERIFIED (hợp) | E0: lần đầu (s, TB) | R7: KI VERIFIED (hợp) | R7: lần đầu (s, TB) | RTL candidate (hợp E0 / R7) |
|---|---|---|---|---|---|
| Claude | 074, DIVSQRT-RM, DIVSQRT-BOX | 18,7 | 074, DIVSQRT-RM, DIVSQRT-BOX, FCVT-NV (+SI-DIVSQRT-FLAGS) | 38,0 | 6 / 6 |
| UCB | 074, DIVSQRT-RM, DIVSQRT-BOX | 9,2 | như E0 + FCVT-NV | 8,7 | 4 / 4 |
| Round-robin | 074, DIVSQRT-RM, DIVSQRT-BOX, FCVT-NV | 11,9 | như E0 (+SI-DIVSQRT-FLAGS) | 6,0 | 6 / 11 |
| DRVFuzz riêng | 074, DIVSQRT-RM, DIVSQRT-BOX, FCVT-NV (+SI-DIVSQRT-FLAGS) | **7,3** | 074, DIVSQRT-RM, DIVSQRT-BOX (+SI) | **2,1** | 8 / 11 |
| Cascade riêng | FCVT-NV | 14,1 | FCVT-NV | 13,4 | 0 / 0 |
| BMC riêng | — | — | — | — | 0 |
| riscv-dv | 074, DIVSQRT-RM/BOX | — | — | — | 0 |

**Ghi chú về bảng bug**
- **KI-MPP2** xuất hiện trong mọi lần chạy có DRVFuzz, nhưng do prologue cố định của port gây ra: `li t1, 0x3000` đặt MPP=2. Vì vậy nó được xếp TEMPLATE, không tính là bug do fuzzing tìm ra.
- **Known issue trong danh sách mentor được tái hiện trên DUT mã nguồn mở:** chỉ COV-074 (KI-074, qua monitor DEV_074 và mismatch tval). Các mục COV-042/017/071/060/065/044 không được kích hoạt, vì không backend nào sinh được privilege, PMP, MMU hay LR trong harness này. COV-082/083/084 không có bin nào.
- **RTL candidate** (chưa tính là bug):
  - `fdiv.s/d` ở RNE/RTZ;
  - cờ của `fdiv` khi 0/0;
  - cờ của `fcvt.d.s`/`fcvt.s.d`;
  - cờ của `fmadd`/`fnmadd`.
- **Triage thủ công các mẫu đại diện** (§7):
  - FDIV.S ở RNE: DUT trả `0x4a25f09a`, trong khi kết quả IEEE chính xác (tính bằng `Fraction`) và Spike đều là `0x4a25f09b`. **Xác nhận độc lập.**
  - FDIV ở RTZ khi tràn: DUT trả ±∞, trong khi IEEE yêu cầu ±MAX hữu hạn (Spike `0xff7fffff`).
  - 0/0: DUT bật cả NV và DZ, nhưng IEEE chỉ cho phép NV.
  - FDIV tràn: DUT bật OF mà thiếu NX.
  - `fcvt.d.s(+∞)`: DUT bật NX, dù phép chuyển này chính xác.
  - Bốn trường hợp sau trái với quy tắc IEEE-754, nhưng tôi chưa truy nguyên tới RTL. Vì vậy tôi giữ ở mức "candidate đã có bằng chứng ở mức spec".
- **Không có ground truth bug-injection** trong lần này (xem §9).

### 5.4 Tài nguyên và chi phí (trung bình mỗi campaign 600 s)

| Nhánh (E0) | Sinh test (s) | DUT (s) | Spike (s) | Claude (s) | Overhead framework (s) | s / bin mới | USD Claude (giá niêm yết) |
|---|---|---|---|---|---|---|---|
| Claude | 103,5 | 92,2 | 46,0 | **218,3** | 140,0 | 3,54 | **1,40** |
| UCB | 159,9 | 130,2 | 45,7 | 0 | 264,1 | 3,46 | 0 |
| Round-robin | 147,9 | 153,4 | 60,0 | 0 | 238,7 | 3,49 | 0 |
| Cascade | 170,7 | 156,6 | 52,5 | 0 | 220,2 | 4,06 | 0 |
| DRVFuzz | 55,4 | 153,9 | 84,8 | 0 | 306,0 | 8,82 | 0 |

- **Overhead framework** là phần so sánh trace bằng Python, credit và nén trace, khoảng 1–1,8 s mỗi testcase, như nhau ở mọi nhánh.
- **Claude ở R7:** 218–254 s suy luận mỗi campaign, $1,22–1,34.
- **Tổng chi phí Claude cho 6 campaign chính:** $8,02 (giá niêm yết của `claude -p`), không có lần validator từ chối nào.
- **Số testcase bị reject hoặc lỗi:**
  - main1: 0 lần sinh lỗi; mỗi nhánh 0–4 lần chạy bị void (WITHHELD).
  - riscv-dv: 8/13 lần sinh lỗi hoặc timeout.

---

## 6. Đồ thị

Thư mục: `r7/bench/analysis/main1/`.

| File | Nội dung |
|---|---|
| `validated_vs_time_E0.png`, `validated_vs_time_R7.png` | Validated coverage theo thời gian (mỗi seed một đường) |
| `validated_vs_attempts_E0.png`, `validated_vs_attempts_R7.png` | Coverage theo số testcase. Đường của Claude dẫn đầu ở đây, nhưng không dẫn đầu ở đồ thị theo thời gian |
| `bugs_vs_time_E0.png`, `bugs_vs_time_R7.png` | Số KI VERIFIED đạt tới theo thời gian |
| `time_breakdown_E0.png`, `time_breakdown_R7.png` | Ngân sách thời gian đã đi đâu |
| `selection_claude_E0.png`, `selection_ucb_E0.png` (và R7) | Backend được chọn cho từng testcase; kích thước điểm là số bin mới |

Đồ thị pilot (seed 1, code cũ, chỉ để tham khảo): `r7/bench/analysis/pilot1/`.

---

## 7. FusionDV có cải thiện thực sự không

**Có, ở mức "kết hợp nhiều kỹ thuật".**
- Điều phối DRVFuzz + Cascade + BMC, bằng bất kỳ scheduler nào, hơn backend đơn tốt nhất khoảng 15–17% ở E0.
- Khoảng cách này lớn hơn hẳn mức dao động giữa các seed.
- Các backend bổ trợ cho nhau: hợp các nhánh luôn cao hơn từng nhánh.
- Điều này ủng hộ giả thuyết nền tảng của FusionDV: DATA, SEQUENCE và STATE có thế mạnh khác nhau.

**Chưa, ở mức "AI điều phối tốt hơn scheduler theo luật", nếu tính theo thời gian thực.**
- Claude ngang UCB và round-robin ở cả E0 và R7.
- Claude chậm hơn khi đạt các mốc coverage, và chậm hơn khi chạm known issue đầu tiên.
- Nguyên nhân thấy rõ trong dữ liệu: mỗi quyết định mất khoảng 13–15 s (36–42% ngân sách), trong khi một testcase chỉ tốn 2–6 s.

**Có tín hiệu tích cực về chất lượng lựa chọn.**
- Tính theo số testcase, Claude dẫn đầu ở cả 3/3 seed E0. Ở R7, Claude hơn hoặc bằng UCB ở 3/3 seed (dẫn 1, hòa 2).
- Claude có chuỗi không gain ngắn nhất (12,7 testcase, so với 26–35).
- Claude tìm được nhiều bin "chỉ mình nó có" nhất.
- Claude đổi chiến lược khi bão hòa, dùng BMC cho target chỉ BMC đạt được, và liệt kê đúng các nhóm không backend nào hỗ trợ.

**Hệ quả.** Lợi ích của Agent phụ thuộc vào tỷ lệ "thời gian một testcase / thời gian một quyết định". Với Verilator và testcase ngắn như ở đây, scheduler rẻ có lợi thế. Với testcase đắt hơn (mô phỏng dài, nhiều core, VCS), lợi thế về chất lượng lựa chọn có thể chiếm ưu. Đây mới là **giả thuyết rút ra từ dữ liệu theo số testcase**, chưa được đo trực tiếp.

**Về bug.**
- Không nhánh nào tìm ra bug mới đã xác nhận.
- DRVFuzz chạy riêng tìm known issue nhanh nhất và tạo nhiều RTL candidate FPU nhất. Điều này hợp lý, vì đây là kỹ thuật data-sensitive.
- Agent không làm tăng khả năng tìm bug trong ngân sách này.

---

## 8. Các yếu tố gây sai lệch

1. **Ít seed và ngân sách ngắn.** 3 seed × 600 s, chưa có kiểm định thống kê. Chênh lệch Claude/UCB/round-robin ở E0 (≤4 bin trung bình) nằm trong khoảng dao động giữa các seed (162–179).
2. **Checkpoint E0 là trạng thái dựng lại** (arch-test + riscv-dv trên DUT R7), không phải snapshot lịch sử. Nó cũng phụ thuộc vào corpus riscv-dv cũ: 39 ELF, nên riscv-dv mới gần như không có gì để thêm.
3. **Không có VCS.** Baseline thiên về directed test; R7 gần như không còn chỗ cho backend.
4. **Độ trễ của Agent phụ thuộc vào model và effort** (opus-5-5, effort high, `claude -p`). Tôi chưa thử effort thấp hơn hay mô hình gọi Agent theo sự kiện. Mọi thay đổi như vậy phải được đánh giá như một ablation riêng.
5. **Tri thức không đối xứng.** Packet của Claude chứa routing và tri thức (danh sách mentor ở E0; đầy đủ ở R7), còn scheduler theo luật không dùng tới. Ở E0, ảnh hưởng của phần này lên kết quả có vẻ nhỏ.
6. **Overhead framework khoảng 1–1,8 s mỗi testcase** (oracle bằng Python, nén). Overhead này tính như nhau ở mọi nhánh, nhưng gây bất lợi nhiều hơn cho nhánh có testcase rẻ (DRVFuzz).
7. **Chạy song song** 6 nhánh trên 12 core ghim riêng, chung bộ nhớ và đĩa. Khi BMC dừng sớm, tải máy thay đổi.
8. **Lịch seed dùng chung giữa các nhánh làm giảm phương sai** nhưng không loại bỏ được. DRVFuzz không có seed.
9. **Pilot (seed 1) được dùng để sửa framework.** Lúc đó tôi đã thấy Claude thua UCB/round-robin. Sau pilot tôi không chỉnh prompt để "dạy" Claude chiến lược; chỉ bổ sung thông tin thời gian lập kế hoạch, giới hạn tri thức ở E0 và sửa các lỗi routing do review phát hiện (§4).
10. **Triage là heuristic có bằng chứng**, không phải phân tích root-cause ở RTL. Các RTL candidate chưa được tính là bug.

---

## 9. Đề xuất bước tiếp theo

1. **Đo trực tiếp giả thuyết về tỷ lệ chi phí.** Giữ nguyên các nhánh, thay đổi chi phí mỗi testcase (chương trình dài hơn, `max_cycles` lớn hơn hoặc sau này dùng VCS), và chạy ablation về Agent: effort thấp, mô hình nhẹ hơn, chỉ gọi Agent khi bão hòa (Agent + UCB lai). Mục tiêu là tìm điểm mà chất lượng lựa chọn bắt đầu thắng.
2. **Tăng số seed** (≥10) và kéo dài ngân sách (30–60 phút); báo cáo khoảng tin cậy và kiểm định cặp.
3. **Mở rộng tầm với của backend theo đúng API thật:**
   - Profiling `medeleg` cho Cascade trên harness WT, để bật privilege.
   - Nhóm CSR `supervisor` của DRVFuzz (khóa TOML upstream có sẵn).
   - Sinh property BMC từ predicate của sampler cho các hole STATE.
4. **Triage các RTL candidate FPU** bằng mô hình tham chiếu chính xác cho div/sqrt/fma, đối chiếu với các lỗi CVA6 mà bài báo DRVFuzz đã báo cáo và với issue upstream của cvfpu. Không sửa RTL.
5. **Benchmark bug-injection** có ground truth (kiểu Encarsia) cho CVA6, để đánh giá khả năng tìm bug khi DUT không còn bug mới.
6. **Giảm overhead framework** (oracle, nén), để so sánh thời gian phản ánh đúng chi phí backend.
7. **Sửa các test riscv-dv PyFlow đang lỗi** để nhánh tham khảo có ý nghĩa hơn. Khi có VCS thì bổ sung regression constrained-random đầy đủ.
8. **DirectedFP / LLM_DIRECTED:** giữ làm baseline riêng của hướng B. Kết quả lần này cho thấy bốn bin của nó cũng đạt được bằng backend gốc, nên hướng B nên được so với nhánh điều phối, không thay thế nó.

---

## Phụ lục: tái lập

```bash
cd ~/fusiondv-r7-wip
python3 r7/bench/build_checkpoint_e0.py                       # E0 = 1935/812/621
cd fusiondv-cva6-integration-v110/tools && python3 -m unittest test_fusiondv_orchestrate
cd ~/fusiondv-r7-wip
python3 r7/bench/run_bench.py --phase <tên> --checkpoints E0 R7 --seeds 2 3 4 --seconds 600 \
        --arms claude drvfuzz cascade bmc round_robin ucb
python3 r7/bench/triage_bench.py <tên>
r7/bench/.venv-plot/bin/python r7/bench/analyze_bench.py <tên>
```

Dữ liệu thô: `r7/bench/runs/main1/` (6,9 GB) và `r7/bench/runs/ref_rvdv/`. Mỗi testcase có đầy đủ:
- quyết định và packet (`round_*/context.json`, `decision_*_request/response.json`);
- argv/env/TOML đã áp dụng, `tool_echo`, ELF;
- trace DUT/Spike đã nén, `native_bins.json`, `attempt.json`;
- `events.jsonl`, `summary.json`, `triage.json`.
