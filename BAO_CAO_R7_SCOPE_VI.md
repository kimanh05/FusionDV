# FusionDV R7 local: scope mới, tri thức DUT và campaign Claude 6 vòng

Ngày 2026-11-08. Bản làm việc `~/fusiondv-r7-wip`. Không tạo ZIP hay bản phát hành. Dữ liệu R6 giữ nguyên: `check_r7_offline.py` báo 0 tệp bằng chứng R6 bị đổi hoặc thiếu, và R6 checkpoint vẫn 2020 / 1664 / 1623.

## 1. Tóm tắt

| Mục | Kết quả |
|---|---|
| 99 bin `ignore_bins` | Loại 85 (54 CONFIRMED_NA, 31 CONFIRMED_IGNORE). Giữ 14 để xem xét (13 PENDING_REVIEW, 1 KNOWN_RTL_ISSUE). |
| Mẫu số | 2020 → 1935. Không bin nào trong 85 bin bị loại từng được observed hay validated, nên tử số không đổi. |
| Checkpoint mới | Observed 1664/1935 = 85,99%. Đã chứng minh 1539/1935 = 79,53%. Tính cả pending: 1624/1935 = 83,93%. |
| Tri thức cho agent | `configs/wt_dut_knowledge.json`: 9 quy tắc VERIFIED, 23 dòng khác biệt Viettel/DUT, 36 known issue gắn theo bin, mỗi dòng đều mang nhãn trạng thái. |
| Campaign Claude | 6 vòng: 4 bin validated mới so với checkpoint, 2 vòng chặn có lý do, 1 vòng DUT fail do lỗi RTL đã biết (KI-FCVT-NV). |
| Đối chứng deterministic | Cùng checkpoint và ngân sách: 0 bin (cả 6 vòng `TARGET_NOT_HIT`). |
| So với benchmark Claude +4 trước | Cùng 4 bin, không có bin mới. Khác biệt nằm ở vòng 4–6: không còn tốn vòng cho bin N/A, và có thử ứng viên do tri thức gợi ý. |

Bốn bin của campaign **chưa được gộp vào checkpoint**. Việc gộp cần bạn quyết định. Nếu gộp, kết quả là 1543/1935 = 79,74%, hoặc 1628/1935 = 84,13% nếu tính cả pending.

## 2. Phân loại 99 bin `ignore_bins`

Nguồn danh sách: `r7/provenance/oracle_classes_notes.json`, mục `source_ignored_policy_included`, đúng 99 bin. Đầu ra:

- Kết quả phân loại nằm trong `configs/wt_scope_r7.json`.
- Phân tích chi tiết nằm trong `r7/scope/ignore_set.json`, `classify_isa.json` và `classify_priv.json`.
- Hiệu ứng lên các con số được ghi trong `r7/scope/scope_effect.json`.

Mỗi bin đã được đối chiếu với:

- khai báo SV trong `r7/build/src-r7/src/cov`;
- logic sampler (`cva6_cov_pkg.sv`);
- RTL: decoder, `csr_regfile` (mask của medeleg và mideleg, trap target) và `compressed_decoder`;
- cấu hình `cv64a6_imafdc_sv39` WT và spec RISC-V.

Kiểm tra trùng lặp: 31 khai báo ignore phủ 298 bin native. Trong đó 99 bin thuộc policy include (chính là 99 bin này), và 199 bin còn lại đã bị loại từ trước (193 N/A, 6 native ignore). 85 bin bị loại mới không trùng với 199 bin cũ.

Không có bin nào thuộc TESTBENCH_LIMIT hay UNREACHABLE_UNPROVEN. Không bin nào bị loại chỉ vì khó hit, thiếu generator, thiếu oracle hoặc bị nghi có lỗi RTL.

### 2.1. 85 bin bị loại khỏi mẫu số

