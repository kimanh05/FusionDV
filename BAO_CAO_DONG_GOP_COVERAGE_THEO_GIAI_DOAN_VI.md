# Đóng góp coverage theo giai đoạn — FusionDV / CVA6 open-source

Audit offline,11/11/2026. Không chạy DUT/Spike/model, không sửa checkpoint/backend. Scope so sánh chính là1935 ID của R7; không dùng Coverage Matrix VtCPU/Viettel để tính. Timeline và per-testcase provenance trong r7/review/historical_contribution_20261111/.

## Câu trả lời chính

|Phân rã được hỏi|Kết quả kiểm chứng|
|---|---|
|Truyền thống đạt trước lần đầu dùng FusionDV → X bins (X%)|**UNKNOWN** cho mốc lịch sử toàn dự án. Không có snapshot bin IDs được xác thực ngay trước lần đầu điều phối và timeline đầy đủ của các thử nghiệm tháng10.|
|FusionDV bổ sung theo first-seen thực tế → +Y unique observed (+Y điểm %)|**UNKNOWN** cho toàn lịch sử. Không được gán852 hay toàn bộ hậu E0 cho orchestration/Agent.|
|Tổng tích lũy R7|**1664/1935=85.995%≈86.00%; validated1539/1935=79.535%**|

Một phân rã **hẹp hơn nhưng xác minh được theo checkpoint**:

|Mốc|Observed|Unique observed thêm sau mốc|
|---|---:|---:|
|Frozen Stage F, trước chuỗi campaign R2→R7 được ledger nhập|1664/1935=86.00%|—|
|Campaign R2,R3,R6 thực sự được nhập chuỗi checkpoint|—|**+0 observed (+0 điểm %)**|
|R7 audit/promotion|1664/1935|+0 observed|

Tập observed Stage F bằng đúng tập observed R7. Điều này chứng minh **không có observed bin R7 nào mới được thêm bởi chuỗi campaign R2→R7**; không chứng minh1664 bin đều là traditional trước mọi hoạt động FusionDV. Stage F tổng hợp architectural/riscv-dv/directed/re-audit, có một lịch sử trước đó cần truy nguyên riêng.

## Phương pháp và giới hạn first-seen

Đọc credit_provenance.json (886 entries/833 records theo metadata), credit_ledger, source builder provenance; C70 archive native .dat, tất cả cumulative observed/validated .dat còn lưu của chain, frozen Stage F và current R7 sets. Data cũ được intersect với1935ID, không chia cho denominator2213/2020 của bản gốc. Không coi legacy validated là current R7 validated: oracle/sampling đã thay đổi và audit R7 có withholding85 pending.

`timeline.json/tsv` là **thứ tự merge/credit-chain đã ghi**, không phải chứng minh thứ tự execution tuyệt đối. `first_seen_checkpoint.tsv` là first occurrence trong snapshot-chain này; không tự gán timestamp first-ever hoặc tác giả testcase. Các testcase có nhiều supporters không cộng trùng. `testcase_provenance.tsv` xuất toàn bộ entries, source_stage,pass_kind,ELF hash,coverage paths,credited_targets. Đây chủ yếu là provenance validated; không giả first-credit validated chính là first-observed.

Native legacy .dat mang cùng bin IDs nhưng không có chứng nhận mọi epoch dùng cùng binary SHA R7; dùng để truy lịch sử recorded accounting, không tuyên bố replay mới trên binary hiện tại. E0 reconstructed/replayed hiện tại được báo riêng. Một số support paths nằm ngoài workspace ở bản dự án gốc còn đọc được; input_hashes ghi chính xác files đã đọc.

## Timeline recovered checkpoint chain (intersect scope1935)

