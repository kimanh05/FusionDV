# Directed trap và MMIO trên CVA6 — 05/11/2026

Đợt cuối chạy tuần tự 9 ELF, cả 9 hoàn tất DUT, 7 qua gate tương ứng và 0 lỗi build. Ba ca ECALL U→M, S→M và U→S kiểm đúng cause, EPC, privilege nguồn và handler đích. Chỉ cấp credit cho routing. `DEV_074_ECALL_TVAL` vẫn mở. Ba ca BootROM qua kiểm dữ liệu theo nội dung và cách cắt bit địa chỉ của ROM Ariane tại `corev_apu/bootrom/bootrom.sv:25,211,214–224`. Ca PLIC kiểm source 0 đọc 0 và ghi không đổi, kiểm ghi/đọc source 1 rồi khôi phục giá trị ban đầu. Hai ca ưu tiên IRQ M/S hoàn tất trên CVA6 nhưng Spike không qua assertion, nên các hit mới của chúng chỉ vào observed. Lượt thăm dò lưu riêng và không cộng vào kết quả.

| Phạm vi | Observed trước → sau | Validated trước → sau |
|---|---:|---:|
| CVA6 chuẩn, cùng bộ lọc mới | 1598/1740 (91,84%) → **1620/1740 (93,10%)** | 1326/1740 (76,21%) → **1345/1740 (77,30%)** |
| Native applicable | 1616/2213 → 1638/2213 (74,02%) | 1341/2213 → 1360/2213 (61,46%) |
| Native raw | 1616/2219 → 1638/2219 (73,82%) | 1341/2219 → 1360/2219 (61,29%) |

Test thêm **22 observed bin và 19 validated bin**. Mốc trước đợt chạy đã trên 90% observed khi áp cùng bộ lọc mới. Đợt chạy thêm 1,26 điểm phần trăm observed và 1,09 điểm validated trên mẫu số 1740. E0 và C70 giữ nguyên hash. Còn 120 bin observed MISS và 395 bin validated MISS. Mốc này áp dụng cho cấu hình và harness đang kiểm.

## Toàn bộ 479 bin ngoài mẫu số

File `standard_traps_all_excluded_bins.tsv` liệt kê từng exact ID, thời điểm loại, mã lý do và đường dẫn nguồn. `new` là 113 bin loại trong đợt này, tất cả đều MISS ở baseline. `previous` là 360 bin từ các lần rà scope trước. `native` là 6 native ignore sẵn có.

| Mã trong bảng exact-bin | Tổng | Mới | Vì sao |
|---|---:|---:|---|
| NATIVE_IGNORE | 6 | 0 | Single issue loại issue_2, IALIGN=16 loại instruction-address-misaligned, hai target region-denied thiếu data-side PMA, hai checker FAIL giữ vai trò chẩn đoán. |
| OUT_OF_SCOPE_CUSTOM_CSR | 17 | 0 | CSR cache custom 0x7C0/0x7C1 nằm ngoài scope người dùng yêu cầu. |
| OUT_OF_SCOPE_CUSTOM_EXTENSION | 69 | 0 | FENCE.T và các CSR custom 0x7C3/0x7C4 của fork. |
| MODEL_UART_ADDRESS_NOT_ON_HARNESS | 18 | 0 | Model VtCPU đặt UART ở 0x10020000. Ariane harness dùng 0x10000000. |
| NO_SOC_WINDOW_IN_HARNESS | 48 | 0 | Các cửa sổ clock, reset và peripheral riêng của VtCPU không có target tương ứng trong AXI map. |
| NO_CACHE_CONTROLLED_WINDOW | 26 | 8 | Vùng cache-controlled của VtCPU vắng khỏi AXI map. Gồm 18 bin memory map và 8 bin atomic. |
| CLINT_ALIAS_NO_VTCPU_CONTROL_BLOCK | 16 | 16 | Cửa sổ control 0x02010000 nằm trong vùng CLINT. CLINT chỉ decode 16 bit thấp, nên đây là alias CLINT và không có control block VtCPU riêng. |
| HPM_SCENARIO_NOT_IMPLEMENTED | 127 | 0 | CSR HPM 3–8 triển khai counter, 9–31 có hành vi WARL. Loại các cross ghép nhầm hai nhóm. |
| IMPOSSIBLE_COMPRESSED_OPERAND_FORM | 63 | 0 | Immediate, thanh ghi đích hoặc dạng toán hạng mâu thuẫn với encoding compressed. Giữ clause NOP immediate còn HIT conflict. |
| INAPPLICABLE_BINARY_HI | 16 | 16 | Tám trường trạng thái rộng một bit không có giá trị 2 hoặc 3. |
| INAPPLICABLE_MPP_H | 1 | 1 | MPP=2 không được cấu hình triển khai. |
| INAPPLICABLE_UNIMPL_COMMIT | 3 | 3 | Cross yêu cầu CSR mà sampler phân loại unimplemented lại commit thành công. |
| INAPPLICABLE_NO_INT | 16 | 16 | Cross biên số nguyên cho FMV.D.X, FMV.X.D hoặc chuyển đổi FP↔FP mà sampler không phân loại biên số nguyên. |
| INAPPLICABLE_I2F_OOR | 8 | 8 | Đầu vào FCVT số nguyên→FP đã nằm trong kiểu số nguyên nguồn, không có biên nguồn vượt ngoài kiểu đó. |
| INAPPLICABLE_FMV | 8 | 8 | FMV đơn chính xác truyền bit và không dùng phân loại biên FCVT. |
| INAPPLICABLE_NO_SOURCE | 10 | 10 | LUI và AUIPC không có toán hạng nguồn GPR để phân loại. |
| INAPPLICABLE_UNSIGNED_OPS | 8 | 8 | Cross signed-overflow không áp dụng cho DIVU/DIVUW/REMU/REMUW. |
| INAPPLICABLE_M_SRC_DELEG | 6 | 6 | Nguồn IRQ cấp M không có đường delegate sang S trong mask đang dùng. |
| INAPPLICABLE_IMPOSSIBLE | 2 | 2 | ECALL từ S hoặc M không đi vào S handler trong cấu hình hiện hành. |
| INAPPLICABLE_NOT_RAM | 8 | 8 | Cross aq/rl được định nghĩa cho main RAM. Tám mục ở ROM/MMIO được ghi mã này. Bốn mục CC đã nằm trong nhóm cache-controlled. |
| INAPPLICABLE_ATOMIC_ON_BOOTROM | 3 | 3 | Ba cặp opcode AMO/LR/SC × BootROM được model loại tường minh khỏi cross capability. Các mục riêng về lỗi khi truy cập ROM vẫn giữ. |

Không áp dụng hàng loạt toàn bộ CROSSIGNORE. Từng mục mới theo clause được đối chiếu exact ID, native MISS và hash source trước khi đưa vào bảng. Không dùng lỗi tval, PMP hoặc FP làm căn cứ loại. Nếu so benchmark, dùng cùng danh sách 479 bin cho C70 và cả hai nhánh.

## Tái lập trên WSL gốc

```bash
cd ~/fusiondv-cva6-integration-v110
PYTHONDONTWRITEBYTECODE=1 python3 tools/directed_standard_traps_20261105.py \
  "reports/directed_standard_traps_replay_$(date -u +%Y%m%dT%H%M%SZ)"
```

Gói evidence có runner, ELF, assembly, lệnh build, trace DUT/Spike, coverage và kết quả từng gate. `standard_traps_remaining_standard.tsv` phân biệt bin chưa từng hit với bin đã hit nhưng chưa qua gate.
