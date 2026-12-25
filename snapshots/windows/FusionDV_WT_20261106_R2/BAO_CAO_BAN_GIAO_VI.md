# FusionDV CVA6 WT R2 · Báo cáo bàn giao

Phạm vi WT cố định ở 2.219 bin native, trừ 193 N/A và 6 ignore, còn 2.020 bin áp dụng.
Hai campaign xuất phát độc lập từ 1.664 observed và 1.612 validated.
E0, blind C70 và Round1G dùng checkpoint riêng. Gói giữ nguyên các file checkpoint ban đầu.

## Campaign AUTO trên CVA6 và Spike

**Bản R2** chạy 10 vòng trong 253.1 giây. Qwen qua Windows Ollama chọn Cascade
cả 10 vòng, tất cả qua gate. Kết quả 1.664 observed và 1.619 validated, delta +0/+7.
Bảy bin này đã observed trước campaign. Trong checkpoint thật, DATA thiếu lỗ thuộc nhóm nó
hỗ trợ và STATE thiếu lỗ thuộc registry. Cascade vì thế là ứng viên khả dụng duy nhất.
Kết quả hai campaign dùng các ELF khác nhau, nên chênh lệch số bin chưa đo được hiệu quả riêng của chính sách mới.

| Vòng | Backend | Gate | Commit CVA6/Spike | Δ obs/val | Vòng (s) | Agent (s) | Token vào/ra |
| ---: | --- | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | Cascade | PASS_SCOPED | 653/653 | 0/3 | 26.0 | 16.65 | 379/38 |
| 2 | Cascade | PASS_SCOPED | 224/224 | 0/0 | 23.1 | 14.24 | 413/41 |
| 3 | Cascade | PASS_SCOPED | 229/229 | 0/1 | 24.0 | 16.247 | 444/50 |
| 4 | Cascade | PASS_SCOPED | 186/186 | 0/2 | 26.4 | 16.598 | 475/42 |
| 5 | Cascade | PASS_SCOPED | 237/237 | 0/0 | 25.0 | 15.778 | 475/40 |
| 6 | Cascade | PASS_SCOPED | 418/418 | 0/0 | 29.3 | 18.068 | 475/39 |
| 7 | Cascade | PASS_SCOPED | 344/344 | 0/0 | 25.2 | 15.814 | 475/44 |
| 8 | Cascade | PASS_SCOPED | 216/216 | 0/1 | 24.7 | 16.7 | 475/46 |
| 9 | Cascade | PASS_SCOPED | 221/221 | 0/0 | 24.4 | 16.062 | 475/39 |
| 10 | Cascade | PASS_SCOPED | 205/205 | 0/0 | 25.0 | 15.419 | 475/39 |

Các bin validated thêm

- Vòng 1 · `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_zero`
- Vòng 1 · `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_W_x_zero`
- Vòng 1 · `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_zero`
- Vòng 3 · `cg_f_ext_conv.cp_f_conv_opcode.FCVT_S_WU`
- Vòng 4 · `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_WU_x_min_in_range`
- Vòng 4 · `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_WU_x_zero`
- Vòng 8 · `cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_zero`

**Bản gốc** chạy 8 vòng trong 236.1 giây, Cascade qua gate cả 8 vòng.
Kết quả 1.664 observed và 1.614 validated, delta +0/+2.

| Vòng | Backend | Gate | Commit CVA6/Spike | Δ obs/val | Vòng (s) | Agent (s) | Token vào/ra |
| ---: | --- | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | Cascade | PASS_SCOPED | 223/223 | 0/0 | 50.5 | 33.948 | 367/42 |
| 2 | Cascade | PASS_SCOPED | 442/442 | 0/1 | 28.4 | 16.797 | 401/43 |
| 3 | Cascade | PASS_SCOPED | 155/155 | 0/0 | 25.3 | 16.187 | 432/44 |
| 4 | Cascade | PASS_SCOPED | 199/199 | 0/1 | 26.3 | 16.373 | 463/41 |
| 5 | Cascade | PASS_SCOPED | 388/388 | 0/0 | 26.2 | 16.57 | 463/41 |
| 6 | Cascade | PASS_SCOPED | 293/293 | 0/0 | 25.0 | 15.878 | 463/40 |
| 7 | Cascade | PASS_SCOPED | 395/395 | 0/0 | 27.3 | 17.821 | 463/41 |
| 8 | Cascade | PASS_SCOPED | 195/195 | 0/0 | 26.8 | 16.495 | 463/42 |