| Loại | Khai báo | Số bin | Bin | Lý do (tóm tắt, chi tiết và bằng chứng trong `wt_scope_r7.json`) |
|---|---|---|---|---|
| CONFIRMED_IGNORE | `f_ext_cov.sv:130`, `d_ext_cov.sv:115` | 16 | FMV_W_X, FMV_X_W, FMV_D_X, FMV_X_D × {zero, min, max, just_below/above} | FMV chỉ chép bit thô, không làm tròn và không kiểm phạm vi, nên lớp biên số nguyên không có nghĩa. Tiêu chí đóng của FMV là bảo toàn bit. |
| CONFIRMED_IGNORE | `atomic_cov.sv:64-67` | 3 | AMO/LR/SC × BootROM_no_AMO_no_LRSC | Loại phạm vi có chủ ý (comment tại dòng 62-63). BootROM không phải đích atomic. |
| CONFIRMED_IGNORE | `atomic_cov.sv:69-71` | 12 | aqrl_{00,01,10,11} × {BootROM, MMIO, cache_controlled} | Cross `aq_rl_main_ram` chỉ yêu cầu RAM chính (comment dòng 68). |
| CONFIRMED_NA | `compressed_cov.sv:48` | 3 | c_addi16sp/c_addi4spn/c_lui × zero | Encoding reserved theo spec. Decoder CVA6 báo illegal. |
| CONFIRMED_NA | `compressed_cov.sv:54` | 20 | c_addi4spn, c_addw, c_and, c_andi, c_or, c_srai, c_srli, … × {SP_x2, other_legal_GPR} | Trường rd′ chỉ có 3 bit, nên đích luôn là x8–x15. Sampler `c_regs` cũng chỉ ra CR_COMPACT. |
| CONFIRMED_NA | `compressed_cov.sv:57` | 2 | c_addi16sp × {compact, other} | Đích của C.ADDI16SP luôn là x2. |
| CONFIRMED_NA | `compressed_cov.sv:59` | 2 | c_nop × {SP_x2, compact} | C.NOP theo định nghĩa có rd = x0. |
| CONFIRMED_NA | `compressed_cov.sv:61` | 1 | c_lui_x_SP_x2 | C.LUI với rd = x2 chính là C.ADDI16SP. |
| CONFIRMED_NA | `d_ext_cov.sv:115` | 1 | FCVT_D_S_x_just_below_min_or_above_max | Chuyển S→D mở rộng, không bao giờ tràn. |
| CONFIRMED_NA | `d_ext_cov.sv:116`, `f_ext_cov.sv:131` | 8 | FCVT_{D,S}_{W,WU,L,LU} × just_below_min_or_above_max | Nguồn là số nguyên, không bao giờ nằm ngoài phạm vi của kiểu của nó, và phạm vi FP đích lớn hơn 2^64. |
| CONFIRMED_NA | `csr_cov.sv:64` | 3 | unimplemented × {M,S,U} × commit | Mọi địa chỉ CSR ngoài bảng đều gây ILLEGAL_INSTR, nên không thể commit. |
| CONFIRMED_NA | `csr_cov.sv:65-66` | 2 | WARL_noop × {S,U} × commit | Các CSR WARL no-op đều thuộc mức M. Truy cập từ S/U sẽ trap. |
| CONFIRMED_NA | `exception_cov.sv:73-76` | 2 | ECALL M→S, S→S | Trap không bao giờ hạ quyền. Trên RTL, trap ở M giữ ở M (`csr_regfile.sv:1752`). medeleg[11] không ghi được. |
| CONFIRMED_NA | `interrupt_cov.sv:75-77` | 6 | MEIP/MSIP/MTIP × delegated | Mask ghi của mideleg chỉ gồm SSIP/STIP/SEIP. Bit 3/7/11 chỉ đọc và luôn bằng 0. |
| CONFIRMED_NA | `privilege_cov.sv:45-47` | 1 | MRET_to_M_x_required_and_observed | Nghĩa vụ xóa MPRV chỉ có khi xRET về mức thấp hơn M. Sampler cũng loại trừ cấu trúc này (`post != M`). |
| CONFIRMED_NA | `trap_cov.sv:52-55` | 3 | stvec × {MEIP, MSIP, MTIP} | Ngắt M không thể ủy quyền, nên luôn đi qua mtvec. |

### 2.2. 14 bin giữ trong mẫu số để xem xét

