# Directed self-check CVA6 — 05/11/2026

| Metric | Trước | Sau | Delta |
|---|---:|---:|---:|
| Observed raw | 1554/2219 | 1567/2219 (70,62%) | +13 |
| Observed applicable | 1554/2213 | 1567/2213 (70,81%) | +13 |
| Validated raw | 1266/2219 | 1291/2219 (58,18%) | +25 |
| Validated applicable | 1266/2213 | 1291/2213 (58,34%) | +25 |

Đợt cuối gồm 12 directed test, 11 qua gate tương ứng và 1 lỗi PMP. Thêm 1 negative control cố tình dùng kỳ vọng sai cho `marchid`, CVA6 ghi `tohost=3` và gate loại đúng. Không có lỗi build. Hai lượt thăm dò giữ lại trong WSL và chỉ số của chúng không được cộng dồn. E0 frozen và C70 giữ nguyên SHA-256.

## Gate theo loại hành vi

- **CSR CVA6, +16 validated.** So `mvendorid=0x602` và `marchid=3` với hằng RTL tại `core/include/ariane_pkg.sv:71–72`. Kiểm tra cache CSR chỉ giữ bit 0, có thể bật/tắt và khôi phục giá trị cũ theo `core/csr_regfile.sv:1586–1587`. Chấm từng CSR trên DUT theo cấu hình CVA6.
- **Counter S/U, +4 validated.** CVA6 và Spike tự kiểm độc lập rằng `cycle` và `instret` tăng khi gate cho phép. Trap kết thúc có kiểm cause, PC và privilege trước trap. Spike dùng `--isa=rv64gc_zicntr`; lượt đầu không bật Zicntr nên trap tại `rdcycle`. Giá trị số của bộ đếm không cần bằng nhau.
- **Memory map tại RAM start, +4 validated.** Load/store, AMO swap và LR/SC đều có self-check dữ liệu, khôi phục nội dung ban đầu và qua đối chiếu trace. Hai hit coverpoint AMO/LRSC ngoài danh sách đích chỉ được cộng vào observed.
- **PMP TOR, +1 validated cho biến thể entry trước cũng ở TOR.** Ca entry trước ở OFF vẫn fail. CVA6 đọc lại `pmpaddr0=0x24000004`, Spike giữ `0x24000000`. Cả ca khóa cận trên và biến thể entry trước ở TOR đều qua Spike. Điều kiện tại `core/csr_regfile.sv:1642` kiểm `addr_mode` của entry hiện tại cùng bit khóa của entry kế tiếp, phù hợp với khác biệt quan sát giữa hai biến thể. Bin đã được xác thực trên một cấu hình; lỗi ở cấu hình còn lại vẫn mở.

Một hit `cg_trap_context.cp_tval_payload_class.zero` xuất hiện trong lúc chạy counter. Test chưa assert `mtval`, nên hit này chỉ cộng vào observed. Không đổi policy, RTL hoặc mẫu số. Còn 646 applicable MISS observed và 922 applicable MISS validated.

## Tái lập trong WSL gốc

```bash
cd ~/fusiondv-cva6-integration-v110
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_selfcheck_20261105.py \
  "reports/directed_selfcheck_replay_$(date -u +%Y%m%dT%H%M%SZ)"
```

Runner dùng baseline của đợt directed trước và kiểm hash các file gốc trước/sau. Gói evidence có mã nguồn assembly, ELF, command, native coverage, trace, các lần ghi tohost và kết quả từng gate. File `directed_selfcheck_remaining_bins.tsv` phân biệt observed MISS với bin đã hit nhưng chưa qua gate.
