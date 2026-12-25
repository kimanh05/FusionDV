# CVA6 và FusionDV — kết quả Work ngày 05/11/2026

## Coverage và validation

| Mốc | Observed raw | Observed applicable | Validated raw | Validated applicable |
|---|---:|---:|---:|---:|
| E0 scoped | 846/2219 (38,13%) | 846/2213 (38,23%) | 661/2219 (29,79%) | 661/2213 (29,87%) |
| C70, trước mentor FP | 1554/2219 (70,03%) | 1554/2213 (70,22%) | 1189/2219 (53,58%) | 1189/2213 (53,73%) |
| Sau mentor FP | 1554/2219 (70,03%) | 1554/2213 (70,22%) | 1257/2219 (56,65%) | 1257/2213 (56,80%) |
| Sau directed 05/11 | 1554/2219 (70,03%) | 1554/2213 (70,22%) | 1266/2219 (57,05%) | 1266/2213 (57,21%) |

E0 scoped ghi nhận 240/240 DUT completion và 201/201 signature MATCH Spike trên tập có signature. SHA-256 frozen E0 được kiểm tra lại bằng `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836`.

Mentor FP ghi nhận 100/100 DUT completion, 37 strict pass và 63 bị gate loại. Có 56 case mismatch, tái lập độc lập 56/56. Phân loại gồm đảo RDN/RUP (10), RMM (4), dư OF (30), dư UF (10) và NaN-boxing (2). Các test pass đủ điều kiện bổ sung 68 validated bin. Evidence từng nhóm nằm trong gói bàn giao.

Đợt 05/11 chạy tuần tự 24 ELF `FCVT` và 2 ELF compressed theo các bin và sampler của snapshot. Có 26/26 DUT completion, 22 strict pass, 4 mismatch và 0 lỗi build. Gate so thứ tự PC, opcode, privilege, GPR/FPR đến lần ghi `tohost=1` đầu tiên, gồm lần đọc `fflags` tường minh. Bốn case `FCVT.W.S`, `FCVT.L.S`, `FCVT.W.D` và `FCVT.L.D` tại biên signed minimum với RTZ trả cùng kết quả số nguyên nhưng CVA6 đọc `fflags=0x10` và Spike đọc `0x00`. Giữ các ca này trong ledger để mentor xác nhận. 9 bin mới qua gate gồm 8 bin conversion và 1 bin compressed. Cả 9 đã xuất hiện trong observed trước đó. Xem `directed_metrics.tsv` và `summary.json`.

Đợt này dùng 9.534 DUT cycles. Tổng thời gian subprocess DUT là 13,567 giây và Spike là 1,585 giây, tách khỏi thời gian build, đối chiếu và đóng gói.

## Scope và việc còn lại

- Giữ 6 native ignore trong accounting. `ISSUE_WIDTH=1` ở `core/include/ariane_pkg.sv:41` và `issue_2` native ignore ở `src/cov/superscalar_cov.sv:21`. `retire_2` vẫn active ở dòng 26.
- `CVA6ConfigNrPMPEntries=8` ở `core/include/cv64a6_imafdc_sv39_hpdcache_config_pkg.sv:77`. `pmpcfg2` vẫn decode ở `core/csr_regfile.sv:816,1612`. Test reset-read đã qua gate ở snapshot C70, còn test write/readback đầy đủ có mismatch riêng.
- Instance debug đã rút khỏi scope. Bin debug-access còn trong memory-map vẫn enabled và MISS trong replay debug-disabled. Cần platform contract và harness phù hợp để xét bin này.
- 287 cross candidate giữ trạng thái review. Có một HIT conflict `c_nop_x_non_corner_legal` với 14 hit, cần phân biệt encoding C.NOP và hint theo `src/cov/compressed_cov.sv:50`. 15 atomic cross là đề xuất theo `ignore_bins` ở `src/cov/atomic_cov.sv:65,70`, gồm 12 cặp aq/rl ngoài main RAM và 3 cặp atomic/BootROM. Cross toán hạng của LUI/AUIPC và cross tràn có dấu cho phép chia không dấu có căn cứ từ `src/cov/rv64i_cov.sv:45–47,93–96` và `src/cov/m_ext_cov.sv:39–47`. Giữ mọi candidate trong mẫu số hiện hành.
- FSQRT và các lỗi FP, LR/PMP, MRET/MPRV, ECALL tval thuộc ledger lỗi hoặc deviation. Tách đề xuất waiver cho mentor khỏi chứng cứ cấu hình. Chưa áp dụng waiver. Có positive control FSQRT và các ca lỗi biệt lập trong evidence FP.
- Còn 665 raw MISS, gồm 659 applicable MISS. Ba nhóm lớn nhất là memory map (176), performance/HPM (131) và FENCE.T (68). Rà memory-map region và gate HPM theo platform contract trước khi nhắm các tổ hợp. Nhóm interrupt/trap và PMP có thể ưu tiên tiếp theo với test tách tình huống, đối chiếu cause, tval và target. Với FP, tách bốn ca cờ NV để triage. Đạt trên 90% applicable cần ít nhất 438 observed bin mới hoặc 726 validated bin mới theo mẫu số hiện tại.

