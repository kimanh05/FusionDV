# Kết quả FusionDV–CVA6: E2 và E3, 30/10/2026

Đã chạy trực tiếp trên WSL Ubuntu và gọi Qwen qua Ollama Windows. Đây là pilot điều phối backend với kho testcase dùng chung. Chưa có bằng chứng Agent tốt hơn.

| Chỉ số | E2 không Agent | E3 Qwen Agent |
|---|---:|---:|
| Baseline E0 | 856/2275 | 856/2275 |
| Vòng đã thực thi hết pipeline | 3 | 3 |
| Bin mới unique quan sát so với E0 | 46 | 28 |
| Bin mới từ test trace khớp và không có deviation trong log | 25 | 0 |
| Bin mới accepted sau đầy đủ signoff | 0 | 0 |
| Thời gian toàn nhánh (giây; có ảnh hưởng cache) | 118.893 | 202.242 |
| Trace khớp trong phạm vi kiểm tra | 2 | 1 |
| Vòng có deviation | 1 | 2 |
| Vòng hit target COV-014 còn thiếu | 0 | 0 |
| Thời gian gọi planner (giây) | 0 | 82.215 |
| Tổng thời gian stage có tính phí generation mỗi lần chọn (giây) | 123.656 | 203.321 |
| Prompt tokens | 0 | 2907 |
| Output tokens | 0 | 290 |

## Từng vòng

| Nhánh/vòng | Backend | Isolated hit | Candidate so E0 | Unique tăng thêm trong nhánh | Trace | Deviation | Reward |
|---|---|---:|---:|---:|---|---|---:|
| E2/0 | DATA | 374 | 19 | 19 | MATCH_SCOPED | DEV_074_EBREAK_TVAL | 0 |
| E2/1 | SEQUENCE | 280 | 25 | 23 | MATCH_SCOPED | Không thấy trong log | 0 |
| E2/2 | DATA | 365 | 16 | 4 | MISMATCH_OR_INCOMPLETE | Không thấy trong log | 0 |
| E3/0 | DATA | 374 | 19 | 19 | MATCH_SCOPED | DEV_074_EBREAK_TVAL | 0 |
| E3/1 | DATA | 353 | 19 | 5 | MISMATCH_OR_INCOMPLETE | DEV_074_EBREAK_TVAL | 0 |
| E3/2 | DATA | 365 | 16 | 4 | MISMATCH_OR_INCOMPLETE | Không thấy trong log | 0 |

## Diễn giải đúng mức

E2 dùng vòng cố định DATA → SEQUENCE → DATA. E3 chọn: DATA → DATA → DATA. Cả hai có cùng 3 vòng, timeout 120 giây mỗi stage, giới hạn RTL 30000 cycles, cùng E0 và allowlist DRVFuzz/Cascade. Không dùng E1 để chọn test hoặc đưa vào bộ nhớ Agent. Formal BMC JALR không tham gia ở cả hai phía.

Không cộng isolated hit giữa các test. Candidate unique là hợp của các bin mới so với E0 trong riêng từng nhánh. Coverage accepted vẫn 856/2275 (37,63%). Tập quan sát của nhánh không thay thế E0 và không trộn với E1 1240/2275 (54,51%).

Trace signoff hiện chỉ kiểm tra PC, opcode, privilege, GPR và FPR từ entry đến tohost. Chưa đủ full CSR/memory/PTE/trap signoff. Vì vậy các bin từ test sạch được giữ ở eligible_scoped, chưa tự động accepted. Mọi test có deviation bị cách ly toàn bộ candidate. Không có blanket suppress hay known-issue auto PASS. Đây cũng là lý do reward accepted-bin đang bằng 0 ở cả hai phía.

Thời gian toàn nhánh bị ảnh hưởng bởi kho testcase đã cache từ pilot. Cột stage tính generation charge cho mỗi lần chọn, cộng Spike, RTL và planner, nhưng vẫn chỉ là thống kê pilot, không phải kết luận hiệu suất. Chi phí tiền/điện chưa đo; có log token và thời gian suy luận thật. Chi phí trên mỗi accepted bin không xác định vì accepted gain bằng 0.

