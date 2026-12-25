# Coverage E0 scoped — 04/11/2026

## Kết quả thực thi

E0 frozen giữ nguyên SHA256 `0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836`: 856/2275 raw; 856/2269 native applicable. Candidate 3 BootROM lịch sử vẫn chỉ là candidate. Không merge universe cũ 2275 vào universe scoped 2219.

**Replay đủ 240/240 đầu vào E0, 240 DUT completion; 201/201 architectural signature khớp Spike.** 39 đầu vào observational không được tự nâng thành ISA-validated. Binary scoped và RTL objects được pin trước/sau; harness SRAM được build riêng từ cùng archive, không rebuild RTL. `harness_native_equivalence_pilot.json` kiểm pilot LR/SC với native scoped.

Đối chiếu tên bin giữa hai universe (không merge): bỏ56 bin, trong đó9 bin từng HIT ở frozen E0; thêm0 bin. Một bin còn tồn tại nhưng fresh MISS là `cg_memory_map.cp_special_region_scenario.Debug_mode_debug_region_access_allowed`, phù hợp lượt replay dùng `+debug_disable=1`; vẫn giữ bin enabled, không waiver. Đây là chênh lệch cả scope và điều kiện chạy, không gọi coverage count tương đương frozen E0.

| Union | Coverage |
|---|---|
| E0 replay scoped observed | 846/2219 raw (38.13%), 846/2213 native applicable (38.23%) |
| E0 scoped validated (signature, không có deviation) | 661/2219 raw (29.79%), 661/2213 native applicable (29.87%) |
| Existing directed observed | 1091/2219 raw (49.17%), 1091/2213 native applicable (49.30%) |
| Cumulative post-E0 observed | 1554/2219 raw (70.03%), 1554/2213 native applicable (70.22%) |
| Cumulative scoped validated | 1189/2219 raw (53.58%), 1189/2213 native applicable (53.73%) |

Attempted post-E0 có ELF: 136. Validation counts toàn bộ run: `{"UNKNOWN": 39, "SIGNATURE_MATCH": 201, "MATCH_SCOPED": 104, "MISMATCH_OR_RUN_FAILURE": 29, "SIGNATURE_FAIL": 2, "INCOMPLETE_VALIDATION": 1}`. DUT completion, signature match và ordered-trace match được lưu riêng. MATCH_SCOPED chỉ kiểm PC/opcode/privilege/GPR/FPR đến retired successful tohost, chưa phải full CSR/PTE/memory/trap equivalence. Signature lấy trực tiếp SRAM và có kiểm chiều dài/retired signature stores/tohost, không suy từ coverage HIT. Failed DUT/native partial không được merge vào observed; completed nhưng mismatch chỉ vào observed, không vào validated. Mỗi union deduplicate bằng ELF SHA256.

Tổng 377 unit được thử, gồm một compile failure; 365 DUT completion. Post-E0 gồm92 manual distinct ELFs,38 archived E1/round1 distinct ELFs,3 tests mới,3 arch-retry ELF chạy được và1 arch retry build failure. `E1_directed_inventory_audit.json` lưu toàn bộ inventory/disposition; không chỉ chọn các historical PASS. Source/ELF cũ không bị sửa. Những attempt đã drain khi đổi harness nhưng chưa có checkpoint được giữ riêng trong `superseded_attempts.json`; không tự giả nhận return code.

## Tests mới và gain

Ba test mới trong `tests/manual_directed/post_e0_scope_20261104/`, thuộc POST_E0, không thêm vào frozen E0:

- `NEW_pmpcfg2_zero_readback`: MISMATCH_OR_RUN_FAILURE; native gain so với union trước test mới **+1**: `cg_pmp.cp_cfg_register.pmpcfg2_entries8_15`

- `NEW_compressed_legal_corners`: MATCH_SCOPED; native gain so với union trước test mới **+0**: 

- `NEW_pmpcfg2_reset_read`: MATCH_SCOPED; native gain so với union trước test mới **+1**: `cg_pmp.cp_cfg_register.pmpcfg2_entries8_15`

