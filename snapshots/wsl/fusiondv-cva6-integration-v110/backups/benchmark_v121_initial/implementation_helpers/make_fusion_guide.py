from pathlib import Path
import ast,json,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
roles={
'fusiondv.py':'Cổng lệnh của prototype ISS: phân phối subcommand bằng runpy; doctor chỉ kiểm tra file. Có các đích trỏ tới file không hiện diện, nên không dùng launcher này thay cho pipeline CVA6 mới.',
'fusiondv_agent_v07.py':'Agent ISS thế hệ đầu: đọc lịch sử, chọn tham số DATA bằng Qwen hoặc luật, gọi adapter WSL và gộp goal ISS.',
'fusiondv_directed_worker_v06.py':'Generator directed Python cũ, dựng assembly từ request rồi GCC/Spike/checker. Là baseline thử nghiệm riêng, không phải DRVFuzz.',
'fusiondv_drvfuzz_adapter.py':'Adapter DATA ISS: gọi DRVFuzz gốc và SDModel, xử lý tương thích ISA/binutils, GCC/Spike rồi kiểm tra trace. Không chạy RTL.',
'fusiondv_riscvdv_pyflow.py':'Adapter RISCV-DV PyFlow: kiểm tra môi trường, dựng lệnh run.py, chỉ nhận assembly mới trong job riêng.',
'fusiondv_sequence_v091.py':'Chuẩn bị testlist RISCV-DV, sinh sequence và đọc trace Spike để tìm LW→ADD RAW liền nhau; chưa phải coverage DUT.',
'bmcfuzz_adapter_v110.py':'Adapter native BMCFuzz cũ qua Windows→WSL, kiểm tra cấu hình và chạy opt-in; không chứng minh hỗ trợ CVA6 hay HIT từ exit code.',
'fusiondv_agent_v100.py':'Router Qwen/luật cho các goal ISS; chặn cặp goal/backend không hỗ trợ rồi gọi executor v093.',
'fusiondv_agent_v110.py':'Router ba strategy DATA/SEQUENCE/STATE, tái dùng v100 cho ISS và adapter BMCFuzz cho STATE; khác nhánh CVA6 v120.',
'fusiondv_run_v093.py':'Runner ISS hợp nhất: phân loại goal rồi gọi DATA DRVFuzz hoặc SEQUENCE RISCV-DV. DATA llm chỉ chọn tham số SDModel.',
'coverage_adapter.py':'Lớp Bin/Report và schema JSON coverage chuẩn hóa; kiểm tra, so sánh exact bin, tổng hợp và lập target. Không tự parse native Verilator.',
'closure_campaign.py':'Máy trạng thái planning: start/observe/next/summary trên snapshot đã chuẩn hóa; không tự chạy DUT hoặc generator.',
'fusiondv_trace_checker.py':'Giải mã DIV/REM trong commit trace Spike và kiểm điều kiện operand/kết quả của goal ISS; không so sánh DUT với Spike.',
'benchmark_iss_v100.py':'Benchmark ISS thực với DRVFuzz và RISCV-DV, lưu HIT/MISS/ERROR. Seed DATA chỉ là metadata; không dùng số này làm coverage RTL.',
'benchmark_router_v100.py':'Benchmark chọn tool trên cùng tập goal, đo route hợp lệ và latency; không chạy backend.',
'benchmark_router_v110.py':'So sánh router ba strategy trên sáu nhãn goal; không đo DUT.',
'bmcfuzz_cli_v110.py':'CLI probe và thực thi native BMCFuzz opt-in; dùng adapter STATE cũ.',
'cascade_cva6_handoff_v1.py':'Gọi thư viện Cascade để sinh machine code/ELF, patch khối kết thúc và vùng reset cho CVA6. Không tự chạy DUT.',
'closure_cli.py':'CLI start/observe/next/summary của planner coverage; đọc report JSON, ghi session và plan.',
'coverage_cli.py':'CLI inspect/compare/plan report coverage chuẩn hóa; không gọi simulator.',
'cva6_coverage_plan_v111.py':'Planner CVA6 đầu tiên: nhóm bin thiếu, tùy chọn hỏi Ollama; chỉ PLAN_ONLY.',
'cva6_coverage_plan_v112.py':'Planner thêm kiểm tra feedback vòng trước trước khi gửi Qwen.',
'cva6_coverage_plan_v113.py':'Planner thêm experience memory, ghép lịch sử với coverage thật; ROOT của nhiều module mới kế thừa từ đây.',
'cva6_coverage_plan_v114.py':'Planner có bằng chứng: đối chiếu RTL sampler và matrix COV, dựng candidate và kiểm lựa chọn; sha/write_new cũng được nhiều tool dùng.',
'cva6_deviation.py':'Parser diagnostic/monitor bảo thủ; trả deviation IDs và trạng thái review. Summary zero không chứng minh equivalence.',
'cva6_differential_gate.py':'Kiểm commit stream có thứ tự trong giới hạn; không cho phép tự promote coverage.',
'cva6_dry_run_backends_v116.py':'Lệnh kiểm wiring hai backend bằng dry-run orchestrator, không sinh ELF hay chạy DUT.',
'cva6_dut_worker_v115.py':'Worker DUT một lần thế hệ v115: kiểm ELF/input, flock, bảo toàn file coverage chung, simulator timeout, đọc .dat cô lập và compare baseline.',
'cva6_dut_adapter_v116.py':'Worker mở rộng manifest generator v116 và live plan/resume. Dùng lock chung CVA6; lưu log, trace, .dat, result; không merge.',
'cva6_execution_runner_v114.py':'Kiểm provenance/candidate và profile DRVFuzz, chạy generator bounded/process group; chưa có DUT trong runner này.',
'cva6_feedback_plan_v115.py':'verified_feedback tái đọc log/native .dat/input hash; trả bin mới so baseline, deviation và nhãn HIT_CANDIDATE; main là luồng preflight cũ.',
'cva6_generators_v116.py':'Registry DATA/SEQUENCE/STATE: preflight pin, dựng command, sinh và kiểm ELF entry/tohost, manifest. Cascade được nối qua backend v117.',
'cva6_orchestrator_v116.py':'Một vòng live: baseline→collect memory→pending→Qwen→validate→generator→DUT adapter→feedback→memory→advisory plan tiếp. Đọc lịch sử phát triển toàn cục.',
'cva6_pending_coverage_v116.py':'Quét run đủ điều kiện, tái kiểm chứng feedback rồi union exact bin ID; không merge. compact_summary là context cho Qwen.',
'cva6_qwen_compact_v116.py':'Rút context theo capability/goal, gọi Ollama Windows local qua bridge PowerShell, lưu request/response/token/latency, chặn response cắt ngắn.',
'cva6_sequence_preflight_v116.py':'Smoke audit generator-only; không tính là agent coverage gain.',
'cva6_campaign_v117.py':'Lặp orchestrator tối đa 20 vòng: goal chỉ áp dụng vòng đầu, các vòng sau AUTO. Không phù hợp làm nhánh DATA-only công bằng.',
'cva6_cascade_backend_v117.py':'Kiểm pin Cascade, dựng môi trường/seed, nhận ELF handoff, disassemble program.S và kiểm patched ELF kết thúc trên Spike.',
'cva6_state_bmc_v118.py':'Feasibility formal cấp unit serdiv, preflight/run; cố ý không cho live agent dùng trực tiếp.',
'cva6_state_replay_v118.py':'Chuyển witness sang ELF và audit RTL độc lập; không tự được tính là STATE agent-qualified.',
'cva6_state_jalr_v119.py':'Audit proxy JALR bounded nối witness với native coverage, vẫn fail-closed cho STATE.',
'cva6_state_verify_v119.py':'Đọc lại witness/trace của audit v119; không promote ledger.',
'cva6_state_proxy_v120.py':'STATE hiện tại: bounded branch_unit JALR, solver witness→ELF→DUT/RVFI/native target. Chỉ một target pin, không phải BMC full-core.',
'cva6_state_audit_v120.py':'Audit read-only và negative tests trên bản sao bằng chứng STATE, không sửa evidence gốc.',
'fusiondv_experience_memory_v1.py':'Collector đọc artifacts CVA6/DRVFuzz/FusionDV, hash/path, coverage timeline và plan/feedback; không huấn luyện lại Qwen.',
'sequence_pipeline_v093.py':'Pipeline SEQUENCE ISS: adapter v091→RISCV-DV→GCC→Spike→trace checker LW→ADD; không phải Cascade/RTL.',
'verify_three_backends_v110.py':'Smoke wiring ba backend thế hệ v110; không tự launch BMC native.',
'cva6_benchmark_v121.py':'Runner benchmark mới E1–E4: lịch sử riêng mỗi arm/trial, pin snapshot, corpus ELF/log/hash, native feedback, checkpoint JSON/CSV và SVG. E0/E5 chưa được thực thi.',
'cva6_benchmark_worker_v121.py':'Worker riêng cho benchmark, tái dùng cơ chế DUT v116 nhưng xác nhận plan deterministic/live benchmark riêng; không đọc latest_feedback toàn cục, không sửa worker cũ.'}
roles.update({'cva6_benchmark_v122.py':'Runner E1–E5 tách riêng bổ sung policy fallback: E5 chỉ xét bounded JALR sau 5 test hoàn tất không tăng bin và target chưa HIT trong arm; không import development ledger.', 'cva6_benchmark_worker_v122.py':'Worker cho runner v122; giữ lock/backup/shared coverage giống v116, hỗ trợ plan formal v114 đúng contract riêng khi E5 đủ điều kiện.', 'cva6_benchmark_replay_v121.py':'Tái chạy corpus ELF đã lưu trên DUT pin; copy manifest sang thư mục mới, không giả sinh testcase mới hoặc gọi Qwen. Source pin phải còn khớp.'})
roles.update({'cva6_benchmark_resume_v123.py':'Helper resume v121 theo đúng tập source pin trong manifest gốc; vẫn chặn file cũ đổi hash, ghi resume audit riêng.', 'analyze_fusion_benchmark_v123.py':'Đọc checkpoint và tái kiểm native của từng DUT completed; xuất thống kê arm/trial/strategy và costs.csv gồm token/latency.', 'queue_fusion_e5_v122.py':'Chờ resource lock của campaign chính rồi chạy E5 riêng với budget cố định; không phải recurring automation.', 'audit_fusion_baseline_v123.py':'Audit native .dat Round1G, hash/log/git HEAD/status và source RTL/Rust/TOML; kiểm reconstruction exact bin union; không chạy DUT.', 'audit_fusion_environment_v123.py':'Ghi môi trường CPU/RAM, phiên bản toolchain/Spike/Verilator và Ollama model digest vào JSON; chỉ đọc thông tin.'})
io={
'cva6_campaign_v117.py':('CLI goal/budget/timeouts','result.json và log từng orchestrator round'),
'cva6_orchestrator_v116.py':('baseline report/native, experience, pending và goal','plan.json, generator manifest, DUT result, feedback, pending trước/sau và next_plan_only'),
'cva6_coverage_plan_v114.py':('normalized report, RTL sampler, matrix TSV, experience tùy chọn','candidate/decision JSON PLAN_ONLY và provenance'),
'cva6_pending_coverage_v116.py':('result.json của run phát triển và native evidence được reverify','snapshot entries/distinct_candidate_bins, compact summary'),
'cva6_generators_v116.py':('action, profile registry, plan path, round, timeout','program.S/program.elf/testcase.json, elf_validation.json, result.json; STATE có thêm formal artifacts'),
'cva6_qwen_compact_v116.py':('compact context, model qwen3:4b-instruct, token/time bounds','request/response JSON, Ollama raw response và metrics; trả choice chưa tự chạy'),
'cva6_dut_adapter_v116.py':('runner generator directory, plan/manifest, ELF, baseline, binary','dut.log, coverage_isolated.dat, RVFI trace và result.json; khôi phục shared artifacts'),
'cva6_dut_worker_v115.py':('ELF/provenance kiểu v115, baseline và DUT binary','log, .dat cô lập, comparison và result.json'),
'cva6_feedback_plan_v115.py':('completed DUT directory + CVA6 root + Report','verified_feedback dictionary: candidate_new_bins, target, deviations, provenance'),
'cva6_state_proxy_v120.py':('plan STATE pin + profile/harness/branch_unit + bounded solver','formal model/log/witness, ELF, manifest; validate_dut trả chứng cứ RVFI/native'),
'cva6_cascade_backend_v117.py':('profile Cascade, output dir, integer seed','environment/command, handoff ELF/disassembly/testcase, Spike log/validation'),
'cascade_cva6_handoff_v1.py':('Cascade environment/seed và thư viện upstream','ELF handoff đã patch và manifest; không tạo DUT coverage'),
'coverage_adapter.py':('normalized atomic-bin JSON','Report/Bin hoặc lỗi schema, summary/delta/target plan'),
'closure_campaign.py':('session + normalized coverage snapshot + policy','session mới, plan tiếp hoặc campaign summary'),
'fusiondv_experience_memory_v1.py':('cva6-root, fusion-root, drv-root và artifacts hiện có','memory JSON đầy đủ và context JSON rút gọn'),
'cva6_benchmark_v121.py':('CLI arms/tests/seconds/trials/seed; official baseline + pinned tools','thư mục độc lập mỗi arm/trial/test, corpus, manifest, results.csv/json, overlap.json, SVG, REPORT_VI.md'),
'cva6_benchmark_v122.py':('như v121, thêm arm E5 và gate stagnation/target','như v121, thêm bmc_gate mỗi test E5 và formal evidence nếu đủ điều kiện'),
'cva6_benchmark_replay_v121.py':('generator directory đã lưu và output directory mới','corpus copy, DUT evidence mới và replay.json; không đo generation/LLM gain')}
intro='''# Hướng dẫn codebase FusionDV — đọc từ repo WSL thực tế

Repo: `/home/kiman/fusiondv-cva6-integration-v110`. Tài liệu phục vụ thực tập sinh, tạo sau khi đọc mã Python, import, hàm, cấu hình và các đường dẫn thực tế ngày 26/10/2026 (giờ Việt Nam).

## Hiểu hệ thống trước khi đọc file

FusionDV là lớp **điều phối các công cụ độc lập**. Qwen chọn hành động trong allowlist; generator tạo chương trình; CVA6 mới là DUT thực thi chương trình; coverage bridge đọc bin. Qwen không tự tạo bằng chứng HIT. Repository này chứa cả prototype ISS cũ và pipeline RTL mới, nên số phiên bản không đồng nghĩa toàn bộ file cũ đã bỏ.

Nếu mới thực tập, nhớ sáu từ: **ELF** là chương trình máy để CPU chạy; **DUT** là thiết kế CVA6 đang kiểm tra; **ISS/Spike** là mô hình thực thi lệnh tham chiếu; **bin** là một điều kiện cần quan sát trong coverage; **universe** là danh sách cố định tất cả bin; **pin/hash** giúp phát hiện input/tool/source đã đổi. 2275 bin không phải 2275 testcase. Một testcase có thể chạm nhiều bin, nhiều testcase có thể lặp cùng bin nên phải union theo exact ID, không cộng số HIT của các run.

Một vòng dễ hình dung: planner thấy một nhóm bin còn thiếu → chọn DATA hoặc SEQUENCE được phép → tool upstream sinh một ELF mới → worker khóa DUT và chạy ELF → đọc native `.dat` vừa tạo → trừ baseline và union của arm để biết bin **mới thật trong phép đo** → đưa kết quả cho vòng tiếp. Chọn strategy không có nghĩa điều khiển được chính xác operand hay bảo đảm trúng target.

```mermaid
flowchart LR
  B[Baseline native .dat + report JSON] --> P[Planner / Qwen]
  P --> G[Generator registry]
  G --> D[DRVFuzz DATA]
  G --> C[Cascade SEQUENCE]
  G --> S[Bounded JALR STATE proxy]
  D --> E[ELF + manifest]
  C --> E
  S --> E
  E --> W[DUT worker + resource lock]
  W --> V[CVA6 Verilator]
  V --> F[Native .dat + log + RVFI]
  F --> R[Reverified feedback / exact-bin union]
  R --> P
```

Luồng thường dùng hiện tại: `cva6_campaign_v117.py` → `cva6_orchestrator_v116.py` → `cva6_generators_v116.py` → `cva6_dut_adapter_v116.py` → `cva6_feedback_plan_v115.py` → `cva6_pending_coverage_v116.py`. Campaign này phục vụ phát triển có memory chung. Benchmark công bằng dùng runner v121 riêng, không lấy pending union/memory từ luồng này.

## Thư mục nào thuộc ai?

|Nơi|Vai trò / dữ liệu|
|---|---|
|`src/`|Prototype agent/router, adapter backend và coverage model; không chứa toàn bộ CVA6 hay generator upstream.|
|`tools/`|CLI/pipeline CVA6 hiện hành, utility và regression; nhiều thế hệ tồn tại cùng lúc.|
|`configs/`|Profile/pin công cụ và goal mẫu; thay hash không đồng nghĩa đã kiểm chứng tương thích.|
|`tests/`|Unit tests/prototype và vài integration checks; có script gọi model thật, không chạy bừa tất cả như unit thuần.|
|`experiments/`|Bằng chứng chạy: plan, log, ELF, native coverage, report; không phải source upstream.|
|`backups/`|Snapshot trước thay đổi; không import hay cộng coverage từ đây.|
|`__pycache__/`, `.bak*`, `.pre_history_fix`|Bytecode/bản sao lịch sử; không phải bản chạy chuẩn.|
|`/home/kiman/riscv-tools/cva6-pulp-v1.0.0`|DUT RTL, sampler coverage, bridge và binary `work-ver-cov/Variane_testharness`.|
|`/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz`|Generator DATA Rust độc lập, binary/config được pin.|
|`/home/kiman/riscv-tools/cascade-meta`|Generator SEQUENCE Cascade độc lập; venv/spike được pin trong profile v117.|
|`/home/kiman/riscv-tools/riscv-dv`|RISCV-DV PyFlow dùng trong prototype và dấu vết Round1G; không phải Cascade.|

STATE v120 dùng Yosys/SMTBMC/Z3 trên proxy branch-unit hẹp. Adapter native BMCFuzz v110 là luồng khác; không suy ra BMCFuzz đã hỗ trợ CVA6 full-core. BMC tốn tài nguyên nên chỉ cân nhắc khi stagnation và còn target hỗ trợ chưa HIT trong chính arm đó.

## Cách đọc đầu vào / đầu ra

Baseline chuẩn: CVA6 `logs/round1g/coverage_round1g_merged.dat`, **506/2275**, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`; normalized report `logs/round1g/bridge/round1g_coverage.json`. Native file và exact 2275 bin IDs phải khớp. Dấu vết PyFlow không đủ chứng minh merged baseline chỉ do riscv-dv tạo.

Plan JSON chọn action/profile và pin nguồn; manifest generator ghi hash `program.S`, `program.elf`, `testcase.json`; worker nhận ELF/manifest và xuất `dut.log`, `coverage_isolated.dat`, trace và `result.json`; feedback đọc lại bằng chứng rồi trả danh sách bin mới. `program.S` từ Cascade là disassembly, không phải source assembly ban đầu.

`DUT_COMPLETED` = thấy completion marker hợp lệ, không phải chứng minh ISA equivalence. `HIT_CANDIDATE` = quan sát native bin, chưa được independent architectural/sampling review. **690/2275 là union phát triển chưa merge qua nhiều run; không phải benchmark so sánh công bằng.** Không tự nâng thành HIT_VERIFIED hay sửa baseline.

## Cây source và tài liệu thực tế

Không liệt kê mọi ELF/log trong experiments và mọi bản backup để tránh chìm phần code. Danh sách source phía dưới lấy trực tiếp từ filesystem.

'''
lines=[intro,'```text',R.name+'/']
for d in ('configs','src','tools','tests','docs'):
 lines.append('  '+d+'/')
 for f in sorted((R/d).rglob('*')):
  if f.is_file() and '__pycache__' not in str(f) and not any(x in f.name for x in ('.bak','.pre_history')):lines.append('    '+str(f.relative_to(R/d)))
