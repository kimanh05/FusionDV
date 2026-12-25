# FusionDV R7 (bản làm việc) · Độ tin cậy coverage CVA6 PULP WT

Ngày 08/11/2026. Thư mục: `~/fusiondv-r7-wip`, giải nén từ `FusionDV_Mentor_20261106_Agent_BMC_WT_R6.zip` (SHA `68d5396b…`). Bản R6, ZIP gốc và mọi evidence cũ không bị sửa: `check_r7_offline.py` xác nhận 0 tệp `evidence/` và `wt_evidence.json` thay đổi. Đây chưa phải bản phát hành.

## 1. Kết luận

| Mục | Kết quả |
|---|---|
| Credit R6 | 1.623 bin |
| Giữ credit, có bằng chứng so sánh theo từng lớp | **1.538** |
| Giữ credit chỉ nhờ bằng chứng mới của R7 | 2, đã tính trong 1.538: `FCVT_W_S_x_zero` (bằng chứng cũ sai do lỗi NaN-box) và `FCVT_W_D_x_zero` (bằng chứng cũ không sai nhưng không qua gate theo lớp) |
| Thu hồi | **0** |
| Chờ quyết định (PENDING), chưa trừ | **85** |
| Promote theo yêu cầu của bạn | 1 (`FCVT_S_WU_x_max_in_range`) |
| Đủ điều kiện, chờ bạn duyệt | 11 |
| Số chính thức đề xuất | **1.624/2.020 (80,40%)**: 1.623 cũ, không trừ bin nào, cộng 1 bin đã promote |
| Số đã chứng minh theo gate R7 | **1.539/2.020 (76,19%)**: 1.538 KEEP + 1 promote |

Không bin nào bị trừ. 85 bin PENDING vẫn nằm trong 1.624 cho tới khi bạn quyết định, vì chúng chưa bị chứng minh sai mà chỉ chưa có oracle phù hợp.

Nguồn: `r7/audit_result/credit_ledger.json`, `ledger.tsv`, `pending_bins.tsv`, `configs/wt_r7_checkpoint.json`.

## 2. Yêu cầu 1: `FCVT_S_WU_x_max_in_range`

Oracle riêng: `r7/oracles/promote_fcvt_s_wu_max.py`, kết quả `r7/oracles/fcvt_s_wu_max/promotion.json`.

- **Kích thích:** 30 lệnh `fcvt.s.wu`, gồm 3 mẫu bit cao (`0x00000000`, `0xFFFFFFFF`, `0x12345678`) × 5 chế độ làm tròn × rm tĩnh và DYN.
- **Kỳ vọng:** tính bằng `tools/cva6_fp_ref.py`, số học nguyên chính xác, độc lập với Spike và DUT. RNE/RUP/RMM cho `0x4F800000`, RTZ/RDN cho `0x4F7FFFFF`, luôn NX.
- **Đã kiểm, đạt cả 8 tiêu chí:**
  - Self-check trong assembly.
  - Lockstep với Spike.
  - Operand, rounding, kết quả và fflags của từng lệnh, đọc từ commit log của DUT.
  - Native count bằng đúng 30.
  - 5 nhóm đối chứng âm (`0xFFFFFFFE`, `0x7FFFFFFF`, `0x80000000`, `1`, `0`) không nổ bin.
- **Audit:** ELF này cũng qua audit trên DUT R7 cuối, ra KEEP (`r7:oracle:fcvt_s_wu_max`). Claude cũng tự đạt bin này trong một campaign (`r7:claude:round4`).

## 3. Yêu cầu 2: lỗi NaN-boxing trong sampler

**Phạm vi.** Đây là tóm tắt; danh sách đầy đủ ở `r7/provenance/nanbox_scope.json`.

- `f_ext_cov.sv` dùng `src[31:0]` mà không kiểm NaN-box, tại 4 vị trí:
  - `bnd_mask` cho F→I.
  - `f32_cls` cho phân loại toán hạng arith và misc.
  - `fma_disc_s`.
