# Nhánh A — thêm 125 bin, vượt mốc observed coverage 60% (01/11/2026)

Observed union tăng từ **1297/2275 (57,01%)** lên **1422/2275 (62,51%)**. Thêm đúng **125 bin mới**, không cộng trùng; còn 853 bin chưa hit. Đã vượt mốc observed 60% (1365 bin) thêm 57 bin. Mốc ít nhất 70% là 1593 bin, còn 171 bin mới.

Đây là coverage quan sát có dual self-check + MATCH_SCOPED ở các bài Assembly mới, chưa phải full architectural signoff. E1 cũ vẫn 1240/2275 trong thư mục nguyên bản; logical union mới nằm riêng. Không đổi denominator, không sửa RTL/sampler/Python tests cũ và không cộng coverage các lượt FAIL/timeout. E2/E3 không thay đổi và không phải nguồn của 125 bin này.

## 12 bài PASS mới

| Bài | Nội dung | Commits RTL/Spike | Bin mới theo union |
|---|---|---:|---:|
| sv39_superpage_faults | L1/L2 misaligned superpage, exact page fault | 130/130 | 3 |
| sv39_user_fetch | U-mode fetch U/X page + exact illegal sentinel về M | 85/85 | 1 |
| zicond_corners | CZERO.EQZ/NEZ với condition zero/nonzero | 45/45 | 5 |
| pmp_lock_napot_only | NAPOT32, locked cfg/address write ignored, M store denied | 73/73 | 6 |
| tsr_tw_gating | SRET TSR1, S WFI TW1 và U WFI illegal | 121/121 | 4 |
| sret_s_delegated_trap | SRET-to-S, SPIE/SPP, delegated S->S trap, Direct stvec | 69/69 | 5 |
| fp_class_fs_off | FCLASS +/-Inf/sNaN, FP/CSR khi FS Off illegal | 113/113 | 7 |
| amo_write_denied | AMOADD W/D đủ aq/rl trên page R-only, exact cause15/data unchanged | 368/368 | 2 |
| zcb_without_zext_h | 11 Zcb load/store/extension/logic/multiply opcodes độc lập | 88/88 | 12 |
| pmp_permission_faults | S/U load deny, store/AMO deny, S/U no-match deny | 266/266 | 7 |
| pmp_fetch_denied | S fetch bị lowest-index PMP entry deny, exact cause1/PC/VA | 75/75 | 2 |
| hpm9_31_warl_noop | HPM9..31 read0/write-ignore, counter và event CSR | 400/400 | 71 |
| **Tổng** | **12 bài, 1833 ordered commits mỗi phía** | | **125** |

Tất cả có Spike rc=0, RTL rc=0, completion đến successful tohost, trace MATCH_SCOPED và monitor deviation count=0. So sánh ordered PC/opcode/privilege/GPR/FPR, không resync, không loại mismatch để ép PASS. Các bài fault tự kiểm cause/epc/tval, đúng số trap và memory readback theo từng trường hợp; chúng không thay thế full CSR/PTE/memory/trap equivalence toàn chương trình.

## Ý nghĩa của 71 bin HPM

71 bin này kiểm tra **các CSR HPM9..31 được specification quy định WARL no-op**: đọc 0, ghi all-ones hoặc 0 không tạo storage, đọc lại vẫn 0. Test kiểm cả mhpmcounterN và mhpmeventN. Đã preflight Spike trước khi chạy RTL; cả hai sau đó khớp 400 commits.

Phân bố: 23 index bins + 2 access bins + 46 index×read-zero/write-ignore cross bins. Đây không phải 71 hardware performance event được đo, không chứng minh HPM3..8/event selectors hoặc performance counter accuracy. Tăng coverage này phản ánh CSR no-op contract đã được kiểm chứng, không phải toàn bộ performance subsystem đã đóng.

## Cấu hình tham chiếu được pin riêng

Default helper cũ dùng Spike rv64gc với PMP Regions 0. Các bài mới cần capability cụ thể có profile riêng, không sửa cấu hình E0/E1 cũ:

- configs/branch_a/spike_extra_isa.json: RV64GC + Zba/Zbb/Zbc/Zbs/Zicond/Zcb. Đã probe parser và chạy đúng ELF; chỉ các opcode có bài PASS mới được ghi nhận.
- configs/branch_a/spike_pmp8.json: pmpregions_max=8, pmpregions_writable=8, pmp_granularity=8. Spike log xác nhận Regions8/Granularity8. Các bài PMP kiểm hành vi cụ thể của entries0/7; không suy ra entries8..15 đã có hoặc đã kiểm chứng.
- replay_trace_profile.py giữ nguyên completion/selfcheck/ordered-compare gate của helper cũ; chỉ bổ sung explicit Spike ISA/params và lưu snapshot profile. Không mask hay chuẩn hóa khác biệt CSR để tạo MATCH.

