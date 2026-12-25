# Điều tra và replay strict-scoped CVA6–Spike — 01/11/2026

## Kết quả thực tế

Đã kiểm tra lại và replay **31 Assembly + 15 E1 chưa đạt**, dùng nguyên ELF đã lưu và xác minh SHA; không tái sinh test. Runner/audit mới nằm riêng trong `/home/kiman/fusiondv-cva6-integration-v110/reports/strict_reaudit_20261101T101727Z`. Các file gốc, baseline E0/E1, expected, RTL, known issues và reference logs cũ được giữ nguyên.

| Chỉ số | Trước | Sau |
|---|---:|---:|
| Raw observed snapshot | 1516/2275 (66,64%) | 1516/2275 (66,64%), giữ riêng |
| Historical PC-filter snapshot | 1199/2275 (52,70%) | Giữ nguyên số lịch sử; không dùng thay strict |
| Strict-scoped validated unique | 750/2275 (32,97%) | **1195/2275 (52.53%)** |
| Bin unique bổ sung có bằng chứng | — | **445** |
| Full architectural accepted | 0 | **0**, không promote signoff |

Union sau audit có 1194 bin thuộc raw snapshot, 1 bin nằm ngoài snapshot. Không giả định replay có cùng coverage với lượt cũ: mỗi lượt debug-disabled dùng native coverage **mới của chính lượt PASS**. Nếu có bin ngoài raw snapshot, chỉ số raw 1516 vẫn là snapshot lịch sử; không đổi nó ngầm thành union mọi replay.

| Nguồn | Strict cũ | Khôi phục từ nhóm chưa đạt | Strict cuối | Unique bin riêng nguồn |
|---|---:|---:|---:|---:|
| A | 5/36 | 31 | 36/36 | 675 |
| E1 | 17/32 | 12 | 29/32 | 402 |
| E0 | 201/201 | 0 | 201/201 | 661 |

Không cộng các unique bin riêng nguồn trực tiếp: chúng giao nhau. `final_bins.tsv` lưu membership từng tập trên đúng 2275 tên bin. FAIL, timeout và FCVT NV quarantine không được cộng. Bin đã có chứng cứ PASS khác vẫn được giữ nhờ chứng cứ PASS ấy.

## 31 Assembly: debug thật từ môi trường, không phải commit giả để lọc bỏ

Kiểm tra đồng loạt: 31/31 first mismatch đều là RTL mode 2 PC 0x800; 0/31 opcode Spike bị ngắt là EBREAK/C.EBREAK. First debug cycle trong tracer thứ hai nằm từ 508 đến 743 (sau delay 500), chi tiết từng run ở classification.tsv. Toàn bộ 31 trace cũ có commit privilege 2 ở vùng debug trước **first tohost**; không phải sự kiện sau termination. Parser strict giữ chúng và do đó từ chối đúng. `classification.tsv` và `root_causes.json` liệt kê từng run, first divergence, cửa sổ RVFI, dòng cycle từ tracer thứ hai và lệnh Spike tại PC bị ngắt.

Ví dụ `m_ext_semantics`: last program commit PC `0x8000015c`, cycle 497. RVFI ghi `exception @ 0x80000160`, rồi mode 2 PC `0x800`, opcode `0x00c0006f`; Spike ở PC `0x80000160`, opcode `0x10fe0e13`, x28=`0x6dcba9876543210f`. Tracer chu kỳ độc lập ghi debug entry cycle 509. Lệnh bị ngắt là lệnh ALU bình thường, không phải EBREAK. Parser cũ xóa PC thấp nên đã che mất luồng debug.

Bằng chứng nguồn (bản sao có SHA trong `source_evidence/`):

- `ariane_testharness.sv:161`: mặc định debug_enable=1 khi không có plusarg debug_disable. Các command receipts Assembly/E1 cũ không truyền plusarg này.
- `ariane_testharness.sv:239–250`: `DmiDelCycles=500`; debug_req_core được mở sau counter delay và bị gate về 0 khi debug_disable được bật.
- `SimDTM.cc`: debug_tick tạo đối tượng dtm_t và gọi dtm->tick. `fesvr/dtm.cc:99–115` ghi DMCONTROL HALTREQ; producer_thread gọi halt(0), get_xlen(), resume(0) trong khởi tạo; reset có fence_i/halt-resume và cập nhật DPC.
- `csr_regfile.sv:1921` xử lý DEBUG_REQUEST riêng với breakpoint/illegal/interrupt thông thường.
- `rvfi_tracer.sv`: dòng commit chỉ được in từ rvfi_i.valid. Do đó các dòng debug trong RVFI trace là commit DUT có thực trong môi trường này, không phải text được parser tự chèn. Dòng exception dùng case cause 0–7, không có default; chữ trống/stale không đủ để suy ra illegal instruction.