|Giai đoạn / phương pháp|O trước|ΔO unique|ΔV mới ghi|O sau|V sau|Evidence|
|---|---:|---:|---:|---:|---:|---|
|C70_archive_E0|0|846|661|846|661|/home/kiman/fusiondv-r7-wip/evidence/C70_traditional_20261105.zip!scope/E0_scoped_observed.dat|
|C70_cumulative|846|708|528|1554|1189|/home/kiman/fusiondv-r7-wip/evidence/C70_traditional_20261105.zip!scope/cumulative_scoped_observed.dat|
|FP|1554|0|68|1554|1257|/home/kiman/fusiondv-cva6-integration-v110/reports/mentor_fp_check_20261104|
|closure|1554|0|9|1554|1266|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_closure_20261105|
|selfcheck|1554|13|25|1567|1291|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_selfcheck_final_20261105|
|irq|1567|35|32|1602|1323|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_standard_irq_final_20261105|
|hpm|1602|14|18|1616|1341|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_standard_hpm_final_20261105|
|traps|1616|22|19|1638|1360|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_standard_traps_final_20261105|
|remaining|1638|7|7|1645|1367|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_standard_remaining_20261105|
|irq_followup|1645|6|6|1651|1373|/home/kiman/fusiondv-cva6-integration-v110/reports/directed_standard_irq_followup_20261105|
|reaudit|1651|0|22|1651|1395|/home/kiman/fusiondv-cva6-integration-v110/reports/reaudit_directed_final_20261105T085152Z|
|reaudit_adjudicated|1651|0|1|1651|1396|/home/kiman/fusiondv-cva6-integration-v110/reports/reaudit_directed_final_20261105T085152Z/adjudicated/validated.dat|
|wt_b|1651|4|203|1655|1599|/home/kiman/fusiondv-cva6-integration-v110/reports/wt_followup_20261105_b|
|wt_c|1655|0|0|1655|1599|/home/kiman/fusiondv-cva6-integration-v110/reports/wt_followup_20261105_c|
|wt_d|1655|0|0|1655|1599|/home/kiman/fusiondv-cva6-integration-v110/reports/wt_followup_20261105_d|
|wt_e|1655|0|4|1655|1603|/home/kiman/fusiondv-cva6-integration-v110/reports/wt_followup_20261105_e|
|wt_f|1655|9|9|1664|1612|/home/kiman/fusiondv-cva6-integration-v110/reports/wt_followup_20261105_f|
|Frozen_Stage_F|1664|0|0|1664|1612|evidence/wt_stage_f|
|R2|1664|0|7|1664|1619|evidence/r2/auto-r2/summary.json|
|R3|1664|0|2|1664|1621|evidence/r3/auto-final/summary.json|
|R6|1664|0|2|1664|1623|evidence/r6/r6-deterministic/summary.json|
|R7|1664|0|1|1664|1539|r7/audit_result/credit_ledger.json|

R7 giảm validated1623→1539:85 pending bị withheld và1promotion, không phải mất observed. ΔV mới1 không mô tả net−84; timeline.json ghi lost_validated đầy đủ. Không cộng cácΔV qua giai đoạn rồi gọi đó là current proof nếu không trừ withholding.

C70 archive E0846/661 khác E0 hiện tại812/621. Archive count không thay thế checkpoint E0: selection corpus, replay/audit và policy khác nhau. Không dùng846 làm current GPT starting baseline.

## Corpus E0 hiện tại: Architectural Tests và RISC-V DV

Tái tính từ đúng audit inputs của derive_e0 (không chạy simulator): architectural corpus union627 observed IDs; RISC-V DV/filelist corpus union633; giao448; union812. Không cộng627+633. Đây là corpus selected/replayed E0, không phải tổng mọi test truyền thống. Phân bổ first-ever448 shared bins giữa hai phương pháp UNKNOWN vì thiếu execution chronology. Artifact e0_corpus_overlap.json.

## Những phương pháp truyền thống/độc lập xác định được

Provenance C70 in-chain:201 architectural entries,39 RISC-V DV/filelist,133 POST_E0_DIRECTED,3 POST_E0_ARCH_RETRY. Đây là số entries, không phải distinct ELFs hay bins; phải union native IDs. C70 archive cumulative đạt1554 recorded observed; từ archive E0846 thêm708 unique IDs trong merge-chain. Sau đó selfcheck/IRQ/HPM/traps/remaining/IRQ-followup/WT stages thêm110 unique recorded IDs →1664. FP68 và closure9 trong đầu chain là **validated gains, observed gain0**, không phải77 observed mới.

Các layers này có direct testcase/result artifacts và stage rules (signature,strict trace,dual selfcheck,independent RVFI,manual), không có record main-orchestrator chọn backend trong layer. Không gán chúng cho GPT/Claude chỉ vì project tên FusionDV hoặc assistant đã viết directed test. Tuy nhiên `POST_E0_DIRECTED`/report name không chứng minh chính xác ngày execution đầu tiên, authorship hoặc độc lập với mọi planning trước đó; vì vậy không đủ để gọi toàn tập này là traditional pre-first-FusionDV.

## FusionDV bắt đầu từ khi nào?

Có evidence sớm hơn ledger tháng11 tại `/home/kiman/fusiondv-cva6-integration-v110/experiments/cva6_closure/`:

- round1f/coverage_feedback.json ghi generator DRVFuzz,agent_selected DATA_M_DIVISION_CORNERS,reported387→489(+102),equivalence NOT_CHECKED. drvfuzz_generate.log có timestamp2026-10-23 và lần compile failed do ISA string svinval; log đó không phải replay proof của reported successful result. Có isa_limited/sdmodel artifacts riêng. Không lấy102 làm current R7 gain.
- round1g/coverage_feedback.json ghi RISCV-DV PyFlow,agent_selected SEQ_COMPRESSED_CONTROL,489→506(+17),KNOWN_DEVIATION_OBSERVED,equivalence NOT_CHECKED. Không lấy17 làm current R7 gain.
- round1h có DUT worker directories ghi timestamp20261024/25. Directory name không tự chứng minh first-ever orchestration, model identity hoặc native-universe equivalence.
- StageF-seeded `evidence/agent-release-wt`,R2 auto-baseline/auto-r2 có Windows-Ollama selection, Cascade/DATA/STATE actions. R3 auto-final có8 rounds Windows-Ollama→BMC/DATA/Cascade. Đây là orchestration evidence chắc hơn record agent_selected đơn lẻ, nhưng chưa thể gọi là lần đầu toàn dự án.
- Multi-backend benchmark orchestrator được mô tả trong BAO_CAO_FUSIONDV_ORCHESTRATION_VI.md; main1/pilot/ext1 là measurements ngoài ledger, không tự promote.