| Bin | Loại | Lý do chưa loại |
|---|---|---|
| c_slli_x_zero, c_srli_x_zero, c_srai_x_zero | PENDING_REVIEW | Ignore coi shamt = 0 là illegal, nhưng RV64C định nghĩa đây là HINT hợp lệ. CVA6 retire bình thường. Cả ba **đã observed và validated** (KEEP). |
| c_nop_x_non_corner_legal | PENDING_REVIEW | C.NOP với imm ≠ 0 là HINT hợp lệ. Bin đã observed và validated (KEEP). |
| c_nop_x_min_legal, c_nop_x_max_legal | PENDING_REVIEW | Ignore mâu thuẫn với spec, và sampler hiện không tạo được hai bin này (`c_imm_range` cho C_NOP có mn = mx = 0). Bỏ ignore cũng không làm chúng hit được. |
| FCVT_S_D × {zero, min, max, just_below/above} | PENDING_REVIEW | `boundary_class` chỉ định nghĩa cho chuyển đổi số nguyên. S↔D có ngữ nghĩa phạm vi thật, còn plan COV-029 không định nghĩa “applicable”. |
| FCVT_D_S × {zero, min, max} | PENDING_REVIEW | Như trên. Zero vẫn đạt được về giá trị, nên không phải N/A. |
| MPP_x_value_2 | KNOWN_RTL_ISSUE | Ý định ignore đúng spec (MPP = 2 là reserved), nhưng RTL không legalize MPP nên bin đạt được nhờ lỗi. Phải giữ để không che lỗi. |

Bốn bin HINT đã được credit vẫn nằm trong tử số. Nếu sau này quyết định loại chúng, tử số phải giảm theo.

## 3. Scope, mẫu số và tỷ lệ

| Trạng thái | Mẫu số | Observed | Đã chứng minh (R7 gate) | Tính cả pending | R6 validated |
|---|---|---|---|---|---|
| R6 phát hành (giữ nguyên) | 2020 | 1664 (82,38%) | — | — | 1623 (80,35%) |
| R7 trước khi đổi scope | 2020 | 1664 (82,38%) | 1539 (76,19%) | 1624 (80,40%) | 1623 (80,35%) |
| **R7 sau khi đổi scope (checkpoint mới)** | **1935** | **1664 (85,99%)** | **1539 (79,53%)** | **1624 (83,93%)** | 1623 (83,88%) |

Cách thực hiện trong mã:

- `cva6_hole_analysis.baseline_r7()` trừ các bin trong `wt_scope_r7.json`.
- Hàm này từ chối nạp nếu có bin bị loại mà category không phải CONFIRMED_IGNORE hoặc CONFIRMED_NA.
- `baseline_r6()` không đổi.
- `credit_bins()` chỉ credit trong scope, nên bin đã loại không bao giờ được cộng.

## 4. Tri thức DUT đưa vào agent

Tệp nguồn:

- `r7/knowledge/known_issues.json`: 50 mục, 23 nguồn tìm thấy, 8 nguồn thiếu.
- `r7/knowledge/dut_profile.json`: 49 hạng mục so sánh.

Tệp sinh ra là `configs/wt_dut_knowledge.json`, dựng bằng `r7/knowledge/build_agent_knowledge.py`. Mỗi lượt planner:

- gửi phần `dut_knowledge` (quy tắc và profile);
- gắn `known_issues` theo từng target, mỗi dòng mở đầu bằng trạng thái;
- đưa SHA của tệp tri thức vào `packet_sha256` và `campaign_config.json`. Tệp đổi giữa campaign thì vòng sau bị chặn.

System prompt nói rõ: chỉ VERIFIED là sự thật, còn DOCUMENTED_ONLY và UNVERIFIED chỉ là gợi ý. Packet thực tế có kích thước 11,7–12,7 KB, dưới ngân sách 16,5 KB.

**Tài liệu Known Issues gốc của mentor (ngày 2026-10-23) không tìm thấy.** Chỉ có các bản dẫn xuất: `known_issues_v1.json`, `reports/mentor_coverage_20261102/known_issues.tsv` và `reports/mentor_issues/ISSUES_VI.md`. Các mục khác cũng thiếu:

- `evidence/replay_summary.json` và `evidence_wsl.tar.gz`;
- 6 run `r5-development`;
- phân xử độc lập cho các dòng OF/UF của FDIV/FSQRT.

### 4.1. Lỗi RTL đã xác minh (VERIFIED)

