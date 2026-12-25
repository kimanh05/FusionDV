# Nhánh A — thêm19 bin và sổ vấn đề cho mentor (01/11/2026)

Observed union tăng từ **1476/2275 (64,88%)** lên **1495/2275 (65,71%)**, thêm đúng19 bin. Còn780 bin chưa hit; cần thêm98 bin để đạt ít nhất70% (1593/2275). Mẫu số2275 giữ nguyên.

Đã viết và chạy7 chương trình mới:5 bài PASS dual self-check + MATCH_SCOPED;2 bài RTL PASS nhưng Spike chưa hỗ trợ custom CSR nên bị loại khỏi union. Logical union mới nằm riêng; E1 nguyên bản1240/2275, Python tests và RTL/sampler được giữ nguyên. Toàn bộ1495 vẫn gồm E1 cũ chưa trace-validate đầy đủ; đây chưa phải accepted coverage/full architectural signoff. Không lấy E2/E3 observed gains để cộng vào đây.

## Năm bài PASS

| Bài | Kiểm tra | Commits RTL/Spike | Bin mới |
|---|---|---:|---:|
| amo_misaligned | AMOADD.W/D ở RAM+1, cause6/PC/VA đúng, hai word dữ liệu không đổi |93/93|1|
| sc_misaligned | SC.W/D ở RAM+1, cause6/PC/VA đúng, dữ liệu không đổi |93/93|1|
| sc_page_write_denied | LR trên page R/W, đổi page R-only + SFENCE, SC.W/D fault15; exact PC/VA/data preservation |168/168|1|
| fence_sd_patch | Patch8 byte gồm instruction+return, FENCE.I, thực thi code mới đúng |33/33|0|
| delegated_pending_no_take | SSIP/STIP/SEIP software pending, SIP/mie readback, source-disabled và delegated-in-M không take |462/462|16|
|**Tổng**|**5 bài,849 ordered commits mỗi phía**||**19**|

Tất cả PASS: Spike rc0, RTL rc0, successful tohost, complete-through-tohost và monitor deviation count0. Ordered comparison kiểm PC/opcode/privilege/GPR/FPR, không resync hoặc mask khác biệt. Trap self-check đọc cause/epc/tval vào GPR; không suy ra full CSR/PTE/memory/trap equivalence toàn chương trình.

SC page test không thực hiện LR trên mapping R-only; LR chỉ chạy khi mapping còn R/W. Các bài lệch địa chỉ là AMO/SC store-class, không tuyên bố khắc phục known issue LR cause4/5/13. Những kết quả này xác nhận các tình huống cụ thể trên hai implementation hiện có, không chứng minh toàn bộ reservation behavior.

Bài interrupt không nhận bất kỳ interrupt nào: sources thuộc S được delegate, CPU ở M và global/source-enable bị chặn theo từng phase. Self-check đọc đúng pending qua SIP, kiểm mie và việc xóa source. Không so sánh live timer, không inject MEIP/MSIP/MTIP, không tuyên bố interrupt dispatch/priority hoặc xtval đúng khi interrupt thực sự được take.16 bin gồm11 IRQ gating/visibility observations và5 CSR dependent-field observations.

## Hai bài bị chặn bởi reference capability

- cache_control_csrs: RTL PASS32 commits, kiểm I/D cache CSR reset1, write0/read0 và all-ones legalize1. Spike Illegal Instruction khi đọc0x7c0; rc[Spike,RTL]=[1,0]. Toàn bộ coverage lượt này bị loại.
- ftran_patterns: RTL PASS70 commits, kiểm zero,0x7f, walking-one bảy bit và mask high bits của CSR0x800. Spike Illegal Instruction khi truy cập FTRAN; rc=[1,0]. Toàn bộ coverage lượt này bị loại.

Đây là khoảng trống mô hình/cấu hình tham chiếu, không phải bằng chứng core lỗi. Không thay expected result, bỏ CSR read hoặc tạo override trả giá trị đúng để ép PASS. Hai lượt được audit thử và bị từ chối, không tạo merged union.

## FENCE.I: test đúng nhưng coverage monitor cần review

