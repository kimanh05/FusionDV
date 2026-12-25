# Bàn giao FusionDV và CVA6 — TT Viettel

Tài liệu gồm tổng hợp lịch sử, kết quả theo từng snapshot, việc còn lại và phụ lục nguồn. Số liệu trong chat là báo cáo lịch sử cho đến khi được đối chiếu lại artifact.

Cập nhật ngày 17/11/2026 (Asia/Saigon). Dùng tài liệu này để bắt đầu chat mới về coverage closure trong workflow RISC-V CPU verification.

## 1. Bối cảnh và trạng thái

Người dùng đã kết thúc thực tập và chuyển sang làm chính thức. FusionDV từng là dự án thử nghiệm, nay được xem xét đưa vào quy trình kiểm định của team nếu chứng minh được hiệu quả. **Theo xác nhận trực tiếp của người dùng, FusionDV trong lần chạy thử hiện kém phương pháp truyền thống.** Chat gốc chưa định lượng mức chênh lệch, ngân sách và cấu hình của phép so sánh đó. Dữ liệu từng campaign bên dưới có phạm vi riêng.

Mục tiêu tiếp theo là tìm cách đóng các coverage hole có căn cứ, đo chi phí và độ tin cậy từ lúc chọn mục tiêu đến khi có evidence để review, rồi quyết định phần nào nên tích hợp vào regression của team.

## 2. Kiến trúc và tiến trình

- **v110–v116.** Nhánh tích hợp CVA6 trong bản sao `fusiondv-cva6-integration-v110/`. v114 có execution runner, v115 ghép feedback và plan, v116 điều phối generator, DUT adapter, pending coverage và experience memory. Xem `v116_sequence_delivery/README.md`, `validation_summary.json` cùng thư mục và `fusiondv-cva6-integration-v110/tools/`. Log dry-run có mock worker và chỉ minh chứng cho wiring.
- **v117–v120.** `FusionDV_Work_Report/` giữ Cascade backend, handoff, campaign, unit test và feedback v117. Các báo cáo `CVA6_STATE_v118_report.md`, `BAO_CAO_STATE_CVA6_v119.md`, `REPORT_STATE_V120_VI.md` theo dõi nhánh state. BMC v120 là proxy nhắm JALR có điều kiện. Preflight kiểm hash và property/bridge. Chưa có bằng chứng formal closure tổng quát cho CVA6.
- **v121–v124.** Benchmark bắt đầu từ baseline chung, không nhập history của arm khác. Adapter RISCV-DV/PyFlow chạy ELF thật trên Verilator CVA6. Kiểm toán tách instruction tĩnh, instruction retire, boot ROM và trap event.
- **R2–R6 WT.** Các gói bàn giao thử điều phối backend theo coverage hole, bổ sung preflight, held-out, đối chiếu exact-bin và replay định hướng. R6 ghép Coverage Matrix, Feature List, Testplan, predicate sampler và lịch sử tương thích checkpoint. Agent chọn target, stimulus, oracle và lý do. Python xác minh schema, provenance và binding. Lượt thiếu generator, harness hoặc oracle được lưu thành đề xuất, chưa cấp coverage credit. R6 chạy Qwen thật qua Ollama Windows với hai lượt thành công trong cặp phát hành. Claude ở R6 có mock.
- **main1/ext1, đến báo cáo 10/11.** main1 so các policy và generator trên E0/R7. ext1 mở rộng seed để đo độ lặp lại. Báo cáo HTML là snapshot. Tình trạng cuối phải xem thêm chat và log.

Luồng chung: coverage hole và predicate → chọn test/backend → sinh/biên dịch ELF → replay CVA6/Verilator và Spike khi oracle yêu cầu → kiểm completion, trace/signature và native bin → ghi feedback/ledger → cập nhật union đủ điều kiện. DRVFuzz trong wrapper được báo cáo chưa có seed CLI, vì vậy giữ ELF để replay. Cascade có seed/profile và handoff ELF. RISCV-DV/PyFlow là constrained-random, có profile Atomic và E0 đã chạy. Spike làm ISS tham chiếu theo ISA/config và gate từng campaign. Cần lưu riêng các kết quả raw hit, target hit và validated hit. SimFuzz từng được dự kiến cho SEQUENCE, sau đó chuyển qua Cascade do chưa tìm được source công khai phù hợp theo chat.

## 3. Kết quả cùng phạm vi đo