- Không bị ảnh hưởng: FLW/FSW/FMV dùng bit thô, I→F đọc số nguyên, nhánh D dùng đủ 64 bit.

**Sửa.** Bản vá `r7/build/patches/0002-sampler-nan-boxing.patch` thêm hàm `f32_unbox`: toán hạng không NaN-box được đọc như canonical NaN. Khai báo covergroup giữ nguyên dòng, nên khóa native bin không đổi.

**Dựng lại DUT:**
1. Nguồn đã build ra DUT ghim lấy từ host. `src/cov` trong ZIP R6 lệch 3 tệp so với nguồn đã compile; `__verFiles.dat` của Verilator xác nhận 285/285 tệp host khớp.
2. Lệnh Verilator lấy từ `__verFiles.dat`. Build chạy trong mount namespace riêng để giữ đường dẫn tuyệt đối mà không ghi vào cây host (`r7/build/build_dut.sh`).
3. Kiểm tương đương:
   - Bản dựng lại chưa sửa (null rebuild) giống DUT ghim trên 68/68 ELF về mã thoát, coverage và RVFI.
   - Bản thêm log thụ động cũng 68/68.
   - DUT R7 cuối `62842db5…` đặt tại `riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/`.

**Tác động.** Chạy bản có log và bản đã sửa trên 822 ELF: khóa bin giống nhau ở cả 822, 52 ELF thay đổi, đúng 28 bin `f_ext` đổi số đếm. Bin qNaN tăng, xác nhận có cả chiều bỏ sót hit (`r7/sampler_delta/result.json`).

**Audit lại credit:** đúng 1 bin có bằng chứng gốc bị chứng minh là sai.

- `FCVT_W_S_x_zero`: bằng chứng duy nhất là R2 r1. Ở đó `ft1 = 0x40B0000000000000` không NaN-box, Spike đặt NV và kết quả đổ vào x0.
- Bằng chứng mới `r7/oracles/verify_fcvt_w_s_zero.py`: 10/10 lệnh +0/−0 đúng NaN-box đều đạt.
- Ca âm dùng operand không NaN-box: sampler R6 nổ 15/15 lệnh, sampler R7 nổ 0/15.
- Kết luận: bin **giữ credit, đã thay bằng chứng**.
- `FCVT_W_D_x_zero` cũng chỉ còn được giữ nhờ bằng chứng mới (`r7/oracles/build_fcvt_w_d_zero.py`). Bằng chứng cũ của bin này không sai, nhưng không lượt chạy cũ nào có `FFLAGS` sạch nên không qua gate theo lớp. Cả hai bin nằm trong `kept_only_by_new_r7_evidence` của `credit_ledger.json`.

## 4. Yêu cầu 3: `gate()` và `apply_feedback()` theo từng bin

**Cách hoạt động.** `tools/cva6_oracle.py` so DUT với Spike theo từng lớp:

| Lớp | Nội dung so sánh |
|---|---|
| `COMMIT_FLOW` | Luồng commit |
| `GPR_RESULT`, `FPR_RESULT` | Giá trị ghi thanh ghi |
| `FFLAGS` | Cờ của từng lệnh |
| `STORE_MEM` | Store, chuẩn hóa theo độ rộng truy cập; AMO/SC chỉ tính khi được đọc lại vào thanh ghi |
| `LOAD_MEM` | Địa chỉ load |
| `CSR_STATE` | Giá trị CSR sau khi ghi |
| `TRAP`, `TRAP_TVAL`, `INTERRUPT` | Sự kiện trap và interrupt |
| `MIP_READ` | Trạng thái pending đã được đọc và so |

