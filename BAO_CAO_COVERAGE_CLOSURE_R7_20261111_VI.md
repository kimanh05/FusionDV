# FusionDV R7 — coverage closure audit và lộ trình >90%

Ngày 11/11/2026. Phân tích offline trên checkpoint R7 đóng băng; không chạy testcase, solver/formal, benchmark hoặc Codex inference từ script; không gọi Claude/OpenAI API, không khởi động ext1. Không sửa core/testbench/DUT/Spike, checkpoint, registry, oracle table hoặc kết quả cũ.

## 1. Kết luận quyết định hướng làm

Mục tiêu 1742/1935 cần **203 validated bin mới** so 1539 hiện tại. Tuy nhiên, **315/396 hole bị hợp đồng oracle hiện tại chặn**, vì yêu cầu MICROARCH hoặc SAMPLER_ONLY. `cva6_oracle.unmet()` luôn trả các lớp này là thiếu tham chiếu, ngay cả khi truyền status PASS. Đây là vấn đề bằng chứng validation, không phải bằng chứng RTL unreachable.

Ngay cả giả sử đóng được toàn bộ **81** hole không có rào cản này, trần số học vẫn chỉ là **1620/1935 = 83,72%**, thấp hơn 1742. Muốn đạt mục tiêu cùng denominator cần kiểm chứng độc lập được **ít nhất 122 hole hiện thuộc nhóm thiếu oracle**, và thực tế có thể cần nhiều hơn vì 81 hole còn lại chứa known bugs và mâu thuẫn sampler. Chạy Agent/backend lâu hơn không giải quyết được giới hạn này.

Không đề xuất bỏ lớp oracle, đổi denominator, cộng raw hits, cộng 85 pending hoặc cộng formal cover trực tiếp vào validated. Nếu giữ nguyên tuyệt đối hợp đồng validation hiện tại, >90% không khả thi bằng generation đơn thuần. Lộ trình phải có nhánh phát triển **oracle/checker được kiểm chứng và phê duyệt**, giữ nguyên hồ sơ R7 cũ, trước khi có thể cam kết >90%.

Có **11 hole vẫn mở ở checkpoint nhưng đã có bằng chứng đủ điều kiện trong audit `ledger.new_eligible`**. Đây là ưu tiên review/promotion bằng chứng, không cần bắt đầu bằng formal toàn core. Benchmark cũ có gain trên 5 trong số đó. Không bin nào được tự cộng trong phiên này.

## 2. Phạm vi và phương pháp

Artifact đầy đủ nằm ở `r7/review/coverage_closure_20261111/results_complete/`:

- `holes_396_compact.tsv`: một dòng cho mỗi hole, thuận tiện đọc/lọc.
- `holes_396.json` và `holes_396.tsv`: điều kiện sampler, nguồn/hash, oracle, known issues, testcase/historical hits, route hiện tại, đánh giá từng phương pháp, chi phí/độ tin cậy.
- `priority_20.json`, `priority_20.tsv`: 20 target ưu tiên cùng bằng chứng chi tiết.
- `summary.json`, `input_sha256.json`: tổng hợp và manifest input.

Lấy tập chuẩn bằng `scope - validated` từ loader R7 đã pin: đúng **396 ID duy nhất**, denominator 1935, validated1539, observed1664. Có 125 observed-but-unvalidated và 271 chưa observed trong baseline; không nhầm 125 với **85 PENDING** của audit. 85 bin đã loại khỏi denominator bởi scope R7 cũng là một tập khác với 85 PENDING.

Đã đọc toàn bộ 829 `r7/audit/*/summary.json`, ledger/provenance/corpus metadata, 50 Known Issues/Sampler Notes, inventory/crosswalk và directed result files. Bộ dữ liệu tài liệu có 89 COV, 82 FL, 47 TP. Crosswalk có **0 equivalence được verified**: tên feature/testplan dùng làm liên kết bối cảnh, không xác nhận VtCPU WB và CVA6 WT giống nhau. `dut_profile.json` chỉ ra khác biệt core config, memory map, PMP, HPM và reference.

Inventory R3/R4 cũ chỉ có **311/396** hole hiện tại. 85 hole còn lại được mở lại do pending audit. Vì vậy công cụ mới lấy declaration, coverpoint/cross, sample calls và sampler functions từ **`r7/build/src-r7/src/cov/*.sv` đóng băng cho cả 396**, không chỉ tái sử dụng label cũ. Parser tự giải đủ term cho 381; 15 cross HPM còn lại được chú thích quy tắc singleton array `hpm[k] = counter(k+3)` theo `bins hpm[]={[3:31]}` và cách đặt native bin đã ghi trong `r7/scope/ignore_set.json`. Các function/caller nguyên văn vẫn được giữ để review tiền điều kiện; việc parse được declaration không là bằng chứng có stimulus hợp lệ.

