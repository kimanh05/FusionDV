# Audit lại coverage native CVA6 trên WSL — 05/11/2026

**Kết quả của binary gắn với checkpoint Work** — 1.651/2.020 observed (**81,73%**) và 1.396/2.020 validated (**69,11%**). Mẫu số tăng 280 bin sau audit. Bảy ca FAIL tái hiện bằng đúng ELF gốc. Đợt directed theo policy đã chốt chạy 19 ca dương và 19 negative control, bổ sung 23 validated bin. Các bin mới được xác minh đều đã từng observed.

## Xác định cấu hình và mốc so sánh

Binary `work-ver-cov/Variane_testharness` có SHA-256 `037ec267263e5e9313e7be5f039aa402dcce4ccdf0bea7c826767a4e3b1e5973`. Dependency file `work-ver-cov/Variane_testharness__ver.d` xác nhận file build là `core/include/cv64a6_imafdc_sv39_config_pkg.sv` **(WT)**. File người dùng chỉ định là `core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv`. Hai file cùng bật C, Zcb, A, B, cùng tắt H, có hai cổng commit và tám PMP entry. Chúng khác loại D-cache, độ rộng ID giao dịch và số load-buffer entry. Xem `config_diff.patch` và `build_provenance.json`. Tất cả số liệu thực nghiệm trong báo cáo là của WT. Lượt build/replay trên HPDcache còn mở.

`core/Flist.cva6:59–60` lấy package theo `TARGET_CFG`, được export tại `Makefile:94–95`. Lệnh Verilator ghi trong `Variane_testharness__verFiles.dat` dùng `--coverage-user` và `src/cov/cva6_cov.f`, không có macro `CVA6_COV_KEEP_NA` hay `CVA6_COV_ARIANE_SOC_MAP`. Model dùng map mặc định VtCPU tại `src/cov/cva6_cov_pkg.sv:154–180`. Đối chiếu set và key native của observed/validated từ seed, rồi kiểm chính xác từng file native được merge trong đợt mới.

| Mốc | Observed | Validated | Chưa observed | Chưa validated |
|---|---:|---:|---:|---:|
| Số công bố trước, scope tạm 1.740 | 1.633/1.740 · 93,85% | 1.358/1.740 · 78,05% | 107 | 382 |
| Seed cũ tính lại theo policy audit | 1.651/2.020 · 81,73% | 1.373/2.020 · 67,97% | 369 | 647 |
| Sau test mới, cùng policy 2.020 | 1.651/2.020 · 81,73% | 1.396/2.020 · 69,11% | 369 | 624 |

Seed là `reports/directed_standard_irq_followup_20261105/{observed,validated}.dat`. Tính lại trên seed phục hồi 18 observed và 15 validated đã có provenance, trước khi cộng bất kỳ test mới nào. Mức 93,85% của policy cũ không đạt lại khi dùng mẫu số đã audit. Các số validated kế thừa từ seed theo kế toán của phiên cũ. Đợt này kiểm key và hash của seed, đồng thời kiểm oracle từng bin mới.

## Toàn bộ 479 dòng từng bị loại

`audit_479.tsv` ghép từng ID với native file, dòng, cột, số hit seed, hash collector, điều kiện, chính sách cũ và quyết định mới. Có 193 `CONFIRMED_NA`, 6 `NATIVE_IGNORE`, 108 `TESTBENCH_LIMIT_ONLY` và 172 `SUSPECT/UNPROVEN`. Hai nhóm cuối trở lại mẫu số. Các dòng suspect còn thiếu chứng minh end-to-end cho predicate tương ứng. Trong 279 bin mà báo cáo cũ xếp vào nhóm cross/cấu hình, 193 có điều kiện sampler đủ chặt để giữ loại và 86 trở lại mẫu số. Audit này chưa phê duyệt bug waiver nào.

