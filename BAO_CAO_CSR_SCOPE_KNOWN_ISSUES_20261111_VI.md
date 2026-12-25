# Rà soát CSR scope, Known Issues và pilot live01

Ngày 11/11/2026. Chỉ đọc offline; không thay code production, DUT, Spike, denominator hay checkpoint. Nguồn chính: CLAUDE.md, ledger WT, registry r7/knowledge, FPU_TRIAGE, frozen RTL/sampler, testplan/feature list trong evidence/r6/inputs và live01. Phụ lục liệt kê toàn bộ entries của registry, không đồng nhất VERIFIED tĩnh với reproduced runtime. Các nguồn ngoài workspace được registry trích dẫn chưa được tái xác minh toàn bộ trong lượt này.

## Kết luận scope

Có mâu thuẫn giữa scope thử nghiệm đã giới hạn và inventory coverpoint. `evidence/WT_BUG_LEDGER_VI.md` ghi 17 custom CSR + 69 FENCE.T/custom extension nằm ngoài lượt directed theo yêu cầu, nhưng vẫn trong frozen policy. TP-024/FL-039 và TP-045/FL-080 lại mô tả custom CSR. Do đó tồn tại RTL + bin trong denominator KHÔNG đủ để cấp quyền chạy target. Tạm hoãn custom targets cho đến khi chốt applicability/test scope; không tự loại chúng khỏi1935.

| CSR/nhóm | RTL/config và contract | Quyết định thử nghiệm hiện tại |
|---|---|---|
| fflags/frm/fcsr 0x001–003 | F/D enabled; chuẩn, phải kiểm FP result/flags và known FPU issues | Trong scope chuẩn; chọn operand tránh lỗi đã biết nếu mục tiêu khác |
| sstatus/sie/stvec/sscratch/sepc/scause/stval/sip/satp | S/Sv39; alias/delegation/WARL cần đối chiếu field, không ghi mọi bit tùy ý | Trong scope chuẩn, privilege/setup hợp lệ |
| mstatus/misa/medeleg/mideleg/mie/mtvec/mscratch/mepc/mcause/mtval/mip | RTL chuẩn có khác biệt MPP2, MPRV, misa read-only, tval | Trong scope, dùng contract theo field; mismatch phải triage |
| pmpcfg/pmpaddr | 8 PMP, RV64 cfg0/cfg2, G=1; TOR lock bug | Trong scope; tránh NA4/giả định G=0 và TOR lock mutation trong bài closure khác |
| cycle/instret/HPM/ID CSRs | Counter/ID implementation-specific; có trong chuẩn nhưng giá trị không phải golden Spike generic | Self-check/reference constants riêng, không blanket exact compare |
| 0x7C0/0x7C1 cache | csr_regfile.sv:799–800,1586–1587; TP-024; legacy directed excluded | IGNORE trong batch hiện tại; vẫn giữ denominator |
| 0x7C2 ACC_CONS | decode có điều kiện accelerator; wt_dut_knowledge ghi behavior accelerator-off chưa kiểm | UNKNOWN / không phát stimulus |
| 0x7C3 PAD / 0x7C4 CEIL | csr_regfile.sv:801–802,1588–1589; TP-045; RTL read/write có thật | HOLD_SCOPE: không tự coi TP-045 VtCPU là phê duyệt lại scope WT |
| debug 0x7B* | debug disabled, cg_debug excluded theo mentor | IGNORE |
| H/VS CSR, extension chưa bật, CSR không map | Cấu hình không đảm bảo hỗ trợ; không suy từ địa chỉ hợp lệ | Không positive-test; illegal-access test chỉ khi plan yêu cầu |

Bảng là phạm vi theo họ CSR, không phải allowlist đầy đủ từng địa chỉ. Cần tạo allowlist theo địa chỉ + quyền + config + testplan trước batch sau. Registry metadata vẫn có universe2020; mapping mới phải intersect tập1935, không dùng count cũ làm baseline.

## Pilot live01: kết quả và lỗi runner

Spike log: PC0x80000010, instruction0x7c329073 `csrrw zero, unknown_7c3, t0`, trap illegal rồi nhảy mtvec đến fail. DUT có implementation0x7C3 và vượt qua các readback branches. first_tohost theo oracle [1,3]; log console hiển thị giá trị exit đã decode (DUT0/Spike1), không nhầm với raw store1/3. Đây là khác biệt implementation/reference custom CSR, không bằng chứng DUT sai hay Spike sai theo ISA chuẩn.

DUT393cycles, exit0; Spike exit1. Gate WITHHELD: SPIKE_NOT_COMPLETED + COMMIT_FLOW_MISMATCH. Các GPR/STORE/FFLAGS/TRAP mismatches sau divergence không được tính thành nhiều root bugs. CSR_STATE chỉ PARTIAL trong run này.

101 raw scoped hit IDs; +7 unique raw IDs ngoài R7, +0 validated; run-gate hits0, plan-admitted0. Union raw thử nghiệm1671/1935, KHÔNG promotion, KHÔNG PASS-qualified coverage. Bảy IDs nằm trong summary credit_delta[0]. Runtime3.386s, child maxRSS272660KiB. Baseline vẫn1664/1539.

Runner trả0 vì main ghi summary rồi kết thúc bình thường, không chuyển gate WITHHELD thành nonzero. Vì vậy exit0 có thể che giấu failure với automation chỉ nhìn process status, dù summary/sidecar đã giữ failure. Đây là thiếu sót của pilot đã chuẩn bị. Chưa có artifact shell exitcode riêng; kết luận process0 dựa trên user và code path, không lấy dut_returncode làm pilot exitcode.

Acceptance hiện nhận ba boolean review và có thể admit toàn bộ hits khi tất cả true: chưa có schema evidence, bin-specific sampling window, phạm vi approval hay chữ ký/hash adjudication. Không dùng API này để tự waive mismatch. DUT success chỉ chứng minh đường selfcheck hiện có; chưa chứng minh zero-extension với input high32 khác0, ceil trigger/running-max, hoặc toàn bộ101 incidental bins.

## Ưu tiên mới và thay đổi cần duyệt

1. Tạm hoãn20 targets CSR trong priority30 và toàn nhóm fence.t68; không đưa custom0/cache CSR vào generator khi scope chưa chốt. Không sửa danh sách cũ; dùng disposition TSV của lượt review này.
2. 10 memory boundary targets còn lại vẫn cần platform/PMP preflight; UART/CC/clock/reset/peripheral của sampler khác DUT. Không ghi MMIO chỉ để tăng bin, không giả expected fault tương đương device functional PASS.
3. Ưu tiên bài chuẩn có exact target, native sampling và setup chứng minh được; chọn lại từ271 sau preflight. Chưa có cơ sở gọi một bin UNKNOWN là “đóng bình thường” chỉ vì không match KI.
4. Tách testcase status khỏi process completion: nonzero khi fail/withheld/incomplete, structured reason và partial evidence luôn lưu. Test timeout, DUT fail, Spike illegal, unknown CSR, outside-scope target và negative selfcheck.
5. Generator phải kiểm allowlist CSR+mode+config+plan trước compile; outside-scope hard reject. Approved custom self-check nếu có phải là profile riêng; Spike unsupported ghi rõ, không đổi validated rule.
6. Admission phải theo từng target và bằng chứng hashed: executed checks, expected/trap contract, sample events/window, mismatch adjudication cụ thể. Không blanket approve raw hits, không bypass bằng boolean.
7. KI-074: cause/privilege có thể hợp lệ theo scoped policy cũ; tval mismatch vẫn riêng. PMP/TOR: lỗi lock mutation khác address matching và G=1 reference mismatch. CSR_STATE là checker label, không tên bug: MPP2, FS dirty, misa, PMP granularity, lock state cần phân loại riêng (`r7/bench/triage_bench.py:99–112`). RTL_CANDIDATE không tự nâng confirmed.
8. FPU: đối chiếu registry cũ với triage mới. SI-DIVSQRT-FLAGS infinite operand đã có adjudication mới, phần exact-subnormal không tự nâng theo. RC-DIVSQRT-UNDERFLOW-NX vẫn BUG_CANDIDATE. Không cập nhật registry trạng thái trong review này.

## Mapping271 holes