Có liên kết exact/family requested test cho 79 hole, raw hit trong audit cho 129 hole, và historical R7 campaign validated gain cho 5 hole. “Requested” không có nghĩa đã hit; “raw hit” không có nghĩa gate/oracle pass; 129 raw-hit audit bins không thay số observed125 của checkpoint. Không tìm thấy link được ghi **NO_LINK_FOUND_NOT_PROOF_NO_TEST**, không khẳng định chưa từng có test.

### Phân nhóm chính, không trùng để cộng số

| Nhóm chính | Số hole |
|---|---:|
| Thiếu oracle độc lập theo hợp đồng hiện tại | 315 |
| Known issue chặn routing/credit hiện tại | 18 |
| Thiếu scenario hoặc chưa giải rõ reachability | 26 |
| Mâu thuẫn predicate/native cần review | 10 |
| Audit ghi gate/reference blocker | 8 |
| Đã có audit eligible, chưa đưa vào checkpoint | 11 |
| Baseline có raw hit, chưa đủ proof hiện tại | 8 |
| **Tổng** | **396** |

Các rào cản phụ có thể chồng lấp; JSON giữ tags, known issues và lý do đầy đủ. Không lấy số nhóm chính làm đếm root cause độc lập.

### Theo feature group

| Group | Hole | Thiếu reference | Observed baseline | Pending audit |
|---|---:|---:|---:|---:|
| cg_atomic | 9 | 9 | 0 | 0 |
| cg_atomic_permission | 1 | 0 | 0 | 0 |
| cg_compressed | 3 | 0 | 0 | 0 |
| cg_csr | 21 | 17 | 19 | 16 |
| cg_d_ext_conv | 11 | 0 | 0 | 0 |
| cg_exception | 12 | 4 | 4 | 0 |
| cg_extra_isa | 2 | 0 | 0 | 0 |
| cg_f_ext_conv | 10 | 0 | 4 | 0 |
| cg_fence | 1 | 1 | 1 | 1 |
| cg_fence_t | 69 | 69 | 1 | 1 |
| cg_fp_ctrl | 10 | 10 | 10 | 0 |
| cg_interrupt | 15 | 0 | 9 | 3 |
| cg_memory_map | 151 | 147 | 17 | 15 |
| cg_perf | 22 | 20 | 22 | 16 |
| cg_pmp | 11 | 7 | 3 | 3 |
| cg_privilege | 5 | 0 | 0 | 0 |
| cg_reset_boot | 4 | 4 | 4 | 4 |
| cg_superscalar | 9 | 9 | 9 | 9 |
| cg_sv39 | 22 | 18 | 21 | 17 |
| cg_trap_context | 2 | 0 | 1 | 0 |
| cg_trap_vector | 6 | 0 | 0 | 0 |

### Diễn giải điều kiện và applicability

