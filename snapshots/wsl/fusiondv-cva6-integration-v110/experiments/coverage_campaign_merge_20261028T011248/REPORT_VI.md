# Merge coverage toàn campaign — 28/10/2026, Asia/Saigon

Kết quả chính thức hợp lệ hiện là **661/2275 = 29.0549%**, gồm 201 test Architectural/Atomic PASS được kiểm chứng lại. **Chưa có test constrained-random đủ điều kiện PASS** trong các baseline kiểm kê; phần đóng góp constrained-random hợp lệ là 0 bin. Đây là kết quả kiểm toán dữ liệu đã có, không phải campaign constrained-random hợp lệ đã hoàn thành. Còn **477 bin mới** để đạt tối thiểu 1138/2275 (>50%). Không waiver, không bỏ bin khỏi mẫu số.

## Các phép merge đã thực hiện

| Tập baseline + 201 Architectural PASS | Baseline HIT | Arch HIT | Giao | Arch mới | Tổng /2275 | % | Thiếu tới 1138 |
|---|---:|---:|---:|---:|---:|---:|---:|
| official_validated | 0 | 661 | 0 | 661 | 661 | 29.0549 | 477 |
| historical_round1g | 506 | 661 | 392 | 269 | 775 | 34.0659 | 363 |
| e0_observational_1 | 447 | 661 | 390 | 271 | 718 | 31.5604 | 420 |
| e0_observational_4 | 430 | 661 | 373 | 288 | 718 | 31.5604 | 420 |
| e0_all_observational | 449 | 661 | 392 | 269 | 718 | 31.5604 | 420 |

- `official_validated`: chỉ PASS; 0 test E0 được chấp nhận. Giao 0, Architectural mới 661 so với baseline hợp lệ rỗng. Số 0 không có nghĩa constrained-random chưa từng chạy hoặc không có raw observation.
- `historical_round1g`: 506 raw HIT lịch sử; giao 392, Architectural thêm 269, tổng 775 (34.0659%). **INCOMPLETE PROVENANCE**, không được gọi là constrained-random chính thức hoặc riscv-dv-only. Metadata native tương thích không thay thế bằng chứng đúng đắn từng testcase.
- `e0_observational_4`: RISC-V DV/PyFlow v124, 100 test, seed 260126–260225; baseline 430, giao 373, Architectural thêm 288, tổng 718 (31.5604%).
- `e0_observational_1`: v125 profile CSR, 238 test hoàn tất; baseline 447, giao 390, Architectural thêm 271, tổng 718.
- `e0_all_observational`: 338 test E0 hoàn tất, union riêng E0 449, giao 392, Architectural thêm 269, tổng 718. Đây chỉ là đối chiếu số quan sát, **không được nhập vào số chính thức**: cả 338 log đều có deviation (bao gồm DEV_074_ECALL_TVAL) và không có kiểm chứng signature/trace với Spike. Các general/memory/control v125 có 3 measurement lỗi, không có coverage hợp lệ; không merge.

## Kiểm kê và tiêu chí

Đã kiểm kê 800 tệp `.dat` trong cả repo FusionDV và CVA6: 783 tệp native covergroup cùng universe 2275, 17 tệp khác (ví dụ dữ liệu công cụ/build) không phải coverage campaign. Danh sách đầy đủ kèm hash, raw HIT, vai trò và lỗi parse nằm ở `native_dat_inventory.csv`. Không cộng các snapshot `preexisting`, aggregate, dữ liệu replay hoặc arm E1–E5 vào baseline constrained-random. E0 thật được chứng minh qua manifest chipsalliance/riscv-dv, generation command, ASM/ELF, trace và coverage per-test.

`experiments/e0_riscvdv/preflight_amo` chỉ có đầu ra generator chưa tạo test hoàn chỉnh. `benchmark_v121/e0_riscvdv_v124` có 100 test; `e0_official_v125/csr` có 238 test; 3 profile khác lỗi. Hai profile DV Atomic trong `atomic_arch_20261027` có BUG_OBSERVED nên cũng không nhập. Round1c/1d/1f là dữ liệu lịch sử khác; các per-test arithmetic Round1d có DEV_074_ECALL_TVAL dù regression từng ghi Simulation PASS. Chi tiết loại trừ nằm ở `historical_random_candidates.json`; từ PASS lịch sử không được nâng thành PASS hợp lệ.