Seed Cascade = 12572 + số vòng (bắt đầu 0). DRVFuzz generate không có seed CLI; mã dùng rand::rng(). Hai nhánh dùng cùng ELF nếu chọn cùng backend/vòng; hash được kiểm tra. Replay đúng testcase phải dùng kho corpus đã lưu. Tái tạo ngẫu nhiên mới không được gọi là tái lập bằng seed.

Hai backend đều unconstrained: không cam kết hit operand/sequence chính xác. Target đo chính là cg_m_ext.cp_signed_overflow_case.signed_overflow, chưa hit trong E0; matrix xác định COV-014 / FL-015 / TP-009 và sampler chỉ nhận signed DIV/REM/DIVW/REMW có MIN_INT/-1. Một số unsigned cross bins vẫn có trong universe 2275 dù RTL khai báo ignore; chỉ ghi nhận để audit coverage model, chưa xóa hoặc giảm denominator. Các missing examples có thể chứa bin như vậy; chưa có full khả thi audit toàn bộ 1419 holes.

Kiểm tra lý do Qwen phát hiện một liên hệ không có bằng chứng: model gắn target signed overflow COV-014 với known issue MRET/MPRV COV-042. Schema và action allowlist vẫn hợp lệ, nhưng lý do này không được chấp nhận làm bằng chứng kỹ thuật; xem planner_reasoning_audit.json. Không có waiver hoặc accepted gain từ phát biểu đó. Đây là hạn chế của planner hiện tại, chưa phải cải thiện đã chứng minh. Bộ nhớ là JSON riêng theo nhánh, lưu quyết định, novelty, target, deviation, trace và reward. E3 đọc feedback các vòng trước của chính nó. Đây là retrieval/experience ngoài mô hình, không cập nhật trọng số Qwen. Không có accepted reward dương trong campaign này để chứng minh học tốt dần.

## Known issues và COV-074

Đủ 9 nhóm issue theo nguyên văn user/mentor nằm trong known_issues.json. Matrix COV-074 ghi software_EBREAK→PC, ECALL→0 và interrupt→0. Source exception_cov.sv dòng 151–153 báo DEV_074_EBREAK_TVAL khi xtval khác PC. Log thực tế có xtval=0x9002 tại C.EBREAK. Vì phát biểu mentor là “mã lệnh thay vì 0”, chưa thể coi toàn bộ DEV_074_EBREAK_TVAL là khớp chính xác phát biểu đó. Nhóm tval contract có liên quan về source/matrix, nhưng correspondence cụ thể vẫn chờ review; không waive.

## Tính toàn vẹn

protected_inputs_before.json và protected_inputs_after.json khớp; E0 SHA256: 0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836. E1 cumulative được checksum trước/sau và không thay đổi. Các input thực thi được kiểm hash cuối campaign. Phiên bản tool và hash binary được lưu riêng. Phiên bản Verilator CLI hiện tại không tự chứng minh phiên bản đã build binary; hash binary là định danh trực tiếp.

Legacy v116 và artifacts cũ giữ nguyên. Đường chạy mới v2 chỉ nhận baseline E0 hash đúng, 856/2275 và đúng universe. Pilot v1 giữ để audit lỗi đầu vào target max_signed đã hit trong E0; không dùng pilot đó để tuyên bố đóng target hoặc Agent gain.

## Chạy lại

Xem comparison.md: lệnh dùng cùng corpus, seed, số vòng và timeout. Mỗi run-id phải mới; không ghi đè campaign cũ. Quyết định Qwen có thể khác dù temperature=0, nên replay testcase chính xác không đồng nghĩa quyết định Agent lặp lại bit-for-bit.

## Mismatch cần mentor review

E2/2 và E3/2 dùng cùng ELF và cùng lệch tại PC 0x8000034c, opcode 0x580789d3 (objdump: fsqrt.s fs3,fa5,rne): RTL f19=0xffffffff283b5895, Spike f19=0xffffffff7fc00000. E3/1 lệch tại PC 0x800002fc, opcode 0x5809ba53 (fsqrt.s fs4,fs3,rup): RTL f20=0xffffffff530226e8, Spike f20=0xffffffff7fc00000. Cả ba trace đều đến tohost và có cùng số commit tương ứng; đây là khác giá trị FPR, không phải chỉ timeout. Chưa kết luận nguyên nhân RTL, NaN boxing, cấu hình model hay generator; không tự gán vào 9 known issues. Xem mismatch_review.json và trace_comparison.json từng vòng.