- **Memory map, 151 hole:** sampler lấy access range chứa đúng start/middle/end-minus-1, theo kind R/W/X/AMO/LRSC, translation off, trên retire hoặc một số access-fault traps. Default map trong `cva6_cov_pkg.sv:154–190` là matrix VtCPU, không phải toàn bộ map testbench thực. UART, CLINT, RAM boundary, control/reset/clock/peripheral có khác biệt. Không thể đồng nhất “sampler có nhãn device” với “device thật tồn tại”. Một boundary-access bin có thể được hit bằng access fault chính xác; một bin yêu cầu device/bus/debug behavior cần mô hình môi trường riêng. 147 bin thiếu reference; 4 còn lại không vì thế đều dễ đạt. Không gộp cả 151 thành unreachable.
- **fence.t, 69:** feature custom-0 và CSR pad/ceil/controller có trong RTL PULP; decoder/controller/CSR evidence ở `dut_profile.json` và frozen source. Thiếu generator contract và independent custom oracle, Spike hiện không làm golden cho custom opcode này. Cover state controller không tự chứng minh cache drain/reset semantics của CPU. Có thể chia nhóm field-pattern/CSR readback/sequence/effect, không gán tất cả là kiến trúc không áp dụng.
- **Sv39, 22:** có PTW/TLB samples, page size/alignment, A/D handling, scoped SFENCE, mapping visibility. 18 thiếu reference; nhiều raw hit đã có. Spike architectural comparison không tự kiểm PTW/TLB behavior. Old-mapping-before-fence không phải mọi implementation đều bắt buộc tạo stale hit; cần phân biệt allowed behavior với required behavior. Noncanonical VA có KI-065.
- **CSR21, perf22, fp_ctrl10:** cache CSR/ftran/HPM thực sự có trong DUT, nhưng custom state, cycle-dependent counters và implementation-dependent IDs không thể so naively với Spike mặc định. HPM native array index0 tương ứng HPM3, không phải HPM0. Counter inhibit cần hai lần đọc, trạng thái inhibit ổn định; nguyên văn `perf_cov.sv:98–123` được lưu từng row. Cache reset-read phải trước write đầu; DUT prologue có thể làm mất cửa sổ này.
- **Interrupt15, trap vector6, trap context2:** exact pending mask, enable/delegation, privilege, trap cause, vector alignment và post-trap CSR sample đều quan trọng. MEIP là nguồn ngoài, không được coi như bit writable bằng phần mềm. Các label `after_*_clear` của priority sampler chủ yếu encode mask tại trap, chưa tự chứng minh có thao tác clear trước đó. PC payload có KI-074 và thứ tự phân loại TV_ZERO/TV_VA/TV_ENC/TV_PC (`trap_cov.sv:105–114`), nên không được ưu tiên như một directed quick win.
- **Atomic9, permission1, PMP11, privilege5:** regions, permissions, trap priority và WARL khác nhau; LR faults/MPRV có known bugs. NA4 là **negative/WARL write-attempt test** trên core không hỗ trợ NA4, không phải feature N/A toàn bộ nhóm: `csr_regfile.sv:2577–2578` bỏ write NA4; Spike granularity effective chưa được xác minh. Không gọi proxy permission hiện có cho một target khác.
- **FP conversion21:** 7 cross S↔D có bnd_mask không emit; thêm các cực trị F→integer chịu giới hạn biểu diễn/rounding/NV và KI-FCVT-NV. Registry có route chỉ cho thấy opcode/profile có thể explore, không chứng minh operand tồn tại cho boundary đó. Dùng exact FP constraints để phân biệt thiếu operand với predicate bất khả thi, không bắn random vô hạn.
- **Compressed3:** C.EBREAK có exact encoding/trap scenario để thử sau kiểm tra oracle; 2 C.NOP min/max có mâu thuẫn ignore/native và `c_imm_range`/phân loại zero. Xem `r7/scope/scope_effect.json:kept_for_review`; không giải quyết bằng đổi seed, không tự loại denominator.
- **Superscalar9, reset4, fence.i1:** issue single-width không làm retire_2 mặc định N/A (hai commit ports); cần event checker độc lập. Reset samples ở boot thường ngoài compare window. Old-instruction-before-fence.i là hành vi cache có thể có, không bắt buộc mọi run phải thể hiện. Không lấy observed event làm architectural proof.
- **Extra ISA2:** ZEXT.H/C.ZEXT.H có decode deviation đã ghi; generator thêm opcode không sửa được DUT/reference contract. Giữ diagnostic tách credit.

10 mục sampler-conflict-review gồm 7 FP S↔D cross, 2 C.NOP min/max và Direct×PC=BASE+4*cause. Chỉ những mục có source predicate/ignore/classification mâu thuẫn mới được gắn tag; không dùng “không route” làm bằng chứng. Nhãn này là yêu cầu review, không phải kết quả UNSAT toàn core.

## 3. Hai mươi target ưu tiên

Nhóm A là **review evidence/promotion có điều kiện**, chưa tự cộng bin. Nhóm B là hypothesis scenario/reference có tiền điều kiện cụ thể, không hứa 9 gain thêm. Chi tiết nguồn/hash/test/run cho mỗi target nằm `priority_20.json`. Ước lượng dưới đây là **công sức kỹ sư, chưa đo**, không phải runtime solver hoặc xác suất thành công.