| ID | Nội dung | Hệ quả khi lập kế hoạch |
|---|---|---|
| KI-042 | MRET/SRET không xóa MPRV khi về mức thấp hơn M | Bin MPRV-clear chỉ hit được qua chính deviation, nên run bị hủy. |
| KI-071, KI-060 | LR được decode như store: cause 6/7/15 thay cho 4/5/13. LR trên vùng PMP chỉ đọc bị fault. | Không nhắm các bin LR fault và LR_Ronly_allow. |
| KI-074 | xtval chứa encoding lệnh khi ECALL/EBREAK | Không nhắm các bin tval tương ứng. |
| KI-044 | stvec vectored không bị ép căn 256 B | Luôn căn stvec theo 256 B. |
| KI-065 | VA non-canonical gây access fault thay cho page fault | Tránh VA non-canonical. |
| KI-PMP-TOR | TOR bị khóa không khóa pmpaddr[i] khi entry i không phải TOR | Tránh ghi pmpaddr[i] trong trường hợp này. |
| KI-MPP2 | mstatus.MPP nhận giá trị 2 | Không ghi MPP = 2. |
| KI-ZEXTH | ZEXT.H/C.ZEXT.H dạng RV64 decode thành illegal | Không nhắm hai bin này. |
| KI-FCVT-NV | FCVT.W/L đặt NV khi gặp INT_MIN. **Mở rộng bởi campaign này:** mọi \|x\| ≥ 2^31 đều đặt NV dù làm tròn ra INT_MIN. | Xem mục 5.4. |
| KI-DIVSQRT-RM, KI-DIVSQRT-BOX | FDIV/FSQRT làm tròn sai với RDN/RUP/RMM. FSQRT.S với toán hạng chưa NaN-box trả +0. | FDIV/FSQRT chỉ dùng RNE/RTZ và toán hạng đã NaN-box. |

### 4.2. Nghi lỗi RTL, chưa xác minh (DOCUMENTED_ONLY)

- **SI-DIVSQRT-FLAGS:** OF/UF của FDIV/FSQRT khác Spike, chưa có phân xử bên nào đúng.
- **SI-UNMAPPED:** truy cập `0x5000_0000`: harness trả lỗi AXI, RTL vẫn retire, còn Spike trap. Chưa phân định đây là lỗi RTL hay harness.
- **KI-082, KI-084:** liên quan debug, nằm ngoài scope.

### 4.3. Giới hạn testbench và oracle (VERIFIED)

- **OL-SPIKE-ISA:** chuỗi ISA của Spike thiếu Zicond, Zcb, fence.t và các CSR tùy biến.
- **OL-MICROARCH:** sự kiện vi kiến trúc không có tham chiếu.
- **OL-BOOT:** cửa sổ so sánh bắt đầu từ `0x8000_0000`.
- **OL-PLATFORM:** memory map của harness khác của Spike.
- **OL-COUNTERS:** giá trị counter và HPM không có tham chiếu.
- **OL-PMP-G:** G = 1 nhưng Spike chạy không có `--pmpgranularity`.
- **OL-MISA, OL-IDCSR:** misa và các CSR ID cần oracle riêng.
- **OL-IRQ:** test ngắt phải đọc mip.
- **OL-VOID:** 36 bin PENDING chỉ hit trong các run bị hủy.
- **TL-HOOKS:** hook `tb_fault_setup_*` không có bộ ghi.
- **TL-DEBUG:** DUT chạy với `+debug_disable`.

### 4.4. Khác biệt giữa tài liệu Viettel (VtCPU) và CVA6 PULP mã nguồn mở đang chạy