lines+=['```','', '## File Python: chức năng, phụ thuộc, giao diện','', 'Các hàm liệt kê dưới đây là định nghĩa cấp module thực tế. Import cho biết phụ thuộc; phần đầu vào/đầu ra chung ở trên áp dụng theo tầng. Test đọc fixture/mock hoặc bằng chứng được chỉ định và xuất pass/fail, không tự là kết quả benchmark.','']
for f in [R/'fusiondv.py']+sorted((R/'src').rglob('*.py'))+sorted((R/'tools').glob('*.py'))+sorted((R/'tests').glob('*.py')):
 t=ast.parse(f.read_text());fs=[n.name for n in t.body if isinstance(n,(ast.FunctionDef,ast.ClassDef))];im=[ast.unparse(n) for n in t.body if isinstance(n,(ast.Import,ast.ImportFrom))]
 role=roles.get(f.name)
 if role is None and f.name.startswith('test_'):
  tested=[x for x in im if any(k in x for k in ('cva6','fusiondv','coverage','benchmark','closure'))]
  role='Kiểm thử '+('; '.join(tested) if tested else 'các contract/fixture trong file')+'. Đọc tên test và mock trước khi chạy để phân biệt unit và integration.'
 if role is None:role={'__init__.py':'Đánh dấu package coverage; hiện không có logic cấp module.','mock_tools.py':'Công cụ giả phục vụ kiểm thử tool calling; không chạy DUT hay tạo HIT thật.'}.get(f.name,'Utility kiểm thử; xem các hàm và import thực tế bên dưới.')
 inputs,outputs=io.get(f.name,('fixture/mock hoặc tham số của các hàm/CLI nêu dưới','assertion/pass-fail nếu là test; object kết quả/log của pipeline mô tả ở trên'))
 lines += ['### `'+str(f.relative_to(R))+'`','',role,'', '- Đầu vào: '+inputs+'.','- Đầu ra: '+outputs+'.','- Hàm/lớp: '+(', '.join('`'+x+'`' for x in fs) or 'không có định nghĩa cấp module')+'.','- Phụ thuộc trực tiếp: '+('; '.join('`'+x+'`' for x in im) or 'không có import')+'.','']