Can thiệp kiểm chứng duy nhất cho nhóm debug là thêm **`+debug_disable=1`** vào lệnh RTL của runner mới; không chỉnh RTL, opcode, GPR, privilege hay ELF. Spike command/profile của nhóm này giữ nguyên. So toàn bộ ordered PC/opcode/privilege/GPR/FPR từ entry đến first tohost. Đây là sửa cấu hình harness cho phép so ISA không có external halt không được kích thích tương ứng ở Spike; không phải waiver debug ISA. Không dùng replay này để tuyên bố debug subsystem đã được kiểm chứng.

Kết quả từng ca nằm ở bảng dưới. Ca nào chưa PASS hoặc timeout vẫn không có validated coverage. Có 1 ca được retry với giới hạn 90 giây sau attempt đầu 45 giây; attempt đầu và trace/coverage thiếu vẫn giữ nguyên trong `replays/`, attempt sau trong `retries/`. Không lấy coverage từ attempt timeout.

Chưa có waveform raw RVFI signal arrays/DMI transaction dump trong bằng chứng lịch sử. Kết luận nguyên nhân dựa trên hai tracer, nguồn harness/DTM, command receipt và can thiệp debug_disable; không giả vờ có waveform cause/dcsr mà log không lưu. Không phát hiện thêm genuine ISA divergence của Assembly trong các ca replay đã PASS.

## 15 E1: xử lý riêng ba loại sai khác

### Misa — 3 ca, sai profile reference có thể khôi phục bằng ELF cũ

First mismatch cũ PC `0x80000046`, opcode `0x30102ff3`, privilege 3, x31 RTL=`0x800000000014112f`, Spike=`0x800000000014112d`: chênh bit 1 (B). `csr_regfile.sv:278–291` tạo IsaCode từ RVB<<1; cấu hình cv64a6_imafdc_sv39 đặt CVA6ConfigBExtEn=1. Reference cũ chạy `rv64gc`, không khai báo B.

Đã thử `rv64gcb_zbc` với binary Spike cũ `cva6-pulp-v2/tools/spike/bin/spike`; cả ba bị từ chối với rc=255, Unsupported extension b. Không tính các lượt này. `misa_profiles/` giữ nguyên logs thất bại. Parser source v2 có all_subsets `mafdqchpv`, phù hợp lỗi binary; không suy khả năng của nó từ một source Spike khác.

Có binary khác sẵn trên máy `/home/kiman/riscv-tools/install/bin/spike`; không build/cài thêm. Dùng profile mới công khai **rv64gcb_zbc** dựa trên RVB DUT; source tương ứng có B=(Zba,Zbb,Zbs) và Zbc riêng. Cả ba ELF nguyên SHA chạy rc=0, first tohost=1, x31 khớp RTL và toàn bộ ordered trace khớp. Không ghi đè misa bằng parameter, không mask CSR, không sửa expected hoặc reference log cũ.

`misa_modern/*/result.json` lưu command exact, SHA binary/ELF/reference log, SHA RTL gốc; khi tổng hợp còn đối chiếu reference mới với **RTL replay mới** và coverage mới của chính replay. Kết quả profile rv64gc cũ vẫn là mismatch. Phạm vi phục hồi là các opcode/CSR trace của ba test này, không tuyên bố Spike mới tương đương CVA6 trên mọi extension hoặc thay baseline reference toàn dự án.

### Scratch/misaligned — 2 ca: counter nondeterminism, strict REJECT

First filtered mismatch lịch sử tại PC `0x80000068`, opcode `0xb00022f3` (`csrr t0,mcycle`), x5 RTL=2223, Spike=930. Source test ghi rõ “explicit machine counter stimuli, no timing equality”: đọc mcycle hai lần cách 16 nop và kiểm tăng, tiếp đến minstret. Chu kỳ RTL đo thời gian pipeline, Spike là mô hình instruction; debug lịch sử còn làm tăng chênh lệch.

Replay mới sau tắt debug vẫn lệch tại index 924, PC 0x80000068, opcode 0xb00022f3: x5 RTL=1668, Spike=930 ở cả hai lượt; first tohost=[1,1]. Tắt debug không làm clock chu kỳ bằng instruction-count. Kết quả replay và first values mới nằm dưới; không mask counter hoặc thay expected để ép strict PASS. Việc hai self-check đều PASS không đủ cho exact ordered gate. Muốn khôi phục cần test ELF khác đóng băng/ghi counter một cách được ISA hỗ trợ hoặc gate nondeterministic relational riêng được chứng minh, có taint/dataflow và kiểm điều kiện; không áp dụng waiver trong audit này. Không quy mismatch counter đầu tiên thành lỗi scratch CSR/misaligned của DUT.