Bin chỉ được validate khi mọi lớp nó cần đều PASS, hoặc VACUOUS nghĩa là cả hai bên đều không có sự kiện. Có ba ngoại lệ:
- `MIP_READ` không chấp nhận VACUOUS: phải có lần đọc `mip` được so, hoặc interrupt được nhận và được so, cho thấy nguồn đang pending.
- `FP_OPERAND_BOX` (37 bin) không so với Spike, mà được đáp ứng nhờ sampler R7 đã ghim trong `REPLAY_SHA`.
- `MICROARCH` và `SAMPLER_ONLY` không bao giờ được validate qua Spike.

**Nguồn dữ liệu.** DUT có thêm log commit thụ động `cva6_cov_log`; log này lấy đúng những gì sampler thấy. `+cov_log` bật log; coverage và RVFI không đổi.

**Bảng lớp.** `configs/wt_oracle_classes.json` phủ đủ 2.020 bin. 15 chỉnh sửa có lý do được ghi trong khóa `r7_overrides`, ví dụ thêm `GPR_RESULT`/`FPR_RESULT` để chứng minh toán hạng của bin biên FCVT.

**Gate.** Campaign (`credit_bins`, `evaluate_round`) và audit (`r7/tools/audit_verdict.py`) dùng cùng hai hàm `cva6_oracle.run_blockers` và `cva6_oracle.unmet`.

Chặn cả lượt chạy (`run_blockers`) khi:
- DUT hoặc Spike không hoàn tất, hoặc thiếu trace.
- `COMMIT_FLOW` lệch.
- Monitor không đọc được.
- Có deviation khác `DEV_074_*_TVAL`.
- Log chứa dòng chẩn đoán.
- Riêng campaign: không hit đúng target (`TARGET_NOT_HIT`).

Chặn từng bin (`unmet`) khi:
- Có lớp bin cần mà chưa đạt.
- Bin chưa được phân loại (`NO_ORACLE_CLASS`).
- Hit chỉ nằm trong boot ROM (`OUTSIDE_COMPARE_WINDOW`).

Log commit bị cắt cụt, hoặc có trap hay ghi CSR sau tohost, làm các lớp lấy từ commit log thành PARTIAL hoặc UNAVAILABLE. Các lớp đó là `LOAD_MEM`, `FFLAGS`, `CSR_STATE`, `TRAP`, `TRAP_TVAL`, `INTERRUPT`. Commit sau tohost nằm ngoài cửa sổ so sánh.

**Resume.** Gate được tính lại từ trace đã lưu, không tin `feedback.json`. Sửa gate hoặc xóa bản ghi replay đều bị từ chối.

**Regression false credit.** Có trong `test_cva6_oracle.py`, `test_cva6_gate_gaps.py`, `test_cva6_r7_integration.py`, phủ các ca:
- NaN-box, store (dữ liệu, địa chỉ, độ rộng, một phía), AMO đọc lại.
- CSR (ghi, alias, mask, counter, CSR không log), `fflags` (sticky, từng lệnh, một phía).
- Trap (cause, epc, tval, một phía, sau cửa sổ), interrupt (code, epc, vị trí).
- Cửa sổ boot, log cắt cụt, resume giả mạo, đường dẫn làm hỏng monitor.

**Kiểm thử đột biến** (`r7/mutation/result.json`):
- Định nghĩa 236 đột biến; 204 còn khớp code hiện tại và được chạy, 32 không còn khớp nên không chạy.
- Trong 204: 194 bị bắt; 10 còn lại đã được phân tích là tương đương, dư thừa hoặc chỉ làm gate chặt hơn.
- Tính chất tính lại gate khi resume được kiểm bằng unit test, không bằng đột biến.
- Đo trước lần sửa planner ở mục 6; lần sửa đó không chạm hàm nào bị đột biến.

**Vòng rà soát đối kháng** (`r7/review/`): dựng lại sự kiện từ trace cho 317 bin KEEP rủi ro và không tìm thấy bin nào sai. Các lỗ hổng tìm được đã sửa và có test.

Vòng này chạy trên bản audit trước khi viết lại oracle, lúc đó có 1.375 KEEP. 163 bin trở thành KEEP nhờ các so sánh mới chưa được dựng lại sự kiện riêng; chúng chỉ được kiểm bằng regression và kiểm thử đột biến.