| Phạm vi | Evidence đã ghi nhận | Giới hạn |
|---|---|---|
| v121 E1 | Từ 506/2.275, 20/20 DUT completed, 18 test thêm bin, 162 bin candidate mới, 769,85 giây | Một trial. 506 chưa xác minh thuần RISCV-DV. Spike và DUT completion chưa chứng minh correctness |
| v124 E0 | Snapshot 4/4 DUT completed, 381/2.275 E0-only, union baseline 516/2.275, +10 trong 203,47 giây, 2.322 instruction retire | Chưa merge, chưa kiểm tương đương kiến trúc. Smoke đầu riêng lẻ có DEV_074_ECALL_TVAL |
| v124 E1 DRVFuzz | 30 ELF, 12.901 instruction tĩnh, 31.600 retire RVFI gồm 9.540 boot ROM, 22.060 chương trình/handler. 942 exception event loại khỏi retire | Tĩnh và động là hai mẫu số khác nhau. RVFI crosscheck ở mức record |
| Atomic/Architectural 27/10 | 205 bài riêng, 201 PASS và 4 kết quả khác PASS. 18/18 upstream Atomic. Native merge test PASS 661/2.275 (29,05%), union thêm Round1G lịch sử 775/2.275 | 224 lượt/cấu hình gồm replay và preflight. Một hart. Round1G chưa được tái kiểm chứng toàn bộ |
| E0 scoped ngày 05/11 | 846 observed, 661 validated trên 2.213 applicable (2.219 raw). 240/240 DUT completion và 201/201 signature MATCH trong tập có signature | Theo snapshot và policy của Work |
| C70 ngày 05/11 | 1.554 observed, 1.189 validated. Mentor FP nâng validated lên 1.257. Directed 05/11 nâng lên 1.266, tức 57,21% applicable, observed giữ 1.554 | 6 native ignore. 287 cross candidate đang review. Báo cáo ngày 05/11 ghi benchmark C70 đối chứng chưa chạy |
| WT R6 | Checkpoint 1.664 observed và 1.621 validated trên 2.020. Deterministic và Qwen đều +2 validated, +0 observed, hai lượt scoped PASS ở mỗi nhánh. 8,147 giây deterministic, 313,534 giây Qwen | Hai target FCVT đã có raw hit. Cùng ELF load image/coverage theo target. Một cặp nhỏ, latency Ollama chi phối |
| main1/ext1 E0/R7 | E0 621/1.935, R7 1.539/1.935. Gain trung bình seed 5–6 gồm Hybrid 197,5, UCB 195, RR 193, Claude 192, Cascade 161,5, DRVFuzz 114, BMC 21 | Báo cáo ngày 10/11 ghi ext1 35/80. Số của hai seed chưa đủ đánh giá ưu thế ổn định hay chi phí tổng thể |

Các tỷ lệ bin/attempt được HTML ngày 10/11 báo cáo gồm Claude 0,58, Hybrid và Cascade 0,39, RR 0,34, UCB 0,30 và DRVFuzz 0,11. Báo cáo triage ghi 7 lỗi biết trước được phát hiện lại, 1 lỗi mới xác nhận trong phạm vi dự án và 1 ứng viên. Chưa đủ thông tin từ biểu đồ để suy ra tỷ lệ bug theo thời gian hoặc mức signoff.

Mentor FP ngày 05/11 ghi 100 test complete, 37 strict pass, 63 bị gate loại, 56 mismatch tái lập. Directed có 26 complete, 22 strict pass, 4 mismatch. Bốn biên signed minimum RTZ của FCVT trả cùng kết quả nguyên, CVA6 đọc fflags 0x10 và Spike 0x00. Các vấn đề khác trong ledger gồm FSQRT, PMP/LR, MRET/MPRV và ECALL tval. Cần đối chiếu spec/config và review khi gán nguyên nhân. Harness Atomic yêu cầu retire và first tohost hợp lệ, signature SRAM khớp Spike, theo dõi deviation và áp cycle limit. Trường hợp SUCCESS sau 10 cycles trong log lịch sử bị loại khỏi credit.

## 4. Coverage Matrix và closure

R6 ghi nhận nạp 89 dòng COV, 82 feature và 46 mục Testplan. 40 dòng COV liên kết một phần, 49 chưa ánh xạ tới tập 399 native hole đang xét. Matrix mô tả VtCPU cấu hình `cv64a6_sc_imafdc_sv39_wb`. Một số sampler ở mức TBD. Evidence R6 đến từ native sampler CVA6 PULP WT. Mối tương đương giữa hai DUT còn phải xác minh theo predicate, config và observable. Bản Excel hiện diện ở `outputs/coverage_matrix_20261028/CVA6_Coverage_Matrix_v2.1_KimAnh_updated_20261028.xlsx`. Các số ở đây lấy từ báo cáo R6, chưa khẳng định trùng phiên bản Excel đó.

Ở checkpoint Work 05/11 có 659 applicable raw MISS. Nhóm lớn gồm memory map (176), performance/HPM (131) và FENCE.T (68). Đây là số của snapshot 2.219. Các mẫu số 2.275, 2.219/2.213, 2.020 và 1.935 tương ứng các universe/policy khác nhau. Chỉ so trực tiếp khi pin được fingerprint sampler, config và danh sách bin.

### Nghiên cứu đề xuất cho workflow team