| Mảng | Tài liệu Viettel | DUT đang chạy | Trạng thái |
|---|---|---|---|
| Cấu hình | `cv64a6_sc_imafdc_sv39_wb` | `cv64a6_imafdc_sv39` WT. Biến thể “sc” không có trong cây mã nguồn. | DIFFERENT, nội dung bản “sc” UNVERIFIED |
| ISA | Zbb và Zcb hỗ trợ ZEXT.H | ZEXT.H dạng RV64 và C.ZEXT.H không decode được | DIFFERENT (xem KI-ZEXTH) |
| PMP | 16 entry | 8 entry, entry 8–15 đọc ra 0. Spike `--pmpregions=8`. | DIFFERENT |
| Superscalar | issue ≤ 2, retire ≤ 2 | ISSUE_WIDTH = 1, 2 cổng commit | DIFFERENT |
| Cache | WB | WT D-cache. Không có dirty eviction hay flush khi FENCE. HPDcache biên dịch nhưng không được elaborate. | DIFFERENT / DUT_ONLY |
| Interrupt | PLIC tích hợp | Chỉ `apb_timer` (`0x1800_0000`) cấp nguồn PLIC [6:3] | UNVERIFIED (phía VtCPU) |
| CSR | — | CSR 0x7C2 chỉ có trên DUT. CVXIF bật, nên custom-1/2 có thể không trap. | DUT_ONLY |
| HPM | không có mã sự kiện | 22 bộ chọn sự kiện, không có tham chiếu giá trị | DUT_ONLY |
| Memory map | UART `0x1002_0000`. Có vùng CC, reset, clock, peripheral. | UART tại `0x1000_0000`. CC/reset/clock/peripheral không được map. PLIC_end lệch một. CLINT dài `0xC0000`. | DIFFERENT / DOC_ONLY |
| PMA phía dữ liệu | Truy cập vùng không map gây access fault | Đường dữ liệu chỉ kiểm PMP. Theo đọc mã, lỗi decode có thể không trap; runtime UNVERIFIED. | DIFFERENT |
| Sampler | — | Sampler biên dịch memory map của tài liệu VtCPU, không phải của TB DUT (93 bin) | DIFFERENT |
| Privilege, Sv39, misa/ID, debug CSR | — | Khớp tài liệu ở mức RTL | SAME (26 mục) |

Ánh xạ Coverage Matrix: 40 dòng ánh xạ một phần, 49 dòng không ánh xạ, **không dòng nào được xác minh**. Agent chỉ được dùng COV/FL/TP như gợi ý.

## 5. Campaign Claude 6 vòng

Lệnh chạy (đầu ra tại `r7/runs/scope_r7/claude`):

```
bash run.sh campaign --post-r7 --wt-evidence wt_evidence.json --rounds 6 --plateau 0 --timeout 90 \
  --llm-timeout 240 --seconds 1500 --max-cycles 30000 --agent-retries 1 --agent-fallback stop \
  --provider claude-code --model claude-opus-5-5
```

- Agent: `claude-code`, không có fallback (`--agent-fallback stop`).
- Tổng thời gian 138 s, trong đó suy luận 123,8 s.
- 6 lần gọi model, không lần nào bị validator từ chối. Chi phí theo giá niêm yết 0,68 USD.
- Không vòng nào đưa bin đã loại vào danh sách target: kiểm tra trên mọi `selector_context.json` cho 0 giao.
- Mỗi vòng lưu đủ prompt (`decision_0_request.json`), phản hồi, quyết định, testcase, ELF, trace DUT và Spike, delta coverage và thời gian.

| Vòng | Target | Quyết định | Backend | Stimulus (do Claude viết) | Gate | Bin validated | Thời gian |
|---|---|---|---|---|---|---|---|
| 1 | FCVT_S_W_x_max_in_range | EXECUTABLE | DirectedFP | `fcvt.s.w` với 0x7FFFFFFF, 6 case gồm RNE/RTZ/RDN/RUP/RMM/DYN | PASS_SCOPED | FCVT_S_W_x_max_in_range | 25,3 s |
| 2 | FCVT_WU_S_x_min_in_range | EXECUTABLE | DirectedFP | `fcvt.wu.s` với 0,25 / 0,5 / 0,75 / 0,99999994 / subnormal nhỏ nhất, 6 case đều làm tròn về 0 | PASS_SCOPED | FCVT_WU_S_x_min_in_range | 23,3 s |
| 3 | FCVT_S_WU_x_min_in_range | EXECUTABLE | DirectedFP | `fcvt.s.wu` với 0, 7 case | PASS_SCOPED | FCVT_S_WU_x_min_in_range, FCVT_S_WU_x_zero | 20,1 s |
| 4 | FCVT_LU_D_x_max_in_range | BLOCKED_NEEDS_EXTENSION | — | Không có. Double lớn nhất dưới 2^64 cho ra …F800. | — | — | 21,9 s |
| 5 | FCVT_W_D_x_min_in_range | EXECUTABLE | DirectedFP | `fcvt.w.d` với −2147483648,5 và −2147483647,5, 8 case | DUT_NOT_COMPLETED | — | 26,0 s |
| 6 | FCVT_L_D_x_max_in_range | BLOCKED_NEEDS_EXTENSION | — | Không có. Double lớn nhất dưới 2^63 là 2^63−1024. | — | — | 21,4 s |