## 5. Yêu cầu 4: regression, checkpoint, script, input history

**Regression lúc tiếp quản:** 16 lỗi: 10 ở `tools/` (4 trong số đó là bài STATE thiếu `oss-cad-suite`) và 6 ở `tests/`. Không lỗi nào là lỗi framework:

| Nhóm | Số lỗi | Cách xử lý |
|---|---:|---|
| Môi trường | 5 | 4 bài STATE thiếu `oss-cad-suite`: tạo symlink, SHA của yosys khớp pin. 1 bài thiếu `PYTHONPATH` tới `src/oracles` |
| Fixture hoặc script không đóng gói | 8 | Lấy từ host |
| Test cũ | 3 | Sửa test theo hành vi hiện tại: lệch default `--num-predict`, mock sai chữ ký, đường dẫn mock |

Sau khi có fixture, 2 bài còn phụ thuộc biến môi trường provider; đã sửa để không phụ thuộc.

**Hiện tại:** log ở `r7/regression/`.
- `tools/`: 330 test, 327 đạt, 3 skip vì cần evidence live.
- `tests/`: 77 đạt.
- Bộ R6 công bố: 38 test, 37 đạt, 1 skip (bài SDK khi chạy bằng Python hệ thống).

**Checkpoint:**
- `--post-r6`: dựng lại 1.664/1.623 từ evidence R6, có kiểm SHA. Từ checkpoint này, campaign không thể nhận lại 2 bin FCVT của R6.
- `--post-r7`: 1.539 bin đã chứng minh. 85 bin PENDING mở lại để có thể validate lại; planner chỉ chọn target trong số hole có trong index.

**Script mới:**

| Script | Chức năng |
|---|---|
| `compile_index_r7.sh` | Dựng lại index |
| `run_fresh_r7.sh` | Chạy regression và hai nhánh |
| `verify_replay_r7.sh` | Kiểm resume và tamper; đã chạy, đạt |
| `check_r7_offline.py` | Kiểm offline |
| `package_r7.sh` | Đóng gói; chưa chạy |
| `make_manifest_r7.sh` | Ghi `SHA256SUMS` cho toàn bộ bản làm việc, trừ `.venv` và các cây nguồn dựng lại được; kiểm bằng `sha256sum -c SHA256SUMS` |

**Input history.** Index dựng lại hai lần cho kết quả giống từng byte; holes, crosswalk, tài liệu và contract giống bản ghim. Lịch sử dựng lại có 66 lượt chạy, so với 68 lượt trong bản ghim:
- 62 lượt chung. Các lượt này chỉ khác ở trường nguồn: dựng từ ZIP R6, thay vì ZIP R5 cộng thư mục work.
- 4 lượt R6 mới, chưa có trong bản ghim.
- **6 lượt `evidence/r5-development` không dựng lại được**, vì ZIP R5 và thư mục work R5 không còn trên máy.

## 6. Yêu cầu 5: Agent quyết định stimulus

**Cách hoạt động.**
- Với bin biên FCVT, Agent điền `stimulus_plan`: lệnh, operand, có NaN-box hay không, rounding, `frm`, tối đa 8 case.
- Python kiểm hợp lệ rồi sinh ELF.
- Kỳ vọng do `cva6_fp_ref` tính; Agent không khai được kết quả.
- Operand sai thì bin không nổ, gate chặn `TARGET_NOT_HIT`.
- Agent được từ chối target không thể đạt.

**Test chứng minh stimulus vào ELF** (`test_cva6_agent_stimulus.py`):
- Đổi operand, rounding hoặc `frm` thì ảnh load đổi; đổi boxing thì lệnh nạp operand trong assembly đổi (`fmv.w.x` thành `fmv.d.x`); cùng stimulus thì ảnh giống hệt.
- Mọi tổ hợp conversion × rounding đều assemble được.
- Trường lạ không lọt được vào plan.
- Chạy thật trên DUT: operand đúng thì validate, operand sai thì `TARGET_NOT_HIT`.

