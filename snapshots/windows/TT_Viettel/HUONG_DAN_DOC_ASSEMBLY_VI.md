# Đọc Assembly trong dự án CVA6–Cascade

Mọi đường dẫn WSL dưới đây có gốc `/home/kiman/fusiondv-cva6-integration-v110`. Mở bằng VS Code trong WSL rồi chọn thư mục này. Mã để đọc là `.S`; `.elf` là chương trình đã biên dịch. Để đối chiếu trace, đọc disassembly của đúng ELF đã chạy, vì `li`, `la` là pseudo-instruction có thể nở thành nhiều lệnh thật.

## Bắt đầu từ hai bài dễ

1. `tests/manual_directed/m_ext/m_ext_semantics.S`: MUL/DIV/REM, các góc zero, số âm, overflow, chia zero; bản `m_ext_corners.S` là bài khác cùng nhóm. Mỗi đoạn đặt `s0` làm số thứ tự case, đặt input vào `t0/t1`, thực hiện phép tính ra `t2`, nạp expected vào `t3`, rồi `bne t2,t3,fail`. Đọc từng đoạn này trước khi đọc toàn file.
2. `tests/manual_directed/rv64i_mem/byte_lanes.S`: ghi `sb` vào từng byte offset 0..7 rồi đọc `lbu` và `lb`. Ví dụ byte 128 đọc bằng `lbu` ra 128, bằng `lb` ra -128 do sign extension. Sau đó đọc các kiểm tra chiều rộng và vùng buffer.

Tên thanh ghi: `zero=x0`, `t0=x5`, `t1=x6`, `t2=x7`, `s0=x8`, `a0=x10`, `s4=x20`, `s10=x26`, `s11=x27`. `s`/`t` là quy ước tên; khi đọc trace, chúng vẫn là GPR xN.

## Khung một bài và mã báo lỗi

`.section .text.init` chứa code đầu chương trình; `.globl _start` xuất symbol để linker chọn entry. `_start:` là nhãn, không phải một lệnh. Phần setup tùy bài: nạp buffer/expected, tắt interrupt, đặt trap vector, bật trạng thái FP, cấu hình PMP hoặc bảng trang. Các bài bare-metal này không có `main()` của C và không mặc định cần stack.

Trong hai bài dễ ở trên, `fail` tính `a0=(s0<<1)|1`, còn đường pass nạp `a0=1`; `finish` lấy địa chỉ `tohost` và `sd a0,0(t0)`. Vì vậy giá trị fail 7 thường chỉ case 3 (`7>>1`), nhưng phải đọc chính nguồn bài đó. Hai bài E1 scratch và sfence dùng fail cố định 3, không mã hóa mọi case vào số thứ tự.

`tohost` là symbol ô nhớ giao tiếp với môi trường chạy, không phải CSR. Các ELF đang audit có `tohost=0x80004000`: store data 1 là pass giao thức; odd khác 1 là fail theo quy ước test. RTL log có thể hiện `SUCCESS (tohost=0)` vì harness đã dịch exit code; checker phải đọc **lần ghi đầu tiên** tới tohost và yêu cầu data 1 ở cả hai phía. Ghi FAIL/zero rồi ghi 1 sau đó vẫn bị từ chối. Nhãn `halt`/`stop` thường là vòng lặp sau khi báo kết quả.

## Linker, runner và bằng chứng nằm đâu?

- `tests/manual_directed/<nhóm>/test.ld`: đọc `ENTRY(_start)`, địa chỉ khởi đầu `0x80000000`, cách gom `.text/.rodata/.data/.bss`, và `.tohost` cố định `0x80004000`. Một số bài có section riêng; phải đọc linker đúng nhóm thay vì giả định mọi linker giống nhau.
- `tools/branch_a/directed_recipes.json`: ánh xạ tên case sang thư mục, COV ID, march/profile Spike và chính sách quarantine. Một file `.S` hiện hữu chưa có recipe không đồng nghĩa đã PASS hoặc sẽ chạy qua runner này.
- `tools/branch_a/run_directed.py`: sao `.S` và `test.ld` vào output riêng, biên dịch ELF rồi gọi helper replay. `run_m_ext.py` dành cho nhóm M. Đọc command receipt để biết đúng helper/profile của lượt cần xem.
- `tools/branch_a/replay_trace_profile.py` là helper cũ có lọc PC thấp và điều kiện kết thúc cũ. Không dùng kết luận của helper này thay cho strict audit mới. Audit 01/11 đã có parser giữ toàn bộ commit sau entry và first-tohost, cùng `+debug_disable=1` cho các replay ISA.
- `experiments/manual_directed/`: bằng chứng chạy nhóm Assembly A: `.S`/linker snapshot, ELF, compile receipt, `comparison.json`, `spike.log`, RTL trace/log, native coverage tùy lượt. Tên run có thể khác source stem: ví dụ run `byte_lanes_20261101` vẫn đọc nguồn `rv64i_mem/byte_lanes.S`.
- `experiments/e1_python_directed/`: E1 là bài Python sinh và lưu `.S/.elf` trong từng run. Ba ca semantic đang xét **không nằm trong** `tests/manual_directed`; nguồn chính xác ở mục tiếp theo.
- `reports/strict_reaudit_20261101T101727Z/replays/<ID>/`: `source.S`, `elf.disasm`, command/hash/checks trong `result.json`, log và coverage mới của lượt debug-disabled. Đây là bằng chứng được semantic checker đọc lại, không phải lượt mô phỏng mới hôm nay.
- Báo cáo semantic mới có `assembly_inventory.json`: danh sách toàn bộ `.S` thực tế, nhóm, linker và recipe nếu có. Số file trong cây không phải số bài đã PASS.