## C70 và thiết kế benchmark

`C70_traditional_20261105.zip` là bản lưu chỉ đọc trên WSL, có SHA-256 toàn gói và manifest cho 1.418 mục. Gói lưu ELF theo hash, per-run native coverage, metadata exact-bin, inventory, command, gate, checkpoint và nguồn hiện tại. CVA6 HEAD là `9338c2ca7cf1a47aef54322f89ce867825c3c8d5` với submodule DV có chỉnh sửa sẵn. FusionDV dùng hash nguồn vì thư mục WSL không có Git metadata. Phần history dựng lại marginal bin theo thứ tự dòng lưu trữ và khớp cả hai union C70. Thứ tự này phục vụ provenance. Cần đo marginal theo batch chạy mới để kết luận bão hòa.

Cả hai nhánh dùng cùng `blind_c70_inputs.zip`, cùng seed simulator, 30 lần thử, giới hạn 200.000 cycles/test và 1 giờ mỗi trial. Tính cả lỗi sinh test, thời gian lập kế hoạch và validation. Khóa ngân sách token và số gọi model, ghi CPU/GPU và thời gian operator. Giữ toàn bộ FP, directed 05/11 và memory/cache cũ ngoài môi trường của cả hai arm. Chỉ đưa source backend đã preflight và đầu vào blind vào môi trường chạy. Kế hoạch chi tiết ở `benchmark_protocol.json`.

Benchmark đối chứng chưa chạy. Runner v127 cũ chốt universe 2275 và chỉ đo observed. Cần adapter 2219 bins với strict gate và kiểm soát actual cycles. DRVFuzz không có seed công khai trong wrapper hiện tại, nên phải lưu ELF sinh ra. Cascade có profile và seed. BMC v120 chỉ hỗ trợ proxy JALR có điều kiện, preflight hiện từ chối bridge sai hash. Qwen hiện đã có allowlist, giới hạn prompt, lọc feedback và kiểm tra output. Chưa thay đổi retrieval, thêm cache, đo latency A/B hay fine-tune. Không dùng các số từ benchmark v127 cũ làm kết quả C70.

## Tái lập trên WSL gốc

```bash
cd ~/fusiondv-cva6-integration-v110
bash reports/work_handover_20261105/setup_check.sh
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_closure_20261105.py \
  "reports/directed_closure_replay_$(date -u +%Y%m%dT%H%M%SZ)"
```

Runner ghi source, lệnh build, ELF, command CVA6/Spike, trace, per-test coverage và delta vào thư mục mới. Gói bàn giao gồm setup check, log, registry backend, inventory và evidence FP/directed. Phụ thuộc ngoài như các checkout DRVFuzz, Cascade, Spike, Verilator và toàn bộ CVA6 vẫn cần được dựng hoặc lấy theo profile. Gói đã rà mẫu credential thông dụng và chỉ chọn file cần thiết. Đường dẫn WSL gốc được giữ để đối chiếu evidence.

Setup kiểm tra hai hash và 1.418 mục, 10 kiểm thử differential gate/compact PASS. Suite rộng ghi nhận 116 test với 5 lỗi preflight bridge và 63 test với 2 lỗi import legacy. Log gốc nằm trong gói bàn giao. Đợt chạy xác nhận coverage và đối chiếu trace trong phạm vi đã nêu, chưa phải ISA signoff.

Các thay đổi WSL gồm hai runner mới trong `tools/`, thư mục `reports/directed_closure_20261105/`, checkpoint C70 và thư mục `reports/work_handover_20261105/`. Gói C70 giữ cả diff CVA6/DV đã có lúc kiểm tra. Đợt này không sửa RTL hay registry backend.