1. Chốt mapping một requirement → coverpoint/cross → predicate và sampling event → stimulus → oracle → owner/evidence. Version manifest theo RTL, sampler, config, toolchain, Spike và harness.
2. Điều tra hole theo dấu vết. Xác minh event sampler trước, sau đó kiểm precondition và khả năng điều khiển. Phân loại thiếu stimulus, thiếu observability/oracle, test lỗi, config/sampler mismatch, nghi ngờ DUT deviation hoặc ứng viên waiver. Giữ ứng viên waiver trong mẫu số đến khi được review, ghi riêng bound và assumptions nếu dùng formal.
3. Chọn directed/self-check cho điều kiện hẹp đã biết, constrained random hoặc fuzzing theo profile cho nhóm có stimulus rộng, BMC cho mục tiêu có model/property/bridge và khả năng replay. Chốt oracle trên trace, fflags/CSR, signature hoặc assertion theo từng mục tiêu.
4. Đo gain theo batch để nhận biết plateau. Chọn ngưỡng chuyển dựa trên số bin đúng mục tiêu đã qua gate theo wall-clock và chi phí setup, theo dõi riêng theo covergroup và mức ưu tiên. Dùng dữ liệu held-out để kiểm tra ngưỡng trên nhiều seed và khi đổi core.

### Thước đo độc lập với baseline đối thủ

| Thước đo | Cách ghi |
|---|---|
| Tỷ lệ đóng mục tiêu | Số exact ID trong tập target định trước có replay qua oracle / số mục tiêu applicable, báo cáo thêm theo priority, kèm lý do blocked |
| Hiệu suất end-to-end | Unique validated target IDs / wall-hour và / CPU-hour, tính preflight, planning/LLM, generation, build, DUT, Spike, triage tự động và retry |
| Latency | Median/p90 thời gian đến mục tiêu đầu tiên và đến từng target, giữ timeout/budget exhaustion trong kết quả |
| Chất lượng thực thi | Generated/attempt, ELF valid/generated, completed/valid, strict pass/completed, exact-target pass/attempt. Tính attempt lỗi và dedup ELF/nội dung nạp |
| Tái lập | Tỷ lệ target replay đúng native ID và oracle trên môi trường mới, theo manifest và hash |
| Chi phí và độ ổn định | Cycles, retire, token, số call, chi phí API và phút operator. Phân phối qua seed/profile, mức dao động và tỉ lệ lỗi hạ tầng |
| Triage | Số deviation có reproducer xác nhận và thời gian review, tách known/new/candidate |

Những metric trên dùng target list và ngân sách của chính thử nghiệm. Khi cần so phương pháp truyền thống, pin cùng checkpoint và policy credit, cùng ngân sách thời gian/cycles/attempt, cấm dữ liệu train/history rò vào held-out, ghi chi phí con người và trình bày đường cong theo thời gian. C70 protocol đề xuất cùng blind inputs, 30 attempts, 200.000 cycles/test, 1 giờ/trial. Đây là protocol của snapshot 05/11, cần xác nhận trước khi áp dụng cho workflow hiện tại.

## 5. Nguồn và đường dẫn

Đường dẫn bên dưới tương đối so với workspace TT Viettel. Các báo cáo được dùng làm evidence lịch sử. Lượt tổng hợp này không chạy lại RTL/Spike hay benchmark.

- `FusionDV_WSL_handover/REPORT_VI.md`, `BASELINE_PROVENANCE_VI.md`, `BENCHMARK_PROTOCOL_VI.md`, `FUSIONDV_CODEBASE_GUIDE_VI.md` trong cùng thư mục.
- `FusionDV_TRANG_THAI_V124_VI.md`, `FusionDV_ket_qua_v124/REPORT_VI.md`; kiểm lại `results.json`, `instructions.csv`, `rvfi_crosscheck.json`, `queue_state.json` trong thư mục kết quả v124.
- `Atomic_Architectural_20261027/REPORT_VI.md` và inventory, cumulative bins, native merge log cùng thư mục.
- `FusionDV_Work_20261105/BAO_CAO_VI.md`, `benchmark_protocol.json`, `C70_traditional_20261105.zip`, `blind_c70_inputs.zip`. Gói C70 được báo cáo có 1.418 mục. CVA6 HEAD lịch sử được ghi là `9338c2ca7cf1a47aef54322f89ce867825c3c8d5` với DV đã chỉnh sửa.
- `FusionDV_WT_20261106_R6_Work/BAO_CAO_R6_VI.md`, `README_R6_VI.md` và `wt_evidence.json`; R2/R3 có `BAO_CAO_BAN_GIAO_VI.md` và log xác minh.
- `Bao_cao_FusionDV_gui_mentor_20261110.html` chứa main1/ext1. `outputs/coverage_bin_register_20261101/` có index, full-bin report và báo cáo nhóm bin. `riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz/` và `riscv-tools/cascade-meta/` có mã nguồn snapshot.
- WSL được báo cáo dùng `/home/kiman/fusiondv-cva6-integration-v110`, `/home/kiman/riscv-tools/riscv-dv`, và `experiments/benchmark_v121/e0_riscvdv_v124/` tính từ thư mục FusionDV. WSL trả Access denied trong lượt kiểm tra này. Git remote ở workspace cũng chưa xác minh được do Git báo không chuyển được tới `C:/Users/kiman`. Các path WSL và HEAD ở trên là provenance trong hồ sơ.

