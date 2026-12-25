# Sổ vấn đề gửi mentor — FusionDV/CVA6

Bản này phân loại theo bằng chứng; không quy mọi FAIL thành lỗi core hoặc lỗi người viết test. Chưa gửi ra ngoài. Không sửa RTL, đổi oracle hoặc xóa denominator.

Tổng 19 mục. Known issue do người dùng cung cấp được đánh riêng; candidate chưa tự coi là đã được mentor xác nhận.

## KNOWN_COV-042 — COV-042: MRET không clear MPRV khi RVH=0.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-017_071 — COV-017/071: lỗi của LR báo cause 6/7/15 thay vì 4/5/13.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-060 — COV-060: LR bị PMP kiểm như lệnh ghi.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-074 — COV-074: xtval chứa mã lệnh thay vì 0.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-082 — COV-082: EBREAK vào Debug vẫn ghi mepc/mcause.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-083 — COV-083: ghi dcsr.prv=2 vẫn được giữ nguyên.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-084 — COV-084: không có bảo vệ debug region ở normal mode.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-044 — COV-044: stvec vectored không bị căn 256B.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## KNOWN_COV-065 — COV-065: VA non-canonical chỉ gây fault ở phía fetch.

- Phân loại: USER_REPORTED_KNOWN_ISSUE; review: KNOWN_USER_REPORTED
- Kỳ vọng: Theo contract đã được mentor/người dùng cung cấp
- Quan sát: Known issue do người dùng cung cấp; không giả nhận đã tái hiện trong lượt hiện tại
- Ghi chú: Không quy toàn bộ bin cùng COV ID là bất khả thi; không tự miễn trừ hoặc xóa denominator.

## CAND_PMP_TOR_LOWER_LOCK — Locked TOR cho đổi lower bound khi entry trước OFF

- Phân loại: DUT_RTL_CANDIDATE; review: REVIEW_REQUIRED
- Kỳ vọng: Entry6 locked TOR phải khóa PMPADDR5 dù entry5 OFF
- Quan sát: Bản confirm kiểm lock/cfg/upper bound rồi thấy RTL đổi PMPADDR5, Spike giữ nguyên
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:1642`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_tor_lower_bound_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[0, 2]; ELF SHA256=60bbad78e8fddaf1770732f21b6f22a9998d3a6c8835fb4fdae2d030ce1b4a2c
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_tor_lower_bound_confirm_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[0, 2]; ELF SHA256=fb7cfe288c0c1eb60ea5082c4151225e3591e689aa8e5773ae9d27240473c661
- Ghi chú: FL-054/COV-061/TP-030. Guard dùng addr_mode của entry hiện tại; đây là nghi vấn nguyên nhân từ source, không sửa RTL hoặc tự coi mentor đã xác nhận.

## CAND_FCVT_SIGNED_MIN_NV — FCVT.W.D(-2^31) đặt NV trên RTL

- Phân loại: DUT_FP_FLAGS_CANDIDATE; review: REVIEW_REQUIRED
- Kỳ vọng: Kết quả -2^31 và fflags=0 với input biểu diễn chính xác và trong range
- Quan sát: Numeric result khớp, RTL fflags=0x10, Spike=0
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:443`; `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/vendor/openhwgroup/cvfpu/src/fpnew_cast_multi.sv:702`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fp_exact_boundaries_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[0, 1]; ELF SHA256=f88121549d21e729e0b52a4889a8bed1e56fc4d0137a8a0d56b6bff07f0136f7
- Ghi chú: Ngưỡng overflow exp>=INT_WIDTH-1 rồi special-case NV là nghi vấn cần review; chưa chứng minh bằng waveform/root-cause fix.

## CAND_ZEXT_H_SUPPORT — ZEXT.H và C.ZEXT.H bị RTL Illegal Instruction

- Phân loại: DUT_ISA_CONFIG_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: Opcode được yêu cầu trong Feature/Coverage Matrix và Spike extended ISA chấp nhận
- Quan sát: RTL trap trong các bài chứa ZEXT.H/C.ZEXT.H; các opcode khác được tách ra và PASS
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/decoder.sv`; `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/compressed_decoder.sv`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/extra_isa_corners_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[0, 124]; ELF SHA256=7340923cdb6a04134221eb69203f07850e51779267b0b00f1500e46c56c9e7db
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/zcb_corners_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[0, 13]; ELF SHA256=6613fd6b1dacca5d456cf3b4e6653b092986fb4b7ed25e720489b5513807e322
- Ghi chú: Cần phân loại revision/decoder/build/config; flag RVB/Zcb không tự chứng minh mọi opcode đã implemented.

## REF_PMP_OFF_READBACK — PMPADDR OFF readback khác nhau

- Phân loại: REFERENCE_CONFIG_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: Project G=1 đọc OFF/TOR với bit0=0
- Quan sát: RTL clear bit0, Spike giữ bit0 ở profile đang dùng
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:843`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_napot_lock_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[1, 0]; ELF SHA256=006dfa6be8601dc14ed4917eaab4b668e4d6c46f3b432f8aec40eafeac2fdf32
- Ghi chú: Chưa gọi là lỗi RTL. Bài NAPOT/lock độc lập đã PASS; không đổi expected để ép MATCH.

