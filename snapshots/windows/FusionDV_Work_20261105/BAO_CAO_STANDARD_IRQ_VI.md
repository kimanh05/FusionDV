# Directed IRQ và phạm vi CVA6 chuẩn — 05/11/2026

Đợt này chỉ dùng CSR chuẩn. Chạy MSIP và MTIP qua CLINT, cùng SSIP, STIP và SEIP được đặt pending qua CSR chuẩn, ở cả chế độ direct và vectored. Đợt cuối có 12 ELF, không lỗi build. Cả 10 ca routing qua self-check trên CVA6 và Spike. Hai ca kiểm `tval=0` cho MSIP và SSIP fail trên CVA6 và pass Spike. Lượt thăm dò được lưu riêng và không cộng coverage.

Self-check routing kiểm cause, khoảng EPC, trạng thái interrupt khi vào trap và đúng slot vector. Toàn bộ ca routing vẫn ghi nhận `DEV_074_IRQ_TVAL`. CVA6 đọc `mtval/stval=0x10000393`, Spike đọc 0. Gate routing chỉ cấp credit cho các bin được kiểm bằng các assertion trên. Bin `interrupt_0` có native hit nhưng chưa được validated. Hai hit priority xuất hiện ngoài tình huống cạnh tranh được giữ ở observed.

| Phạm vi | Observed trước → sau | Validated trước → sau |
|---|---:|---:|
| Native raw | 1567/2219 → 1602/2219 (72,19%) | 1291/2219 → 1323/2219 (59,62%) |
| Native applicable | 1567/2213 → 1602/2213 (72,39%) | 1291/2213 → 1323/2213 (59,78%) |
| Scope CVA6 chuẩn | 1549/2109 → 1584/2109 (75,11%) | 1276/2109 → 1308/2109 (62,02%) |

Delta chạy thực tế là 35 observed bin và 32 bin qua gate routing. Cột validated tích lũy gồm các gate từ các đợt trước và gate theo từng hành vi ở đợt này. Số native giữ nguyên mẫu số và E0/C70 giữ nguyên SHA-256.

## Phạm vi CVA6 chuẩn

- Loại 17 bin dành riêng cho CSR cache custom `0x7C0/0x7C1` khỏi điểm báo cáo mới, kể cả hit có từ đợt trước. RTL và sampler ở `core/csr_regfile.sv:799–800,1586–1587` và `src/cov/csr_cov.sv:93–103,134–143`.
- Loại 69 bin `FENCE.T` thuộc phần custom của fork, gồm CSR `0x7C3/0x7C4`. Giữ `FENCE` và `FENCE.I` chuẩn. Xem `src/cov/fence_t_cov.sv:19–25`.
- Loại 18 bin địa chỉ và cross riêng của UART model VtCPU vì model đang dùng `0x10020000`, còn UART trong Ariane harness được map ở `0x10000000`. Kiểm tra flag build của model đang chạy trước khi áp dụng. Giữ các bin memory-map dùng chung. Xem `src/cov/cva6_cov_pkg.sv:171`, `corev_apu/tb/ariane_soc_pkg.sv:56` và `corev_apu/tb/ariane_testharness.sv:529–538`.
- Các vùng và tổ hợp khác còn thiếu bằng chứng giữ nguyên. Lỗi RTL và 287 CROSSIGNORE candidate không được chuyển thành N/A. Còn 525 observed MISS trong scope mới. Nhóm lớn nhất là memory map (153), performance/HPM (127) và compressed (66).

## Tái lập trong WSL

```bash
cd ~/fusiondv-cva6-integration-v110
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_standard_irq_20261105.py \
  "reports/directed_standard_irq_replay_$(date -u +%Y%m%dT%H%M%SZ)"
```

Gói evidence có assembly, ELF, lệnh build, trace, native coverage, inventory, danh sách bin loại và kết quả từng gate. Scope này phục vụ đợt directed hiện tại. Nếu dùng để so benchmark, áp dụng cùng bộ lọc exact-bin cho cả hai arm trên C70.