Cả SW patch cũ và SD patch mới đều PASS trên RTL/Spike và thực thi instruction bytes mới sau FENCE.I. Independent retired-trace audit trong reports/mentor_issues/smc_trace_audit.json tìm được:

- SW variant: PC0x80000080 retire opcode0x00200593 khớp bytes đã store, sau khi fence epoch tăng.
- SD variant: PC0x80000088 opcode0x00200593 và PC0x8000008c opcode0x00008067 đều khớp patch8 byte sau fence.
- Native cp_fencei_visibility.new_instruction_observed_after_fence vẫn0 ở cả hai lượt.

Đây là candidate về sampling/coverage instrumentation, không phải bằng chứng FENCE.I trên core chạy sai. Không tự ghi HIT từ oracle bên ngoài, không sửa sampler, không cộng bin bị MISS. Không ép quan sát code cũ trước fence vì ISA cho phép old/new trước đồng bộ. Bài SD có giá trị chẩn đoán dù không tăng coverage.

## Sổ vấn đề tập trung để gửi mentor

Đã tạo reports/mentor_issues/register.json và ISSUES_VI.md, cùng MENTOR_BRIEF_VI.md ngắn để trao đổi.19 mục được tách rõ:

- 9 known issue do người dùng cung cấp (một mục gộp COV-017/071), không giả nhận đã tái hiện tất cả trong phiên này.
- 3 DUT/ISA candidates: locked TOR lower bound; FCVT.W.D signed-min NV; ZEXT.H/C.ZEXT.H Illegal Instruction. Mỗi mục có raw comparison, return codes, ELF/hash và vị trí source để review. Chưa tự coi là mentor-confirmed.
- 6 reference/config gaps: PMP OFF readback, NA4 WARL, HPM3..8 storage, mcountinhibit/frozen counters, custom cache CSR, FTRAN.
- 1 monitor candidate về FENCE.I visibility.

Register không gộp các loại trên thành19 lỗi RTL. Script update_issue_ledger.py đọc saved evidence, giữ các trường ghi chú/review của mentor nếu đã có và không thay coverage. Đã kiểm rebuild2 lần cho cùng input cho ra cùng register hash và không trùng ID. Không có thông điệp nào được gửi ra ngoài.

## Integrity và tái chạy

branch_a_stage6_audit_20261101 hợp nhất31 lượt PASS (26 cũ+5 mới), exact2275 IDs; kiểm ELF/native coverage/hash, completion, return codes và zero deviation. Hai lượt custom CSR mismatch không được đưa vào union. Tất cả hash E1 cũ và RTL/binary từ manifest báo cáo trước vẫn khớp.

new_bins.tsv ghi19 ID và testcase provenance; remaining_bins_triage.tsv liệt kê780 bin còn thiếu với reason. Nhãn REVIEW không phải waiver, không phải kết luận mọi bin đó bất khả thi.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/branch_a/run_directed.py --case amo_misaligned --case sc_page_write_denied --case delegated_pending_no_take --out experiments/manual_directed/replay_NEW_UNIQUE_NAME
python3 tools/branch_a/update_issue_ledger.py
```

Output replay phải là thư mục mới. Runner có shared lock giữa các bài Nhánh A; helper timeout90s mỗi simulator, max200000cycles. Không chạy regression rộng. Source của7 bài đã recompile và loadable code/data khớp ELF đã chạy sau sửa comment mapping; whole-ELF container có thể khác symbol tên file tạm. Runner/helpers đã syntax-check, --help và các bài đã chạy thực tế; không lặp toàn bộ lượt chỉ để kiểm wrapper.

## Ưu tiên tiếp theo

Gửi mentor hai reproducer RTL có bằng chứng mạnh nhất: locked TOR (FL-054/COV-061) và FP signed-min flags. Xác nhận revision/config của ZEXT.H/C.ZEXT.H. Sau đó bổ sung reference counter/custom-CSR capability và review monitor FENCE.I trước khi tiếp tục đóng các mục đang bị chặn. Các bin interrupt-take/debug/FENCE.T/memory-map cần môi trường/reference phù hợp; không đẩy tỷ lệ bằng cách sửa oracle hoặc miễn trừ tự động.