Mỗi Architectural PASS được kiểm tra lại SHA256 ASM, ELF, RVFI trace; returncode DUT/Spike; cycles >10; retirement và tohost=1; signature SRAM DUT khớp Spike; không deviation. 224 record cũ gồm 201 PASS, 1 TIMEOUT, 1 BUG_OBSERVED, 1 SIGNATURE_MISMATCH, 1 BUILD_ERROR, 1 duplicate, 18 cấu hình preflight superseded; chỉ 201 PASS được merge. Dedup theo seed+ASM+ELF; các seed ASM/ELF E0 trùng bị loại. Số raw HIT được tính bằng tập tên bin có count>0, không cộng số HIT giữa các test.

Tất cả merge chạy bằng `verilator_coverage` 5.052. Mỗi output được so sánh **đúng từng count** với tổng per-test từ parser bridge CVA6, đồng thời kiểm tra tập HIT bằng parser độc lập. Mọi input merge khớp đầy đủ 2275 bin và metadata native (không chỉ tên bin). Object RTL/archive và binary gốc được rehash với manifest cũ, đều khớp. E0 dùng binary gốc, Architectural dùng harness signature liên kết cùng RTL object; khác harness ảnh hưởng stimulus, không làm thay đổi định nghĩa bin. Giữ nguyên toàn bộ kết quả cũ; `input_preservation.json` xác nhận hash 800 input `.dat` không đổi.

## Provenance Round1G

Baseline: `~/riscv-tools/cva6-pulp-v1.0.0/logs/round1g/coverage_round1g_merged.dat`, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. Bridge lịch sử ghi trước 489, sau 506, mới 17 và known deviation DEV_074_ECALL_TVAL. Hai tệp preexisting và pyflow tại Round1G mỗi tệp 321 HIT, không tự tái dựng được baseline 506. `round1g_provenance.json` ghi các cặp lịch sử có cùng tập HIT hoặc count; ngay cả khi tái dựng số học được, vẫn thiếu manifest toàn bộ testcase/seed/oracle hợp lệ. Giữ nhãn INCOMPLETE_PROVENANCE.

Đã tái dựng **đúng từng count**: Round1G = Round1F merged (489 HIT) + pyflow compressed (321 HIT); Round1F = Round1D merged (387 HIT) + drvfuzz (367 HIT). Như vậy baseline 506 là aggregate nhiều nguồn; không có cơ sở gọi là riscv-dv-only. Chứng minh số học này không bổ sung oracle hoặc xác nhận PASS cho các lượt lịch sử.

## Model Viettel và DUT open-source

Đây là DUT open-source CVA6 pulp-v1.0.0 với collector theo CVA6_Coverage_Matrix_v2.1/VtCPU; không phải chứng nhận RTL Viettel. Build command lưu `--coverage-user`; không thấy define CVA6_COV_SPEC_STRICT, CVA6_COV_ARIANE_SOC_MAP, CVA6_COV_KEEP_NA. Source mặc định: SPEC_STRICT=0 (scenario coverage), map VtCPU (UART 0x10020000, RAM size 0x10000000); map Ariane thay thế dùng UART 0x10000000, RAM size 0x40000000. Vì vậy raw HIT không đồng nghĩa mọi nghĩa vụ Viettel đã đúng trên SoC open-source. DEV_074 ghi ECALL xtval=0x73 thay vì 0; không waiver. KEEP_NA mặc định tắt/ignore_bins theo model; báo cáo vẫn giữ nguyên universe native 2275 đã đo, không tự đổi mẫu số. Config source lưu PMP16; không dùng source hiện tại để khẳng định binary đã được build lại. Evidence và flags nằm trong `model_evidence/`, `model_flags.json`, `native_object_hash_recheck.json`.

## Per-covergroup của tập chính thức