lines+=['## Cấu hình và harness','']
config_roles={'coverage_goals.json':'Goal mẫu cho router (DATA/SEQUENCE/STATE), không phải 2275-bin universe DUT.','cva6_runner_profiles_v114.json':'Binary/config/evidence log DRVFuzz và SHA pin cho DATA.','cva6_sequence_cascade_v117.json':'Cascade root/python/Spike và source pins cho SEQUENCE hiện hành.','cva6_sequence_pyflow_v116.json':'Profile PyFlow RV64 branch 300 và pin; tồn tại không đồng nghĩa executable E0 đã được xác minh.','cva6_state_bmc_v118.json':'Profile feasibility serdiv unit cũ.','cva6_state_proxy_v120.json':'Profile branch-unit JALR v120, target/scope/tool/source pins.'}
for f in sorted((R/'configs').glob('*')):lines+=['- `'+str(f.relative_to(R))+'`: '+config_roles.get(f.name,'Xem khóa cấu hình thực tế trong file.')]
lines+=['','- `src/backends/state/cva6_jalr_proxy_v120.sv.in`: template shim package + formal harness branch_unit; thay @LOW@/@HIGH@ theo plan, giới hạn raw target/link.','- `src/backends/state/cva6_serdiv_v118.sv`: formal unit harness serdiv có assume operand/stable handshake và cycle bounded.','- `src/oracles/fusiondv_iss_goals.json`: dữ liệu goal ISS DIV/REM cho trace checker; khác schema native DUT.','','## Mở và chạy từng bước','','```bash','cd /home/kiman/fusiondv-cva6-integration-v110','code docs/FUSIONDV_CODEBASE_GUIDE_VI.md','python3 tools/cva6_benchmark_v121.py --help','```','','Đọc trước theo thứ tự: guide này → generators → DUT adapter → feedback → orchestrator → campaign. Đừng sửa các script backup. Các README_cva6_* trong tools giải thích hợp đồng của từng thế hệ; REPORT_STATE_V120_VI.md mô tả bằng chứng STATE phát triển trước benchmark.','', 'Backup trước phiên triển khai benchmark: `backups/benchmark_v121_initial/source_before.tar.gz` và `source_manifest.json`. Code mới v121 tách riêng để không làm drift các pin module cũ.']
(R/'docs/FUSIONDV_CODEBASE_GUIDE_VI.md').write_text('\n'.join(lines))
