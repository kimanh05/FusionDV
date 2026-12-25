# Nhánh A — CLINT và WFI: +19 bin,66,55% (01/11/2026)

Observed union tăng từ1495/2275 (65,71%) lên **1514/2275 (66,55%)**. Thêm đúng19 bin, còn761 bin chưa hit; cần thêm79 bin để đạt ít nhất70% (1593/2275). Mẫu số2275 giữ nguyên. Nhóm coverage WFI hiện **11/11 bin**.

Đây là observed coverage, chưa full architectural signoff. E1 nguyên bản1240/2275 còn các testcase chưa trace-validate đầy đủ; union mới nằm riêng. Các known issue và mismatch cũ không được miễn trừ hoặc cộng vào phép đo. E2/E3 không thay đổi; không coi directed gain là Agent gain.

## Bốn bài Assembly mới đều PASS

| Bài | Tình huống | Commits RTL/Spike | Bin mới theo union |
|---|---|---:|---:|
| clint_no_take_gates | CLINT MSIP/MTIMECMP read/write, MSIP/MTIP pending nhưng source/global enable bị chặn; clear/advance nguồn |540/540|13|
| wfi_m_pending | M-mode WFI với TW0 và TW1; MSIP locally enabled và pending, global MIE0 |108/108|3|
| wfi_s_pending | S-mode WFI TW0; SSIP locally enabled/delegated, global SIE0; exact illegal sentinel về M |62/62|2|
| wfi_no_event_timer | WFI bắt đầu khi chưa pending; timer hẹn để wake-up nếu implementation stall; NOP behavior cũng hợp lệ |106/106|1|
|**Tổng**|**4 bài,816 ordered commits mỗi phía**||**19**|

Tất cả: Spike rc0, RTL rc0, successful tohost, complete-through-tohost, ordered trace MATCH_SCOPED và monitor deviation count0. Kiểm PC/opcode/privilege/GPR/FPR, không resync hoặc bỏ CSR mismatch. Không có mismatch mới trong4 bài này.

Phân bố19 bin:8 interrupt eligibility/gating,5 CLINT memory-map/read/boundary observations và6 WFI/TW observations. new_bins.tsv có exact ID và testcase provenance. COV-053 được exercise ở CLINT; không tuyên bố PLIC hoặc toàn memory-map feature đã đóng.

## Thiết kế test để tránh kết luận sai

Các bài CLINT tắt global interrupt trước khi điều khiển sources. Ghi MTIMECMP max để clear MTIP, điều khiển MSIP, kiểm MMIO readback và MIP sau cửa sổ ổn định. Có phase MTIMECMP0 tạo pending MTIP, nhưng global MIE0 nên không trap. Không đọc live mtime vào GPR để so sánh thời gian giữa ISS và RTL; chỉ so sánh trạng thái pending đã được sắp đặt và readback deterministic. Điều này không chứng minh actual interrupt delivery hoặc priority.

WFI M-mode có source locally enabled/pending, thử cả TW0/TW1; M-mode không bị TW gate. WFI S-mode có SSIP được delegate và SIE0: có thể wake theo local pending mà không take interrupt. Sau đó test dùng illegal sentinel có cause/PC/tval đúng để về M. Không dùng ECALL/EBREAK hoặc actual IRQ xtval để né/miễn trừ known issue COV-074.

Bài initially-no-event ghi mtime0 và hẹn MTIMECMP1000, kiểm MIP0 trước WFI. Nếu core stall, timer cung cấp wake-up; nếu core thực hiện WFI như NOP, bài vẫn hợp lệ. Không yêu cầu khoảng chờ cố định và không so sánh latency giữa hai phía. Sau WFI, cancel timer, kiểm pending đã clear và chương trình tiến tiếp đúng.

Active Verilator harness dùng tests/round1/ariane_tb_cov.cpp, RTC được toggle theo main_time%2. Build makefile xác định nguồn này; không suy timing từ ariane_tb.sv dùng cho harness khác. Timer horizon1000 ticks và max200000cycles đủ cho lượt chạy thực tế. Đây là giới hạn environment/test budget, không phải yêu cầu ISA rằng WFI phải chờ đúng một số cycle.

## Ý nghĩa WFI11/11

Union đã hit tất cả11 bin cg_wfi của model hiện tại, gồm các bài gating/TSR ở lượt trước và các bài mới. Đây là closure của tập bin quan sát, không phải formal proof mọi WFI scheduling/interrupt timing hoặc mọi configuration. MIE1/SIE1, actual interrupt takes và priority còn là nghĩa vụ khác; các known issue và reference gaps vẫn cần review riêng.

## Bảo toàn, audit và sổ mentor

branch_a_stage7_audit_20261101 hợp nhất35 lượt Assembly PASS vào E1 observed baseline. Kiểm exact2275-bin universe, ELF/native coverage hashes, completion, return codes và zero deviation. Hash E1 cũ, RTL, DUT binary và reference artifacts từ báo cáo trước vẫn khớp; không sửa RTL, sampler hay Python tests cũ.

Sổ reports/mentor_issues vẫn19 mục, không có issue runtime mới trong4 bài này. Các reproducer TOR lock, FP flags, ISA support; reference counter/custom-CSR/PMP gaps; monitor FENCE.I và known issues được giữ nguyên, không đánh dấu đã sửa. MENTOR_BRIEF_VI.md đã cập nhật coverage mới.

Source4 bài đã recompile sau sửa comment mapping, loadable code/data giống ELF đã chạy. Whole-ELF container hash có thể khác do symbol file tạm của compiler. Runner/helpers được syntax-check, CLI --help và các helper đã thực thi; không lặp toàn bộ regression.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/branch_a/run_directed.py --case clint_no_take_gates --case wfi_m_pending --case wfi_s_pending --case wfi_no_event_timer --out experiments/manual_directed/replay_NEW_UNIQUE_NAME
```

Output phải là thư mục mới. Runner chọn profile từ directed_recipes.json, dùng shared resource lock. Mỗi simulator timeout90s, max200000cycles. Không chạy đồng thời DUT jobs trong phiên. remaining_bins_triage.tsv liệt kê761 bin còn thiếu; nhãn REVIEW không phải waiver hoặc kết luận impossible.

## Hướng tiếp theo

Các bin còn lại tập trung nhiều ở actual interrupt delivery/priority, debug, custom FENCE.T, reference counter/custom CSR, model ignored crosses và memory-map applicability. Nên review source/evidence cùng mentor trước khi viết tiếp các bài đụng những blocker này. Giữ gate đúng và testcase có oracle rõ ràng; không đổi expected hoặc denominator để kéo tỷ lệ lên70%.