**Earliest actual start timestamp của FusionDV = UNKNOWN.** Có upper evidence rằng những thử nghiệm tích hợp đã tồn tại trước Stage F; không xác định được một cutover sạch “traditional rồi mới FusionDV” từ timestamps mtime hoặc tên thư mục.

## Campaign nào thực sự thêm credit vào chuỗi R7?

- R2 auto-r2:7 unique validated IDs,0observed mới. Credit rounds thuộc Cascade/DATA; dùng selected_by và action từng round trong summary/provenance, không tự gọi GPT.
- R3 auto-final:2validated,0observed; round1 BMC FP-int minimum và round8 DATA conversion. Mọi ID đã observed trước.
- R6 deterministic và Windows-Ollama đều đạt cùng2 conversion opcode IDs qua **DIRECTED_WT_FP**. Unique union2, không4; reference directed backend không phải output DRVFuzz/Cascade/BMC, không tự quy Agent.
- Tổng campaign credit-chain:+11 legacy validated unique (7+2+2),+0observed. Current R7 còn cần audited oracle evidence và replacement: `credit_ledger.json` nêu FCVT_W_S_zero evidence cũ không hợp lệ và dùng r7 oracle replacement. Vì vậy credit-chain first-origin không phải toàn bộ bằng chứng cuối cùng.
- R7 promotion1 là revalidation của observed bin có sẵn, không generation mới.

Standalone backend: round1f direct generator logs, isolated R2 data/sequence/state diagnostic campaigns và ModeB có artifacts riêng. Chúng không được cộng vào ledger chỉ vì tool trùng tên. Phải có invocation/selector+coverage-mapping+promotion chain để quy attribution. Chưa có per-test absolute execution chronology đủ để phân standalone vs orchestrated cho toàn bộ giai đoạn sớm; giữ UNKNOWN phần đó.

## GPT Agent-only riêng — evidence hiện có

|Campaign|StartingO/V|FinalO/V|ΔO|ΔV|Cases/calls|Total/Agent seconds|
|---|---|---|---:|---:|---|---|
|seed101,runs/gpt-codex-smoke-20261110-063828|812/621|840/637|28|16|1/1|22.474/19.125|
|seed102,runs/gpt-agent-pilot-E0-s102-20261110-090357|812/621|859/669|47|48|12/3|89.601/54.052|

Unique union **+49observed/+48validated so với E0**, không75/64; observed overlap26,validated overlap16. Hypothetical common E0 union861/1935=44.496%,V669. Không phải continued campaign hoặc checkpoint update. **0observed mới ngoài R7**,3validated ngoài R7 recordedV nhưng chúng đã observed. Prior exact trace/native audit nằm ở r7/review/observed_metric_audit_20261111/results_final/campaign_union.json và campaigns.json; không replay lại.

PASS_SCOPED không đòi mọi checker class PASS; các GPT runs có CSR/FPU/etc mismatch classes. Vì vậy49 là recorded observed campaign metric, không tự gọi49 plan-admitted functional bins. Agent điều phối DRVFuzz, không author operands/instructions. Không đưa R7 directed closure hay custom CSR live01 vào GPT score.

## E0→R7=852 thực sự nói gì?

Đây chỉ là set difference current reconstructed checkpoints. StageF observed=R7 observed; khác biệt chủ yếu được lịch sử cumulative directed/architectural corpus hỗ trợ, không nằm trong imported R2→R7 observed gains. Không có cơ sở quy852 cho Agent hoặc orchestration. Cũng không có cơ sở biếnE0 thành toàn bộ traditional achievement: nó cố ý chỉ lấy một corpus architectural/RISC-V DV, loại directed và audit lọc khác archive cũ.

## Evidence còn thiếu để trả X/Y toàn lịch sử chính xác

1. Snapshot O/V ID set và sampler/binary/config hashes ngay trước invocation FusionDV đầu tiên; không chỉ baseline_bins387.
2. Mọi raw native DB, replay inputs và successful logs ứng với round1f/1g feedback, cùng chứng minh universe tương đương R7. Compile-failure log không thay được replay proof.
3. Ordered event log gồm timestamp/seed/source/selector/ELF hash để đặt standalone,Agent,manual directed theo execution thực tế; chronology từ merge layer hoặc mtime không đủ.
4. Mapping earliest observed→all testcase supporters cho early stages, khác first validated credit; adjudication và promotions phải riêng.
5. Provenance origin của toàn POST_E0_DIRECTED và các unattributed/superseded runs nếu muốn phân method trước cutover.

Cho đến khi có những dữ liệu này, câu trả lời chính giữX/Y UNKNOWN. Kết luận chắc chắn là recovered StageF→R7 **1664 +0 =1664 observed** và GPT-only **+49 recorded observed soE0**, không phải “FusionDV đã đưa traditional812 lên1664”.
