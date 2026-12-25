# Audit Cascade/CVA6 — campaign_1aab56780ef8

Repo thực tế: `/home/kiman/fusiondv-cva6-integration-v110` (Ubuntu WSL). Thư mục này không có `.git`; dùng backup có SHA-256, không giả định có commit/diff Git.

Coverage chính thức giữ nguyên **506/2275 = 22,24%**. Baseline SHA-256: `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. Không merge, waiver hay thay denominator. Không tuyên bố architectural equivalence.

## 1. Hai vòng gốc và phạm vi deviation

| Vòng | isolated HIT | candidate mới | max_signed | deviation |
|---|---:|---:|---|---|
| 1 | 357 | 46 | HIT_CANDIDATE, native count=1 | DEV_074_EBREAK_TVAL tại PC 0x80000476, monitor time 6180 |
| 2 | 339 | 38 | MISS trong vòng này | DEV_074_EBREAK_TVAL tại PC 0x80000432, monitor time 5203 |

Giao hai tập candidate là 14; union là 70, vòng 2 thêm 24 bin so với vòng 1. 576/2275 = 25,32% chỉ là phép cộng giả định, không phải coverage đã xác minh/merge. Đã kiểm tra lại hash inputs, native coverage, coverage comparison và model ID bằng `verified_feedback`; bản mới nằm ở `reverified_feedback_round1.json` và `reverified_feedback_round2.json` trong thư mục audit.

Cả hai DUT log có một event DEV_074_EBREAK_TVAL; các dòng summary không phải event bổ sung. DUT monitor đọc xtval=0x9002, chính là encoding C.EBREAK, thay vì PC.

Chuỗi RTL phù hợp với quan sát: `core/decoder.sv:1507` khởi tạo exception tval bằng encoding compressed/raw; nhánh EBREAK tại khoảng dòng 1535 đặt valid/cause nhưng không đổi tval sang PC. `core/csr_regfile.sv:1835` dùng ex_i.tval khi TvalEn và không áp dụng ZERO_TVAL; `core/include/ariane_pkg.sv:119` đặt ZERO_TVAL=0 nếu không SPIKE_TANDEM. Đây là giải thích nguồn RTL phù hợp với giá trị monitor; chưa rebuild để chứng minh quan hệ source–binary ở mức mọi tùy chọn build.

Quan trọng: `src/cov/exception_cov.sv:147–154` vẫn gán TC_EBREAK_PC sau deviation khi !SPEC_STRICT. Log ghi `scenario mode`. Vì vậy bin `cg_exception.cp_tval_contract_scenario.software_EBREAK_PC` có thể HIT dù contract TVAL sai; không coi nó là chứng cứ TVAL đúng. Scope trực tiếp là contract bin này; chưa có căn cứ tự loại trừ/waive các bin khác hay sửa model/baseline.

## 2. Trace DUT và Spike/ISS

Hai ELF gốc được replay nguyên trạng bằng Spike đã pin, với `-l --log-commits --isa=rv64gc --pc=0x80000000`, timeout 30 giây. Cả hai returncode=0. Đây chỉ là completion; trap handler của testcase luôn báo success và bỏ qua nhiều exception. ELF validation ban đầu của DATA chỉ kiểm layout, không có evidence differential ISS trong generator manifest.

Spike tại C.EBREAK ghi TVAL bằng PC, khác DUT. Log mới và SHA nằm trong `spike_round1.log`, `spike_round2.log`, `evidence.json`.

Vòng 1: dựng GPR theo thứ tự RVFI commit cho thấy `MULH` raw=0x03471933 tại PC 0x800004f2 nhận x14=0x7fffffffffffffff, x20=0x11; kết quả x18=8. x14 được ghi bởi FCVT.L.S tại 0x800004d6. Predicate `m_ext_cov.sv` lấy operand ở multiply rồi sample khi retire/ops_vld; int_cls dùng full 64 bit. Native target count=1 phù hợp trace. Đây là bằng chứng candidate tốt, chưa phải HIT_VERIFIED hoặc chứng minh generator có exact targeting.

Vòng 2 có 5 multiply trong trace đã kiểm tra; không cái nào nhận max_signed. Việc có x13=0x7fffffffffffffff ở instruction khác không đủ làm target HIT.

So sánh giới hạn theo (PC, raw, lần xuất hiện) tìm thêm sai khác vòng 1:

- 0x800003ae, FSQRT.S f18,f20,RUP: cùng input f20=0xffffffff5ed56107; DUT f18=0xffffffff4f2543d5, Spike=0xffffffff4f2543d6. Kiểm bằng bình phương số hữu tỉ chính xác xác nhận căn nằm giữa hai float kề nhau; mã rm=3 là upward, nên kết quả phía trên phù hợp phép làm tròn này. Chưa quy kết module RTL nội bộ cụ thể.
- 0x800003c6, FDIV.S f19,f17,f16: cùng inputs f17=0x7ff8000000000000 và f16=0xda01c5028b3fdb00; DUT cho 0xffffffff80000000, Spike cho 0xffffffff7fc00000. Các input không NaN-boxed ở single precision; cần audit đường xử lý boxing/NaN, không coi đây chỉ là khác payload NaN.
- 0x8000049a, FCVT.LU.S x18,f18,dyn: DUT x18=0xa543d500, Spike=0xa543d600; phù hợp việc input f18 đã lệch từ sqrt.

Vòng 2 không thấy khác GPR/FPR ở các key được đối chiếu. Phép so sánh này không chứng minh CSR, memory, exception, thời gian hay toàn bộ kiến trúc equivalent. Spike còn có nhiều vòng lặp cuối chương trình trước HTIF exit; số key dư không tự suy thành bug. Xem `limited_trace_comparison.json` và `fsqrt_rational_check.json`.

Kết luận validity: giữ cả 70 bin ở mức candidate. Bin max_signed vòng 1 được củng cố bằng operand trace; bin EBREAK contract rõ ràng chỉ là scenario. Không có đường tự động nâng lên HIT_VERIFIED.

## 3. Feedback/context Agent và sửa đã thực hiện

Prompt gốc vòng 2 có target.isolated=1 từ vòng 1: không phải feedback hoàn toàn vắng mặt. Nhưng compact context bỏ deviation; nhãn latest_verified_feedback chỉ thực sự xác minh counts/hash; lesson bị hard-code nói chưa establish max_signed ngay cả lúc HIT. missing_bins dựa baseline chính thức nên vẫn chứa max_signed. recent_outcomes chỉ có round1f/1g và matrix context chỉ COV-013, thiên về Multiply. Hai backend đều được preflight executable, nhưng lựa chọn M lặp lại không chứng minh Cascade không hoạt động.

Backup trước sửa: `/home/kiman/fusiondv-cva6-integration-v110/backups/candidate_state_20261025T131949Z/manifest.json`.

Các file sửa trong `tools/`:

- `cva6_feedback_plan_v115.py`: lesson theo native target count; observation_state MISS/HIT_CANDIDATE, hit_verification NOT_VERIFIED, deviation IDs/review và giải thích state policy. HIT_VERIFIED được dành cho review độc lập; không tự promote qua completion hay Spike exit.
- `cva6_pending_coverage_v116.py`: summary theo bin qua nhiều run; MISS gần nhất không xóa candidate HIT trước đó.
- `cva6_qwen_compact_v116.py`: chuyển deviation, trạng thái và pending summary vào prompt; giữ legacy key có giải thích rõ counts/provenance khác validity.
- `cva6_orchestrator_v116.py`: lưu full pending evidence riêng và pin hash trong plan; thêm --goal AUTO/DATA/SEQUENCE như preference, giữ cả hai action; bind goal vào resume; từ chối hai dạng claim sai quan sát được về only-executable backend và proven operand targeting. Guard này có phạm vi câu chữ cụ thể, không phải bộ kiểm chứng ngữ nghĩa tổng quát.
- `cva6_dut_adapter_v116.py`: đồng bộ goal binding với orchestrator. Vòng thử đầu đã bị stale binding guard chặn trước DUT khi hai đầu chưa đồng bộ; artifact lỗi được giữ nguyên.
- Tests: mới `test_cva6_candidate_state.py`; cập nhật chữ ký stub trong `test_cva6_orchestrator_regression.py` và goal fixture của `test_cva6_sequence_v116.py`, giữ nguyên assertion an toàn.

**77 tests pass**: 72 tests `tools/test_cva6*.py` và 5 tests `tests/test_cascade_v117.py`. Bao gồm state/history, context deviation, goal binding, bad capability claim, stale feedback/baseline/model, lock, timeout, pin drift, ELF/Spike tamper và adapter dry-run với ELF Sequence thật. `tests.log` có log lock-busy mong đợi từ negative test; không phải thất bại suite.

## 4. Hướng tới BMC STATE

Probe read-only dùng BMCFuzz và NOOP_HOME ứng viên `/home/kiman/riscv-tools/rocket-chip-bmc` báo NOT_CONFIGURED, thiếu `SetInitValues/rtl_src/rocket/SimTop_toggle.sv`. Đây chỉ là probe layout, chưa build/formal/fuzz. Adapter hiện chỉ hỗ trợ rocket/boom/nutshell; không có CVA6 port. Không được dùng kết quả Rocket để báo CVA6 STATE HIT.

Thứ tự tiếp theo: (1) đóng review EBREAK/scenario và thu nhỏ hai sai khác FP bằng testcase tái lập; (2) xác minh goal SEQUENCE từ planner tới Cascade/Spike/DUT với evidence tách bạch, chưa đòi exact bin hit; (3) pin BMC/solver/toolchain và thiết kế CVA6 harness/formal state mapping riêng, định nghĩa property, bound và reset assumptions; (4) chạy kiểm thử SAT/UNSAT/timeout và replay counterexample lên CVA6 trước khi kết nối STATE vào quyết định Agent. Cho tới đó STATE phải báo unavailable/preflight, không ép route hoặc suy equivalent.

## 5. Kết quả goal SEQUENCE qua planner/backend thật

Ba run được giữ nguyên dưới `experiments/cva6_closure/orchestrator_v116/`:

1. `sequence_goal_audit_20261025`: planner transport timeout 120 giây; chưa generate/DUT.
2. `sequence_goal_audit_retry_20261025`: Qwen chọn M với tiền đề sai “only executable backend” và “proven capability for operand targeting”. DATA generator sinh ELF, nhưng DUT chưa chạy vì guard phát hiện goal binding chưa đồng bộ. Lỗi tích hợp do bổ sung goal đã được sửa hai đầu; không đổi artifact lỗi, không replay plan đó.
3. `sequence_goal_audit_final_20261025`: giữ cả hai action. Response đầu lặp lại tiền đề sai, bị guard mới từ chối. Response thứ hai của Qwen thật chọn EXPLORE_SEQUENCE_CASCADE theo goal SEQUENCE và status backend. Không gán action bằng mock hay sửa response.

Run cuối **ROUND_COMPLETED**, đủ GENERATOR_COMPLETED, DUT_COMPLETED, ISOLATED_COMPARE_VERIFIED, FEEDBACK_SAVED, MEMORY_UPDATED. Next proposal VALIDATED_ADVISORY_ONLY, chưa thực thi thêm.

Cascade seed **133081720**; patched ELF SHA-256 `7a1174ee72d558fb6d51923c1b443944459cfa3a31790afce0aa379a2ed9fa3f`. Spike completion gate pass và DUT completion pass. Native coverage: **242 isolated HIT, 52 candidate mới so với baseline 506/2275**. Đây là bộ candidate của vòng thử mới, không thay union 70 của campaign gốc và không phải verified gain. Có candidate branch-backward/jump, nhưng exact target mapping vẫn NOT_VERIFIED. max_signed MISS trong vòng này không xóa HIT_CANDIDATE lịch sử.

Phát hiện thêm false positive ở review flag: DUT run cuối chỉ ghi `[CVA6_COV][DEVIATION] summary (scenario mode): 0 event(s)`, không có DEV_* event. Worker hiện match cả chữ DEVIATION trên dòng summary nên vẫn REVIEW_REQUIRED; metadata giữ cờ bảo thủ, không tự coi đây là deviation kiến trúc mới, cũng không coi 0 event là proof equivalence. Hướng sửa tiếp theo là parser event/summary có test riêng, bảo toàn log thô và guard.

Giới hạn kết luận: đã chứng minh wiring có goal SEQUENCE → Qwen thật (sau một rejection có căn cứ) → Cascade thật → Spike → DUT isolated → feedback/state. **Chưa chứng minh Agent tự chọn Cascade ở AUTO**, chưa chứng minh branch goal cụ thể được thỏa, chưa chứng minh architectural equivalence. Lựa chọn vẫn nhạy với context và model; matrix compact còn thiên về M, cần thiết kế retrieval cân bằng từ mapping đã kiểm chứng trước khi đánh giá AUTO.

File chính của run cuối: `plan_0_request.json`, `plan_rejection_0.json`, `plan_response_1.json`, `generator/result.json`, `generator/spike_validation.json`, `dut_worker.log`, `feedback.json`, `result.json`, `pending_coverage_after.json`. Mỗi prompt và manifest được lưu, baseline hash được kiểm tra lại trước/sau.

Không cần chạy lại campaign cũ. Bước kế tiếp ưu tiên review/minimize FP và tách rõ event-count parser; giữ mọi candidate chưa được xác minh ngoài coverage chính thức.