Lý do chặn ở vòng 4 và 6 là lập luận của Claude, khớp với ghi chú SN-FCVT-REACH (UNVERIFIED). Lập luận này chưa được chứng minh hình thức.

### 5.1. Stimulus có thật sự vào ELF và được thực thi không

`r7/tools/stimulus_trace.py` cho kết quả trong `r7/runs/scope_r7/stimulus_trace_claude.json`. Ở vòng 1, 2, 3, mọi kiểm tra đều đạt:

- `testcase.json` khớp từng toán hạng, rm và frm với `stimulus_plan` của Claude;
- `program.S` nạp đúng toán hạng trước mỗi lệnh đích, đúng thứ tự;
- ELF mà DUT và Spike chạy chính là `program.elf` đã sinh (SHA khớp `replay_inputs.json`);
- Spike thực thi lệnh đích 6, 6 và 7 lần, tức một lần mỗi case;
- DUT retire cùng PC và encoding đó, và toán hạng của case được ghi vào thanh ghi trước mỗi lần thực thi.

Ở vòng 5, DUT dừng sau case 1 nên chỉ kiểm được case đó. Toán hạng `0xc1e0000000100000` được nạp vào x17, rồi f15, rồi `fcvt.w.d`.

Đối chứng: nhánh deterministic dùng toán hạng mặc định (0x1, 1.0). ELF của nó khác hẳn: ví dụ FCVT_S_W_x_max_in_range có SHA `e57cf4e0…` so với `401eeec5…` của Claude. Nhánh này chạy PASS nhưng gate báo `TARGET_NOT_HIT`. Như vậy chính toán hạng do Claude chọn đã quyết định việc hit.

### 5.2. Bằng chứng cho từng bin validated

| Bin | Vòng / SHA ELF | Số hit native | Commit DUT/Spike | Oracle |
|---|---|---|---|---|
| `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_W_x_max_in_range` | r1 / `401eeec5bc47…` | 6 | 89/89, tohost 1/1 | COMMIT_FLOW, GPR, FPR, STORE, FFLAGS, CSR_STATE đều PASS. Không có deviation. |
| `…FCVT_WU_S_x_min_in_range` | r2 / `3d530eb188df…` | 6 | 75/75, tohost 1/1 | Như trên |
| `…FCVT_S_WU_x_min_in_range` | r3 / `f3e7e4ab18ce…` | 7 | 93/93, tohost 1/1 | Như trên |
| `…FCVT_S_WU_x_zero` | r3 (cùng ELF) | 7 | 93/93, tohost 1/1 | Như trên |

Kiểm tra độc lập: `r7/tools/recompute_arm.py` kiểm lại hash mọi bằng chứng, tính lại gate và các lớp oracle từ trace, rồi tính lại delta từ checkpoint 1935. Kết quả khớp 100% cho cả hai nhánh: Claude 1664/1543, deterministic 1664/1539. Chi tiết trong `recompute_claude.json` và `recompute_det.json`.

Bốn bin này đều đã observed từ trước (observed giữ 1664) và nay được validated.

### 5.3. Nhánh deterministic đối chứng

Nhánh chạy từ cùng checkpoint, với cùng flags và ngân sách; đầu ra tại `r7/runs/scope_r7/det`. 6 vòng EXECUTABLE với toán hạng mặc định, cả 6 đều `WITHHELD [TARGET_NOT_HIT]`. Kết quả 0 bin, 10,5 s.

### 5.4. Mismatch ở vòng 5: phân loại, RTL không sửa

Bằng chứng nằm trong `r7/runs/scope_r7/mismatch_r5/`: `classification.json` và `spike.log` (Spike chạy lại trên cùng ELF `ac075fd7…`).

| | Kết quả | fflags |
|---|---|---|
| DUT R7 (`62842db5…`) | `0xffffffff80000000` | `0x10` (NV) |
| Spike | `0xffffffff80000000` | `0x01` (NX). Cả 8 case PASS, tohost = 1. |
| Python (`cva6_fp_ref`) | `0xffffffff80000000` | `0x01` |