`new_test_coverage_delta.json` chứa từng exact-bin và gate. Gain không đến từ giảm mẫu số. Test compressed trùng coverage từ architectural suite nên delta0. Full pmpcfg2 write/read test giữ nguyên mismatch Spike (sau write -1, RTL đọc0 trong khi Spike đọc các byte PMP legalized khác0). Test reset-read riêng chỉ kiểm reset read0 và MATCH_SCOPED; không dùng kết quả này để tuyên bố write/read đã đúng. Cumulative union của test mới chỉ tăng1 raw bin và1 validated bin, không cộng trùng gain của hai test cùng chạm bin pmpcfg2.

## Scope và ignore policy

6 native ignore giữ raw counts/metadata: `issue_2` (single issue=1), atomic region-denied (thiếu data PMA), instruction-address-misaligned (IALIGN=16), và hai checker-failure bins. Hai checker-failure bins vẫn là diagnostic/bug evidence, không waiver bug. `retire_2` không bị loại.

15 atomic cross candidates (12 aq/rl non-RAM + 3 atomic×BootROM) có exact IDs, source hash, source lines và reason trong `exact_bin_policy.tsv/json`. Không áp vào main accounting; standalone BootROM capability vẫn enabled. Candidate-only accounting trong `live_audit.json`. Đặc biệt `pmpcfg2_entries8_15` **không ignore**: RTL decode CSR hợp lệ dù entries8..15 hardwired0; test mới kiểm read/write-zero trên RTL và Spike profile 8 PMP.

Review toàn bộ 88 COVERIGN warnings: 23 explicit ignore clauses ánh xạ thành 287 exact candidates, 1 bin đã HIT cần review. `coverign_exact_candidates.tsv` là review-only, không blanket waiver hay khẳng định mọi bin unreachable. C.NOP/HINT classifier hiện gọi mọi rd=x0/ADDI-immediate là C_NOP nên có thể có nonzero immediate; `c_nop_x_non_corner_legal` là xung đột model-intent cần giữ bằng chứng.

## Mentor/source review

Đường dẫn được yêu cầu dưới CVA6 không tồn tại. Tìm thấy đúng `known_issues.tsv` và report tại FusionDV `reports/mentor_coverage_20261102/`. Đã review 19 mục và lưu các đoạn source có số dòng + SHA trong `mentor_issue_source_review.json/tsv`.

- MRET/MPRV: clear nằm trong RVH guard; RVH=0 hỗ trợ nghi vấn mentor, không waive.
- LR cause/PMP: decoder route LR vào STORE; MMU dùng write permission/store causes. Giữ target đúng ISA và bug OPEN.
- ECALL tval: fresh replay vẫn có DEV_074; instruction bits ở illegal instruction không tự đủ để gọi bug.
- DCSR.prv: write path thiếu legalization prv2; Debug monitor ngoài scope hiện hành, không giả tái hiện debug bugs. Debug region và stvec256B cần contract nền tảng, không tự kết luận generic ISA bug.
- Noncanonical data: đối chiếu fetch check và data MMU; cần reproducer riêng để chốt.
- Locked TOR lower bound: source guard dùng current.addr_mode thay vì next.addr_mode; prior trace mismatch được giữ, không sửa RTL.
- FCVT signed minimum: nguồn đánh overflow theo exponent trước rounding rồi NV; prior mismatch giữ riêng.
- ZEXT.H: fresh arch ELF có opcode0x080f4fbb (Op32). Source có ZEXTH trong nhánh Op nhưng bảng RV64 Op32 thiếu tổ hợp đó; C.ZEXT.H cũng expand sang Op32. Đây là candidate decode gap cụ thể để review, không gọi toàn extension unreachable và chưa sửa RTL.
- PMP WARL/HPM/custom CSR: phân loại reference capability/config gaps; không làm yếu oracle.
- FENCE.I: functional trace có thể PASS nhưng native MISS; không cộng HIT nhân tạo.

