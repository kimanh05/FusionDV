# Nhánh A — lượt directed bổ sung ngày 01/11/2026

Đã viết và chạy sáu bài Assembly bổ sung PASS trên Spike và CVA6, zero monitor deviation, ordered trace MATCH_SCOPED đến tohost. Thêm **48 bin mới** so với mốc 1249; observed union hiện tại **1297/2275 = 57,01%**. Còn 978 bin chưa hit trong union; còn 68 bin để đạt mốc 60% (1365/2275). Không đổi mẫu số, không sửa RTL/sampler/E0/E1 và không cộng kết quả của bài FAIL.

## Bài đã kiểm chứng

| Bài | Nội dung | Commits RTL/Spike |
|---|---|---:|
| fp_flags_fma | 41 self-check: aliases, FS enabled states, sNaN, DZ/OF/UF, fused-vs-separate result | 327/327 |
| fence_masks_smc | 6 mask FENCE; code trước/sau patch với FENCE.I; tự kiểm tra kết quả 1 rồi 2 | 31/31 |
| fp_positive_and_inf | 7 conversion boundaries độc lập + 2 infinity input cases, kiểm fflags | 119/119 |
| sv39_success | SUM1/MXR1 load, U-effective load/store; aligned 2MiB/1GiB superpages | 165/165 |
| sv39_permission_faults | SUM0/MXR0, W1R0/V0 PTE; exact cause13, PC, mtval, đúng một fault, dữ liệu không đổi | 208/208 |
| tvm_satp_sfence | TVM0 S satp R/W + SFENCE allowed; TVM1 từng op illegal; exact cause2/PC/raw tval | 161/161 |

Mỗi bài PASS có Spike rc=0, RTL rc=0, complete-through-tohost=true. Checker so sánh ordered PC/opcode/privilege/GPR/FPR, không bỏ lệnh hay resync để ép MATCH. Trong các bài fault, self-check đọc cause/epc/tval vào GPR nên các giá trị được so sánh trực tiếp. Đây chưa phải full CSR/PTE/memory/trap equivalence hoặc full architectural signoff. Monitor zero deviation cũng không chứng minh không còn lỗi khác.

## Phân bố 48 bin mới

- Sv39: 16 (6 allowed translations, 4 page-fault permissions, 6 TVM).
- FENCE: 8 (I/O/R/W predecessor và successor riêng).
- FP control: 7 (aliases, DZ/OF/UF, FS Clean).
- CSR: 5 (FS=2, illegal-access-related observations).
- Double arithmetic: 5 (sNaN, +/-infinity operands, DZ, OF).
- Single arithmetic: 2 (sNaN, UF).
- FMA S/D: 2 (mỗi precision một discriminator).
- Conversion S/D: 3 (FCVT.W.D max, FCVT.WU.D max, FCVT.S.L min).

new_bins.tsv liệt kê exact ID. Các con số là union không cộng trùng. Tổng tăng so với E1 gốc 1240 là 57 bin; so với lần báo cáo ngay trước 1249 là 48 bin. Coverage E2/E3 giữ nguyên phép đo riêng; không phải Agent gain.

## Phát hiện cần review: FP conversion minimum

Bài fp_exact_boundaries có 11 trường hợp dự kiến nhưng RTL dừng ở trường hợp 1; không được coi các trường hợp sau đã chạy trên RTL.

- Instruction: FCVT.W.D với source double -2147483648.0 (0xc1e0000000000000), rounding RTZ.
- Numeric result: cả hai trả 0xffffffff80000000.
- Đọc fflags tại PC 0x80000028: RTL = 0x10 (NV), Spike = 0.
- Spike hoàn tất PASS, RTL self-check FAIL. Return codes trong comparison.json là [0,1] theo thứ tự Spike,RTL.
- Giá trị đầu vào là số nguyên 32-bit signed hợp lệ và biểu diễn chính xác, nên expected flags=0. Đây là mismatch có bằng chứng, cần phân loại RTL/config/reference; chưa tự gán là lỗi RTL đã xác nhận hay thêm vào danh sách known issue của mentor.
- Giữ nguyên failed ELF/log/trace/coverage trong fp_exact_boundaries_20261101; toàn bộ coverage lượt đó bị loại khỏi union.
- Đã kiểm tra audit_coverage.py từ chối lượt FAIL và không ghi merged union. Không đổi expected NV thành 0x10 để ép bài PASS.