| Nhóm lý do cũ | Giữ loại | Phục hồi | Căn cứ hoặc phần cần xác minh |
|---|---:|---:|---|
| HPM index × scenario | 127 | 0 | `src/cov/perf_cov.sv:145–171` chỉ phát RD0/WARL ở index >8, và chỉ phát machine read/write, event mapping hoặc lower-privilege scenario của cross ở 3–8. `core/perf_counters.sv:151–232` xác nhận phạm vi storage. CSR privilege check là đường riêng tại `core/csr_regfile.sv:2184–2219`. Giá trị counter đã triển khai có thể bằng 0, khi đó sampler vẫn ghi machine read. CSR lower privilege 9–31 vẫn cần kiểm hành vi kiến trúc ngoài các cặp model này. |
| Compressed operand form | 32 | 31 | Với 32 cặp `reg_only`, opcode không nằm trong whitelist phân lớp immediate và `ic_v` giữ 0 tại `src/cov/compressed_cov.sv:37,92–107`. Còn 31 cặp zero/SP/compact cần lần tiếp raw encoding → decoder → mnemonic → thanh ghi mà collector lấy. |
| CSR binary field × 2/3 | 16 | 0 | Sampler zero-extend các trường một bit nên giá trị tối đa là 1. `src/cov/csr_cov.sv:69–85,154–176`. |
| Operand source của LUI/AUIPC | 10 | 0 | `src_ok=0` với hai opcode, làm `iff(ocls_v)` false. `src/cov/rv64i_cov.sv:32,46–48,92–96`. |
| Signed overflow × unsigned DIV/REM | 8 | 0 | Điều kiện `iff` chỉ cho DIV/REM/DIVW/REMW qua, kể cả nhánh no_overflow. `src/cov/m_ext_cov.sv:31–48`. |
| Native ignore gốc | 6 | 0 | Khớp chính xác sáu ID có `bin_type=ignore`. Xem chi tiết bên dưới. |
| Vùng harness thiếu hoặc lệch | 0 | 108 | 18 UART, 48 clock/reset/peripheral, 26 cache-controlled và 16 CLINT alias. Địa chỉ UART model là 0x10020000, harness là 0x10000000. 0x02010000 nằm trong cửa sổ CLINT của harness. Việc thiếu peripheral đích chỉ giới hạn hành vi thiết bị. Các bin lấy mẫu địa chỉ hoặc kết quả lỗi vẫn cần đối chiếu theo từng đường truy cập. `src/cov/cva6_cov_pkg.sv:154–180`, `corev_apu/tb/ariane_soc_pkg.sv:39–62`, `corev_apu/tb/ariane_testharness.sv:529–538,567–568`. |
| Custom CSR, FENCE.T | 0 | 86 | 17 CSR và 69 custom extension. Phục hồi bảo thủ trong model native. Giới hạn đợt test mới ở CSR chuẩn. Spike hiện tại thiếu oracle cho semantics custom. |
| FP boundary của FMV/FCVT | 0 | 32 | 8 FMV, 8 integer-to-FP ngoài kiểu nguồn, 16 FP↔FP hoặc FMV không có biên integer theo lý do cũ. Cần chứng minh đường phân lớp biên trong collector F/D cho từng opcode. Các lỗi FDIV/FSQRT giữ riêng. |
| ROM/MMIO atomic × capability hoặc aq/rl | 0 | 11 | 3 kind×BootROM, 8 aq/rl×non-RAM. Cần tách việc phát mẫu ở địa chỉ khỏi việc thiết bị hỗ trợ atomic và trap kỳ vọng. |
| ECALL S/M → S, M interrupt → S | 0 | 8 | 2 ECALL, 6 IRQ. Cần chứng minh mask delegation, source privilege và cách collector gán scenario ở đúng thời điểm. |
| CSR unimplemented × commit, MPP=2 | 0 | 4 | 3 CSR commit cần kiểm tra classifier unimplemented đối chiếu decode. MPP=2 cần chứng minh qua tất cả đường cập nhật và sample, kể cả khi RVH=0. |
| **Tổng** | **199** | **280** | **Mẫu số 2.219 − 199 = 2.020.** |

### COVERIGN và ba điểm dễ đọc sai

