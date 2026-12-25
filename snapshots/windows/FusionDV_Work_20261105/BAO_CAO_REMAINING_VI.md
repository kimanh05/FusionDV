# Directed tiếp theo và đối chiếu mẫu số CVA6

Hai đợt mới chạy tuần tự 16 ELF, 9 qua gate và 7 tự báo fail trên DUT, 0 lỗi build. Cùng phạm vi 1740 bin, observed tăng từ 1620 lên 1633 và validated từ 1345 lên 1358. E0, C70 và danh sách exact-bin đã loại giữ nguyên hash hoặc nội dung.

## Kết quả directed

- Sáu bin CLINT giữa/cuối vùng cho đọc 0 và ghi bỏ qua ở vùng địa chỉ reserved. Hai ELF qua cả trace Spike.
- Một bin FENCE.I cho lệnh cũ còn thấy trước fence. Trace CVA6 cho chuỗi kết quả 1 → 1 → 2. ELF cho phép lệnh cũ hoặc mới trước fence và yêu cầu lệnh mới sau fence trên cả CVA6 và Spike. Chỉ cấp credit cho bin cũ khi trace CVA6 thật sự có chuỗi trên.
- Sáu bin từ rearm MTIP và interrupt khi chạy U-mode. Cả hai hệ tự kiểm đúng cause và routing, cùng việc không retrigger sau khi dời timer compare. Gate này chỉ cấp credit cho routing/rearm. Sai khác tval vẫn nằm trong evidence.
- Ca LD vừa misaligned vừa bị PMP deny qua kiểm cause/EPC/tval trên cả hai hệ, nhưng sampler không phát sinh thêm bin đích.
- Bảy ca fail trên DUT vẫn nằm trong scope. LR misaligned báo cause 6 thay vì 4, LR bị PMP deny báo cause 7 thay vì 5, và LR với PMP chỉ cho đọc bị từ chối. Hai truy cập địa chỉ 0x50000000 retire trên DUT trong khi Spike vào trap. Cả ZEXT.H và C.ZEXT.H trap illegal instruction trên DUT và cho kết quả đúng trên Spike trong ELF đã chạy. Cần đối chiếu cấu hình và decoder trước khi phân loại hai opcode này.

## Vì sao có 479 bin ngoài mẫu số

Một covergroup cross sinh nhiều cặp từ cùng một điều kiện, vì vậy 479 bin không tương đương 479 tính năng vắng mặt. Có 86 bin custom CSR/FENCE.T, 108 bin phụ thuộc memory map VtCPU, 279 cặp do tổ hợp không áp dụng trong model/cấu hình và 6 native ignore có sẵn. Hai nhóm lớn trong 279 là 127 cross HPM và 63 cross compressed. Đợt này giữ nguyên cả bốn tầng tính điểm dưới đây và đo chúng từ cùng một cặp file native sau chạy.

| Bộ lọc | Observed | Validated |
|---|---:|---:|
| Native ignore sẵn có | 1651/2213 (74,60%) | 1373/2213 (62,04%) |
| Thêm loại custom | 1633/2127 (76,77%) | 1358/2127 (63,85%) |
| Thêm loại lệch memory map | 1633/2019 (80,88%) | 1358/2019 (67,26%) |
| Thêm loại cross không áp dụng | 1633/1740 (93,85%) | 1358/1740 (78,05%) |

Native raw là 1651/2219 observed và 1373/2219 validated. Các tầng lọc trên giữ số đo gốc để có thể rà lại policy cùng mentor. 93,85% chỉ mô tả observed trên tầng lọc cuối. Phần tăng do đợt chạy mới là 13 bin trên cả hai cột, với mẫu số cố định.

## Phần còn lại

Còn 107 observed MISS và 382 validated MISS trong scope 1740. Memory map còn 44 observed MISS, tiếp theo là trap vector (9), exception (8) và PMP (8). MEIP cần kích thích ngoài từ harness. Trong build Verilator, `InclUART=0` và mock UART kéo nguồn PLIC số 0 xuống 0, xem `corev_apu/tb/ariane_testharness.sv:612–618` và `corev_apu/tb/ariane_peripherals.sv:262–303`. Các bin MEIP vẫn giữ vì đây là giới hạn stimulus của harness hiện tại. FP biên, LR/PMP, ZEXT.H và unmapped access giữ trace để triage.

## Tái lập trên WSL gốc

```bash
cd ~/fusiondv-cva6-integration-v110
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_standard_remaining_20261105.py \
  "reports/directed_standard_remaining_replay_$(date -u +%Y%m%dT%H%M%SZ)"
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_standard_irq_followup_20261105.py \
  "reports/directed_standard_irq_followup_replay_$(date -u +%Y%m%dT%H%M%SZ)"
```

Runner thứ hai dùng thư mục kết quả đợt thứ nhất đã lưu trong WSL. Gói evidence giữ assembly, ELF, lệnh build, trace, coverage, kết quả từng gate và file so sánh mẫu số. Bảng 479 exact-bin từ đợt trước vẫn dùng được.