Chưa tìm thấy một file nguyên bản riêng chứa đầy đủ lời mentor; register là các tóm tắt đã lưu. Khoảng trống này được ghi trong `mentor_source_gap.json`, không bịa trích dẫn.

## Rerun bốn arch failures lịch sử

- `rv64i_m-zext.h_64-01`: historical=VALIDATION_FAILED; fresh=SIGNATURE_FAIL; DUT completion=False.

- `rv64i_m-cebreak-01`: historical=INFRA_ERROR; fresh=UNKNOWN; DUT completion=False.

- `rv64i_m-fcvt.l.d_b28-01`: historical=VALIDATION_FAILED; fresh=SIGNATURE_FAIL; DUT completion=True.

- `rv64i_m-jalr-01`: historical=BUILD_ERROR; fresh=BUILD_ERROR; DUT completion=False.

Các retry này là POST_E0_ARCH_RETRY; không thay inventory frozen. Compile failure và reference timeout giữ log riêng.

## Missing bins và next testlist

`missing_bins.tsv` chứa **mọi** raw MISS theo exact ID/group, priority, source và next action. `group_coverage.tsv` chứa raw/native applicable theo từng group; candidate scope không tự giảm denominator. Classification có chữ pending/review không phải bằng chứng feasibility.

1. PMP: pmpcfg2 read/write-zero mới; tiếp theo isolate LR R-only, load-vs-store fault cause và locked-TOR lower bound; kiểm CSR/cause/tval, giữ failure ngoài validated.
2. FENCE.I visibility: debug sampler/history bằng retired patch bytes; functional PASS/native MISS phải giữ tách biệt.
3. Atomic region capability: test trap BootROM và MMIO chỉ với platform contract rõ; không access thiết bị ngẫu nhiên để ép HIT. Aq/rl non-RAM là scope candidates, không test để đánh tráo waiver.
4. Trap vector/interrupt: cần harness inject IRQ và check cause/vector/return, không chỉ ELF tự tạo pending. Kiểm priority/delegation trước khi chọn exact missing bins.
5. HPM/custom CSR: pin capability-matched reference hoặc oracle riêng có review; đừng sửa expected để ép Spike MATCH.
6. Compressed: tách C.NOP hints khỏi true NOP và legal C.EBREAK trong debug-disabled environment; review exact encoding trước khi loại cross có HIT.
7. FP boundaries: isolate signed-min conversion và các remaining reachable rounding/boundary crosses; numeric result và fflags đều bắt buộc kiểm.

PMP fault-combination/selected-fault bins cần review `tb_fault_setup_pc` và competing-fault setup hooks trước; ELF phát một fault đơn lẻ không đủ chứng minh ưu tiên hai fault. Không xếp nhóm này thành chỉ cần thêm vài opcode để HIT.

## Reproduce và files

```bash
python3 ~/fusiondv-cva6-integration-v110/tools/scope_continue_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/scope_followup_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/scope_extend_directed_20261104.py
python3 ~/fusiondv-cva6-integration-v110/tools/scope_finalize_20261104.py
```

Main runner resumable theo hashed per-run checkpoint; chạy lại không ghi đè evidence. Full exact commands/return codes/ELF hash nằm trong `runs/*/checkpoint.json`, compile commands và harness build log. Chạy retry bốn arch failures qua `scope_followup_20261104.py` sau khi main summary tồn tại. Tối đa 2 simulator đồng thời, test mới/retry tuần tự.

Files thêm: bảy helper scripts `tools/scope_*_20261104.py`, ba `.S`, link script và ELF/compile metadata của tests mới; reports/runs mới. `files_modified.json` và `added_files.patch` liệt kê chính xác. Không sửa RTL core, coverage SV, parser đã pin, binary scoped/native cũ hoặc frozen E0. Phiên trước parser patch vẫn trong report lịch sử; unit tests6/6 PASS lần này.

Protected hash checks trước/sau: **True**. 32 run cần review mismatch/timeout: `run_status.tsv`. Không khẳng định full architectural signoff.
