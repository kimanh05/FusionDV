# Kiểm chứng Atomic và Architectural CVA6 — 27/10/2026 (Asia/Saigon)

Đã xử lý tuần tự **205 bài riêng**, kết quả theo source: **{'PASS': 201, 'TIMEOUT': 1, 'BUG_OBSERVED': 1, 'SIGNATURE_MISMATCH': 1, 'BUILD_ERROR': 1}**. Có 224 lượt/cấu hình trong inventory, bao gồm lượt lặp và preflight build thiếu FLEN được giữ để truy vết. Đây là kết quả của ELF, binary và cấu hình được lưu trong hồ sơ; không phải tuyên bố chứng nhận RISC-V compliance toàn diện.

## Kết quả chính

- Architectural Atomic upstream: 18 bài, {'PASS': 18}; có retire Atomic và signature SRAM khớp Spike.
- Directed Atomic/LRSC bổ sung: {'PASS': 2}. Cây suite upstream hiện có 18 AMO, không có source LR/SC; bài bổ sung không được gắn nhãn upstream. Bài ordering/alias retire 80 lệnh: 72 biến thể AMO .w/.d với aq/rl/aqrl và 8 SC không LR. Đây là kiểm tra một hart, không phải litmus kiểm chứng mô hình bộ nhớ đa hart.
- RISC-V DV tập trung: BUG_OBSERVED; 72 Atomic, 9 LR, 9 SC. 72 kết quả ghi thanh ghi Atomic khớp Spike: True. Monitor quan sát DEV_074_ECALL_TVAL; không waiver và không merge coverage của bài này.
- RISC-V DV `riscv_amo_test` gốc đã thực sự thử nhiều lần. Sau sửa Python 3.12 và lỗi AMO, lần `amo_gen_retry8` lỗi solver ở luồng load/store phụ. Profile có ràng buộc đã sinh hết 5 subprogram rồi lỗi `callstack_gen` chưa được khởi tạo ở bước nối call stack; không tạo ASM cuối, vẫn là GENERATOR_ERROR.
- Profile DV một chương trình, seed 20261026: **BUG_OBSERVED**, 132 Atomic, 15 LR và 15 SC. Toàn bộ snapshot dữ liệu/stack khớp Spike: **True**. Chỉ thêm symbol signature tuyệt đối vào ELF; đã kiểm tra mọi segment nạp vào bộ nhớ không đổi. Vẫn ghi nhận DEV_074_ECALL_TVAL nên không gán PASS, không merge coverage. Các profile một chương trình được ghi riêng, không thay thế test gốc 5 subprogram.
- 20 source RV64 I/F bị thiếu trong testlist đã được bổ sung. Preflight F ban đầu thiếu FLEN; đã chạy lại với FLEN=64 đúng DUT, giữ log cũ riêng dưới trạng thái SUPERSEDED_CONFIGURATION.
- Replay seed 20261026 cho profile một chương trình tạo ASM và mọi segment nạp vào bộ nhớ giống hệt. ELF nguyên file có metadata khác; lưu cả hai hash ELF và hash binary nạp, không đếm thành hai chương trình khác nhau.

## Coverage thực và giới hạn

- Chỉ các bài PASS và không có deviation mới được merge, dedup ELF SHA256; lưu cả SHA256 ASM/source để truy vết. 661/2275 raw HIT = **29.05%**, 269 bin mới so với Round1G lịch sử.
- Round1G lịch sử + bài mới: 775/2275 = 34.07%. Baseline cũ chưa được tái kiểm chứng; con số này không đồng nghĩa toàn bộ đã được xác nhận correctness trong campaign mới.
- Mục tiêu >50% raw HIT: **CHƯA đạt**. Không loại bin, không waiver; giữ đủ 38 covergroup và 2.275 bin.
- Merge bằng native `verilator_coverage` 5.052; kiểm tra kết quả native bằng tổng per-test. Tên từng bin, HIT/MISS và số lần hit nằm trong `cumulative_bins.csv`; mỗi test có `bins.csv` riêng.

## Cơ chế kiểm chứng và harness

- Giữ nguyên `work-ver-cov/Variane_testharness`; hash đối chiếu cuối: True. Không sửa experiments benchmark_v121–v127.
- Harness phụ `Variane_native_signature` liên kết trực tiếp các object RTL và runtime của `work-ver-cov`, không biên dịch lại RTL. Khác biệt harness: khởi tạo xác định, seed cố định, giới hạn chu kỳ thực, báo trạng thái dtm/jtag/exit_o, đọc signature trực tiếp SRAM và ghi native coverage sau final.
- Nạp từng đoạn ELF với đúng địa chỉ/độ dài thay cho yêu cầu đọc gần 16 MiB qua memif. Pilot amoadd.w đã retire 133 Atomic trên binary native gốc; SRAM dump từ harness chẩn đoán và các lần chạy harness phụ đối chiếu khớp Spike. Dữ liệu RVFI không đủ để suy signature AMO nên không dùng suy diễn semantics làm oracle.
- PASS đòi hỏi thực thi sau reset, chu kỳ >10, retired tohost=1, signature có ghi và khớp toàn bộ Spike, harness hoàn tất thành công; bài Atomic phải có opcode 0x2f retire. Monitor có deviation sẽ chặn PASS cuối.
- Hiện tượng SUCCESS sau 10 chu kỳ trong lịch sử không được chấp nhận. Không xác định chắc nguyên nhân duy nhất từ log lịch sử; lần đo mới lưu riêng `dtm_done`, `jtag_done`, `exit_o`. Đường báo thành công chung và thiếu kiểm tra giới hạn chu kỳ của harness cũ đã được khắc phục trong bản phụ; không sửa binary gốc.
- Spike ISA: `rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei`. Native RTL object được tái sử dụng từ bản build sẵn; không có khẳng định rằng mọi source hiện tại được build lại hoặc đã được chứng nhận.