Phân loại: **KNOWN_RTL_ISSUE, họ KI-FCVT-NV mở rộng.**

- `fpnew_cast_multi.sv:443` đặt `of_before_round` khi exponent ≥ 31.
- Vì vậy, với −2147483648,5 RTZ, RTL đặt NV dù kết quả INT_MIN biểu diễn được. Spec chỉ yêu cầu NX.
- Trước đây bằng chứng chỉ có cho INT_MIN chính xác, trên binary cũ. Nay có bằng chứng runtime trên DUT R7.

Hệ quả cho bin:

- Self-check thất bại ở case 1, nên các case 5–7 (−2147483647,5, \|x\| < 2^31, có thể hit bin mà không bật NV) **chưa bao giờ chạy**.
- Khả năng đạt FCVT_W_D_x_min_in_range trên DUT vẫn là UNVERIFIED.
- Bin không được credit gì.

Sau campaign, `wt_dut_knowledge.json` đã được bổ sung bằng chứng này. Bản campaign đã dùng được giữ tại `r7/runs/scope_r7/wt_dut_knowledge.used.json` (SHA `1ab06cfa…`, khớp `campaign_config.json`).

## 6. So với benchmark Claude +4 trước

Hai lần chạy dùng mẫu số khác nhau (2020 và 1935), nên **không so sánh trực tiếp phần trăm**. So theo số bin tuyệt đối và hành vi:

| | Benchmark trước (`r7/runs/fair_r7/claude`) | Lần này (`r7/runs/scope_r7/claude`) |
|---|---|---|
| Checkpoint | 1664 / 1539, mẫu số 2020 | 1664 / 1539, mẫu số 1935 |
| Bin validated | +4 | +4, cùng 4 bin |
| Vòng 1–3 | Như lần này | Như lần trước |
| Vòng 4–6 | Chặn FCVT_D_LU và FCVT_D_W just_below (nay là CONFIRMED_NA, không còn được đề xuất). Chặn LU_D max. | Chặn LU_D max. Thử W_D min theo gợi ý tri thức, gặp lỗi RTL. Chặn L_D max. |
| Thời gian / chi phí | 101 s / 0,48 USD | 138 s / 0,68 USD (packet lớn hơn khoảng 4 KB do có tri thức) |
| Deterministic | 0 bin | 0 bin |

Kết luận: không có bin validated nào mới so với benchmark trước. Bốn bin là tái lập của kết quả cũ (benchmark trước cũng không được gộp vào checkpoint). Giá trị thêm của lần chạy này:

- scope sạch, không lãng phí vòng cho bin N/A;
- tri thức được agent sử dụng: vòng 5 viện dẫn KI-FCVT-NV và chọn đúng ứng viên;
- có bằng chứng runtime mới cho lỗi FPU.

## 7. Lỗ hổng còn lại

Sau campaign còn 392 bin chưa được chứng minh trong mẫu số 1935, nếu chấp nhận 4 bin. Chi tiết trong `r7/runs/scope_r7/result.json`.