**So sánh công bằng** (`r7/runs/fair_r7/`): cùng checkpoint R7 1.539, 6 vòng, cùng DUT, chạy tuần tự.

| Nhánh | Bin mới | Thời gian | Suy luận | Bị từ chối | Chi phí niêm yết |
|---|---:|---:|---:|---:|---:|
| Deterministic (stimulus cố định) | 0 | 11,1 s | 0 s | 0 | 0 |
| Claude Opus 5.5 (`claude-code`) | 4 | 101,1 s | 93,9 s | 0 | $0,48 |

Bốn bin Claude đạt: `FCVT_S_W_x_max`, `FCVT_WU_S_x_min`, `FCVT_S_WU_x_min`, `FCVT_S_WU_x_zero`. Claude từ chối đúng 3 target không thể đạt.

**Giới hạn.** Đối chứng không có suy luận và mỗi nhánh chỉ chạy một lần. Kết quả cho thấy Agent suy ra được operand từ predicate, chưa đủ để kết luận về hiệu quả nói chung.

Lần chạy đầu `fair_r7_failed_keyerror` lộ một lỗi planner với `--post-r7`: bin PENDING không có trong index. Không có lời gọi model nào. Lỗi đã sửa và có test.

## 7. Đổi provider sang Claude

| Provider | Cách gọi | Trạng thái |
|---|---|---|
| `claude-code` | `claude -p`, dùng đăng nhập Claude Code; không tool, không MCP, không lưu phiên | **Đã chạy live** |
| `claude` | SDK `anthropic==2.6.0` (`requirements-claude.txt`, `.venv`), header `anthropic-version: 2026-10-21` | Chỉ kiểm bằng mock và bằng máy chủ HTTP cục bộ, **chưa gọi API thật vì chưa có `ANTHROPIC_API_KEY`** |

Thông số chung: `claude-opus-5-5`, effort `high`, output ràng buộc theo schema.

Riêng nhánh SDK có thêm:
- Adaptive thinking, với tóm tắt lập luận lưu vào artifact.
- Kiểm tra `stop_reason == "refusal"`.
- `fallbacks: "default"` (beta `server-side-fallback-2026-07-01`).
- `max_retries=0`, để `--llm-timeout` giới hạn từng lượt thử.

Nhánh `claude-code` không cấu hình thinking. Một lần từ chối ở nhánh này hiện ra dưới dạng lỗi thiếu structured output và bị validator loại.

Provider mặc định được chọn theo thứ tự:
1. `FUSIONDV_PROVIDER`, nếu đặt.
2. `claude` (SDK), nếu có `ANTHROPIC_API_KEY` hoặc `ANTHROPIC_AUTH_TOKEN`.
3. `claude-code`.

Vì vậy, ngay khi bạn đặt API key, lệnh mặc định ở mục 9 sẽ chuyển sang nhánh SDK. Nhánh này chưa được chạy live.

Khi có fallback, `selected_by` ghi model thực tế đã trả lời. Qwen vẫn dùng được bằng `--provider windows-ollama` để tái lập R6.

## 8. Phát hiện về DUT và dữ liệu, cần xử lý tiếp

**1. FPU div/sqrt lệch so với Spike** (`r7/audit_result/fpu_findings.json`). RTL không bị sửa. Mức bằng chứng khác nhau theo từng loại:

| Phát hiện | Mức bằng chứng |
|---|---|
| Sai làm tròn: 28 ca, chỉ ở RDN/RUP/RMM | **Đã phân xử bằng số học chính xác: DUT sai, Spike đúng** |
| `FSQRT.S` với operand không NaN-box trả +0 thay vì canonical NaN | Quan sát trên trace, 4 dòng |
| `FDIV.S` với operand không NaN-box | **Chưa quan sát.** Chỉ suy ra từ RTL: trong `fpnew_divsqrt_multi.sv`, cổng `is_boxed_i` khai báo mà không dùng |
| Bật OF khi operand là vô cực (60 dòng) và bật UF khi kết quả chính xác (20 dòng) | Lệch với Spike. Theo phân tích của tôi, Spike đúng theo quy tắc IEEE 754/RISC-V, nhưng công cụ chưa phân xử tự động |