`r7/review/csr_scope_20261111/holes_271.tsv` có đủ271 ID, predicate, source, issue IDs và disposition. Match dùng explicit IDs/regex/bin_summary của registry; không phải chứng minh causality. FPU triage root causes chưa có exact per-bin binding đầy đủ: cần operand/flags trace trước mapping nhân quả. Không match KI không có nghĩa không bị KI. Không tuyên bố unreachable mới.

## Toàn bộ registry: trạng thái, trigger, evidence và hệ quả

### SN-001 — DUT built in sampler "scenario" mode (CVA6_COV_SPEC_STRICT undefined): deviation bins hit on the deviation itself, and any non-TVAL deviation voids the whole run in the R7 gate

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_atomic_permission\\.cp_lrsc_permission_scenario\\.LR_R_denied|cg_exception\\.cp_load_exception_scenario\\.LR_.*|cg_pmp\\.cp_pmp_permission_scenario\\.LR_Ronly.*|cg_privilege\\.(cp_mprv_clear|cross_xret_mprv_clear).*|cg_exception\\.cp_tval_contract_scenario\\.(software_EBREAK_PC|ECALL_0|interrupt_0)|cg_sv39\\.cp_sv39_translation_scenario\\.noncanonical_VA_fault", "also": "cg_trap_vector *BASE_plus_4xcause bins when DEV_044 fires (trap_cov.sv:126-133)"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Never put a stimulus that triggers DEV_042/044/060/065/071 (MRET/SRET with MPRV=1 to S/U, vectored IRQ via non-256B-aligned stvec, LR on R-only PMP or LR faults, non-canonical VA under translation) into a run meant to earn credit for other bins: the whole run is voided.

Bằng chứng: r7/build/src-r7/src/cov/cva6_cov_pkg.sv:295-308 (SPEC_STRICT default 0, scenario mode); r7/build/src-r7/src/cov/cva6_cov_pkg.sv:315-328 (dev_e list: DEV_042/044/060/065/071/074x3/082/083/084); r7/build/verilator_args.json:82 ("+define+" with no CVA6_COV_SPEC_STRICT; no SPIKE_TANDEM); fusiondv-cva6-integration-v110/tools/cva6_oracle.py:383 (TVAL_DEVIATIONS = DEV_074_ECALL/EBREAK/IRQ_TVAL only); fusiondv-cva6-integration-v110/tools/cva6_oracle.py:401-402 (any other deviation id -> DEVIATION_REVIEW run blocker); r7/provenance/gen_oracle_classes.py:412-414 (known_deviation group, 15 bins); BAO_CAO_R7_VI.md:97

### KI-042 — COV-042: MRET/SRET do not clear mstatus.MPRV when returning below M (RVH=0)

Registry: KNOWN_RTL_ISSUE / VERIFIED.

Static RTL reading; no fresh DUT run in R7 reproduces it (UNVERIFIED by simulation).

Điều kiện/nhóm: `{"regex": "cg_privilege\\.(cp_mprv_clear|cross_xret_mprv_clear)\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not target cg_privilege MPRV-clear bins: the only way to hit them is the deviation itself (run voided by SN-001); MRET_to_M_x_required_and_observed is additionally unreachable (SN-010). Needs a reviewed waiver, not tests.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:2020-2041 (MRET: mprv clear only at :2040 inside "if (CVA6Cfg.RVH)" at :2035); r7/build/src-r7/core/csr_regfile.sv:2063 (SRET mprv clear also inside RVH branch); r7/build/src-r7/core/include/cv64a6_imafdc_sv39_config_pkg.sv:26 (CVA6ConfigHExtEn = 0); r7/build/src-r7/src/cov/privilege_cov.sv:92-98 (oblig; dev_note DEV_042; sample passes 1 for "cleared" unless SPEC_STRICT); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:7-14; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:2; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:2 (RTL_SUPPORTS_REPORTED_BUG); /mnt/c/Users/kiman/Downloads/cva6-pulp-v1.0.0-coverage-impl.md:97; evidence/r4/hole_inventory.json (DEV_042_MPRV_NOT_CLEARED tags on 6 holes)

### KI-071 — COV-017/COV-071: LR faults report store causes 6/7/15 instead of 4/5/13 (LR decoded as fu=STORE)

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_exception\\.cp_load_exception_scenario\\.LR_|cg_atomic_permission\\.cp_lrsc_permission_scenario\\.LR_R_denied"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not target LR_cause4/5/13 or LR_R_denied: every hit comes with DEV_071 (run voided) and TRAP cause differs from Spike; waiver required.

Bằng chứng: r7/build/src-r7/core/decoder.sv:1263-1265 (OpcodeAmo incl. LR -> instruction_o.fu = STORE); r7/build/src-r7/core/mmu_sv39/mmu.sv:358,394-406,446-483 (lsu_is_store_q selects ACCESS_WRITE and STORE_PAGE_FAULT/ST_ACCESS_FAULT); r7/build/src-r7/core/load_store_unit.sv:595-596 (misaligned with fu==STORE -> ST_ADDR_MISALIGNED); r7/build/src-r7/src/cov/exception_cov.sv:181-199 (LR 6/7/15 mapped to LR_4/5/13 bins + DEV_071); evidence/WT_BUG_LEDGER_VI.md:69 (lr_misaligned DUT cause 6 / Spike 4; lr_pmp_denied 7 / 5; same ELF replay); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:16-25; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:3; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:3; /mnt/c/Users/kiman/Downloads/cva6-pulp-v1.0.0-coverage-impl.md:101

### KI-060 — COV-060: LR on a PMP R=1/W=0 region is checked as a write and faults (cause 7)

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"ids": ["cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Skip LR_Ronly_allow: on this RTL the bin is only hit through the fault path, which carries DEV_060/071 and a Spike TRAP mismatch.

Bằng chứng: r7/build/src-r7/core/decoder.sv:1263-1265; r7/build/src-r7/core/load_store_unit.sv:218 (lsu_is_store_i = st_translation_req); r7/build/src-r7/core/mmu_sv39/mmu.sv:358 (pmp_access_type = lsu_is_store_q ? ACCESS_WRITE : ACCESS_READ); r7/build/src-r7/src/cov/pmp_cov.sv:176-184 (scenario hit on fault + DEV_060); evidence/WT_BUG_LEDGER_VI.md:69 (lr_pmp_readonly: DUT to FAIL handler, Spike LR returns 0xabcdef); BAO_CAO_BAN_GIAO_VI.md:45 (CVA6 trap cause 7 at LR.D, Spike reads; DEV_060/DEV_071; 0 credit); evidence/r5/hole_inventory.tsv:375 (BLOCKED_KNOWN_BUG); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:27-35; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:4; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:4

### KI-074 — COV-074: xtval holds the instruction encoding on ECALL/EBREAK (and, by static reading, on interrupts) instead of 0 / PC

Registry: KNOWN_RTL_ISSUE / VERIFIED.

IRQ part is static reading only (UNVERIFIED by run). cp_tval_payload_class.PC: trap_cov.sv:105-114 classifies tv==pc as PC only if not VA/encoding; with EBREAK tval=encoding this appears unreachable on this RTL - UNVERIFIED inference.

Điều kiện/nhóm: `{"regex": "cg_exception\\.cp_tval_contract_scenario\\.(ECALL_0|software_EBREAK_PC|interrupt_0)|cg_trap_context\\.cp_tval_payload_class\\.PC"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): ECALL/EBREAK/IRQ tests remain usable for cause/epc/privilege bins (TVAL deviations do not void runs), but do not target the ECALL_0/software_EBREAK_PC/interrupt_0 tval bins; cp_tval_payload_class.PC also looks unreachable (see notes).

Bằng chứng: r7/build/src-r7/core/decoder.sv:1506-1508 (ex.tval = instruction bits for every decoder exception when TvalEn); r7/build/src-r7/core/decoder.sv:1524-1541 (ECALL/EBREAK paths do not override tval); r7/build/src-r7/core/csr_regfile.sv:1791-1798,1835-1842 (zeroing only when ariane_pkg::ZERO_TVAL); r7/build/src-r7/core/include/ariane_pkg.sv:119-125 (ZERO_TVAL=1 only under SPIKE_TANDEM); r7/build/src-r7/core/include/cv64a6_imafdc_sv39_config_pkg.sv:68 (TvalEn = 1); r7/build/src-r7/src/cov/exception_cov.sv:133-161 (DEV_074_IRQ/EBREAK/ECALL; bins hit in scenario mode); evidence/WT_BUG_LEDGER_VI.md:33,39,73 (mtval RTL 0x73 vs Spike 0; E-stage credit only for cause/source/target bins); evidence/WT_BUG_LEDGER_VI.md:75 (DEV_074_EBREAK_TVAL still open); fusiondv-cva6-integration-v110/tools/cva6_oracle.py:413-414 (bins with "tval" in name need TRAP_TVAL); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:37-45; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:5; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:5 (REPRODUCED_ECALL_MONITOR_DEVIATION)