Bảy conversion cases độc lập được tách thành fp_positive_and_inf, vẫn kiểm result và flags=0, đã PASS đầy đủ. Những negative FP-to-int minimum chưa chạy hết được giữ là chưa xác minh, không suy diễn đều có cùng lỗi.

## Giới hạn FENCE.I coverage

Self-modifying code đã thấy code mới sau FENCE.I và khớp trace Spike, nhưng native cp_fencei_visibility chưa hit hai bin old/new trong lượt này. Chỉ tính 8 mask bin thực sự hit. Không yêu cầu thấy code cũ trước fence vì ISA cho phép quan sát cũ hoặc mới trước đồng bộ. Không tuyên bố full RVWMO ordering từ một core, một observer. Đây là điểm cần audit monitor visibility, không sửa bin hay giả lập HIT.

## Bin còn lại và bước tiếp theo

remaining_bins_triage.tsv liệt kê đầy đủ 978 bin còn thiếu với disposition. Nhãn REVIEW không phải waiver hoặc kết luận unreachable. Known issues gốc vẫn theo known_issues.json, chỉ loại các behavior đã biết khỏi mục tiêu functional signoff, không loại toàn bộ mọi bin cùng COV ID.

Các mục đáng xem tiếp:

1. U-mode instruction fetch trên U/X page; aligned-vs-misaligned superpage faults (loại noncanonical known issue). Cần directed trap/result checker rõ ràng.
2. PMP permission/lock/NA4 trên đúng 8 entry của cấu hình PULP; trước hết cấu hình Spike PMP cho tương ứng. Không cố cover pmpaddr8..15 theo tài liệu 16-entry khi build thực chỉ có 8.
3. AMO/SC write-permission-denied có thể tách khỏi các known issue LR, nhưng cần cùng cấu hình PMP/MMU và xác nhận fault/data unchanged.
4. FP flags mismatch cần review trước khi tiếp tục closure minimum-conversion.

Không tiếp tục chạy ngẫu nhiên để đuổi các bin model hiện không lấy mẫu: unsigned-overflow cross, LUI/AUIPC source operands, nhiều compressed illegal cross, boundary cross của raw moves và S/D conversion. Một số integer maxima không biểu diễn được trong source float với NV=0. Các bin này vẫn giữ trong mẫu số 2275; triage ghi căn cứ source và cần review tool/model, không tự chỉnh coverage.

## Tái chạy

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/branch_a/run_directed.py --case fp_flags_fma --case sv39_success --out experiments/manual_directed/replay_NEW_UNIQUE_NAME
```

Thêm --case cho mỗi bài trong directed_recipes.json. --case fp_exact_boundaries chỉ dành tái hiện mismatch; runner giữ evidence và trả nonzero, không tự promote. Mỗi output phải là thư mục mới. Có lock giữa các runner Nhánh A; cần tránh các runner ngoài Nhánh A chạy DUT đồng thời. Mỗi simulator timeout90s và max200000 cycles; đây là directed runs, không phải regression rộng.

Wrapper mới đã syntax-check và kiểm --help; sáu bài thành phần đã compile và chạy thực tế qua replay helper. Chưa chạy lại cả sáu lần thứ hai qua wrapper. Đã recompile toàn bộ bảy source (gồm reproducer) và so sánh loadable code/data với ELF đã chạy; tất cả giống byte-for-byte. ELF container hash có thể khác bởi symbol tên file tạm của compiler; không tuyên bố byte-identical whole ELF regeneration.

## Evidence và bảo toàn

branch_a_followup_audit_20261101 kiểm lại hash các coverage/source report đầu vào E1, ELF của chín lượt PASS (ba lượt cũ + sáu lượt mới), exact universe2275, completion, return codes, monitor deviations. Tất cả file cumulative E1 cũ vẫn nguyên hash. logical union và report nằm riêng; accepted promotion NOT_PERFORMED. Source RTL và binary/reference hashes được ghi trong manifest để truy vết, không thay thế chứng minh build-source binding.