| # | Exact bin ID | Hướng xử lý / bằng chứng chính | Ưu tiên, công sức ước lượng |
|---:|---|---|---|
| 1 | `cg_exception.cp_store_exception_scenario.store_cause6_misaligned` | Audit eligible 8 supporters; review exact misaligned store + cause/EPC/memory oracle | A, 0.25–1 ngày review |
| 2 | `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_min_in_range` | Audit eligible; rs1 low32=0, integer→FP mask bật min cùng zero | A, 0.25–1 ngày |
| 3 | `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_zero` | Cùng operand scenario nhưng bin riêng; không đếm một testcase thành hai testcase | A, 0.25–1 ngày |
| 4 | `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_W_x_max_in_range` | Audit eligible; rs1 low32=0x7fffffff; PoC cast-module khả thi về quy mô | A, review trước; PoC 1–3 ngày |
| 5 | `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_WU_S_x_min_in_range` | Audit eligible; nonzero boxed FP32 → unsigned0, NV=0; PoC thứ hai | A, review trước; PoC 1–3 ngày |
| 6 | `cg_interrupt.cp_priority_pending_set.after_MSIP_clear_MTIP_selects_MTIP` | Audit eligible; pset=001000 tại trap, kiểm cause7/enable/CSR | A, 0.5–2 ngày |
| 7 | `cg_interrupt.cp_priority_pending_set.after_SSIP_clear_STIP_selects_STIP` | Audit eligible; pset=000001, cause5; không suy diễn clear history từ label | A, 0.5–2 ngày |
| 8 | `cg_memory_map.cp_access_type.AMO` | Audit eligible; exact atomic data event ở boundary/window hợp lệ | A, 0.5–2 ngày |
| 9 | `cg_memory_map.cp_access_type.LRSC` | Audit eligible; LR/SC scenario riêng, tránh known LR fault cases | A, 0.5–2 ngày |
| 10 | `cg_perf.cp_counter_scenario.mcountinhibit_IR0_counts` | Audit eligible; IR0, hai instret reads khác nhau; kiểm cùng inhibit state | A, 0.5–2 ngày |
| 11 | `cg_trap_context.cp_tval_payload_class.zero` | Audit eligible; TV_ZERO và TRAP_TVAL class, kiểm compare window | A, 0.5–2 ngày |
| 12 | `cg_compressed.cp_c_ctrl_opcode.c_ebreak` | 6 historical requested tests, chưa có audit hit; exact C.EBREAK và trap record, không kết luận simulator không hỗ trợ | B, 1–3 ngày |
| 13 | `cg_perf.cp_counter_scenario.mcountinhibit_IR1_stops_instret` | 8 audit hit runs nhưng không eligible; inspect blockers, hai reads bằng nhau với IR1 | B, 1–3 ngày |
| 14 | `cg_perf.cp_hpm_access.machine_write` | Có raw evidence; inhibit counter, write/readback HPM3..8, cần oracle riêng vì MICROARCH | B, 3–7 ngày cho contract |
| 15 | `cg_interrupt.cp_msip_eligibility_scenario.source_cleared_no_retrigger` | Có audit hit; source/deassert và đủ observation window, kiểm cause/pending independent | B, 1–5 ngày |
| 16 | `cg_pmp.cp_na4_attempt_outcome.write_attempted` | 2 requested tests, 6 audit hits; WARL negative test, đối chiếu reference granularity | B, 1–5 ngày cho cả NA4 family |
| 17 | `cg_pmp.cp_na4_attempt_outcome.A_field_unchanged` | Readback A field sau NA4 attempt; expected DUT drop-write, không tự sửa Spike | B, cùng family, không cộng công sức ba lần |
| 18 | `cg_pmp.cp_na4_attempt_outcome.no_trap` | CSR write không trap; cần tách CSR legality với readback difference | B, cùng family |
| 19 | `cg_csr.cp_id_csr.mvendorid` | Requested tests + audit hits; ID phụ thuộc implementation, phải giải reference/config mismatch | B, 1–3 ngày, không phải random thiếu opcode |
| 20 | `cg_csr.cp_id_csr.marchid` | Tương tự, không ép DUT/Spike ID bằng nhau bằng sửa pin | B, 1–3 ngày |

Các mục A không phải 11 bug mới, cũng chưa phải 11 gain chính thức. Nếu được duyệt evidence promotion tất cả thì tối đa từ1539→1550, còn thiếu192 để1742. Nhóm B không được Agent chọn như backend mới trước khi có binding/oracle hợp lệ.

## 4. Backend/generator hiện tại làm được đến đâu?

**DRVFuzz:** profile GENERAL/FP_CONVERSIONS, SDModel probability và supported knobs đã có; không seed được, không per-bin operand/opcode target, không branch/system/atomic và không privilege setup tùy ý. Chỉ 23 hole R7 có route khả dĩ qua registry chung; gọi nhiều hơn không mở gate315. Native guided Mode B không tự cấp exact-target steering cho Mode A.

**Cascade:** seeded control/data sequences, descriptor knobs; current CVA6 port không có RVC/AMO/privilege authorization, một số opcode có weight0. Có thể dùng explore cho route hợp lệ; không tự biến thành directed-MMU/interrupt backend. ELF/property phải được replay trên DUT đã pin, không thay bằng CVA6 fork của Cascade.