Native coverage vẫn từ cùng DUT binary và cùng exact 2275-bin universe. Hash DUT và helper gốc khớp báo cáo trước; file RTL không được sửa. Source config declaration không thay thế bằng chứng opcode thực sự chạy được: runtime đã phát hiện hai opcode không phù hợp như dưới đây.

## Bốn lượt bị loại khỏi union

| Lượt | Bằng chứng | Xử lý |
|---|---|---|
| extra_isa_corners | ZEXT.H 0x0802c3bb tại PC0x80000028 bị RTL Illegal Instruction; Spike nhận. RTL sau đó đi vào boot/default trap path và timeout | Giữ source/ELF/log/trace; không tính coverage. Các suite mới có fail-fast trap handler |
| zcb_corners | C.ZEXT.H 0x9d69 được Spike thực thi nhưng RTL trap Illegal; harness FAIL | Giữ nguyên; tách 11 opcode khác thành bài độc lập, kiểm đầy đủ và PASS |
| pmp_napot_lock | PMPADDR7 ở OFF: RTL đọc bit0 đã clear, Spike giữ bit0. RTL selfcheck PASS, Spike FAIL | Reference/WARL difference, không gọi là RTL bug; giữ nguyên bài thất bại |
| pmp_na4_warl | Sau write0x17: RTL giữ cấu hình0x1f theo project, Spike đọc0x17 dù profile ghi granularity8 | Profile/model WARL còn khác, không cộng bất kỳ bin NA4 nào từ lượt này |

pmp_lock_napot_only là bài độc lập kiểm NAPOT và lock, không đọc PMPADDR khi OFF. Nó vẫn kiểm exact NAPOT address, cfg/address write ignored sau lock, cause7/PC/VA và dữ liệu không đổi khi M store bị deny. Không đổi expected OFF/NA4 để ép hai mô hình khớp; không tuyên bố full PMP WARL equivalence.

ZEXT.H/C.ZEXT.H cần review DUT revision/decoder/config, chưa tự gắn thành known RTL issue đã được mentor xác nhận. Mismatch FCVT.W.D(-2^31) ở lượt trước vẫn được giữ riêng và không tính vào union. Known issues ban đầu vẫn giữ nguyên; các subscenario thuộc COV-042/COV-060 được test ở đây không sử dụng MPRV-clear-to-lower hoặc LR-on-readonly đã biết lỗi. Không tuyên bố known issues đã được sửa.

## Evidence và tái chạy

- branch_a_more_audit_20261101: union của 21 lượt PASS (9 cũ +12 mới), strict 2275 IDs, ELF hash, coverage hash, completion và zero deviation. Không bao gồm 4 lượt mới bị loại hoặc FP mismatch cũ.
- new_bins.tsv: exact125 IDs và testcase provenance. per_group.tsv: trước/sau từng nhóm.
- remaining_bins_triage.tsv: đầy đủ853 bin còn thiếu; nhãn REVIEW không phải waiver hoặc tuyên bố bất khả thi.
- source_elf_checks.json: recompile16 source mới (12 PASS +4 fail/timeout) và so sánh loadable code/data với ELF đã chạy. Các sửa comment mapping không thay instruction; ELF container có thể khác symbol file tạm của compiler.

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
python3 tools/branch_a/run_directed.py --case hpm9_31_warl_noop --case zicond_corners --case pmp_lock_napot_only --out experiments/manual_directed/replay_NEW_UNIQUE_NAME
```

Runner chọn march và Spike profile từ directed_recipes.json, lưu raw logs/trace/coverage và không promote E1. Output phải mới; có resource lock giữa các runner Nhánh A. Các case quarantine chỉ dành tái hiện mismatch và runner trả nonzero; không tự đánh PASS. Timeout mỗi simulator90s, max200000cycles. Không chạy regression rộng.

Wrapper cập nhật đã syntax-check và kiểm --help; helper có profile đã được thực thi ở các lượt trên. Chưa chạy lại toàn bộ12 bài lần thứ hai qua wrapper mới. Không có lý do lặp lại toàn bộ regression sau khi các bài thành phần và audit đã PASS.

## Hướng tiếp theo sau mốc 60%

Ưu tiên review reference PMP WARL và hai opcode bị Illegal; kiểm HPM3..8/counter gating bằng profile phù hợp trước khi chọn thêm targets. SC cần thiết kế reservation hợp lệ và permission checker riêng, chưa có bài SC mới trong lượt này; không dùng LR trên R-only để né known issue. IRQ/debug/FENCE.T và memory-map integration cần capability/reference tương ứng. Không đổi denominator hoặc tính scenario-hit của behavior sai để tiến tới70%.

Kiểm tra cuối: 10 hash RTL/binary từ manifest báo cáo trước vẫn khớp. Audit thử cả 4 lượt mới bị loại và FP mismatch cũ: cả5 đều bị từ chối, không tạo merged union (quarantine_gate_checks.json).