**2. `mstatus.MPP`:** DUT giữ giá trị dành riêng 2, Spike hợp pháp hóa (WARL).

**3. `src/cov` trong ZIP R6 lệch 3 tệp** so với nguồn đã build DUT ghim (`atomic_cov`, `cva6_cov_top`, `pmp_cov`).

**4. Mẫu số 2.020 chứa 99 bin có `ignore_bins`** trong nguồn SV, trong đó 4 bin đã có credit. Đây là quyết định của bạn; tôi chưa đổi.

**5. 85 bin PENDING theo nhóm** (lý do chi tiết ở `pending_bins.tsv`). Có 43 bin có nguồn gốc credit thủ công:

| Nhóm | Số bin | Lý do |
|---|---:|---|
| `sv39` | 17 | Lấy mẫu ở PTW/TLB, không có tham chiếu |
| `csr` | 16 | CSR cache 0x7C0/0x7C1 nằm ngoài ISA của Spike |
| `perf` | 16 | HPM |
| `memory_map` | 15 | Vùng 0x02010000 khác giữa DUT và Spike, hoặc chỉ có trong lượt chạy bị loại |
| `superscalar` | 9 | Sự kiện vi kiến trúc |
| `reset_boot` | 4 | Trước cửa sổ so sánh |
| `interrupt` | 3 | Trước cửa sổ so sánh |
| `pmp` NA4 | 3 | Chỉ có trong lượt chạy bị loại |
| `fence` và `fence.t` | 2 | `fence.i` chỉ có trong lượt chạy bị loại; `fence.t` là lệnh tùy biến, không có tham chiếu |

**6. Benchmark C70** có 193 bin chưa được phân loại oracle, nên không thể validate.

## 9. Lệnh chuẩn

```bash
cd ~/fusiondv-r7-wip
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1
bash setup.sh                      # SHA256SUMS, chuỗi checkpoint, preflight
python3 -B check_r7_offline.py     # R6 evidence không đổi, pin DUT
(cd fusiondv-cva6-integration-v110/tools && ../../.venv/bin/python -m unittest discover -p 'test_*.py')
F="--post-r7 --wt-evidence $PWD/wt_evidence.json --rounds 6 --plateau 0 --timeout 90 --llm-timeout 240 \
   --seconds 1500 --max-cycles 30000 --agent-retries 1 --agent-fallback stop"
bash run.sh campaign $F --provider deterministic --out runs/my_det
bash run.sh campaign $F --out runs/my_claude          # claude-code; đổi sang SDK nếu ANTHROPIC_API_KEY đã đặt
bash verify_replay_r7.sh <nhánh deterministic --rounds 2>
bash r7/run_audit.sh && python3 -B r7/tools/audit_verdict.py && python3 -B r7/tools/make_ledger.py
python3 -B r7/mutation/run_mutants.py 9
r7/build/build_dut.sh <nhãn> r7/build/patches/r7-dut.patch    # dựng lại DUT R7
```

## 10. Cần bạn quyết định trước khi phát hành

1. **Số chính thức:** dùng 1.624 (giữ 85 bin PENDING) hay 1.539 (chỉ bin đã chứng minh).
2. **11 bin đủ điều kiện** trong `credit_ledger.json` (`awaiting_decision`): có promote không.
3. **99 bin `ignore_bins`** trong mẫu số.
4. **Có lập bản phát hành R7 không** (`package_r7.sh`).

Một việc độc lập với 4 quyết định trên: muốn kiểm nhánh `--provider claude` bằng API thật thì cần cấp `ANTHROPIC_API_KEY`.