| Covergroup | HIT | MISS | Tổng | % |
|---|---:|---:|---:|---:|
| cg_atomic | 41 | 24 | 65 | 63.08 |
| cg_atomic_permission | 19 | 5 | 24 | 79.17 |
| cg_compressed | 115 | 67 | 182 | 63.19 |
| cg_core_config | 3 | 3 | 6 | 50.00 |
| cg_csr | 31 | 99 | 130 | 23.85 |
| cg_d_ext_arith | 0 | 25 | 25 | 0.00 |
| cg_d_ext_conv | 27 | 44 | 71 | 38.03 |
| cg_d_ext_fma | 0 | 10 | 10 | 0.00 |
| cg_d_ext_mem | 10 | 0 | 10 | 100.00 |
| cg_d_ext_misc | 0 | 16 | 16 | 0.00 |
| cg_debug | 0 | 40 | 40 | 0.00 |
| cg_exception | 0 | 47 | 47 | 0.00 |
| cg_extra_isa | 53 | 19 | 72 | 73.61 |
| cg_f_ext_arith | 0 | 25 | 25 | 0.00 |
| cg_f_ext_conv | 25 | 36 | 61 | 40.98 |
| cg_f_ext_fma | 0 | 10 | 10 | 0.00 |
| cg_f_ext_mem | 0 | 11 | 11 | 0.00 |
| cg_f_ext_misc | 0 | 16 | 16 | 0.00 |
| cg_fence | 4 | 10 | 14 | 28.57 |
| cg_fence_t | 1 | 68 | 69 | 1.45 |
| cg_fp_ctrl | 11 | 22 | 33 | 33.33 |
| cg_interrupt | 17 | 56 | 73 | 23.29 |
| cg_m_ext | 42 | 13 | 55 | 76.36 |
| cg_memory_map | 6 | 183 | 189 | 3.17 |
| cg_pa_width | 0 | 5 | 5 | 0.00 |
| cg_perf | 0 | 259 | 259 | 0.00 |
| cg_pmp | 1 | 72 | 73 | 1.37 |
| cg_privilege | 0 | 19 | 19 | 0.00 |
| cg_reset_boot | 4 | 0 | 4 | 100.00 |
| cg_rv64_width | 14 | 0 | 14 | 100.00 |
| cg_rv64i_alu | 149 | 19 | 168 | 88.69 |
| cg_rv64i_ctrl | 47 | 0 | 47 | 100.00 |
| cg_rv64i_mem | 31 | 12 | 43 | 72.09 |
| cg_superscalar | 9 | 1 | 10 | 90.00 |
| cg_sv39 | 1 | 108 | 109 | 0.92 |
| cg_trap_context | 0 | 220 | 220 | 0.00 |
| cg_trap_vector | 0 | 39 | 39 | 0.00 |
| cg_wfi | 0 | 11 | 11 | 0.00 |

## Hồ sơ và bin chưa đạt

- `official_validated_bins.csv`: đủ 2275 bin, baseline/Architectural/merged count, HIT/MISS, intersection và bin mới.
- `official_missing_bins.csv`: 1614 bin MISS chính thức. Không suy MISS thành unreachable.
- `*_covergroups.csv`, `*_bins.csv`: chi tiết riêng từng phép merge lịch sử/E0 quan sát.
- `bin_source_test_seed.csv`: mỗi bin HIT ánh xạ về campaign/test/seed/ASM/ELF hash/coverage path; tên campaign phân biệt hợp lệ và quan sát. Nguồn lịch sử Round1G chỉ truy tới aggregate, thiếu đầy đủ per-test.
- `architectural_tests.csv`, `constrained_random_tests.csv`: trạng thái và lý do đưa vào/loại; JSON/ELF/trace/signature nguyên bản giữ tại đường dẫn WSL trong các bảng.
- `summary.json`, `e0_validation_summary.json`, native `.dat` và `*_native.log`: số tổng và bằng chứng merge.

Chưa thể công bố campaign constrained-random + Architectural PASS hoàn chỉnh từ evidence này. Để có số đó cần test constrained-random không BUG_OBSERVED và kiểm chứng oracle đầy đủ; số lịch sử 775 hoặc E0 quan sát 718 không thay thế điều kiện này. Không chạy thêm DUT/generator hoặc sửa RTL trong tác vụ kiểm kê/merge.