| Nhóm | Số bin | Lý do chưa đạt |
|---|---|---|
| PENDING: đã được R6 credit nhưng R7 gate chưa chứng minh | 85 | MICROARCH 41 (không có tham chiếu vi kiến trúc). ONLY_IN_VOID_RUNS 36 (chỉ hit trong run bị hủy; có thể chứng minh lại bằng run sạch, nhưng agent không có hole evidence cho chúng). OUTSIDE_COMPARE_WINDOW 2, kết hợp 5+1. |
| NEEDS_HARNESS | 97 | Chủ yếu `cg_memory_map` (93): sampler dùng map VtCPU (UART `0x1002_0000`, CC, reset/clock/peripheral), không có slave trên TB DUT. 4 bin PMP. |
| UNKNOWN | 81 | memory_map 41, atomic 9, exception 8, interrupt 6, privilege 5, trap_vector 5, … chưa có phân tích reachability |
| NEEDS_GENERATOR | 69 | `cg_fence_t` 68 (lệnh tùy biến ngoài ISA của Spike, cần oracle riêng), compressed 1 |
| NEEDS_ORACLE | 36 | fp_ctrl 10 (OF/UF của FDIV/FSQRT chưa phân xử), perf 6, interrupt 6, exception 4, sv39 4, csr 3, … |
| FP boundary trong tầm backend DirectedFP | 10 | 6 bin max_in_range có thể không đạt được về toán học (UNVERIFIED). 3 bin min_in_range bị KI-FCVT-NV chặn. Còn FCVT_W_D_x_min_in_range: ứng viên duy nhất, cần thử lại với các case \|x\| < 2^31 đặt trước. |
| UNREACHABLE_PROVEN (R5) | 8 | FCVT_S_D/D_S (7 bin này cũng thuộc nhóm 14 bin xem xét), Direct_x_PC_equals_BASE_plus_4xcause |
| BLOCKED_KNOWN_BUG | 3 | ZEXT_H, C_ZEXT_H (KI-ZEXTH), LR_Ronly_allow (KI-060) |
| SAMPLER_NATIVE_MISMATCH | 3 | c_nop min/max (sampler không tạo được), MPP_x_value_2 (KI-MPP2) |

## 8. Thay đổi mã và kiểm thử

Thay đổi mã:

- **`cva6_hole_analysis.py`:** thêm `r7_exclusions()`. `baseline_r7()` trừ scope và kiểm category.
- **`cva6_wt_planner.py`:**
  - thêm `load_knowledge()` và `known_issues()`;
  - `packet()` và `model_packet()` mang `dut_knowledge` và `known_issues`;
  - system prompt có phần quy tắc trạng thái;
  - tham số `total` bằng mẫu số.
- **`cva6_campaign_wt.py`:**
  - truyền tri thức vào packet;
  - ghim SHA tri thức, scope và checkpoint trong config;
  - `total = len(scope)`;
  - **sửa lỗi resume:** vòng DUT fail lưu `counts={}` nhưng trước đây resume báo “no replay record”. Lỗi này lộ ra khi resume nhánh Claude.
- **Công cụ mới:**
  - `r7/knowledge/build_agent_knowledge.py`
  - `r7/scope/scope_effect.py`
  - `r7/tools/stimulus_trace.py`
  - `r7/tools/recompute_arm.py`
- **Test mới (7, và mở rộng 1 test checkpoint có sẵn):**
  - mẫu số 1935, R6 vẫn 2020;
  - 85 bin bị loại thuộc đúng 99 bin, category hợp lệ;
  - scope có category chưa chứng minh bị từ chối;
  - bin đã loại không thể nhận credit;
  - bin đã loại không bao giờ được đề xuất làm target;
  - packet có tri thức và dưới 16,5 KB;
  - tri thức khớp nguồn và giữ trạng thái;
  - known issue theo target;
  - vòng DUT fail resume được.

Regression cuối: `tools/` chạy 337 test, OK (3 skip vì môi trường). `tests/` chạy 77 test, OK, với `PYTHONPATH=src/oracles:src/core:.`. Log ở `r7/regression/tools_venv_scope.log` và `tests_dir_scope.log`. `check_r7_offline.py` cho thấy bằng chứng R6 không đổi và pin DUT/Spike khớp.

Lưu ý:

- `verify_replay_r7.sh` chỉ dùng cho nhánh deterministic 2 vòng, nên không áp dụng cho nhánh Claude; `recompute_arm.py` thay thế cho việc này.
- Nhánh Claude cũ không resume được bằng mã đã sửa, vì config ghim SHA mã nguồn. Đây là hành vi đúng.

## 9. Cần bạn quyết định

1. Có gộp 4 bin của campaign này vào checkpoint không. Nếu gộp: 1543/1935 = 79,74%.
2. Xử lý 14 bin xem xét. Bốn bin HINT đã credit: nếu loại thì tử số giảm. FCVT S↔D cần định nghĩa “applicable” trong plan.
3. 11 bin eligible từ đợt audit trước vẫn chờ duyệt.
4. Đề xuất (chưa chạy): một vòng directed FCVT_W_D_x_min_in_range chỉ với các case \|x\| < 2^31, để kiểm giả thuyết UNVERIFIED. Cũng có thể cho backend chạy hết các case thay vì dừng ở lần self-check thất bại đầu tiên.
