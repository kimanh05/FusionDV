# Directed HPM, RAM và C.EBREAK — 05/11/2026

Đợt cuối chạy tuần tự 20 ELF. DUT hoàn tất 20/20, không lỗi build. 19 ca qua gate tương ứng. Ca `C.EBREAK` xác nhận cause và EPC trên cả hai hệ nhưng bị gate loại vì monitor báo `DEV_074_EBREAK_TVAL`. Hai bin exception mới giữ ở observed. Native bin opcode `c_ebreak` vẫn MISS.

| Phạm vi | Observed trước → sau | Validated trước → sau |
|---|---:|---:|
| Native raw | 1602/2219 → 1616/2219 (72,83%) | 1323/2219 → 1341/2219 (60,43%) |
| Native applicable | 1602/2213 → 1616/2213 (73,02%) | 1323/2213 → 1341/2213 (60,60%) |
| CVA6 chuẩn, cùng bộ lọc mới ở cả hai mốc | 1584/1853 → 1598/1853 (86,24%) | 1308/1853 → 1326/1853 (71,56%) |

Phần tăng do chạy test là 14 observed bin và 18 validated bin. Trong số 18 bin validated, 12 bin là biên giữa/cuối RAM cho đọc, ghi, AMO, LR/SC và fetch. Bốn ELF RAM qua cả self-check và trace Spike. Hai ELF fetch ghi mã lệnh vào RAM, thực hiện `fence.i` và kiểm tra giá trị trả về. Địa chỉ theo biên coverage matrix hiện hành, trong vùng lưu trữ mô phỏng của harness.

Sáu validated bin còn lại là machine read/write của HPM CSR 6–8. Các ca HPM kiểm storage, readback event selector và quyền S/U bằng self-check theo cấu hình CVA6. Spike trả 0 ở một số ca đọc được phép và event-selector; các ca deny tương ứng qua đối chiếu. Native bin `hpm[3]` đến `hpm[5]` ứng với CSR 6–8, xác minh trực tiếp từ file coverage của mỗi ELF. Các hit event-select và lower-privilege của chúng đã có trong validated baseline. Lượt thử ban đầu với ánh xạ nhầm được lưu riêng và không cộng vào kết quả.

## Bộ lọc exact-bin

Ngoài 104 bin đã loại ở đợt IRQ và 6 native ignore, scope mới loại thêm 256 bin. Tất cả 256 đều MISS ở snapshot trước đợt này.

- **127 cross HPM không áp dụng.** RTL có sáu counter triển khai tại CSR 3–8. Giữ các kịch bản storage, event selector và quyền của sáu counter này. Giữ các kịch bản đọc 0 và WARL của CSR 9–31. Loại đúng danh sách `impl_no_warl` và `warl_no_impl` đã kiểm hash nguồn. Xem `core/perf_counters.sv:151–190,198–232` và `src/cov/perf_cov.sv:58–73,145–171`.
- **63 cross compressed sai dạng toán hạng.** Ví dụ opcode register-only không có immediate, `C.ADDI16SP` dùng SP, và các opcode compact-only không thể có đích là SP. Các clause áp dụng gồm `reg_only`, `nz_imm`, `compact_only`, `sp_only`, `nop_x0` và `lui_no_sp`. Giữ cả clause `nop_imm` do có HIT conflict với hint. Xem `src/cov/compressed_cov.sv:35–59,92–105`.
- **66 bin memory-map riêng cho cửa sổ không có trong Ariane harness.** Gồm 18 bin vùng cache-controlled của VtCPU và 48 bin cửa sổ clock, reset, peripheral của VtCPU. Giữ các bin lỗi địa chỉ chung. Cửa sổ control còn chờ đối chiếu vì địa chỉ nằm trong khoảng decode CLINT của harness. Xem `src/cov/cva6_cov_pkg.sv:171–180` và `corev_apu/tb/ariane_testharness.sv:529–538`.

Mốc native và mẫu số gốc giữ để đối chiếu. C70 và E0 frozen giữ nguyên hash. Scope mới còn 255 observed MISS và 527 validated MISS. Khi dùng bộ lọc này trong benchmark, phải áp dụng cùng danh sách exact-bin cho C70 và cả hai nhánh. Báo cáo 86,24% có tính cả thay đổi phạm vi, nên dùng delta bin trên cùng mẫu số để đánh giá hiệu quả directed.

## Tái lập trên WSL gốc

```bash
cd ~/fusiondv-cva6-integration-v110
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_standard_hpm_20261105.py \
  "reports/directed_standard_hpm_replay_$(date -u +%Y%m%dT%H%M%SZ)"
```

Gói evidence gồm runner, source test, ELF, lệnh build, coverage native, trace, kết quả từng gate và danh sách exact-bin. Scope giữ các nhóm còn thiếu chưa có chứng cứ loại, bao gồm các lỗi đang mở.