- `coverign_review.tsv` giữ đủ 287 ID ứng viên, source hash và trạng thái hit theo seed hiện tại. Một conflict duy nhất, `cg_compressed.cross_c_alu_imm.c_nop_x_non_corner_legal`, có count 14 observed và 14 validated. Clause `nop_imm` tại `src/cov/compressed_cov.sv:50–51` không thể dùng để loại hàng loạt. Hai directed hint kiểm thử min/max đều chạy đúng trace nhưng collector chưa hit hai bin đích.
- Sáu native ignore là `AMO_region_denied`, `LRSC_region_denied`, `cause0_instruction_address_misaligned`, `required_but_not_cleared`, `issue_2` và `target_mismatch`. Hai bin đầu là mục PMA data-side trong model, khác PMP deny. IALIGN=16 với C đang bật giải thích mục instruction-address-misaligned. Hai checker `required_but_not_cleared` và `target_mismatch` giữ vai trò chẩn đoán. Trạng thái native ignore của chúng không đóng lỗi RTL tương ứng.
- `issue_2` có 0 hit và bị giới hạn bởi `ISSUE_WIDTH=1` tại `core/include/ariane_pkg.sv:41`. `retire_2` có 39.681 observed samples và 36.621 validated samples trong seed. Cổng commit thứ hai có thật. Xem `src/cov/superscalar_cov.sv:21–26,42` và hai config package.
- `pmpcfg2_entries8_15` có 8 observed samples trong seed. `core/csr_regfile.sv:816,1612` decode CSR 0x3A2, trong khi `:2490–2497,2575–2590` buộc các entry có index ≥8 về 0. Sampler `src/cov/pmp_cov.sv:44–46,272` đếm truy cập CSR. Test mới với Spike `--pmpregions=8` đọc 0 trước và sau ghi, và đọc lại 0x1f từ `pmpcfg0` làm đối chứng. Bin đã validated ở seed nên không tính thêm.

## Bảy ca FAIL chạy lại đúng byte ELF

Cả bảy ghi `tohost=3` trên DUT và `tohost=1` trên Spike. ELF sao chép có SHA-256 khớp từng ELF gốc trước khi chạy. Các sai lệch đều có bằng chứng trước nhánh ghi FAIL. Không cấp credit từ replay FAIL.

| Test | Sai lệch tái hiện | Phân loại |
|---|---|---|
| `lr_misaligned` | Đọc `mcause=6` trên DUT, Spike = 4, cùng PC 0x80000048. | DUT gán cause của store cho LR. `core/load_store_unit.sv:596`, `DEV_071_LR_STORE_CAUSE`. |
| `lr_pmp_denied` | `mcause=7` trên DUT, Spike = 5, cùng PC 0x80000068. | DUT/PMP store classification. `core/load_store_unit.sv:280–287`, `core/mmu_sv39/mmu.sv:350–358,394–426`. |
| `lr_pmp_readonly` | Spike retire LR tại 0x80000058, trả 0xabcdef. DUT rẽ sang fail handler. | `DEV_060_LR_PMP_CHECKED_AS_WRITE` và `DEV_071_LR_STORE_CAUSE`. PMP read-only là setup chủ ý. |
| `unmapped_read` | 0x50000000, DUT ghi log `R Response Errored` nhưng load tại PC 0x8000002c vẫn retire. Spike trap load access fault. | Sai lệch tích hợp DUT/AXI error propagation. Địa chỉ nằm ngoài map, default port tắt. Harness thấy lỗi response tại `ariane_testharness.sv:689–698`. Vị trí RTL làm mất lỗi còn mở. |
| `unmapped_write` | Cùng địa chỉ, log `B Response Errored` nhưng store vẫn retire. Spike trap store access fault. | Cùng đường tích hợp cần khoanh vùng riêng cho B channel. |
| `zext_h` | DUT illegal tại 0x80000028; Spike chạy 0x080343bb và ghi x7=0xbeef. | DUT decode RV64. `core/decoder.sv:754` có ZEXTH trong OpcodeOp, còn nhánh OpcodeOp32 tại `:809–824` thiếu cặp funct7=4/funct3=4. |
| `compressed_zext_h` | DUT illegal tại 0x80000028; Spike chạy 0x9c69 và ghi x8=0xbeef. | `core/compressed_decoder.sv:610–623` mở rộng sang OpcodeOp32, đi vào cùng đường decode còn thiếu. ISA Spike bật Zbb và Zcb cho ca này. |

FSQRT/FDIV, trap tval, PMP TOR và ZEXT.H tiếp tục là lỗi hoặc mục cần điều tra, theo trạng thái `BUG_WAIVER_PENDING` nếu dùng cơ chế waiver sau này. Chúng vẫn trong phạm vi applicable. Chưa tái hiện PMP TOR hay chạy lại bộ FP trong đợt này.

## Directed mới và provenance