### SFENCE mapping — 1 ca: hai hành vi được chính test chấp nhận trước fence, strict REJECT

First historical filtered mismatch PC `0x8000017c`, opcode `0x000a3383`, privilege 3, x7 RTL=`0x1122334455667788`, Spike=`0x6677889911223344`. Spike log xác định label **before_fence_0**, không phải load new_0 sau SFENCE. Test vừa đổi PTE A→B và mới `fence rw,rw`; chưa SFENCE.VMA. Nó chủ động chấp nhận **cả trang cũ lẫn trang mới** qua `beq t2,s10,before_ok_0; bne t2,s11,fail`. Nhánh/trace vì thế cũng có thể khác.

Đây là reference dissimilarity ở cửa sổ dịch địa chỉ trước fence theo thiết kế testcase, không phải byte swap/endian: hai số chính là payload page A và page B. Sau SFENCE, source bắt buộc đọc page B. Đã đối chiếu trực tiếp cả bốn label new_0/new_1/new_2/new_3 trong trace gốc: RTL và Spike đều đọc đúng page B; cả bốn old_N đều đọc đúng page A. sfence_diagnostic.json lưu PC/opcode/privilege/GPR từng load, SHA ELF và traces. Đây là kiểm tra chẩn đoán, không thay strict gate. Audit exact strict hiện không được phép bỏ load/branch trước fence, do đó vẫn REJECT toàn run, không cộng native hits dù self-check PASS. Không sửa expected để lựa chọn một đường. Bước sau nên kiểm chứng relational translation oracle theo các mốc SFENCE và từng access sau fence; chưa có full memory/PTE oracle nên không signoff ở đây.

### 9 E1 còn lại

Đây là nhóm trước đây chỉ match sau lọc PC thấp: delegation, F32 payload/nanbox, PA56/PMP8, SATP WARL, A/D data/fetch retry. Được replay với ELF gốc và debug_disable theo cùng gate, không kế thừa PASS từ phép lọc PC. Xem trạng thái và bằng chứng từng run dưới đây.

## Gate, termination và negative regression

Parser strict được lấy nguyên hàm parse đã audit bằng AST, không chạy top-level script audit cũ. Nó bắt đầu tại entry 0x80000000, giữ mọi commit sau entry kể cả PC thấp, chuẩn hóa compressed opcode 16 bit và x0 theo ISA; dừng tại **first store có data tới tohost**, bất kể 0, FAIL hay PASS. Tất cả A/E1 có symbol tohost=0x80004000 đã được audit trước và SHA ELF không đổi.

Nguồn rvfi_tracer kết thúc khi mem_paddr=TOHOST_ADDR và mem_wdata bit0=1; end_of_test dùng low32 và harness hiển thị SUCCESS (tohost=0) cho giá trị giao thức 1. Vì log SUCCESS chỉ là trạng thái exit đã dịch giao thức, gate vẫn kiểm first store data=1 ở cả hai trace; không chỉ grep SUCCESS. Tracer in mem_addr nhưng kiểm mem_paddr: audit này kiểm stream ở phạm vi test tohost M-mode identity; không tuyên bố giải quyết mọi tohost qua alias VM/AMO ngoài định dạng đã audit.

Gate mới còn siết zero_monitors: phải có summary và tất cả summary đều 0, không chỉ tìm một summary 0; negative regression xác nhận summary 0 rồi summary 1 vẫn bị loại. Gate còn yêu cầu both exit0, trace không rỗng và ordered equality, RTL SUCCESS, zero deviation summary và không DEV events, native coverage đủ đúng universe 2275, ELF exact. Profile khác được ghi rõ bằng chứng riêng. `negative_regressions_final.json`: **19 checks PASS**, gồm FAIL→PASS vẫn FAIL, zero→PASS dừng ở zero, thiếu tohost bị loại, giữ debug commit, sai PC/opcode/privilege/GPR/FPR/length bị loại, từng failed gate không thể promote. Reproducer FCVT.W.D(-2^31) vẫn quarantine: x6 fflags RTL=0x10/Spike=0, first tohost RTL=3/Spike=1. Không sửa code/test known issue đó.