## 6. Chi tiết từ chat và tài liệu bổ sung

- [Tổng hợp dự án fusionDV](chatgpt-conversation://6afc2d0b-e414-83ec-96bd-635f61767d04) xác nhận bối cảnh đi làm chính thức và hiệu quả hiện thấp hơn phương pháp truyền thống.
- [Nghiên cứu Coverage Closure](chatgpt-conversation://6afc2bc8-2bec-83ec-aa25-7c5430139506) yêu cầu hai đầu việc, gồm quy trình closure từng bước và bộ tiêu chí có thể tự đánh giá trên một hệ thống. Nghiên cứu tài liệu chính thống là công việc tiếp theo. Các tiêu chí ở mục 4 là đề xuất để tiếp nối.
- [Mã nguồn SimFuzz](chatgpt-conversation://6ada08f7-ec88-83ec-ba6c-096b378e7538) có log nghiên cứu và thử tương thích Cascade với CVA6 trong v116. Mẫu Cascade ban đầu có entry 0 trong header còn segment nạp tại 0x80000000. Người dùng tạo bản thử với entry 0x80000000 và kiểm ELF loader, tohost, RVFI và ràng buộc của adapter. Tệp TXT đính kèm đã mở chứa log/script khảo sát orchestrator/harness. Evidence này xác nhận công việc Cascade; cần xác minh riêng repo hoặc backend SimFuzz để kết luận mức triển khai.
- “Dừng benchmark FusionDV” ghi yêu cầu dừng ext1 sau restart và giữ dữ liệu. “Chuyển FusionDV sang GPT/OpenAI” chứa log do người dùng gửi cho thấy Claude đã logout và lệnh kiểm tiến trình không in kết quả tại thời điểm đó. Bản yêu cầu migration ghi ext1 35/80 DONE, dặn giữ các checkpoint, không tự khởi động lại. Bối cảnh WSL là `/home/kiman/fusiondv-r7-wip`, có `run_queue.py` và `fusiondv_orchestrate.py` được nhắc trong yêu cầu. Chỉ từ các yêu cầu này chưa xác nhận GPT đã tích hợp hoặc có live run.
- PDF `outputs/report_coverage_20261028/Bao_cao_Functional_Coverage_CVA6_20261028.pdf` xác nhận Round1G 506 HIT là aggregate Round1D + DRVFuzz + PyFlow compressed. Union với Architectural 775 = 506 + 661 − 392. Snapshot E0 diagnostic có 338 completed, 449 raw HIT và deviation, union với Architectural 718. Mốc >50% của universe 2.275 cần 1.138 validated, tức thêm 477 từ 661.
- Excel ngày 28/10 đã mở và kiểm danh sách sheet gồm How to use, Coverage Matrix, Dashboard, Lists, Coverage Summary 20261028, Bin Details 2275, Miss Bins Review và Test Evidence.

### Chi tiết benchmark R7 và chuyển planner sang GPT

Chat Codex “Phân tích benchmark FusionDV” ghi đã đọc trực tiếp 35 summary DONE ở WSL. Ở thời điểm audit ngày 10/11 có 35 DONE, 1 RR seed 7 đang chạy, 1 DRVFuzz seed 7 còn cờ RUNNING cũ, 43 chưa bắt đầu. E0 seed 5–6 đủ cặp. R7 có 85 pending để riêng. Ở R7 seed 5/6, Claude, Hybrid và UCB đều +4/+4 validated, RR +3/+3, Cascade +2/+2, BMC proxy +0/+0. Ở E0 seed 7, Hybrid +199, Claude +186, UCB +185. Số Hybrid E0 seed 6 tại cutoff là +190; báo cáo khác ghi +193. Giữ cutoff khi so.

main1 hoàn tất trên seed 2–4 với ngân sách 600 giây. E0 có thời gian trung bình đến bin đầu tiên 16,94 s Claude, 3,93 s UCB, 2,56 s RR. Tốc độ tương ứng 3,54 / 3,46 / 3,49 s mỗi bin mới. Claude mất trung bình 218,3 s cho agent. Trong 35 summary ext1, 10 job có agent, 27,7949 USD quy đổi đơn giá API. Chi phí thanh toán và quota subscription chưa xác minh. Các path audit lịch sử dưới `/home/kiman/fusiondv-r7-wip` gồm `r7/bench/runs/ext1/progress.json`, `r7/bench/run_queue.py`, `r7/bench/runs/ext1/<checkpoint>/<arm>/seed<N>/summary.json`, `r7/bench/analysis/main1/tables.md` và `r7/triage/fpu/FPU_TRIAGE.json`.

Policy Hybrid ghi trigger sau 10 testcase liên tiếp không tăng validated, cooldown tăng tới 160. Hai bài toán nghiên cứu kế tiếp là khi nào đổi từ random regression sang targeted closure và chọn backend nào cho loại hole hiện tại. Báo cáo audit gợi ý dùng các seed mới sau khi chỉnh rule theo main1/ext1, đo điều phối warm/cold và đo thêm giờ tích hợp ở core thứ hai.

Audit triage lịch sử ghi 14/14 ca tối thiểu tái hiện và 2.150 trường hợp main1 có tham chiếu IEEE độc lập đồng ý với Spike. Lỗi mới trong phạm vi đối chiếu dự án là `RC-DIVSQRT-STICKY`. `RC-DIVSQRT-UNDERFLOW-NX` còn nghi vấn về cơ chế RTL. Chưa có bảng root cause theo arm và time-to-first-find của ext1.

Bản trả lời cuối của “Chuyển FusionDV sang GPT/OpenAI” ghi đã sửa `fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py` và thêm `fusiondv_openai.py` dưới R7 WSL. `gpt` là mặc định theo báo cáo, `hybrid_gpt` gọi GPT khi UCB chững, Claude và Hybrid lịch sử vẫn có mode riêng. Planner dùng OpenAI SDK/Responses, structured output, timeout/retry và theo dõi token/chi phí ước tính. Theo báo cáo lịch sử, 16/16 test orchestrator và mock retry/JSON/Hybrid đã qua. Chưa xác minh GPT live, benchmark runner cũ chưa đưa GPT arms vào danh sách. Chưa đọc lại file WSL trong lượt này.

### Chi tiết replay Cascade v117

`FusionDV_Work_Report/REPORT.md` ghi handoff bổ sung fromhost trong RAM, giữ entry 0x80000000 và tohost 0x80004000. Manifest pin ELF, source, compiler, Spike và log. Lượt thật Cascade có 249 isolated hit, +42 candidate so baseline. Lượt DRVFuzz có 359 isolated hit, +53 candidate, nhận feedback từ Cascade. Union candidate +93, chưa merge và chưa kiểm architectural equivalence. Bộ lọc chặn plan kế tiếp, đã có regression test cho sửa lỗi nhưng chưa lặp campaign DUT nhiều vòng sau bản sửa cuối theo báo cáo này.



## 7. Prototype trước CVA6 và các mốc WT bổ sung

Các chat SKYT mô tả mục tiêu Agent Harness chẩn đoán hole từ goal, spec, log và lịch sử. Kiến trúc ý tưởng gồm Coverage Goal DB, Uncovered Queue, Semantic Analyzer, Router, Strategy Pool, Handoff, DUT/ISS và Run History. Coverage feedback cập nhật DB, history hỗ trợ router, artifact có thể tái sử dụng ở lượt sau. “Learning” trong sơ đồ là mục tiêu thiết kế. Chưa có evidence fine-tune model trong hồ sơ đã xét.

Prototype được nhắc tại `C:\Users\kiman\FusionDV` và `/home/kiman/fusiondv-spike`, với `fusiondv_v02.py`, mock tools, `fusiondv_spike_v01.py`, `spike_adapter.py`, `div_overflow.S` và history JSONL. Những đường dẫn này lấy từ chat, chưa kiểm trực tiếp. DATA G001 nối Spike ở mốc đầu. Benchmark v0.8 báo cáo 5 trial và 4 goal DIV/REM. Qwen đạt đủ goal 5/5, Fixed ON và Rule-Based 3/5, Fixed OFF 0/5. Qwen trung bình 11,26 giây/trial, Fixed ON 3,04, Rule-Based 2,77, Fixed OFF 4,02. Qwen luôn chọn SDModel probability 1,0, trong khi Fixed ON dùng 0,5 và Rule-Based 0,5→0,75. Chưa có seed DRVFuzz điều khiển được, kết quả là ISS goals. Cần kiểm thử tham số ngang nhau khi tái đánh giá.

Ban đầu SimFuzz dự kiến làm SEQUENCE. Chat “Mã nguồn SimFuzz” ghi chưa tìm được source công khai phù hợp rồi chuyển sang Cascade. URL được nhắc là `https://github.com/cascade-artifacts-designs/cascade-meta` và `https://github.com/cascade-artifacts-designs/cascade-cva6`. Các URL và remote checkout chưa được xác minh lại. Giai đoạn Rocket/BMCFuzz gồm build, smoke và chuẩn bị formal. Chưa đủ evidence kết luận full-core formal closure. Chat cài CVA6 pulp-v2 ghi tách Verilator 5.008 khỏi 5.053 của Rocket/BMCFuzz. Sau đó mentor chốt pulp-v1.0.0 theo ảnh trao đổi đã xem, vì release v4.2.0 cũ là single issue.

- **BMC v120.** Chat “Tích hợp EXPLORE_STATE_BMC” ghi STATE thêm 2 native candidate, AUTO/DATA thêm 6, ledger 690/2.275. Official baseline giữ 506. STATE hỗ trợ bounded branch_unit proxy, full-core equivalence còn NOT_CHECKED.
- **E2/E3.** Chat “Run E2 vs E3 experiments” ghi ba vòng mỗi nhánh, E2 thêm 46 observed, E3 thêm 28, accepted gain đều 0. E2 có 25 bin từ test khớp trace và không deviation. Qwen chọn DATA ba lần, thêm khoảng 82 giây suy luận. Một lý do gán signed overflow với COV-042 MRET/MPRV thiếu evidence được ghi riêng.
- **WT R2.** Báo cáo `FusionDV_WT_20261106_R2/BAO_CAO_BAN_GIAO_VI.md` giữ 2.219 native, trừ 193 N/A và 6 ignore → 2.020 applicable. Campaign 10 vòng, 253,1 giây, Qwen chọn Cascade, +0 observed/+7 validated từ 1.664/1.612 lên 1.664/1.619. Các backend khác thiếu target hỗ trợ ở checkpoint đó.
- **WT R3/R4.** `FusionDV_WT_20261106_R3/BAO_CAO_BAN_GIAO_VI.md` phân 401 hole tại đầu R3 thành 83 data, 0 sequence thuần, 64 state, 183 hybrid, 71 ngoài khả năng triển khai. `FusionDV_WT_20261106_R4/README.md` xác nhận cuối R3 1.621 validated, còn 399 hole gồm 356 unobserved và 43 observed chưa validated. TSV có tên audit-final vẫn thuộc checkpoint đầu R3 1.619. Hai credit sau đó phải ghép bằng feedback/SHA.
- **WT R5.** `FusionDV_WT_20261106_R5_Work/evidence/r5/KET_QUA_WT_R5_VI.md` ghi bốn vòng Qwen và bốn deterministic đều scoped PASS, đều +0 observed/+0 validated. Qwen mất từng vòng 68,682 / 42,384 / 48,496 / 43,123 giây. Deterministic 14,471 / 4,873 / 10,148 / 6,452 giây. Claude ở mốc này dùng mock.
- **E0 scoped.** `coverage_E0_20261104/REPORT_VI.md` ghi 856/2.275 frozen raw → 846/2.219 sau replay scoped. Bỏ 56 bin có 9 từng hit và 1 bin debug-access còn tồn tại trở thành MISS trong điều kiện debug disabled. Có 39 input observational, 201 signature pass. Cumulative 1.554 observed và 1.189 validated. Cần giữ phân loại oracle từng test.

## 8. Luồng kiểm định team và tài liệu đính kèm

Chat “setup môi trường verify” và weekly report mô tả luồng server VtSingleCPU dùng SystemVerilog/Xcelium, AXI RAM, D-cache/PTW, BIN→HEX, tohost, bind trace và normalize/compare Spike. Arithmetic basic, random instruction, jump stress và random jump được báo cáo pass. MMU stress, unaligned load/store và AMO còn mismatch ở thời điểm báo cáo. Luồng local CVA6/Verilator cung cấp môi trường thực nghiệm FusionDV. Mapping config và quan sát giữa hai luồng cần audit trước khi chuyển policy.

Weekly report tuần 39–43 ghi tiến trình hoàn thiện Feature List, Testplan, Coverage Matrix và proposal theo mentor review. Matrix được sửa theo RTL block/module thật, explicit bins, sampling và closure predicate. Mentor ưu tiên sample từ monitor, chấp nhận collector riêng theo chat hiện có. Chưa có bằng chứng mọi item được mentor approve hoặc triển khai xong.

Đã mở 56 tệp preview đính kèm theo công cụ trả về, gồm 20 TXT/MD/HTML, 5 tài liệu XML trong DOCX/XLSX, 5 PDF trích xuất text và 26 ảnh đã xem theo bảng ảnh thu nhỏ. Một số ảnh có chữ nhỏ chưa đọc đủ từng dòng. Các file preview có thể là bản sao của cùng attachment ở nhiều nhánh. Phần XML/text không xác minh toàn bộ công thức Excel hoặc layout PDF. Archive trong workspace được kiểm hiện diện, chưa giải nén kiểm toán hết.

Tài liệu workflow v1.7 mô tả top-level log-vs-log co-simulation với Spike, riscv-dv là generator mặc định và block-level UVM. TXT matrix mới có chuỗi COV–FL–TP, một số Source File/Line còn TBD. Signal table mô tả retire theo commit_ack && !commit_drop và thứ tự port 0 trước 1. Những điều này thuộc phiên bản tài liệu VtCPU đã đọc, cần kiểm tín hiệu RTL hiện hành.

Ảnh mentor nhắc known issues gồm MRET/MPRV, cause LR, LR/PMP, ECALL/EBREAK tval, debug, stvec vectored và VA non-canonical. Giữ nhãn known theo nguồn người dùng, cần reproducer riêng để xác nhận trên build đang dùng. Một ảnh khác nhắc nghiên cứu Whisper ISS và bài DVCon 1055 cho khả năng sinh ASM theo yêu cầu dùng chung nhiều core. Đây mới là gợi ý nghiên cứu trong trao đổi, chưa đọc bài hoặc xác minh khả năng tích hợp.

## 9. Việc hoàn thành, còn lại và giới hạn truy cập

Đã có prototype agent/tool-call/history, backend DRVFuzz và Cascade chạy trên CVA6, coverage collector native, adapter/handoff, các lớp preflight/provenance, replay/trace/signature gate và nhiều campaign/triage có artifact. Đã có các policy UCB/RR/Claude/Hybrid, benchmark main1 và một phần ext1. Báo cáo chat ghi migration GPT đã qua 16/16 test orchestrator cùng mock retry/JSON/Hybrid. Chưa có GPT live hoặc benchmark GPT hoàn tất.

Theo chat “Dừng benchmark FusionDV” kiểm tra sau cùng, ext1 đã dừng với 35/80 DONE (19 E0, 16 R7), 43 PENDING và 2 cờ RUNNING cũ của E0 RR seed7/DRVFuzz seed7. Log logout Claude do người dùng gửi đã thành công. Trong lượt tổng hợp này WSL trả Access denied và UNC không truy cập được, nên tình trạng hiện tại ngày 17/11 chưa kiểm trực tiếp.

Việc tiếp tục gồm chốt DUT/config/universe của team, mapping FL–TP–COV–sampler, oracle và quyền điều khiển stimulus, review deviation và pending R7, kiểm lại code GPT, đo chi phí người/máy end-to-end và đánh giá trên target/seed mới. Cần xác định cụ thể điều kiện của xác nhận FusionDV kém truyền thống và mức cải thiện đủ để đưa vào workflow. Nghiên cứu primary sources về closure và metrics còn là đầu việc kế tiếp. Các bước/metric đề xuất trong tài liệu này chưa phải literature review mới.

Đã liệt kê lịch sử ChatGPT và Codex cả active và archived, chọn tổng cộng 99 chat, gồm các chat TT Viettel và hai chat closure/workflow liên quan, truy xuất 356 lượt theo hết cursor của tập chat được chọn sau retry các lỗi mạng. Đây là số lượt công cụ trả về, các nhánh có thể lặp nội dung. Một số message dài bị công cụ đánh dấu truncated. Không thể khẳng định đã đọc toàn bộ nội dung gốc bị cắt, mọi file trong archive hoặc nội dung của external link chưa mở. Dữ liệu chưa truy cập giữ trạng thái chưa xác minh.

Các nguồn chat chính để tiếp tục tìm evidence

- [Mã nguồn SimFuzz](chatgpt-conversation://6ada08f7-ec88-83ec-ba6c-096b378e7538), [Branch · Mã nguồn SimFuzz](chatgpt-conversation://6add013d-34bc-83ec-9071-fdefef19c38c), [Branch · Mã nguồn SimFuzz](chatgpt-conversation://6adb1e0c-69c8-83ec-9514-d92bd317e0f1).
- [SKYT](chatgpt-conversation://6a827314-852c-83ec-ad50-6a7151b80525), [Nhánh · Branch · Branch · SKYT](chatgpt-conversation://6ac78f5e-7140-83ec-a97f-7ba87ad2f420), [SKYT - Chạy local máy cá nhân](chatgpt-conversation://6aca0964-5d38-83ec-ba0d-1f4873b0f521).
- [setup môi trường verify](chatgpt-conversation://6abc65dc-98a4-83ec-8c30-a8db04b43db1), [coverage matrix](chatgpt-conversation://6abdf683-acd0-83ec-ae21-a761f9cc7855), [Branch · coverage matrix](chatgpt-conversation://6ac7434c-eb24-83ec-bdfc-1ed761b579b3), [Giải thích flow kiểm định](chatgpt-conversation://6af57fd3-b528-83ec-a9fa-b7dd2de45e84).
- [Tích hợp Cascade CVA6](chatgpt-conversation://6add06ba-0bec-83ec-884d-1f6bea5afd8c), [Branch · Branch · Branch · Tích hợp Cascade CVA6](chatgpt-conversation://6af06fcc-36c0-83ec-bb17-4c75cea21f5f).
- [Phân tích benchmark FusionDV](chatgpt-conversation://01a1c30c-dfc1-7c71-97a5-1ea0a211297f), [Dừng benchmark FusionDV](chatgpt-conversation://01a1c3bc-ca1f-7193-89ef-c3bb29470e6e), [Chuyển FusionDV sang GPT/OpenAI](chatgpt-conversation://01a1c3c9-6432-76c2-b454-d5d6d261f3a3).
- [Tích hợp EXPLORE_STATE_BMC](chatgpt-conversation://01a17407-fcf5-7e81-888a-d0fdf89cfa70), [Run E2 vs E3 experiments](chatgpt-conversation://01a18ba5-a753-7d63-adac-4cdd7d618340), [Hoàn thiện FusionDV R6](chatgpt-conversation://01a1aeac-19e3-7d42-acec-da446b3befa7).



## 10. Danh mục attachment đã truy cập

Các tệp được gắn với chat nguồn. Đường dẫn preview tạm được lược bỏ để bản bàn giao dùng được khi chuyển máy. Nội dung báo cáo ở trên chỉ dùng phần liên quan FusionDV/verification.

| Tệp | Chat nguồn | Cách đọc |
|---|---|---|
| cpu-verification-workflow_v1.7.html | Giải thích flow kiểm định | Đọc văn bản |
| 1000067092.jpg | Soạn lời chào nhóm | Đã xem ảnh thu nhỏ |
| 1000066850.jpg | Nhánh · Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đã xem ảnh thu nhỏ |
| 1000066848.jpg | Nhánh · Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đã xem ảnh thu nhỏ |
| image(20261110-021139).png | Branch · Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đã xem ảnh thu nhỏ |
| image(20261110-015418).png | Branch · Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đã xem ảnh thu nhỏ |
| Pasted text(20261110-013329).txt | Branch · Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| Pasted text(20261108-111735).txt | Branch · Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| Pasted markdown (4).md | Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| Pasted text (3).txt | Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| Pasted markdown (2)(1).md | Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| Pasted markdown(20261030-095206).md | Branch · Branch · Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| CVA6_Coverage_Matrix_v2.1_KimAnh_updated_20261028.xlsx | Branch · Tích hợp Cascade CVA6 | Trích xuất XML |
| Pasted text(20261028-021232).txt | Branch · Tích hợp Cascade CVA6 | Đọc văn bản |
| Pasted text(20261028-021911).txt | Tích hợp Cascade CVA6 | Đọc văn bản |
| anhntk50_weeklyreport_43rdweek_2026.pdf | Tách khối báo cáo | Trích xuất text PDF |
| Pasted text(20261025-201319).txt | setup môi trường verify | Đọc văn bản |
| image(20261020-102051).png | setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261020-102040).png | setup môi trường verify | Đã xem ảnh thu nhỏ |
| Pasted text(20261024-185838).txt | Mã nguồn SimFuzz | Đọc văn bản |
| Pasted text(20261024-185838).txt | Branch · Mã nguồn SimFuzz | Đọc văn bản |
| image(20261022-100419).png | Branch · Branch · Branch · SKYT - Chạy local máy cá nhân | Đã xem ảnh thu nhỏ |
| image(20261022-100403).png | Branch · Branch · Branch · SKYT - Chạy local máy cá nhân | Đã xem ảnh thu nhỏ |
| Pasted text(20261022-032554).txt | Branch · Branch · Branch · SKYT - Chạy local máy cá nhân | Đọc văn bản |
| CV_Viettel (1).pdf | Chỉnh CV kỹ sư kiểm chứng | Trích xuất text PDF |
| Pasted text(20261022-032554).txt | Branch · Branch · SKYT - Chạy local máy cá nhân | Đọc văn bản |
| Pasted text(20261022-032554).txt | Branch · SKYT - Chạy local máy cá nhân | Đọc văn bản |
| image(20261021-074405).png | SKYT - Chạy local máy cá nhân | Đã xem ảnh thu nhỏ |
| image(20261020-100923).png | SKYT - Chạy local máy cá nhân | Đã xem ảnh thu nhỏ |
| Danh_sach_cau_hoi_phong_van_DV_RISC-V.docx | 2 spec risv | Trích xuất XML |
| Câu hỏi phỏng vấn thực tập sinh DV RISC-V.docx | 2 spec risv | Trích xuất XML |
| Danh_sach_cau_hoi_phong_van_DV_RISC-V.docx | Branch · 2 spec risv | Trích xuất XML |
| Câu hỏi phỏng vấn thực tập sinh DV RISC-V.docx | Branch · 2 spec risv | Trích xuất XML |
| image(20261015-092523).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261015-092002).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261015-091635).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261015-091629).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261015-091617).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261015-091606).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| image(20261015-091557).png | Branch · setup môi trường verify | Đã xem ảnh thu nhỏ |
| FusionDV Proposal - Lần 4 (1).pdf | SKYT script | Trích xuất text PDF |
| Pasted text(20261010-094300).txt | weekly report 41st | Đọc văn bản |
| image(20261008-101716).png | weekly report 41st | Đã xem ảnh thu nhỏ |
| image(20261008-101708).png | weekly report 41st | Đã xem ảnh thu nhỏ |
| image(20261008-101700).png | weekly report 41st | Đã xem ảnh thu nhỏ |
| image(20261008-101651).png | weekly report 41st | Đã xem ảnh thu nhỏ |
| image(20261008-101455).png | weekly report 41st | Đã xem ảnh thu nhỏ |
| image(20261009-022231).png | Branch · Nhánh · Branch · Branch · SKYT | Đã xem ảnh thu nhỏ |
| image(20261009-015529).png | Branch · Nhánh · Branch · Branch · SKYT | Đã xem ảnh thu nhỏ |
| Pasted text(20261008-064949).txt | coverage matrix | Đọc văn bản |
| Pasted text(10).txt | coverage matrix | Đọc văn bản |
| FusionDV Proposal - Lần 4 (1).pdf | Viết script trình bày | Trích xuất text PDF |
| FusionDV Proposal - Lần 4.pdf | Branch · SKYT | Trích xuất text PDF |
| Pasted text(20261003-060955).txt | weekly report 40th | Đọc văn bản |
| image(20260927-165035).png | weekly report 39th | Đã xem ảnh thu nhỏ |
| Pasted text(20260927-163923).txt | weekly report 39th | Đọc văn bản |