## Thứ tự đọc tiếp và ánh xạ nhóm

| Thứ tự | Thư mục dưới `tests/manual_directed/` | Bài gợi ý / điều cần hiểu |
|---|---|---|
| 1 | `m_ext`, `rv64i_mem` | `m_ext_semantics.S`, `byte_lanes.S`: input → phép tính/load → expected → branch fail |
| 2 | `fence_directed` | `fence_masks_smc.S`, `fence_sd_patch.S`: phân biệt FENCE sắp thứ tự memory với FENCE.I đồng bộ fetch code tự sửa |
| 3 | `fp_directed` | `fp_positive_and_inf.S`, `fp_flags_fma.S`, `fp_class_fs_off.S`: FS trong mstatus, FPR, rounding, fflags; `fp_exact_boundaries.S` có mismatch NV quarantined, không xem là PASS |
| 4 | `csr_directed`, `perf_directed` | CSR privilege, WARL, counter, inhibit, quyền S/U; xem `cycle_instret_denied.S` trước các HPM phức tạp |
| 5 | `privilege_directed`, `interrupt_directed` | `sret_s_delegated_trap.S`, `wfi_m_pending.S`: M/S/U, trap handler, delegation, pending và enable |
| 6 | `sv39_directed` | `sv39_success.S` rồi permission/superpage/user-fetch/TVM: SATP, PTE ba tầng, VA→PA, MPRV, SFENCE.VMA |
| 7 | `pmp_directed`, `atomic_directed` | `pmp_permission_faults.S`, `amo_write_denied.S`: PMP match/permission/lock, AMO/SC faults; kiểm recipe/quarantine từng bài |
| 8 | `extra_isa_directed` | Zcb/Zicond/B: kiểm cấu hình DUT, march và Spike profile trước khi đọc kết quả |

## Ba nguồn E1 đang kiểm tra

Hai file cùng tên `fl_trap_000_scratch_misaligned.S` nằm trong:

```text
/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_20261029T164902_071110_seed20261031/fl_trap_000_scratch_misaligned/
/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_20261029T165526_168304_seed20261031/fl_trap_000_scratch_misaligned/
```

Đọc `_start` → vòng `scratch_loop` 66 mẫu → `scratch_done` đọc mcycle hai lần với 16 NOP → minstret → `load_site/store_site` cố ý misaligned → `machine_handler` kiểm mcause/mepc/mtval/MPP → `pass/fail`. Trap handler tăng `s6`, tăng mepc 4 rồi `mret` để bỏ qua lệnh gây trap. Ở `0x80000068`, RTL đọc 1668 còn Spike đọc 930; điều cần kiểm là quan hệ counter và việc sử dụng sau đó, không phải bằng nhau tuyệt đối giữa hai CPU.

File `fl_vm_001_sfence_mapping.S` nằm trong:

```text
/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_20261029T173946_515543_seed20261033/fl_vm_001_sfence_mapping/
```

Đọc setup PMP/SATP/bảng trang → `old_0` phải đọc payload A → store PTE đổi sang B → `before_fence_0` cho phép A hoặc B → `before_ok_0` và SFENCE → `new_0` bắt buộc B → `store_0` ghi và đọc lại đúng page B. Lặp đến `_3` để thay bốn kiểu operand SFENCE: x0/x0, VA/x0, x0/ASID, VA/ASID. Dù retire privilege M, load/store dùng MPRV=1 và MPP=S nên có dịch Sv39. `fence rw,rw` không thay thế `sfence.vma`.

## Đối chiếu một dòng trace

Mở `elf.disasm`, tìm nhãn hoặc PC, rồi tìm PC đó trong `trace_rvfi_hart_00.dasm` và `spike.log`. Dòng commit có privilege, PC, opcode, thanh ghi ghi và đôi khi memory address/data. Với vòng lặp, cùng PC xuất hiện nhiều lần: so thứ tự lần xuất hiện; không gom theo PC. `la` thường thành AUIPC+ADDI, `li` dài có thể nhiều lệnh, `bnez` là BNE với x0. Đừng suy source line từ số dòng trace.

Strict-scoped yêu cầu ordered PC/opcode/privilege/GPR/FPR khớp; semantic-scoped chỉ cho ngoại lệ đã chứng minh theo manifest. Self-check PASS, strict PASS và full architectural signoff là ba mức chứng cứ khác nhau. Báo cáo hiện giữ full accepted bằng 0.
