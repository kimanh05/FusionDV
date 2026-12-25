# FusionDV R5 · Bàn giao CVA6 WT · 06/11/2026

## Phạm vi và đối soát

Điểm xuất phát của cả hai nhánh WT là checkpoint sau R3/R4, gồm 1.664 observed và 1.621 validated trên 2.020 bin applicable. Còn 399 bin, gồm 356 chưa quan sát và 43 đã quan sát nhưng thiếu credit. Bảng 401 của R2 có thêm hai FCVT đã được cấp credit qua replay R3. Mẫu số, các exclusion và checkpoint E0/C70 được giữ nguyên. Gói R5 dựng từ ZIP R4 và giữ nguyên các tệp checkpoint, binary và nguồn sampler đã ghim SHA.

R4 có 382 bin không có tuyến chạy và 17 bin đủ điều kiện thăm dò. Trong 382 có 213 UNKNOWN, 97 cần harness, 68 giới hạn sampler/WT, 3 lỗi đã biết và 1 cần generator. R5 giữ 17 bin thăm dò và giảm UNKNOWN từ 213 xuống 89. Phân loại chính R5 gồm 97 NEEDS_HARNESS, 70 UNREACHABLE_PROVEN trong sampler/WT đã ghim, 69 NEEDS_GENERATOR, 36 NEEDS_ORACLE, 18 SAMPLER_NATIVE_MISMATCH, 3 BLOCKED_KNOWN_BUG, 17 EXPERIMENTAL và 89 UNKNOWN. Đây là phân loại phục vụ chọn cách kiểm chứng. Trạng thái coverage không thay đổi khi phân loại.

## Audit theo native ID

- `evidence/r5/hole_inventory.tsv` là bảng 399 dòng để lọc theo native ID, nguồn, SHA, trục kích thích, predicate và oracle.
- `evidence/r5/hole_inventory.json` giữ native key, khai báo, các lời gọi sample và vùng tiến trình RTL để truy ngược điều kiện. `evidence/r5/audit_summary.json` ghi đối soát R4/R5 và preflight.
- Cả 48 nhãn còn vướng ở R4 đã ánh xạ vào khai báo theo coverpoint. Có 8 phần tử funct3, 32 phần tử pad, 7 phần tử ftran và cross ECALL S→S. `walk_code` ánh xạ bit k thành 2+k. Cross S→S có ignore rule trong SV dù native table còn ID, nên vẫn giữ ID và lưu bằng chứng mâu thuẫn.
- Hai chứng minh sampler mới áp dụng cho Direct × BASE+4×cause và MRET→M × bắt buộc xóa MPRV. Kết luận chỉ áp dụng cho tổ hợp predicate của sampler đã ghim.
- 43 bin raw-hit có nhãn NEEDS_ORACLE trên trục oracle, kể cả bảy bin có tuyến thăm dò FP. Raw hit giữ nguyên khi oracle chưa xác thực.

## Hợp đồng backend

| Năng lực | Điều kiện để dùng và giới hạn |
|---|---|
| DRVFuzz | Profile RV64 WT FP conversion, SDModel và capture_fflags. Nguồn whitelist và binary được kiểm tra. 15 exact ID là mục tiêu thăm dò theo opcode và sampler mask. Cần exact native hit và gate WT/Spike để nhận credit. |
| Cascade | Opcode phải có trong pool và encoder. Có 17 exact ID thăm dò, gồm 15 trùng DRVFuzz. Kiểm ELF, manifest, exact native hit và WT/Spike. |
| BMC | Registry giữ phạm vi JALR, BEQ, PMP R/W và FP cast theo property đã đăng ký. PMP TOR chỉ chẩn đoán. Checkpoint này không có exact target BMC auto-eligible. |
| CSR, trap, FP control | Cache CSR cần đọc trước lần ghi đầu tiên sau reset. ftran cần CSR 0x800 và oracle biết PULP. Trap/xTVAL cần so cause, privilege, EPC và xTVAL. Gate commit hiện hành không cấp credit khi gặp trap. |
| Atomic và memory map | Cần phân biệt AMO với LR/SC, kích thước và địa chỉ vật lý, translation, đáp ứng bus và tác dụng phụ. Oracle cần kiểm cả fault và hiệu ứng bộ nhớ. |
| IRQ | Cần điều khiển pending, enable, delegation và thời điểm lấy mẫu. Tên after-clear của priority bin chỉ mô tả snapshot, nên phép kiểm trình tự clear cần bằng chứng riêng. |
| Compressed | Đối chiếu opcode, immediate, register class và ignore rule trước khi sinh test. Các cặp mâu thuẫn nằm trong audit; bin control chưa có contract nhắm đích. |

READY trong preflight nghĩa là chạy được profile. EXPERIMENTAL theo bin nghĩa là profile có thể thử opcode, với steering operand và exact hit còn mở. Mapping yêu cầu stimulus và oracle đã rộng hơn. Tập backend được phép chạy và registry formal giữ nguyên.

## Chạy lại trên Ubuntu WSL

Giải nén gói, đọc phần chuẩn bị trong `README.md` của R4 và chạy từ thư mục giải nén. Nếu cần preflight formal, liên kết `riscv-tools/oss-cad-suite` tới bản cài đã dùng cho dự án. Bật Ollama trên Windows và chuẩn bị model `qwen3:4b-instruct`. Hai nhánh dưới đây dùng cùng checkpoint, bốn vòng, cùng timeout, cùng cycle budget mặc định và cùng chính sách dừng.

```bash
bash setup.sh
bash run.sh audit-capabilities --preflight --output /tmp/holes.json --tsv /tmp/holes.tsv
bash run.sh explain-hole cg_exception.cross_ecall_source_target.S_x_S
bash run.sh campaign --post-r3 --provider windows-ollama --rounds 4 --plateau 0 --timeout 90 --seconds 900 --out runs/qwen
bash run.sh campaign --post-r3 --provider deterministic --rounds 4 --plateau 0 --timeout 90 --seconds 900 --out runs/deterministic
bash verify_r5.sh
```

Để resume, dùng lại đúng tham số, thư mục và thêm `--resume`. Mặc định provider lỗi sẽ dừng sau số lần thử cho phép. `--agent-fallback ranked` cho phép fallback và đánh dấu riêng trong log. Báo cáo Qwen thật chỉ tính các vòng do `windows-ollama` chọn. Claude chỉ được kiểm qua mock. C70 được kiểm checkpoint riêng, không đưa held-out vào context WT.

Đọc `evidence/r5/windows-ollama/summary.json` và `evidence/r5/deterministic/summary.json` để đối chiếu exact delta mỗi vòng. `selector_context.json` ghi các lựa chọn hợp lệ và feedback. `decision_*.json` và metrics ghi lựa chọn, token và thời gian. `feedback.json` liên kết kết quả DUT/Spike với SHA của evidence.