Kịch bản cô lập giữ lại bin PMP `R_allow_load` khỏi tập validated trong bộ nhớ.
Qwen chọn Cascade trước feedback. Khi nhận hai vòng Cascade 5 và 6 có delta 0,
bộ điều phối tạm gác Cascade và Qwen chọn STATE. Solver, replay CVA6/Spike và
native sampler đều qua, 16/16 commit. Kết quả chỉ xác minh đường đi từ feedback tới
STATE và nằm riêng ở `evidence/r2/escalation-scenario/`.

## BMC và gate

| Smoke cố định goal | Kết quả | Commit CVA6/Spike |
| --- | --- | ---: |
| STATE · PMP R_allow_load | RTL cover đạt, RVFI đúng, native hit, PASS_SCOPED | 16/16 |
| STATE · PMP W_allow_store | RTL cover đạt, RVFI đúng, native hit, PASS_SCOPED | 17/17 |
| STATE · JALR bit 0 bằng 0 | RTL proxy cover đạt, native hit, PASS_SCOPED | 12/12 |
| STATE · BEQ taken | RTL proxy cover đạt, native hit, PASS_SCOPED | 8/8 |
| SEQUENCE · Cascade | PASS_SCOPED | 276/276 |
| DATA · DRVFuzz | WITHHELD, trap xuất hiện trong trace, validated +0 | 645/645 |

Hai property PMP dùng RTL `pmp` và `pmp_entry` pin SHA, locked NAPOT 8 byte trong M-mode.
Chúng kiểm tra tình huống cho phép đọc/ghi cùng đối chứng bỏ quyền trên cùng địa chỉ.
Cả hai bin đã validated từ trước. Phạm vi proof giới hạn trong mô-đun và domain của harness.
Replay cấp CPU xác minh witness cụ thể. Full-core BMC và các mục tiêu PMP TOR,
trap, WFI, interrupt và MMU cần harness và oracle riêng.

DRVFuzz đã sinh ELF và chạy cả hai mô phỏng. Log có misaligned load/store, illegal instruction
và breakpoint. Gate hiện giữ validated credit khi có trap vì chưa đối chiếu được toàn bộ
chuỗi trap. Các bất thường phần cứng đã biết giữ trong sổ lỗi WT.

## Kiểm thử và tái lập

- 43/43 test qua, gồm đối chứng sửa tín hiệu witness và kết quả load trong RVFI.
- Resume campaign 10 vòng kiểm lại SHA artifact, tái dựng đúng union coverage. Resume bản sao có trace sửa bị từ chối.
- WALL_BUDGET dừng mở vòng mới sau 1 vòng. PLATEAU cấu hình 2 dừng sau
  4 vòng trong lượt riêng. Đây là kiểm tra điều kiện dừng đã cấu hình.
- Các lượt smoke chọn goal cố định kiểm tra backend và đường replay. Claude API được test bằng mock.
  Cần API key được cấp phép để xác minh Claude live. Xem README để đổi provider.
- C70 có lệnh benchmark và checkpoint. Cần corpus conventional độc lập đã freeze để đo so sánh.
  Quy trình dựng lại simulator byte-identical từ source vẫn cần kiểm chứng.

Gói gồm mã FusionDV, snapshot CVA6 và submodule, overlay WT, simulator và Spike pin SHA,
các backend, README WSL, báo cáo HTML lịch sử và log từng vòng ở `evidence/r2/`.