**RISC-V DV PyFlow:** adapter/reference arm đã có generation+compile+common replay, chưa được admit vào MAIN_BACKENDS/schema GPT. Historical local report ghi 3/5 test lỗi sinh, 40–230 s/test; không tái chạy để đo. Upstream mô tả Python/PyVSC và machine mode, không tương đương SV/UVM/VCS regression đầy đủ. Chọn test/constraint phải kiểm tra đúng `gen_test`, option mapping và ELF trước. [PyFlow README](https://github.com/chipsalliance/riscv-dv/blob/master/pygen/pygen_src/README.md)

**Directed/constraint generation:** phù hợp CSR/WARL, exact encoding, page tables, aligned vectors, FP operands. Hiện có nhiều directed assemblies/report và `cva6_wt_directed_fp.py`; một số legacy planner cho Agent viết FP stimulus, nhưng đó là **LLM_DIRECTED reference**, không phải hợp đồng Agent-only main đang dùng. Hướng phát triển là generator/solver có contract do kỹ sư kiểm chứng, Agent chỉ chọn target/knobs; không cho Agent tự viết operands/instruction thay backend.

**BMC proxy hiện có:** 7 registered properties (JALR even/odd, BEQ, PMP allow load/store, diagnostic TOR case, FCVT.D.W min); không phải BMCFuzz. Ở R7 **không có target registered/auto-eligible còn mở**. Không lấy các cover đã đóng đó làm PoC “gain mới”. Existing path dùng Yosys+slang, smtbmc Z3 cover depth2, witness→ELF→DUT/Spike→native target+oracle. Có thể tái sử dụng hạ tầng cho property mới, nhưng chưa có quyền gọi target chưa đăng ký.

Mỗi row của bảng396 có `method_assessments` cho DRVFuzz, Cascade, PyFlow, directed, constraint-based và formal. Trường potential là phương án thiết kế, không bằng chứng backend executable; `proposals_are_integrated=false` đánh dấu rõ.

## 5. Đánh giá BMCFuzz và phương án thay thế

### BMCFuzz trên CVA6

Upstream hiện nêu đánh giá NutShell/Rocket/BOOM, không có port CVA6 công bố trong README đã đọc. Không coi đó là bằng chứng không thể port. [BMCFuzz README](https://github.com/iscas-versys/BMCFuzz/blob/main/README.md)

Mã orchestrator dùng SimTop, CPU-specific RTL, VCD→register init và snapshot→fuzz loop. Với CVA6 cần khôi phục state/memory/prefix có thể replay từ reset, không chỉ nạp register tùy ý. Đây là hạng mục port/integration, không phải thay tên CPU. [BMCFuzz.py](https://github.com/iscas-versys/BMCFuzz/blob/main/BMCFuzz.py)

| Phần phụ thuộc được đọc | Việc phải làm cho CVA6 | Đánh giá |
|---|---|---|
| FormalTop/memory helpers trong Executor | Map valid/data/address của fetch/data interface và witness-to-memory | Chưa có binding CVA6 |
| Snapshot CSR/reg init + hierarchy | Map CSR, architectural/internal state, reset prefix, cache/TLB/memory | Sai mapping có thể sinh state không reachable |
| Coverage instrumentation | Liên kết structural/toggle points với native functional predicate và oracle của1935 | Không được thay numerator bằng toggle coverage |
| Fuzzer/LibAFL/snapshot loader | Adapter CVA6 reset/tohost/trace, memory devices, differential execution | Pin DUT cũ không cung cấp sẵn giao diện này |
| Solver/front end | Elaborate CVA6 packages/memories, cutpoints/assumptions, witness export | Không giả whole-core fit8GB |

`Executor.py` có signal hierarchy rules riêng ba core và worker policy `min(MAX_WORKERS, cpu_count)` với MAX_WORKERS=250; trên máy này cần thiết kế giới hạn một job thay vì dùng defaults. [Executor](https://github.com/iscas-versys/BMCFuzz/blob/main/Formal/Executor.py)

VCD parser có cache/TLB pattern khác theo NutShell/Rocket/BOOM và đặt tag state theo logic riêng; port phải xử lý coherence giữa state khởi tạo và memory, không sao chép regex sang CVA6 rồi coi tương đương. [VCD parser](https://github.com/iscas-versys/BMCFuzz/blob/main/SetInitValues/vcd_parser.py)

**Ước lượng kế hoạch, không phải số đo:** 2–6 engineer-weeks cho một port hẹp có snapshot/witness replay đáng tin, có thể lâu hơn cho whole-core/resource failures. Không chọn làm việc đầu tiên để tăng coverage. Mọi thử nghiệm port sau này phải ở tree/build riêng, được duyệt; không thay DUT hiện tại. Chưa clone/build/chạy BMCFuzz trong phiên này.

### Các phương án phù hợp máy8GB

| Hướng | Khả thi ban đầu | Điểm phải chứng minh | Công sức ước lượng chưa đo |
|---|---|---|---|
| Reduced targeted formal cover | Tốt nhất cho cast/PMP/CSR/controller nhỏ, reuse slang/Yosys hiện có | Assumptions không tạo witness giả; actual pinned RTL slice; lift thành ISA testcase | 1–5 ngày/property family đơn giản |
| Snapshot-guided bounded exploration | Có triển vọng sau khi có reachable prefix | Cache/TLB/CSR/memory state nhất quán, prefix replay được, no stale snapshot credit | 1–3 tuần cho một subsystem, không whole-core commitment |
| SMT/Z3 constraint-guided tests | Nhẹ hơn whole-core cho address/PTE/FP boundary/encoding | Model/predicate đúng, independent expected result, SAT witness không là coverage credit | 1–3 ngày/predicate family |
| MicroTESK | Có thể cho template/constraint generation, chưa tích hợp | ISA/config/runtime/toolchain/handler/tohost+oracle CVA6; không thay thế TB thiết bị | 1–2 tuần pilot hẹp, môi trường chưa xác minh |

SBY `mode cover` sinh trace tới cover statements; khác `bmc` kiểm assert bounded. Cover timeout hoặc không tìm thấy trong depth hiện tại không là proof unreachable. [SBY reference](https://symbiyosys.readthedocs.io/en/latest/reference.html)

Z3 bit-vectors phù hợp unsigned/signed arithmetic theo width; vẫn phải giữ đúng overflow/encoding và đối chiếu thực thi CPU. [Z3 guide](https://microsoft.github.io/z3guide/docs/theories/Bitvectors/)

MicroTESK dùng ISA specification và template Ruby; không được coi là CVA6 SoC oracle hoặc backend đã admit. [MicroTESK](https://github.com/ispras/microtesk)

File wrappers `yosys`, `yosys-smtbmc`, `sby`, `z3` có trong oss-cad-suite local; existing proxy dùng `yosys -m slang`. Chỉ kiểm tra source/file presence, **không chạy solver hoặc xác nhận mọi frontend/library tương thích**. Nếu được phép PoC, một process tree, hai cores, bắt đầu depth2 rồi tối đa5, timeout60s/case, mục tiêu memory cap2GiB và giữ RAM hệ thống dự phòng; các giới hạn này là đề xuất, chưa thực thi/đo.

## 6. PoC nhỏ đầu tiên — chỉ đề xuất

Chọn **rank4** `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_W_x_max_in_range`, tùy kết quả mới thêm **rank5** `...FCVT_WU_S_x_min_in_range`. Cả hai thật sự còn mở so checkpoint R7; đều có audit eligible/historical hit nên giảm rủi ro tiền điều kiện mơ hồ. Không dùng FCVT.D.W min cũ vì nó đã được cover trong R7.

### PoC A: signed W→S max

- Sampler yêu cầu opcode FCVT.S.W và source low32=0x7fffffff. Exact frozen function được lưu trong row; operand class này không phải FP→int bug INT_MIN.
- Phương án nhỏ: parameterized bit-vector constraint hoặc actual `fpnew_cast_multi` I2F/INT32→FP32 module cover; tạo unconstrained operand rồi constrain signed-word-max class, RNE, valid/no-flush/handshake theo hạ tầng cast hiện có. Không giả default pipeline/reset nếu parameters khác.
- Expected independent result: FP32 0x4f000000 (2^31 do round), NX=1, NV=0; CPU FPR phải NaN-box đúng. Đây là tính toán lý thuyết, chưa có execution mới. Dùng `cva6_fp_ref.py`/independent rational conversion và Spike để kiểm, không lấy output DUT làm expected.
- Witness→fixed generator template→ELF đúng entry/tohost/FS/fcsr→CVA6+Spike đã pin→PASS_SCOPED, exact native bin increment ngoài boot baseline, FPR/GPR/FFLAGS classes thỏa. Ghi source/solver/assumptions/witness/ELF hash.

### PoC B: unsigned S→0 bằng nonzero fraction

- Chọn finite positive boxed FP32 trong (0,1), RTZ; result unsigned0, NV=0, NX=1. Điều kiện nonzero quan trọng: source0 bị early-return của bnd_mask sang x_zero, không tạo x_min theo cùng đường.
- Để dễ đối chiếu có thể dùng 0.25 (FP32 0x3e800000) như control, còn solver tìm witness trong miền fraction hữu hạn. Không gọi Agent viết operand.
- Actual F2I cast-module hoặc bit-vector/FP model cover; same witness→ELF→DUT/Spike gate. Cần kiểm FP_OPERAND_BOX, không chỉ FPR destination.

Không cần sửa production RTL hoặc testbench cho hai sequence này; chỉ cần future harness/property/generator trong namespace riêng, toolchain RISC-V hiện có và frontend/solver được kiểm tra. Nếu actual module không elaborate trong giới hạn, fallback **kế hoạch** sang constraint-directed không tự đổi backend trong một campaign. Không thử build, solve, compile hay replay ở phiên này.

**Tiêu chí PoC đạt:** witness hợp lệ, negative/mutation cases bị checker từ chối, exact target được CPU replay hit và oracle pass; đo CPU/RAM/time. Không đếm module-cover result là CPU credit. Chỉ admit property vào registry/schema sau contract/preflight/replay tests được duyệt. Vì directed constant đã đủ cho hai predicate đơn giản, PoC này kiểm đường constraint/formal→testcase, **không chứng minh formal có lợi hơn directed**. Nếu mục tiêu trước mắt chỉ là tăng con số chính thức, review11 eligible rẻ hơn viết PoC mới.

## 7. Agent sử dụng lịch sử và saturation như thế nào?

| Loại dữ liệu | Vị trí / vai trò hiện tại | Có được GPT Agent-only dùng tự động? |
|---|---|---|
| Historical baseline | wt_r7_checkpoint/wt_scope, credit ledger, provenance, corpus829 ELF/replays | Có checkpoint state; không nạp mọi test history vào prompt |
| Test-to-bin evidence | `credit_provenance.json:bins/elfs`; audit summary hits/classes/deviations; directed results requested_bins/target/ELF; index_2.history66 | Chưa retrieval đầy đủ trong orchestrator main |
| Per-testcase history | Campaign attempt.json/native_bins, events, applied argv/config/knobs/ELF hash, seconds/tools/gain | Có tổng backend + last4 attempts/backend của **campaign hiện tại** |
| Feedback giữa vòng | build_context/backend_stats, recent6 rounds, coverage updated sau mỗi attempt | Có; batch chỉ phản hồi cho Agent ở vòng quyết định sau |
| Durable experience | `fusiondv_experience_memory_v1.py`, experience_context_v1.json, legacy wt_evidence/index planner | Có collector cũ, không được main GPT orchestrator import/consume tự động |
| Model training | Không có training/update weights trong đường chạy này | Không; prompt/retrieval/statistics không là training |

Legacy experience_context hiện còn số cumulative2275 và trạng thái506/2275 từ round1g, khác1935/R7. Nó lưu semantics raw coverage/tohost và cảnh báo không equivalence; không đưa thẳng vào prompt R7 như validated priors. Per-test histories có runtime/knobs nhưng không phải mọi archive đều đầy đủ; các file kết quả directed còn absolute path của môi trường cũ. Audit/corpus hash và file hiện hữu mới là bridge để tìm ELF, không assume old absolute path vẫn đúng.

`cva6_wt_planner.py` legacy có exact-target/engineering status và optional LLM-authored DirectedFP; main `fusiondv_orchestrate.py` Agent-only chỉ ba backend+knobs/attempts. Không gộp kết quả/contract hai planner để quảng bá main Agent có capability mà schema không cho phép.

### Saturation hiện tại

**Chưa có autonomous statistical saturation detector trong GPT-only.** Agent nhận aggregate gain/time và có thể STOP dựa history/rationale; không phải change-point algorithm. UCB discount0.9 và Hybrid plateau10/cooldown là scheduler/trigger ở các arm khác, không là nhiệm vụ tự chuyển chiến lược của GPT-only. Wall/attempt/call budget stop cũng không phải bão hòa.

Đề xuất bổ sung, chưa triển khai:

1. Mỗi attempt lưu Δvalidated unique, eligible opportunities/remaining route state, generation+replay+validation+planning time và failures. Dùng throughput cửa sổ `sum(Δvalidated)/sum(actual cost)`, không mean của ratio. Observed chỉ signal phụ.
2. Tách ba trạng thái: **stimulus yield plateau**, **oracle-blocked**, **no integrated viable backend**; nếu315 bị oracle chặn thì không gọi là random đã khám phá hết RTL. Chia theo backend/knob family và feature group để tránh thay mixture bị hiểu là change point.
3. Warm-up/min-samples, two-window hoặc change detector trên marginal gain/time có khoảng bất định, yêu cầu persistence và cooldown/remaining-call budget; sparse gains và tool timeouts phải vào thống kê. Không dùng coverage70/80% cố định. Hyperparameters vẫn cần calibration trên development data, không tự gọi là core-independent.
4. Khi plateau chỉ xin một probe có ngân sách trên backend **đã tích hợp**; không có capability/oracle thì STOP và tạo engineering request. Không tự mở RISC-V DV/MicroTESK/formal target lạ. Gain/latency calibration mới quyết định batch size và khi nào hỏi GPT tiếp.
5. Persistent store versioned theo DUT/Spike/ISA/sampler/oracle/checkpoint/registry, per-test target→actual hit→validated delta/gate/cost/knobs/hash. Nạp priors có aging và provenance, phân biệt plan-only vs measured, baseline vs fresh gain; context không tự trộn validation versions.

### Unsupported/no viable backend

Hiện Agent trả được `action=STOP, backend=NONE, knobs={}, no_backend=[{group,reason}], attempts=1…10`, validator yêu cầu no_backend không rỗng, campaign stop `NO_BACKEND_SUPPORTS_TARGET`. Schema không có enum riêng ORACLE_BLOCKED/PLATEAU/UNSUPPORTED và không kiểm chứng lời khẳng định “không thể tiến bộ”. Vì vậy STOP là quyết định có lý do cần audit, không là proof unreachable.

Mở rộng đề xuất sau: stop_reason enum phân biệt NO_INTEGRATED_BACKEND, ORACLE_BLOCKED, NO_PROGRESS_EVIDENCE, BUDGET; evidence IDs/cost samples/uncertainty và `engineering_request` không executable. Backend enum/knob validation vẫn strict allowlist; engineering request không được thực thi như tool call. Không sửa schema hoặc cho Agent quyền mới trong audit này.

## 8. Roadmap để tiến tới1742, có các cổng quyết định

1. **Evidence recovery trước generation:** review11 eligible, chạy lại checker offline trên archived evidence nếu cần; lập promotion proposal riêng có exact supporters/gates. Chỉ sau người dùng phê duyệt mới tạo checkpoint version mới, không overwrite R7. Best-case1550, không phải kết quả đã đạt.
2. **Tách validator debt khỏi stimulus debt:** với315 no-reference, phân nhóm kiến trúc có thể đối chiếu existing trace vs custom state vs temporal/microarch vs môi trường không có; mỗi nhóm cần independent contract và negative tests. Không bỏ MICROARCH bằng rename. Chốt với mentor liệu mục tiêu giữ strict Spike toàn ISA hay bổ sung approved custom/microarchitectural oracle. Nếu không cho bổ sung, công khai trần1620 và điều chỉnh kỳ vọng, không che bằng observed.
3. **Targeted small generators:** PoC cast ở trên; reuse directed IRQ/inhibit/CSR tests; tập trung nhómB có tiền điều kiện rõ. Cập nhật capability chỉ sau bằng chứng end-to-end. Constraint generation tránh lãng phí vào FP extrema/predicate vô nghiệm. Giữ LLM instruction authorship ngoài main arms.
4. **Oracle work có mức đòn bẩy:** inspect147 memory-map/no-ref,69 fence.t,20 perf,18 Sv39,17 CSR; tổng số lớn không là cam kết recover. Ưu tiên nội dung map/CSR/state có reference độc lập khả thi trên DUT hiện tại, rồi mới controller/PTW/event semantics. Phần đòi môi trường mới/build khác phải proposal riêng, lưu artifact pin mới, không sửa DUT cũ. Spike custom/reference extension cũng cần duyệt, không tự thay binary.
5. **Lập ma trận chứng minh203 gain:** cho mỗi target ghi witness/ELF/actual hit/gate/oracle contract/version/cost; yêu cầu ít nhất122 validated từ pool no-reference hiện nay ngay trong optimistic81/81 còn lại. Nếu chỉ phục hồi toàn125 baseline observed chưa validated thì tổng1664=85.99%, vẫn cần **ít nhất78 bin chưa observed trong baseline**. Không dự toán >90% chỉ bằng pending85 hoặc 20 target ưu tiên.
6. **Agent-only closed loop:** nạp evidence đã versioned, thêm detector/engineering-status và các adapter đã admit, đánh giá target selection bằng measured outcomes/cost. Có thể STOP khi khả năng tích hợp hiện tại không đủ, không giả unsupported tool là executable. Hybrid chờ sau.

Mỗi mốc chỉ triển khai sau khi được duyệt; một job, resource cap, timeout, call cap hữu hạn. **Chưa có bằng chứng đủ để hứa đạt90% với DUT/validator/env hiện tại**; deliverable hiện tại là bản đồ blocker và các bước làm cho mục tiêu có thể kiểm chứng.

## 9. Kiểm thử, tính bất biến và giới hạn báo cáo

Công cụ phân tích mới ở `r7/review/coverage_closure_20261111/build_gap_audit.py`, không sửa mã runtime. Có backups các revision của chính tool/test mới; output mỗi lần vào thư mục mới, không overwrite input. Bản cuối để dùng là **results_complete**, các results_v2/v3/final/audited là scratch trung gian, không dùng làm kết quả cuối.

15 unit/data-integrity tests PASS: đúng396 unique==scope−val; tổng phân loại396; no-reference315; upper bound1620; priority20 thuộc tập mở và có evidence; đủ trigger/method fields; giữ85pending; không BMC target lạ; native HPM offset; benchmark directory depth không bỏ mất historical gains; no-reference không bị status PASS giả thỏa. Tests dùng fixture và file hiện hữu, không gọi model/solver/DUT. `check_r7_offline.py` PASS: R6 2020/1664/1623, R7 audited1539, DUT/Spike pins match, protected_changed=[]. Manifest bảo vệ11 file checkpoint/scope/oracle/ledger/provenance/KI/registry không đổi; input_sha256 còn ghi sources/audit/reports/campaign evidence dùng cho phân tích.

Chi phí từng row là ước lượng công sức theo family, **không là runtime dự đoán đã benchmark**. Historical runtime samples được giữ với nguồn cũ, không coi khác DUT/reference versions là cùng phép đo. Các label KNOWN_ISSUE hoặc legacy UNREACHABLE được giữ provenance; chỉ source/model phù hợp mới đủ cho kết luận hẹp, không suy từ absence of route. Chưa kiểm thực mọi ELF/trace hoặc chứng minh hợp lệ mọi future scenario; những phần này được đánh dấu conditional/unresolved trong row.

Rollback: không có production change cần rollback. Giữ report/output/scripts mới hoặc ngừng dùng chúng; các checkpoint/audit/benchmark cũ nguyên trạng. Không tự chạy PoC, formal, testcase, Agent inference hay benchmark sau báo cáo.

Kiểm tra integrity cuối: đối chiếu lại **978 input files** theo manifest, `changed=[]`; 11 protected inputs cũng không đổi. `final_integrity.json` ghi kết quả và syntax check. Không có thay đổi mã production trong phiên này.