| Họ test | Kết quả và oracle | Credit mới |
|---|---|---:|
| 9 ca ALU operand all-ones | CVA6/Spike strict trace khớp, kết quả GPR có giá trị tính trước và negative control đảo điều kiện. | 9 |
| `mcycle`, `minstret` | Check CSR inhibit bit, ghi 0x1234, giữ nguyên khi inhibit rồi tăng sau khi bỏ inhibit. Bộ kiểm độc lập đọc lại bốn writeback RVFI và kiểm bất đẳng thức. Spike build này đọc `mcountinhibit=0` sau khi set bit, dừng trước phần đo. Credit chỉ cho bốn bin read/write đã nhắm và đã hit. | 4 |
| HPM3, HPM4, HPM5 | Ghi và đọc hai giá trị 0x12345, 0x5a. RVFI kiểm cả hai giá trị, đối chứng dừng sau lần đọc đầu. Spike build này đọc 0 từ các CSR đó. Credit chỉ cho read/write của từng counter. | 6 |
| PMP NA4 | DUT đọc lại 0x1f sau ghi 0x17, Spike đọc 0x17. Oracle độc lập kiểm readback DUT, nhất quán với điều kiện từ chối NA4 ở `core/csr_regfile.sv:2577–2582`. Đối chứng đảo kỳ vọng thất bại trên DUT. | 3 |
| PMP cfg2 | DUT và Spike cùng PASS, strict trace khớp; đối chứng cả hai FAIL. Bin đã validated. | 0 |
| C.NOP min/max | DUT/Spike strict trace khớp, đối chứng cả hai FAIL. Hai bin đích không hit. | 0 |
| C.EBREAK | Hai bên đọc cause 3 và EPC 0x80000024. Đối chứng cố ý đòi cause 4 và thất bại trước khi đọc EPC. Native chỉ hit bin cause3, nên chỉ credit cause. Giữ `DEV_074_EBREAK_TVAL` mở. | 1 |

19/19 ca dương DUT ghi PASS, 19/19 đối chứng DUT ghi FAIL. Spike ghi PASS cho 13/19 ca dương. Sáu ca lệch Spike là hai counter inhibit, ba HPM storage và PMP NA4. Credit cộng theo exact target hit và oracle đã kiểm. Native merge giữ nguyên tập 2.219 key, đếm bin hit theo set và bỏ dữ liệu của negative controls khỏi merge.

## Việc còn mở

1. Xác nhận scope riêng cho HPDcache bằng binary có dependency đúng. Giữ số liệu WT làm mốc riêng vì cấu hình cache có thể làm đổi hành vi MMIO và AXI error.
2. Trong 369 bin chưa observed, ưu tiên trap context và PMP có điều kiện tái hiện được. Với ca trap dùng cause/EPC/privilege và kiểm đường tval độc lập. Với PMP TOR khóa entry, kiểm cả hai phía của biên và readback WARL. Với CLINT/PLIC dùng xác nhận clear/rearm và chống retrigger. `remaining_after.tsv` chứa toàn bộ 624 bin chưa validated, có cột observed count để tách nhóm 369 chưa hit.
3. Điều tra vì sao C.EBREAK có trap nhưng thiếu hit ở `cg_compressed.cp_c_ctrl_opcode.c_ebreak`; collector yêu cầu `raw_vld && is_c && cmn == C_EBREAK` tại `src/cov/compressed_cov.sv:123–126`. Rà tiếp các predicate suspect theo exact ID trước khi thay policy.

## Tái hiện và kiểm toàn vẹn

Chạy từ thư mục workspace đang mở trong WSL. Mỗi lệnh tạo thư mục mới cho mô phỏng. Runner dùng một worker tuần tự.

```bash
export PYTHONDONTWRITEBYTECODE=1
d=FusionDV_Work_20261105/reaudit
f="$HOME/fusiondv-cva6-integration-v110"
stamp=$(date -u +%Y%m%dT%H%M%SZ)
python3 "$d/audit.py"
python3 "$d/replay_exact.py" "$f/reports/reaudit_exact_$stamp"
python3 "$d/directed.py" "$f/reports/reaudit_directed_final_$stamp"
python3 "$d/finalize.py"
python3 "$d/config_diff.py"
```

Bản chạy chính lưu tại `reports/reaudit_exact_20261105T084758Z` và `reports/reaudit_directed_final_20261105T085152Z` trong FusionDV. Gói `evidence_wsl.tar.gz` gồm nguồn assembly, ELF, log compile, lệnh chạy, stdout, trace DUT/Spike, per-test native coverage, policy và seed. Coverage validated cuối nằm trong `adjudicated/validated.dat`, quyết định cause3 trong `adjudicated/decision.json`. `protected_sha256.json` giữ pins đã kiểm sau merge.

- E0 SHA-256 `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836`.
- C70 SHA-256 `424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc`, khớp archive gốc trong WSL và bản workspace.