## Các trạng thái chưa đạt

- `rv64i_m-zext.h_64-01`: **TIMEOUT** — DUT reached the enforced 200000-cycle limit without valid completion
- `rv64i_m-cebreak-01`: **BUG_OBSERVED** — Native monitor reported DEV_074_EBREAK_TVAL; no waiver
- `rv64i_m-fcvt.l.d_b28-01`: **SIGNATURE_MISMATCH** — DUT signature differs from Spike
- `rv64i_m-jalr-01`: **BUILD_ERROR** — See compile.log
- `rv64i_m-lb-align01`: **DUPLICATE_TESTLIST_ENTRY** — Duplicate ASM/config; only the canonical completed replay contributes. Earlier repeated output path is excluded.
- `extra-rv64-F-fcvt.l.s_b1-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.l.s_b22-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.l.s_b23-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.l.s_b24-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.l.s_b27-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.l.s_b28-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.l.s_b29-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b1-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b22-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b23-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b24-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b27-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b28-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.lu.s_b29-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.s.l_b25-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.s.l_b26-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.s.lu_b25-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.
- `extra-rv64-F-fcvt.s.lu_b26-01`: **SUPERSEDED_CONFIGURATION** — Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.

## Covergroup

| Covergroup | HIT/TOTAL | Raw % | Bin mới so với lịch sử |
|---|---:|---:|---:|
| cg_atomic | 41/65 | 63.08% | 41 |
| cg_atomic_permission | 19/24 | 79.17% | 19 |
| cg_compressed | 115/182 | 63.19% | 29 |
| cg_core_config | 3/6 | 50.00% | 0 |
| cg_csr | 31/130 | 23.85% | 0 |
| cg_d_ext_arith | 0/25 | 0.00% | 0 |
| cg_d_ext_conv | 27/71 | 38.03% | 23 |
| cg_d_ext_fma | 0/10 | 0.00% | 0 |
| cg_d_ext_mem | 10/10 | 100.00% | 10 |
| cg_d_ext_misc | 0/16 | 0.00% | 0 |
| cg_debug | 0/40 | 0.00% | 0 |
| cg_exception | 0/47 | 0.00% | 0 |
| cg_extra_isa | 53/72 | 73.61% | 53 |
| cg_f_ext_arith | 0/25 | 0.00% | 0 |
| cg_f_ext_conv | 25/61 | 40.98% | 14 |
| cg_f_ext_fma | 0/10 | 0.00% | 0 |
| cg_f_ext_mem | 0/11 | 0.00% | 0 |
| cg_f_ext_misc | 0/16 | 0.00% | 0 |
| cg_fence | 4/14 | 28.57% | 2 |
| cg_fence_t | 1/69 | 1.45% | 0 |
| cg_fp_ctrl | 11/33 | 33.33% | 3 |
| cg_interrupt | 17/73 | 23.29% | 0 |
| cg_m_ext | 42/55 | 76.36% | 1 |
| cg_memory_map | 6/189 | 3.17% | 0 |
| cg_pa_width | 0/5 | 0.00% | 0 |
| cg_perf | 0/259 | 0.00% | 0 |
| cg_pmp | 1/73 | 1.37% | 0 |
| cg_privilege | 0/19 | 0.00% | 0 |
| cg_reset_boot | 4/4 | 100.00% | 0 |
| cg_rv64_width | 14/14 | 100.00% | 0 |
| cg_rv64i_alu | 149/168 | 88.69% | 42 |
| cg_rv64i_ctrl | 47/47 | 100.00% | 14 |
| cg_rv64i_mem | 31/43 | 72.09% | 18 |
| cg_superscalar | 9/10 | 90.00% | 0 |
| cg_sv39 | 1/109 | 0.92% | 0 |
| cg_trap_context | 0/220 | 0.00% | 0 |
| cg_trap_vector | 0/39 | 0.00% | 0 |
| cg_wfi | 0/11 | 0.00% | 0 |

## Hồ sơ

- `test_inventory_results.csv`: từng bài, trạng thái, lý do, seed, hash, retire, signature, chu kỳ và merge.
- `results.json`, `configuration.json`: lệnh chạy, thời gian, mã trả về, symbol và hash binary.
- `cumulative_bins.csv`, `covergroups.csv`: đủ tên bin và covergroup HIT/MISS.
- `generator_changes.patch` và thư mục backups trong gói evidence: thay đổi có thể review/hoàn nguyên.
- WSL: `/home/kiman/fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027`. Mỗi test giữ ELF, compile log, DUT log, trace, signature DUT/Spike, coverage native và result JSON.