### KI-044 — COV-044: vectored trap target is {base[63:8],cause,00}; stvec base is not forced to 256B alignment (mtvec is)

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_trap_vector\\.(cp_target_check\\.PC_equals_BASE_plus_4xcause|cross_mode_target_check\\..*4xcause|cross_vectored_csr_cause\\.stvec_)"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Always program stvec (vectored) with a 256B-aligned base; a misaligned base fires DEV_044 and voids the run.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:2303-2312 (trap_vector_base_o[7:2] = cause); r7/build/src-r7/core/csr_regfile.sv:1163 (stvec write keeps base bits); r7/build/src-r7/core/csr_regfile.sv:1411-1415 (mtvec vectored forced to 256B alignment); r7/build/src-r7/src/cov/trap_cov.sv:126-133 (DEV_044 when handler pc == RTL target != base+4*cause); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:77-85; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:9; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:9 (CONTRACT_REVIEW_NOT_GENERIC_ISA_BUG); /mnt/c/Users/kiman/Downloads/cva6-pulp-v1.0.0-coverage-impl.md:98; evidence/r4/hole_inventory.json (DEV_044_VECTOR_OFFSET_OR tags on 11 holes)

### KI-065 — COV-065: non-canonical Sv39 VA raises ACCESS fault (1/5/7) instead of PAGE fault (12/13/15) on fetch AND load/store

Registry: KNOWN_RTL_ISSUE / VERIFIED.

Mentor text "observed only on fetch" (known_issues_v1.json:91) is contradicted by RTL load_store_unit.sv:163/606 and by the sampler author (coverage-impl.md:106-108); the real deviation is the cause class.