## REF_PMP_NA4_WARL — Unsupported NA4 WARL khác nhau

- Phân loại: REFERENCE_CONFIG_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: Project bỏ qua NA4 write và giữ entry trước
- Quan sát: RTL giữ cfg0x1f, Spike trả0x17 dù header ghi granularity8
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:2577`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/pmp_na4_warl_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[2, 0]; ELF SHA256=d3e634e689c4ccc24dad47189d14702a193afe2784cccbdd83edb8f9b0035602

## REF_HPM3_8_STORAGE — HPM3..8 storage chưa khớp reference

- Phân loại: REFERENCE_CAPABILITY_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: Event0: giá trị ghi vào counter implemented phải đọc lại được
- Quan sát: RTL selfcheck PASS, Spike trả0 sau write0x123403 và FAIL
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/perf_counters.sv:209`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/hpm3_8_storage_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[3, 0]; ELF SHA256=735a9e8edc1c1073ae2530baf02f7a456439d9879f5b923529d09b37c0b7df71
- Ghi chú: Không làm yếu oracle hoặc ghi đè giá trị đọc trên Spike; HPM gate-only tests được giữ riêng.

## REF_COUNTER_INHIBIT — mcountinhibit/frozen counters chưa khớp

- Phân loại: REFERENCE_CAPABILITY_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: CY/IR inhibit đọc lại5 và giữ frozen values
- Quan sát: RTL selfcheck PASS, Spike đọc mcountinhibit0 và FAIL
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/cycle_instret_frozen_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[1, 0]; ELF SHA256=ecc0eafef841840da4a08083b08f176b5d3ab608938eeb370bf5eb1c8ed84194
- Ghi chú: Không so sánh live cycle timing để suy ra core lỗi.

## REF_CACHE_CUSTOM_CSR — Custom cache CSR reference support

- Phân loại: REFERENCE_CAPABILITY_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: Reset1, write0/read0, all-ones write legalize1
- Quan sát: RTL selfcheck PASS; Spike trap Illegal Instruction on custom CSR and FAIL
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:799`; `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:1586`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/cache_control_csrs_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[1, 0]; ELF SHA256=d2147308bfc270a6cdc46ff0dadc4a703ce591c6e63c931397b2e41f47136e4e

## REF_FTRAN_CUSTOM_CSR — FTRAN reference support

- Phân loại: REFERENCE_CAPABILITY_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: FTRAN writable7 bits, đúng zero/all-one/walking-one
- Quan sát: RTL selfcheck PASS; Spike trap Illegal Instruction on custom CSR and FAIL
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:365`; `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/core/csr_regfile.sv:1010`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/ftran_patterns_20261101`; status=MISMATCH_OR_RUN_FAILURE; rc[Spike,RTL]=[1, 0]; ELF SHA256=0c7f54c8ed9446d47fdb8bf9accfd3676a50dd85f93eaf2473f9db5b48a6f839

## MONITOR_FENCEI_VISIBILITY — FENCE.I code mới chạy đúng nhưng native visibility bin MISS

- Phân loại: COVERAGE_MONITOR_REVIEW; review: REVIEW_REQUIRED
- Kỳ vọng: RVFI có retire instruction bytes đúng với patch sau FENCE.I; native monitor nên phản ánh tình huống theo contract
- Quan sát: Xem smc_trace_audit.json: independent ordered-retire observation và actual native counter
- Source để review: `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv`; `/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/cva6_cov_top.sv`
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fence_masks_smc_20261101`; status=MATCH_SCOPED; rc[Spike,RTL]=[0, 0]; ELF SHA256=565634f241854b17eabfd7efb8548bd0896ff3db35d7e6bdf3736edb49a1ed3b
- Evidence: `/home/kiman/fusiondv-cva6-integration-v110/experiments/manual_directed/fence_sd_patch_20261101`; status=MATCH_SCOPED; rc[Spike,RTL]=[0, 0]; ELF SHA256=5da1dba8af95946041b151dd846613d64b7211a52c5c01ad639ecb74d1d045d1
- Ghi chú: Functional test có thể PASS trong khi coverage miss; không gọi là core FENCE.I bug và không tự ghi HIT. Không yêu cầu stale instruction trước fence vì ISA cho phép old/new.