Đã xác minh lại SHA của **1698 input files** trong manifest lịch sử và replay/source/binary liên quan, không có input thay đổi. `verified_inputs_sha256.json` là manifest; `output_sha256.json` kiểm outputs. E0 201 PASS kế thừa bằng chứng audit gốc sau kiểm SHA, không chạy lại E0. Giới hạn provenance E0 runner+checkpoint vẫn giữ như báo cáo trước; không tự nâng lên command receipt độc lập.

## Trạng thái chính xác của 46 testcase được yêu cầu

| ID | Nhóm | Run gốc | Trạng thái cuối | Ghi chú |
|---:|---|---|---|---|
| 00 | A | `manual_directed/m_ext_semantics_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 01 | A | `manual_directed/byte_lanes_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 02 | A | `manual_directed/fp_flags_fma_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 03 | A | `manual_directed/fence_masks_smc_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 04 | A | `manual_directed/fp_positive_and_inf_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 05 | A | `manual_directed/sv39_success_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 06 | A | `manual_directed/sv39_permission_faults_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 07 | A | `manual_directed/tvm_satp_sfence_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 08 | A | `manual_directed/sv39_superpage_faults_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 09 | A | `manual_directed/sv39_user_fetch_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 10 | A | `manual_directed/pmp_lock_napot_only_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 11 | A | `manual_directed/tsr_tw_gating_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 12 | A | `manual_directed/sret_s_delegated_trap_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 13 | A | `manual_directed/fp_class_fs_off_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 14 | A | `manual_directed/amo_write_denied_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 15 | A | `manual_directed/pmp_permission_faults_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 16 | A | `manual_directed/pmp_fetch_denied_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 17 | A | `manual_directed/hpm9_31_warl_noop_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 18 | A | `manual_directed/csr_privilege_legality_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 19 | A | `manual_directed/hpm3_8_su_gates_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 20 | A | `manual_directed/cycle_instret_denied_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 21 | A | `manual_directed/sc_write_denied_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 22 | A | `manual_directed/amo_misaligned_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 23 | A | `manual_directed/sc_misaligned_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 24 | A | `manual_directed/sc_page_write_denied_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 25 | A | `manual_directed/fence_sd_patch_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 26 | A | `manual_directed/delegated_pending_no_take_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 27 | A | `manual_directed/clint_no_take_gates_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 28 | A | `manual_directed/wfi_m_pending_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 29 | A | `manual_directed/wfi_no_event_timer_20261101` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 30 | A | `enabled_delegated_pending/run` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 31 | E1 | `E1_20261029T092618_867398_seed20261029/csr_000_csrrw` | PASS_SCOPED | Spike B+Zbc riêng |
| 32 | E1 | `E1_20261029T162816_456064_seed20261030/csr_000_csrrw` | PASS_SCOPED | Spike B+Zbc riêng |
| 33 | E1 | `E1_20261029T163143_483105_seed20261029/csr_000_csrrw` | PASS_SCOPED | Spike B+Zbc riêng |
| 34 | E1 | `E1_20261029T164902_071110_seed20261031/fl_trap_000_scratch_misaligned` | REJECT | ordered_equal |
| 35 | E1 | `E1_20261029T164902_071110_seed20261031/fl_trap_001_u_m_s_delegation` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 36 | E1 | `E1_20261029T165526_168304_seed20261031/fl_trap_000_scratch_misaligned` | REJECT | ordered_equal |
| 37 | E1 | `E1_20261029T165526_168304_seed20261031/fl_trap_001_u_m_s_delegation` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 38 | E1 | `E1_20261029T171532_727366_seed20261032/fl_holes_000_f32_payload_nanbox` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 39 | E1 | `E1_20261029T171532_727366_seed20261032/fl_holes_001_pa56_pmp8` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 40 | E1 | `E1_20261029T172025_378568_seed20261032/fl_holes_000_f32_payload_nanbox` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 41 | E1 | `E1_20261029T172025_378568_seed20261032/fl_holes_001_pa56_pmp8` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 42 | E1 | `E1_20261029T173946_515543_seed20261033/fl_vm_000_satp_patterns_warl` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 43 | E1 | `E1_20261029T173946_515543_seed20261033/fl_vm_001_sfence_mapping` | REJECT | ordered_equal |
| 44 | E1 | `E1_20261029T173946_515543_seed20261033/fl_vm_002_ad_data_fault_retry` | PASS_SCOPED | debug_disable; giữ mọi commit |
| 45 | E1 | `E1_20261030T082359_885860_seed20261034/fl_vm_003_ad_fetch_fault_retry` | PASS_SCOPED | debug_disable; giữ mọi commit |

### Ca cuối cùng chưa đạt

- `/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_20261029T164902_071110_seed20261031/fl_trap_000_scratch_misaligned`: `ordered_equal`; first tohost [1, 1]; first mismatch `{"index": 924, "rtl": [2147483752, 2952798963, 3, {"x5": 1668}], "spike": [2147483752, 2952798963, 3, {"x5": 930}]}`.
- `/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_20261029T165526_168304_seed20261031/fl_trap_000_scratch_misaligned`: `ordered_equal`; first tohost [1, 1]; first mismatch `{"index": 924, "rtl": [2147483752, 2952798963, 3, {"x5": 1668}], "spike": [2147483752, 2952798963, 3, {"x5": 930}]}`.
- `/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_20261029T173946_515543_seed20261033/fl_vm_001_sfence_mapping`: `ordered_equal`; first tohost [1, 1]; first mismatch `{"index": 95, "rtl": [2147484028, 668547, 3, {"x7": 1234605616436508552}], "spike": [2147484028, 668547, 3, {"x7": 7383520305096045380}]}`.

## Lệnh, đường dẫn và tái lập

Đã chạy WSL python3 các script mới `strict_reaudit.py`, `misa_probe.py`, `misa_modern_probe.py`, `finalize_reaudit.py`, `write_reaudit_report.py`; bản sao exact trong `tool/`. Script replay đầu tạo audit mới theo timestamp, không ghi đè audit cũ. Script tổng hợp/probe trỏ audit cụ thể để tránh nhầm dữ liệu.

Mỗi `replays/<ID>/result.json` chứa command arrays thực tế, return codes, durations, SHA ELF và checks. Ví dụ cặp cơ bản:

```text
/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/bin/spike -l --log-commits --isa=rv64gc <ELF_goc>
/home/kiman/riscv-tools/cva6-pulp-v1.0.0/work-ver-cov/Variane_testharness --max-cycles=200000 <ELF_goc> +tohost_addr=80004000 +debug_disable=1
```

Các test có param/profile cũ giữ nguyên command arrays đã lưu, không suy mọi testcase chỉ rv64gc. ELF/trace/log/native coverage của attempt mới ở cùng run directory; `elf.disasm` ghi disassembly ELF exact, `original_context.json` giữ divergence cũ. Profile B dùng binary install/bin/spike như phần misa. Mỗi engine attempt đầu timeout 45 giây, retry cần thiết 90 giây; timeout không PASS. Các diagnostic profile B cũ giới hạn 30 giây và rc255 được bảo tồn.

Tệp tổng hợp chuẩn cuối: `final_summary.json`, `final_results.json`, `final_runs.tsv`, `final_bins.tsv`. `summary.json/results.json/runs.tsv/bins.tsv` là checkpoint vòng đầu trước retry và trước profile misa, **không nhầm với kết quả cuối**. `classification.tsv/root_causes.json` phân loại từng ca; `negative_regressions_final.json` kiểm rejection; `source_evidence/` là nguồn đã đọc. Thư mục WSL: `/home/kiman/fusiondv-cva6-integration-v110/reports/strict_reaudit_20261101T101727Z`.

## Việc tiếp theo theo ưu tiên

1. Giữ harness ISA-diff mặc định debug_disable trong runner mới đã chứng minh; nếu cần debug verification phải xây kịch bản DTM/reference/monitor đồng bộ riêng. Không dùng lọc PC để báo PASS. Chưa chỉnh runner cũ theo yêu cầu bảo tồn.
2. Hai scratch counter và SFENCE trước fence giữ strict REJECT. Thiết kế oracle hợp lệ cho nondeterministic behavior riêng, hoặc test deterministic mới ngoài baseline; không promote 3 run theo self-check đơn thuần.
3. Profile B đã chứng minh đủ cho ba CSR ELF; pin binary/source/ISA profile cho replay tương lai và kiểm cấu hình extension toàn hệ trước khi đổi reference chính thức. Chưa có cơ sở thay profile của toàn bộ E0/E1.
4. Quarantine FCVT NV còn nguyên, cần root cause rounding/exception riêng. Không cộng coverage từ ca FAIL đó.
5. Full signoff cần ordered CSR side effects, memory writes/state, PTE A/D, trap cause/tval và expected configuration. Hiện gate chỉ PC/opcode/priv/GPR/FPR+selfcheck/monitors/provenance; **full accepted vẫn 0**.
6. Khi pipeline đúng đã ổn định mới mở rộng stimulus. Raw 1516 là observed snapshot, validated 1195 là tập có chứng cứ của audit này; không báo 66,64% như đã đạt strict gate.