Điều kiện/nhóm: `{"ids": ["cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not target noncanonical_VA_fault and keep non-canonical addresses out of translated multi-bin tests: the hit fires DEV_065 (run voided) and TRAP/TRAP_TVAL differ from Spike.

Bằng chứng: r7/build/src-r7/core/mmu_sv39/mmu.sv:221-226 (fetch: INSTR_ACCESS_FAULT); r7/build/src-r7/core/load_store_unit.sv:163,606-625 (overflow -> LD/ST_ACCESS_FAULT); r7/build/src-r7/src/cov/sv39_cov.sv:326-337 (bin + DEV_065); /mnt/c/Users/kiman/Downloads/cva6-pulp-v1.0.0-coverage-impl.md:100,106-108 (author correction: data path also checks); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:87-95; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:10; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:10

### KI-PMP-TOR — PMP: locked TOR entry i+1 does not lock pmpaddr[i] when entry i is not TOR (guard tests entry i mode)

Registry: KNOWN_RTL_ISSUE / VERIFIED.

Not in the mentor list (candidate found by the project).

Điều kiện/nhóm: `{"groups": ["cg_pmp (pmpaddr writes below a locked TOR)", "any CSR_STATE bin in such a run"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Avoid writing pmpaddr[i] below a locked TOR entry while entry i is OFF/NA4/NAPOT in credit runs (CSR_STATE mismatch vs Spike); with entry i=TOR the guard works.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:1640-1644 (!(pmpcfg_q[index+1].locked && pmpcfg_q[index].addr_mode == TOR)); evidence/WT_BUG_LEDGER_VI.md:36 (stage D locked_tor_data_range: RTL pmpaddr0 0x20002000->0x20002010, Spike keeps); evidence/WT_BUG_LEDGER_VI.md:72; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:11; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:11; /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_tor_lower_bound_confirm_20261101/comparison.json; BAO_CAO_BAN_GIAO_VI.md:48 (PMP TOR lower-bound lock diagnostic only)

### KI-MPP2 — mstatus.MPP accepts reserved value 2 (no WARL legalization, RVU=1); Spike legalizes

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"ids": ["cg_csr.cross_status_field_value.MPP_x_value_2"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not write MPP=2 in credit runs (CSR_STATE mismatch); the bin is also an SV ignore_bins entry kept in the denominator (SE-IGN99), so it awaits a scope decision.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:1338-1353 (mstatus_d = csr_wdata; MPP untouched); r7/build/src-r7/core/csr_regfile.sv:1652-1654 (MPP forced only when !RVU); evidence/WT_BUG_LEDGER_VI.md:38,74 (RTL mstatus 0x...7000 vs Spike 0x...6000); BAO_CAO_R7_VI.md:228; evidence/r5/hole_inventory.tsv:67 (SAMPLER_NATIVE_MISMATCH: ignore rule in SV)

### KI-ZEXTH — RV64 ZEXT.H (OP-32 funct7=0x04,funct3=4) and C.ZEXT.H decode as illegal

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"ids": ["cg_extra_isa.cp_zbb_opcode.ZEXT_H", "cg_extra_isa.cp_exact_opcode.C_ZEXT_H"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not target ZEXT_H/C_ZEXT_H; they are unreachable on this RTL (always illegal-instruction trap).

Bằng chứng: r7/build/src-r7/core/decoder.sv:754 (ZEXTH only under OpcodeOp, :434); r7/build/src-r7/core/decoder.sv:787-826 (OpcodeOp32 bitmanip table has no {0000100,100}); r7/build/src-r7/core/compressed_decoder.sv:610-622 (c.zext.h expands to OpcodeOp32 funct7=4 funct3=4); evidence/WT_BUG_LEDGER_VI.md:71 (zext_h/compressed_zext_h: RTL illegal, Spike writes 0xbeef); evidence/r5/hole_inventory.tsv:108-109 (BLOCKED_KNOWN_BUG); /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:13; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:13

### KI-FCVT-NV — FCVT.W/L from FP with exact INT_MIN (-2^31 / -2^63) raises NV although the value is representable

Registry: KNOWN_RTL_ISSUE / VERIFIED.

Root cause from static reading plus one archived mismatch; not re-run on the R7 DUT.

Điều kiện/nhóm: `{"regex": "cg_[fd]_ext_conv\\.cross_conv_opcode_boundary\\.FCVT_(W|L)_[SD]_x_min_in_range"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Exact INT_MIN inputs will never hit min_in_range on this DUT (NV set); see SN-FCVT-REACH before spending budget on these 4 bins.

Bằng chứng: r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:441-445 (input_exp >= int_width-1+op_mod -> of_before_round); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:697-702 (of_before_round -> special result, NV); /home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fp_exact_boundaries_20261101/comparison.json (csrr fflags: RTL x6=16, Spike 0; older work-ver-cov binary); /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:12; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:12; r7/build/src-r7/src/cov/d_ext_cov.sv:143-149 (bnd_mask: NV -> just_below/above, else res==INT_MIN -> min_in_range)

### KI-DIVSQRT-RM — FDIV/FSQRT (PULP div_sqrt_mvp) misround RDN/RUP/RMM: encodings 2/3 swapped (PLUSINF/MINUSINF) and RMM treated as truncate

Registry: KNOWN_RTL_ISSUE / VERIFIED.

Root-cause mapping (encoding mismatch) is my static reading of vendored cvfpu, consistent with all 28 arbitrated rows; not confirmed by waveform.

Điều kiện/nhóm: `{"regex": "cg_[fd]_ext_arith\\.cp_[fd]_arith_opcode\\.(FDIV|FSQRT)_[SD]|cg_fp_ctrl\\.cp_rm\\.(RDN|RUP|RMM)", "note": "bins already KEPT; issue affects FPR_RESULT/FFLAGS of any run using these ops+modes"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): In generated FP tests use only RNE/RTZ for FDIV/FSQRT (static or via frm) unless the target needs RDN/RUP/RMM, in which case expect FPR_RESULT mismatch and no credit.

Bằng chứng: r7/audit_result/fpu_findings.json (28 rows kind=result arbiter=DUT_WRONG, only RDN/RUP/RMM; summary lines 1-50); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/defs_div_sqrt_mvp.sv:17-21 (C_RM_PLUSINF=2, C_RM_MINUSINF=3); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_pkg.sv:138-142 (RDN=2, RUP=3, RMM=4); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_divsqrt_multi.sv:278-285 (RM_SI <= rnd_mode_q unmapped); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:403-414 (RMM falls to default: no round-up); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_top.sv:21 (PulpDivsqrt=1 default); BAO_CAO_R7_VI.md:219-223

### KI-DIVSQRT-BOX — FSQRT.S with non-NaN-boxed operand returns +0 instead of canonical NaN (div/sqrt ignores is_boxed_i)

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"groups": ["cg_f_ext_arith FSQRT_S value-class bins (FP_OPERAND_BOX)", "FDIV.S same path (unobserved)"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not feed un-NaN-boxed single operands to FSQRT.S/FDIV.S in credit runs (FPR_RESULT mismatch); FDIV.S behaviour is UNVERIFIED (inferred only).

Bằng chứng: r7/audit_result/fpu_findings.json:53,237,372,507 (4 rows kind=unboxed_operand: DUT 0xffffffff00000000 vs Spike 0xffffffff7fc00000); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_divsqrt_multi.sv:33 (is_boxed_i declared; no other use in file); BAO_CAO_R7_VI.md:224-225

### SI-DIVSQRT-FLAGS — FDIV/FSQRT raise OF with infinite operand (60 rows) and UF on exact subnormal result (20 rows); Spike raises neither

Registry: SUSPECTED_RTL_ISSUE / DOCUMENTED_ONLY.

Spike-correct per IEEE 754 is the report author opinion (BAO_CAO_R7_VI.md:226); UNVERIFIED by an independent oracle.

Điều kiện/nhóm: `{"groups": ["cg_fp_ctrl.cp_fflags.OF", "cg_fp_ctrl.cp_fflags.UF", "FFLAGS class of FDIV/FSQRT bins"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Avoid infinity operands and exact-subnormal quotients in FDIV/FSQRT when the run must pass FFLAGS; adjudication (who is right) not automated.

Bằng chứng: r7/audit_result/fpu_findings.json (80 rows kind=flags, arbiter=null: dut_flags 4 vs 0 x60, 2 vs 0 x20); BAO_CAO_R7_VI.md:226

### SI-UNMAPPED — Load/store to unmapped 0x50000000: harness returns AXI R/B error, RTL retires without trap, Spike raises access fault

Registry: SUSPECTED_RTL_ISSUE / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"groups": ["cg_memory_map unmapped/error bins", "cg_exception access-fault bins via bus error"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Keep unmapped/error addresses out of credit runs (COMMIT_FLOW diverges and voids the run); classification RTL vs harness is UNVERIFIED.

Bằng chứng: evidence/WT_BUG_LEDGER_VI.md:70 (unmapped_read/unmapped_write, same-ELF replay at re-audit)

### KI-083 — COV-083: dcsr.prv=2 write is kept (no WARL legalization)

Registry: KNOWN_RTL_ISSUE / VERIFIED.



Điều kiện/nhóm: `{"groups": ["cg_debug (not in native universe)"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): No planning action: cg_debug is out of scope (SE-DEBUG); do not spend runs on Debug mode.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:1021-1029 (dcsr_d = csr_wdata; prv not legalized); r7/build/src-r7/src/cov/debug_cov.sv:170-177 (DEV_083); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:57-65; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:7; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:7

### KI-082 — COV-082: EBREAK entering Debug also performs the normal trap CSR update (mepc/mcause/mtval/mstatus)

Registry: SUSPECTED_RTL_ISSUE / DOCUMENTED_ONLY.

RTL path not re-read in this pass: UNVERIFIED here.

Điều kiện/nhóm: `{"groups": ["cg_debug (not in native universe)"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): No planning action (debug out of scope, DUT runs with +debug_disable=1).

Bằng chứng: r7/build/src-r7/src/cov/debug_cov.sv:140-150 (sampler author comment + DEV_082); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:47-55; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:6; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:6 (RTL_SUPPORTS_REPORTED_ENTRY_PRIORITY_GAP_NO_NEW_REPRODUCER)

### KI-084 — COV-084: Debug region not protected against normal-mode access

Registry: SUSPECTED_RTL_ISSUE / DOCUMENTED_ONLY.

debug_cov is not instantiated (cva6_cov_top.sv:434-436), so DEV_082/083/084 cannot be emitted by the R7 DUT.

Điều kiện/nhóm: `{"groups": ["cg_debug (not in native universe)"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): No planning action: debug_cov is not instantiated, so DEV_084 cannot fire and no native bin depends on it.

Bằng chứng: r7/build/src-r7/src/cov/debug_cov.sv:94-127 (DEV_084); fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json:67-75; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:8; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:8 (PLATFORM_CONTRACT_REQUIRED)

### SN-FCVT-REACH — FP->int boundary bins: several min/max_in_range crosses are mathematically or RTL-unreachable; FCVT_W_D min is reachable only through rounding

Registry: SAMPLER_NOTE / UNVERIFIED.

Reasoning: float/double spacing near 2^31/2^63/2^64 makes INT_MAX/UINT_MAX unrepresentable, and exact INT_MIN sets NV on this RTL. Static inference only - no simulation.

Điều kiện/nhóm: `{"unreachable_by_math_UNVERIFIED": ["cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_max_in_range", "FCVT_WU_S_x_max_in_range", "FCVT_L_S_x_max_in_range", "FCVT_LU_S_x_max_in_range", "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_L_D_x_max_in_range", "FCVT_LU_D_x_max_in_range"], "unreachable_by_KI-FCVT-NV_UNVERIFIED": ["FCVT_W_S_x_min_in_range", "FCVT_L_S_x_min_in_range", "FCVT_L_D_x_min_in_range"], "reachable_candidate_UNVERIFIED": ["cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_min_in_range (e.g. -2147483647.5 with RNE/RDN/RMM -> 0x80000000, NV=0, NX=1)"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not schedule the 9 listed unreachable crosses; FCVT_W_D_x_min_in_range is the only one worth one directed attempt (non-integer operand just above -2^31).

Bằng chứng: r7/build/src-r7/src/cov/d_ext_cov.sv:140-151 (bnd_mask: min/max require exact INT_MIN/MAX result with NV clear); r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:441-445,597-609 (of_before_round for exp>=W-1; of_after_round only positive); r7/runs/fair_r7/claude/round1wt_6/decision_0.json (Claude marked FCVT_LU_D_x_max_in_range BLOCKED_NEEDS_EXTENSION)

### SN-NANBOX — R7 sampler fix: f_ext_cov reads FP32 operands through f32_unbox (unboxed -> canonical NaN); R6 counts for 28 f_ext bins were wrong

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"groups": ["cg_f_ext_arith.cp_f32_value_class.*", "cg_f_ext_conv.*", "cg_f_ext_misc.*", "cg_f_ext_fma (fma_disc_s)"], "fp_operand_box_bins": 37}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Plan FP32 stimuli with properly NaN-boxed operands (fmv.w.x / flw); unboxed operands now classify as qNaN, and only the R7 DUT (62842db5...) counts correctly.

Bằng chứng: r7/build/src-r7/src/cov/cva6_cov_pkg.sv:731 (f32_unbox); r7/build/src-r7/src/cov/f_ext_cov.sv:162,194,199,204; r7/build/patches/0002-sampler-nan-boxing.patch; r7/sampler_delta/result.json (822 ELFs, 52 changed, keys identical); r7/provenance/nanbox_scope.json; BAO_CAO_R7_VI.md:37-65; fusiondv-cva6-integration-v110/tools/cva6_oracle.py:438-440 (FP_OPERAND_BOX satisfied by pinned sampler)

### SN-STALE-SRC — riscv-tools/cva6-pulp-v1.0.0/src/cov is stale for atomic_cov.sv, pmp_cov.sv, cva6_cov_top.sv; R4/R5 hole inventories were computed on the stale SHAs

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"groups": ["cg_atomic", "cg_pmp", "cg_debug"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Re-derive any cg_atomic/cg_pmp hole reasoning from r7/build/src-r7/src/cov, not from R4/R5 inventories; stale-source conclusions about atomic BootROM crosses or PMP entry ids are not trustworthy.

Bằng chứng: diff riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv vs r7/build/src-r7/src/cov/atomic_cov.sv: compiled :62-67 adds ignore_bins atomic_on_bootrom; diff pmp_cov.sv: compiled :42,49,273-284 bound entries to NR_PMP (8); diff cva6_cov_top.sv: compiled :434-436 drops debug_cov, :439 adds cva6_cov_log; evidence/r5/hole_inventory.tsv (sampler_sha256 08bb1e48... for atomic, ae8c909e... for pmp = stale copy; compiled a760536e..., a1e96eba...); BAO_CAO_R7_VI.md:50,230

### SN-UNREACH-R5 — R5 UNREACHABLE_PROVEN (70) plus bnd_mask/compressed constraints: 32 FP boundary crosses and 28 compressed crosses cannot reach the sampler

Registry: SAMPLER_NOTE / DOCUMENTED_ONLY.

Many of these overlap the 99 SV ignore_bins (SE-IGN99).

Điều kiện/nhóm: `{"regex": "cg_compressed\\.cross_c_alu_(reg|imm)\\.|cg_[fd]_ext_conv\\.cross_conv_opcode_boundary\\.(FCVT_[SD]_[SD]|FMV_)", "r5_status_counts": {"UNREACHABLE_PROVEN": 70}}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not schedule R5 UNREACHABLE_PROVEN ids; note 3 compressed zero-shift bins were later proven reachable (LED:57), so re-check any compressed id against src-r7 before discarding.

Bằng chứng: evidence/r5/hole_inventory.tsv (status column; e.g. :73-74,:82-83,:87-92,:126-131); BAO_CAO_BAN_GIAO_VI.md:25 (32/49 FP boundary blocked by bnd_mask); evidence/WT_BUG_LEDGER_VI.md:56 (60 bins: 32 FP + 28 compressed), :57 (3 zero shifts proven reachable via HINT, credited); README_R5_VI.md:7

### SN-DELEG — Delegation masks make ECALL M->S, S->S(*) and M-level IRQ -> S unreachable

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"ids": ["cg_exception.cross_ecall_source_target.M_x_S", "cg_exception.cross_ecall_source_target.S_x_S"], "regex": "cg_interrupt\\.cross_irq_source_scenario\\.M(E|S|T)IP_x_(eligible_delegated_take_S|delegated_pending_visible_via_sip_sie)|cg_trap_vector\\.cross_vectored_csr_cause\\.stvec_x_M"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not target M-interrupt delegation or ECALL->S from S/M; they cannot occur on this RTL.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:1360-1377 (medeleg mask excludes ENV_CALL_SMODE/MMODE); r7/build/src-r7/core/csr_regfile.sv:1386-1388 (mideleg mask = SSIP|STIP|SEIP); evidence/WT_BUG_LEDGER_VI.md:58; README_R5_VI.md:13 (S->S has ignore rule in SV)

### SN-PROOFS-R5 — Sampler proofs: Direct x PC_equals_BASE_plus_4xcause and MRET_to_M x required_and_observed are unreachable

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"ids": ["cg_trap_vector.cross_mode_target_check.Direct_x_PC_equals_BASE_plus_4xcause", "cg_privilege.cross_xret_mprv_clear.MRET_to_M_x_required_and_observed"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Never schedule these two ids.

Bằng chứng: README_R5_VI.md:14; r7/build/src-r7/src/cov/trap_cov.sv:126 (BASE_4XCAUSE only when vectored && irq); r7/build/src-r7/src/cov/privilege_cov.sv:93 (oblig requires post != M)

### SN-CSR-WL — cross_csr_legality unimplemented x commit depends on a collector-maintained CSR whitelist (SV ignore rule present)

Registry: SAMPLER_NOTE / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"regex": "cg_csr\\.cross_csr_legality\\.unimplemented_x_[MSU]_x_commit"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Treat as unreachable unless the whitelist is proven equal to RTL decode; do not spend runs.

Bằng chứng: evidence/WT_BUG_LEDGER_VI.md:60; evidence/r5/hole_inventory.tsv:64-66 (SAMPLER_NATIVE_MISMATCH)

### SN-FENCEI — FENCE.I visibility monitor: functional PASS but native visibility bin can MISS

Registry: SAMPLER_NOTE / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"regex": "cg_fence\\.cp_fencei_visibility\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): A self-modifying-code test may pass functionally yet not hit the bin; check sampler fence_cov.sv before investing more than one attempt.

Bằng chứng: /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:20; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:20 (COVERAGE_MONITOR_GAP); r7/audit_result/pending_bins.tsv:18 (old_instruction_observed_before_fence ONLY_IN_VOID_RUNS)

### SN-CEBREAK — C.EBREAK lacks a raw trap sample (compressed EBREAK bin not fed)

Registry: SAMPLER_NOTE / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"groups": ["cg_compressed c_ebreak bins"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Low priority; verify sampler path in compressed_cov.sv before targeting.

Bằng chứng: evidence/WT_BUG_LEDGER_VI.md:75; BAO_CAO_BAN_GIAO_VI.md:20 (c_ebreak depends on trap/debug and raw instruction)

### SN-TVAL-NAME — Oracle adds TRAP_TVAL to every bin whose id contains "tval"

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"regex": "(?i)tval"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Any tval-named bin needs a run whose trap tval matches Spike exactly; ECALL/EBREAK/IRQ traps never satisfy this on this RTL (KI-074).

Bằng chứng: fusiondv-cva6-integration-v110/tools/cva6_oracle.py:408-415

### SN-VTCPU — Planning documents (Coverage Matrix/Testplan) describe VtCPU cv64a6_sc_imafdc_sv39_wb, not this WT DUT; COV crosswalk is partial

Registry: SAMPLER_NOTE / VERIFIED.



Điều kiện/nhóm: `{"groups": ["all COV-xxx / FL / TP references"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Use COV/FL/TP ids only as hints; the native WT sampler id and src-r7 predicate are authoritative.

Bằng chứng: BAO_CAO_R6_VI.md:9,11; evidence/r6/inputs/Pasted text(20261106-012445).txt:1 (matrix columns; VtCPU_* module names)

### OL-CUSTOM — Custom ISA (fence.t opcode 0x0B, cache CSRs 0x7C0/0x7C1, ftran 0x800) outside Spike ISA

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_fence_t\\..*|cg_csr\\.(cp_cache|cross_cache).*|cg_fp_ctrl\\.(cp_ftran_pattern|cp_fp_csr\\.ftran).*"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): No Spike credit path exists; only a reviewed custom oracle (self-check + reference constants) could validate these - do not plan Spike-compare runs for them.

Bằng chứng: r7/provenance/gen_oracle_classes.py:400-402; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:18-19; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:18-19; r7/audit_result/pending_bins.tsv:2-17,19; BAO_CAO_R7_VI.md:239,246; evidence/WT_BUG_LEDGER_VI.md:55 (86 custom bins out of the directed pass); BAO_CAO_BAN_GIAO_VI.md:20

### OL-SPIKE-ISA — Campaign/audit Spike ISA string omits Zicond and Zcb (and fence.t/custom CSRs)

Registry: ORACLE_LIMIT / VERIFIED.

Consequence is an inference from the ISA string; not exercised in this pass.

Điều kiện/nhóm: `{"groups": ["cg_extra_isa Zcb/Zicond opcode bins", "cg_compressed Zcb"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not emit Zcb (c.zext.b, c.lbu, c.mul, ...) or czero.* in campaign ELFs: Spike will trap illegal, COMMIT_FLOW diverges and the run is voided.

Bằng chứng: fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py:390-391 (--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei --pmpregions=8); r7/tools/audit_run.py:13,45-46 (fallback ISA; recorded args reused); r7/corpus/manifest.json (KEEP evidence for C_ZEXT_B/CZERO_EQZ came from c70:330/c70:308 replayed with --isa=rv64gc_zba_zbb_zbs_zbc_zicond_zcb)

### OL-MICROARCH — MICROARCH/SAMPLER_ONLY classes never validate via Spike (PTW/TLB, superscalar, branch predictor, issue/retire counts)

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_superscalar\\..*|cg_sv39\\.(cp_sv39_translation_scenario\\.L.*|cp_translation_access_type|cp_ad_access_scenario|cp_walker_update|cp_mapping_visibility).*"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not plan runs to newly validate MICROARCH bins; they stay PENDING/unvalidated regardless of stimulus until a microarchitectural oracle exists.

Bằng chứng: fusiondv-cva6-integration-v110/tools/cva6_oracle.py:384 (NO_REFERENCE); fusiondv-cva6-integration-v110/tools/cva6_oracle.py:435-436; r7/provenance/gen_oracle_classes.py:409-411 (speculative_sampling); r7/audit_result/pending_bins.tsv:61-86; r7/audit_result/credit_ledger.json (pending_reasons MICROARCH 41); BAO_CAO_R7_VI.md:85,238,242

### OL-BOOT — Compare window starts at PC 0x80000000; boot ROM commits (0x10000-0x10014) are never compared

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_reset_boot\\.|BOOTROM"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Reset/boot bins and boot-ROM-only hits cannot gain credit by new tests; skip them.

Bằng chứng: fusiondv-cva6-integration-v110/tools/cva6_oracle.py:6,48; fusiondv-cva6-integration-v110/tools/cva6_oracle.py:445-446 (OUTSIDE_COMPARE_WINDOW when count <= baseline); r7/provenance/gen_oracle_classes.py:403-405; r7/audit_result/pending_bins.tsv:57-60; BAO_CAO_R7_VI.md:104,243-244

### OL-PLATFORM — DUT harness memory map differs from Spike platform (CLINT alias at 0x02010000, UART, cache-controlled regions)

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_memory_map\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Memory-map bins need the independent RVFI/PC oracle used in WT stage B/F, not Spike lockstep; plan only with that oracle.

Bằng chứng: r7/provenance/gen_oracle_classes.py:406-408; evidence/WT_BUG_LEDGER_VI.md:31 (0x02010000 RTL reads 1,0,1,0; Spike 0,0,0,0); evidence/WT_BUG_LEDGER_VI.md:41-42,63; r7/audit_result/pending_bins.tsv:23-37; BAO_CAO_R7_VI.md:241

### OL-COUNTERS — Cycle/HPM counter values, mhpmcounter3..8 storage and mcountinhibit differ from Spike by construction

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_perf\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Perf bins that read counters into rd cannot pass write lockstep; only access-legality bins (r7_overrides in configs/wt_oracle_classes.json) are plannable.

Bằng chứng: r7/provenance/gen_oracle_classes.py:415-416; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:16-17; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:16-17; r7/audit_result/pending_bins.tsv:38-53; r7/build/src-r7/core/perf_counters.sv (HPM implementation)

### OL-PMP-G — PMP granularity G=1: DUT drops NA4 writes and clears bit0 on OFF/TOR readback; Spike run without --pmpgranularity

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_pmp\\.(cp_na4_attempt_outcome|cp_bit0_readback)\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not rely on Spike for NA4/bit0 behaviour; needs Spike --pmpgranularity matching G or a dedicated oracle.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:2576-2578 (NA4 and R=0/W=1 writes dropped); r7/provenance/gen_oracle_classes.py:421-422; fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py:390-391; /home/kiman/fusiondv-cva6-integration-v110/reports/mentor_coverage_20261102/known_issues.tsv:14-15; /home/kiman/fusiondv-cva6-integration-v110/reports/scope_continue_20261104/mentor_issue_source_review.tsv:14-15; r7/audit_result/pending_bins.tsv:54-56

### OL-MISA — misa is read-only on DUT (writes ignored); Spike rv64gc profile reports and changes different value

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_csr\\..*misa|cg_core_config\\.cp_xlen\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): misa bins need the independent WARL oracle; never expect Spike to match a misa write.

Bằng chứng: r7/build/src-r7/core/csr_regfile.sv:1357 (CSR_MISA write: no-op); r7/build/src-r7/core/csr_regfile.sv:560; evidence/WT_BUG_LEDGER_VI.md:40 (RTL 0x800000000014112f constant; Spike 0x...112d -> 0x...1129); r7/provenance/gen_oracle_classes.py:419-420 (constant_config)

### OL-IDCSR — ID CSRs (marchid/mvendorid/...) are implementation-defined; need reference constants

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_csr\\.cp_id_csr\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Plan only with a reference-constant oracle.

Bằng chứng: r7/provenance/gen_oracle_classes.py:417-418; r7/audit_result/pending_bins.tsv:8-9

### OL-IRQ — Interrupt bins need a compared mip read (MIP_READ cannot be VACUOUS); IRQ delivery, PLIC claim/complete and no-retrigger never validated

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_interrupt\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Every interrupt test must read mip (csrr) while the source is pending and compare it; otherwise credit is withheld.

Bằng chứng: fusiondv-cva6-integration-v110/tools/cva6_oracle.py:418-425,440-442; BAO_CAO_R7_VI.md:83; evidence/WT_BUG_LEDGER_VI.md:47; configs/wt_oracle_classes.json r7_overrides (cg_interrupt no_take +GPR_RESULT,MIP_READ); r7/audit_result/pending_bins.tsv:20-22

### OL-VOID — 36 PENDING bins have hits only in runs voided by the R7 gate (ONLY_IN_VOID_RUNS)

Registry: ORACLE_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"ids": ["cg_csr.cp_cache_access_kind.read", "cg_csr.cp_cache_access_kind.write", "cg_csr.cp_cache_csr.dcache_0x7C1", "cg_csr.cp_cache_csr.icache_0x7C0", "cg_csr.cp_cache_value.value_0", "cg_csr.cp_cache_value.value_1", "cg_csr.cp_id_csr.marchid", "cg_csr.cp_id_csr.mvendorid", "cg_csr.cross_cache_csr_access_kind.dcache_0x7C1_x_read", "cg_csr.cross_cache_csr_access_kind.dcache_0x7C1_x_write", "cg_csr.cross_cache_csr_access_kind.icache_0x7C0_x_read", "cg_csr.cross_cache_csr_access_kind.icache_0x7C0_x_write", "cg_csr.cross_cache_csr_value.dcache_0x7C1_x_value_0", "cg_csr.cross_cache_csr_value.dcache_0x7C1_x_value_1", "cg_csr.cross_cache_csr_value.icache_0x7C0_x_value_0", "cg_csr.cross_cache_csr_value.icache_0x7C0_x_value_1", "cg_fence.cp_fencei_visibility.old_instruction_observed_before_fence", "cg_memory_map.cp_boundary_address.BOOTROM_end_minus_1", "cg_memory_map.cp_boundary_address.BOOTROM_middle", "cg_memory_map.cp_boundary_class.start_base", "cg_memory_map.cross_boundary_access.BOOTROM_end_minus_1_x_R", "cg_memory_map.cross_boundary_access.BOOTROM_middle_x_R", "cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_R", "cg_memory_map.cross_window_boundary_access.control_0x02010000_x_start_base_x_W", "cg_perf.cp_hpm_scenario.hpm[0]_x_machine_read", "cg_perf.cp_hpm_scenario.hpm[0]_x_machine_write", "cg_perf.cp_hpm_scenario.hpm[1]_x_machine_read", "cg_perf.cp_hpm_scenario.hpm[1]_x_machine_write", "cg_perf.cp_hpm_scenario.hpm[2]_x_machine_read", "cg_perf.cp_hpm_scenario.hpm[2]_x_machine_write", "cg_perf.cp_hpm_scenario.hpm[3]_x_machine_read", "cg_perf.cp_hpm_scenario.hpm[4]_x_machine_read", "cg_perf.cp_hpm_scenario.hpm[5]_x_machine_read", "cg_pmp.cp_na4_attempt_outcome.A_field_unchanged", "cg_pmp.cp_na4_attempt_outcome.no_trap", "cg_pmp.cp_na4_attempt_outcome.write_attempted"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): These are the most plannable PENDING bins: a fresh clean run (no deviations, commit-flow match, required classes PASS) can re-validate them unless they also carry MICROARCH.

Bằng chứng: r7/audit_result/pending_bins.tsv; r7/audit_result/credit_ledger.json (pending_reasons ONLY_IN_VOID_RUNS 36)

### OL-C70 — C70 benchmark: 193 bins have no oracle class and cannot be validated

Registry: ORACLE_LIMIT / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"groups": ["C70 universe (held-out)"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Never use C70/E0 held-out data in WT planning context.

Bằng chứng: BAO_CAO_R7_VI.md:248; TESTPLAN.md:10 (C70 measurement blocked: 2.275 vs 2.219 baseline mismatch)

### TL-HOOKS — tb_fault_setup_* hooks declared in cva6_cov_pkg but nothing writes them

Registry: TESTBENCH_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"regex": "cg_pmp\\.(cp_fault_combination|cp_selected_fault)\\..*|cg_exception\\.cp_priority_scenario\\.(data_misaligned_plus_page|data_page_plus_access|crafted_fetch|illegal_vs_lower).*"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Unreachable until a harness hook writer exists; request harness work instead of tests.

Bằng chứng: r7/provenance/gen_oracle_classes.py:423-424; /mnt/c/Users/kiman/Downloads/cva6-pulp-v1.0.0-coverage-impl.md:120-128 (hook usage); r7/build/src-r7/src/cov/cva6_cov_pkg.sv:277-289 (tb_fault_setup_* declared, default 0)

### TL-HARNESS — Harness gaps: atomic on ROM/MMIO, UART mismatched map, cache-controlled region, clock/reset/peripheral; R5 counted 97 NEEDS_HARNESS

Registry: TESTBENCH_LIMIT / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"regex": "cg_atomic\\.cross_atomic_kind_region\\.|cg_atomic\\.cp_region_capability\\.|cg_memory_map\\."}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Prefer harness requests over stimulus for these; atomic BootROM crosses are additionally SV ignore_bins (SE-IGN99).

Bằng chứng: evidence/WT_BUG_LEDGER_VI.md:59,63; README_R5_VI.md:7,25; evidence/r5/hole_inventory.tsv (status NEEDS_HARNESS: 97)

### TL-DEBUG — Campaign DUT runs with +debug_disable=1

Registry: TESTBENCH_LIMIT / VERIFIED.



Điều kiện/nhóm: `{"groups": ["Debug mode, dcsr, dpc"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not plan debug-mode stimulus.

Bằng chứng: fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py:387-389

### TL-HISTORY — 6 evidence/r5-development runs cannot be rebuilt (R5 ZIP/work dir gone); R5 gate withheld any run with a trap

Registry: TESTBENCH_LIMIT / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"groups": ["history index"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Do not treat pre-R7 "no credit on trap" history as evidence a trap bin is hard; the R7 gate compares TRAP classes.

Bằng chứng: BAO_CAO_R7_VI.md:158-161; BAO_CAO_BAN_GIAO_VI.md:52 (trap runs WITHHELD); README_R5_VI.md:24

### SE-POLICY199 — Frozen policy excludes 199 of 2219 native bins (2020 applicable)

Registry: SCOPE_EXCLUSION / VERIFIED.



Điều kiện/nhóm: `{"by_coverpoint": {"cg_atomic_permission.cp_lrsc_permission_scenario": 1, "cg_atomic_permission.cp_amo_permission_scenario": 1, "cg_compressed.cross_c_alu_imm": 32, "cg_csr.cross_status_field_value": 16, "cg_exception.cp_instruction_exception_cause": 1, "cg_m_ext.cross_div_opcode_signed_overflow": 8, "cg_perf.cp_hpm_scenario": 127, "cg_privilege.cp_mprv_clear": 1, "cg_rv64i_alu.cross_opcode_operand": 10, "cg_superscalar.cp_issue_count": 1, "cg_trap_vector.cp_target_check": 1}}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Never plan excluded bins; they include the deviation-indicator bins cp_mprv_clear.required_but_not_cleared and cp_target_check.target_mismatch.

Bằng chứng: evidence/wt_stage_f/frozen_policy.tsv (199 exclude rows); BAO_CAO_BAN_GIAO_VI.md:10 (193 N/A + 6 ignore); r7/build/src-r7/src/cov/cva6_cov_defines.svh:9-15 (NA bins -> ignore_bins unless CVA6_COV_KEEP_NA)

### SE-IGN99 — 99 bins declared ignore_bins in SV are still in the 2020 denominator (4 already credited); decision pending with the user

Registry: SCOPE_EXCLUSION / VERIFIED.



Điều kiện/nhóm: `{"ids_source": "r7/provenance/oracle_classes_notes.json:source_ignored_policy_included"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Treat these 99 as lowest priority (most are unreachable by the SV author intent); do not count on them for gain until the scope decision is made.

Bằng chứng: r7/provenance/oracle_classes_notes.json (source_ignored_policy_included: count 99, observed 4, with SV file:line per bin); BAO_CAO_R7_VI.md:232,272

### SE-DEBUG — cg_debug (COV-081..084) excluded by mentor decision; debug_cov not instantiated

Registry: SCOPE_EXCLUSION / VERIFIED.



Điều kiện/nhóm: `{"groups": ["cg_debug"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Nothing to plan for COV-081..084.

Bằng chứng: r7/build/src-r7/src/cov/cva6_cov_top.sv:434-436

### SE-HPD — HPDcache build is a separate smoke; not merged into the WT universe or score

Registry: SCOPE_EXCLUSION / DOCUMENTED_ONLY.



Điều kiện/nhóm: `{"groups": ["HPDcache config"]}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): Plan only against the WT DUT; never merge HPDcache coverage.

Bằng chứng: evidence/WT_BUG_LEDGER_VI.md:79-83

### SE-PENDING85 — 85 R6-credited bins are PENDING in R7 (still counted in 1624, excluded from proven 1539)

Registry: SCOPE_EXCLUSION / VERIFIED.



Điều kiện/nhóm: `{"regex": "see r7/audit_result/pending_bins.tsv"}`

Closure/workaround theo nguồn (không mặc nhiên là quyền waiver): With --post-r7 these are open targets; prioritise the ONLY_IN_VOID_RUNS subset (OL-VOID) and skip MICROARCH/OUTSIDE_COMPARE_WINDOW ones.

Bằng chứng: r7/audit_result/credit_ledger.json (pending 85, pending_reasons, pending_by_group); r7/audit_result/pending_bins.tsv; fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json (pending list); BAO_CAO_R7_VI.md:234-246

## Triage FPU mới hơn registry

### RC-DIVSQRT-RM

```json
{
  "id": "RC-DIVSQRT-RM",
  "user_case": "1 FSQRT/FDIV rounding mismatch",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "KI-DIVSQRT-RM (project, VERIFIED)",
    "CVE-2023-34904 (Cascade authors, rounding direction)",
    "cvfpu #112 (fsqrt.d/fdiv RDN/RUP/RMM)"
  ],
  "instances": 728,
  "campaigns": 20,
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/defs_div_sqrt_mvp.sv:17-21",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_divsqrt_multi.sv:278-285",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:403-414"
  ],
  "reproducer": "repro/K1_fdiv_d_rdn_ki_rm",
  "reproduced": true
}
```

### RC-DIVSQRT-BOX

```json
{
  "id": "RC-DIVSQRT-BOX",
  "user_case": "(not in the list; most frequent)",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "KI-DIVSQRT-BOX (project, VERIFIED)"
  ],
  "instances": 1113,
  "campaigns": 20,
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_divsqrt_multi.sv:33 (is_boxed_i unused)"
  ],
  "reproducer": "repro/K2_fsqrt_s_unboxed_ki_box",
  "reproduced": true,
  "note": "Also affects fdiv.s (606 of the instances), which the KI entry listed as UNVERIFIED/inferred."
}
```

### RC-DIVSQRT-STICKY

```json
{
  "id": "RC-DIVSQRT-STICKY",
  "user_case": "2 FDIV.S RNE off by 1 ULP (+ NX missing on normal inexact quotients)",
  "classification": "NEW_BUG_CONFIRMED",
  "scope_of_new": "not in the project Known Issues; no matching upstream report found in the search (cvfpu #112 mentions an RTZ fdiv last-bit error, a different symptom); not checked against the latest upstream RTL",
  "symptoms": {
    "rne_result_1ulp": 14,
    "nx_missing_rne_normal_result": 34,
    "nx_missing_rtz_normal_result": 28
  },
  "evidence": [
    "sticky_fit.json: one model - the quotient is truncated to k fractional bits (fdiv.s k=26, fdiv.d k=55/56) and rounded with guard/sticky from those bits only, the final partial remainder ignored - reproduces the DUT result and NX of all 48 fdiv.s and 25 fdiv.d instances of both symptoms.",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:376,382 (sticky = OR of quotient bits only)",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:467 (NX = Mant_rounded_S from the same bits)",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/nrbd_nrsc_mvp.sv (exports only the quotient Mant_z_DO; no remainder-nonzero signal)",
    "IEEE 754-2008 4.3/7.6: rounding and inexact are defined on the exact result",
    "Out-of-sample: the same k (fdiv.s 26, fdiv.d 55/56), fitted on main1, explains all 29 fdiv.s and 11 fdiv.d instances of pilot2 (sticky_fit_pilot2.json), including Mode B runs."
  ],
  "reproducers": [
    "repro/A1_fdiv_s_rne_1ulp",
    "repro/A2_fdiv_d_rtz_nx_missing",
    "repro/A3_fdiv_s_rne_nx_missing"
  ],
  "reproduced": true,
  "duplicate_symptoms": [
    "NX missing on inexact normal quotients = DUPLICATE_ROOT_CAUSE of the 1-ULP RNE error"
  ],
  "caveat": "Root cause from RTL reading + model fit, not from a waveform; fsqrt has 1+1 instances and was not fitted."
}
```

### RC-DIVSQRT-OVERFLOW

```json
{
  "id": "RC-DIVSQRT-OVERFLOW",
  "user_case": "3 FDIV RTZ overflow returns Infinity; 5 FDIV overflow missing NX",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "cvfpu #139 (NX not set when OF is raised)"
  ],
  "scope_note": "the RTZ/RDN/RUP -> infinity result symptom was not found in the search; it comes from the same branch",
  "instances": 116,
  "campaigns": 18,
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:286-295 (exponent overflow: result forced to Inf for every rounding mode, Mant_forround_D='0 so NX=0)"
  ],
  "spec": "IEEE 754-2008 7.4: overflow result depends on the rounding direction (RTZ/RDN+/RUP- give the largest finite); overflow signals inexact",
  "reproducers": [
    "repro/B1_fdiv_s_rtz_overflow_inf",
    "repro/B2_fdiv_d_rne_overflow_nx"
  ],
  "reproduced": true,
  "duplicate_symptoms": [
    "case 5 (missing NX on overflow) = DUPLICATE_ROOT_CAUSE of case 3: same branch"
  ]
}
```

### RC-DIV-0-0-DZ

```json
{
  "id": "RC-DIV-0-0-DZ",
  "user_case": "4 0/0 raises DZ",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "CVE-2023-34905 (Cascade authors: 0/0 sets DZ)"
  ],
  "new_to_project_ki": true,
  "instances": 71,
  "campaigns": 17,
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:188-197 (Zero_a && Zero_b: Div_Zero_S=1 and NV_OP_S=1)"
  ],
  "spec": "IEEE 754-2008 7.2(e)/7.3: 0/0 is invalid (NV); divideByZero is for finite non-zero dividends",
  "reproducer": "repro/C_fdiv_0_div_0_dz",
  "reproduced": true
}
```

### RC-DIVSQRT-INF-OF

```json
{
  "id": "RC-DIVSQRT-INF-OF",
  "user_case": "(not in the list) OF with an infinite operand",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "SI-DIVSQRT-FLAGS (project, SUSPECTED; now adjudicated: DUT wrong per IEEE)",
    "cvfpu #111 (fsqrt.d(+inf) OF)",
    "cvfpu #120 (fdiv.s by inf OF)"
  ],
  "instances": 18,
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:140-184 (Inf_a / Div&&Inf_b branches set Exp_OF_S=1)"
  ],
  "reproducer": "repro/D_fdiv_x_div_inf_of",
  "reproduced": true,
  "proposal": "upgrade SI-DIVSQRT-FLAGS (infinite-operand part) to VERIFIED in known_issues.json - needs user approval"
}
```

### RC-DIVSQRT-UNDERFLOW-NX

```json
{
  "id": "RC-DIVSQRT-UNDERFLOW-NX",
  "user_case": "(not in the list) result rounds to zero: UF without NX",
  "classification": "BUG_CANDIDATE",
  "instances": 11,
  "related": [
    "cvfpu #121 (UF on exact subnormal), #155 (UF on THMULTI)"
  ],
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:274-283 (denormalization branch; Mant_forsticky_D used for FP64 only, marked '//??' by the authors)"
  ],
  "reproducer": "repro/E_fdiv_d_underflow_nx_missing",
  "reproduced": true,
  "why_candidate": "reproduced and IEEE-adjudicated, but the RTL path was not traced to the exact discarded bits"
}
```

### RC-FCVT-INF

```json
{
  "id": "RC-FCVT-INF",
  "user_case": "6 FCVT.D.S(Infinity) raises NX (+ FCVT.S.D(+-inf) with RDN/RUP gives +-MAX)",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "cvfpu #138 (F2F conversion of infinity sets NX)",
    "cvfpu #69 (narrowing inf FP64->FP32 gives max magnitude)"
  ],
  "new_to_project_ki": true,
  "instances": 17,
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:454-458 (infinite input takes the overflow path: largest normal + RS bits set)",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:656 (inf is not a special case)",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:722 (OF suppressed for inf)",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:724-725 (NX still = OR of the forced sticky bits)"
  ],
  "reproducers": [
    "repro/F1_fcvt_d_s_inf_nx",
    "repro/F2_fcvt_s_d_inf_rdn_max"
  ],
  "reproduced": true,
  "duplicate_symptoms": [
    "fcvt.s.d(+inf, RDN) -> +MAX and fcvt.s.d(-inf, RUP) -> -MAX = DUPLICATE_ROOT_CAUSE (same overflow path)"
  ],
  "evidence_pilot2": "All 44 fcvt anomalies in pilot2 have an infinite input; the RTL-predicted fcvt.s.d(+inf, RTZ) -> +MAX (0x7f7fffff) appears 20 times and fcvt.s.d(-inf, RUP) -> -MAX 6 times (instances_pilot2.json)."
}
```

### RC-FMA-UF-MINNORMAL

```json
{
  "id": "RC-FMA-UF-MINNORMAL",
  "user_case": "not in the user's list; found 2026-11-09 while checking ext1 seed 5 (RTL_CANDIDATE FFLAGS:fmadd/fnmadd/fmsub)",
  "symptom": "fused multiply-add (fmadd/fmsub/fnmadd .s/.d) whose exact result is tiny and rounds (RDN/RUP) to exactly +-min normal: DUT raises NX only, IEEE 754 / RISC-V (tininess after rounding) and Spike raise UF|NX; result value is correct",
  "classification": "KNOWN_BUG_REDISCOVERED",
  "known_as": [
    "cvfpu #94 (UF not set at the subnormal/normal boundary for MUL/FMADD/FMSUB; matched on the issue description in the GitLab mirror, fix status upstream not checked)",
    "fork MR #95 (changes the FMA underflow logic)"
  ],
  "new_to_project_ki": true,
  "instances": {
    "main1": 7,
    "pilot2": 2,
    "ext1_seed5_interim": 42
  },
  "independent_check": "fma_check.py: exact a*b+c with Fractions, rounded by ieee_ref.round_fraction; Spike == IEEE in 51/51 instances (main1 7/7, pilot2 2/2, ext1 seed5 42/42); only RDN/RUP seen",
  "rtl": [
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_fma_multi.sv:752 (uf_after_round = exponent of the bounded-range rounded result == 0: a tiny value that rounds up to the min normal is not flagged)",
    "r7/build/src-r7/vendor/openhwgroup/cvfpu/src/fpnew_fma_multi.sv:782 (UF = uf_after_round & NX)",
    "same logic in fpnew_fma.sv:619,633 (single-format variant, not instantiated by cv64a6)"
  ],
  "reproducers": [
    "repro/G1_fnmadd_s_rdn_uf_missing",
    "repro/G2_fmadd_d_rup_uf_missing"
  ],
  "reproduced": true,
  "tools": [
    "r7/triage/fpu/fma_check.py",
    "r7/triage/fpu/make_repro_fma.py",
    "fma_groups_<tag>.json",
    "repro_fma_results.json"
  ],
  "scope_note": "the 2026-11-08 FPU triage (fpu_triage.py) covered only div/sqrt/fcvt; FMA-unit mismatches were listed as RTL candidates but not adjudicated until this entry. fmul goes through the same RTL but no fmul instance was observed."
}
```
