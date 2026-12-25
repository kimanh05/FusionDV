import pathlib as P,json,csv,collections,hashlib,shutil,subprocess as S,datetime
root=P.Path.home()/'fusiondv-cva6-integration-v110';out=root/P.Path('/tmp/e1_evidence_current').read_text().strip();cva=P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def table(h,rows):
 esc=lambda x:str(x).replace('|','\\|').replace('\n',' ')
 return '| '+' | '.join(h)+' |\n| '+' | '.join(['---']*len(h))+' |\n'+''.join('| '+' | '.join(map(esc,r))+' |\n' for r in rows)
def save(n,t):(out/n).write_text(t,encoding='utf-8')
arch=json.loads((out/'arch_results_snapshot.json').read_text());nonpass=[r for r in arch if r['status']!='PASS']
save('architectural_inventory.md','# Architectural Tests: 201/205 PASS\n\n'+table(['Nhóm','Số test'],sorted(collections.Counter(r['group'] for r in arch).items()))+'\nKhông có nhóm standard MMU/PMP/privilege riêng trong inventory này. Group B có trong dữ liệu thực; không gọi toàn bộ 205 bài là chỉ I/M/A/F/D/C.\n\n'+table(['Test không PASS','Trạng thái','Bằng chứng'],[[r['name'],r['status'],f"compile={r.get('compile_rc')}, Spike={r.get('spike_rc')}, RTL={r.get('dut_rc')}, signature_match={r.get('signature_match')}; {r.get('reason','')} "] for r in nonpass])+'\n\n'+table(['Test','Nhóm','Trạng thái','Source','Source SHA256','ELF SHA256'],[[r['name'],r['group'],r['status'],r['source'],r.get('source_sha256','UNKNOWN'),r.get('elf_sha256','N/A')] for r in arch]))
bins=list(csv.DictReader((root/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED/merged_bins.tsv').open(),delimiter='\t'));counts=collections.defaultdict(lambda:[0,0]);remaining=[]
for r in bins:
 if r['bin'].startswith('cg_trap_context.'):
  k=r['bin'].split('.')[1];counts[k][0]+=int(r['merged_hit']);counts[k][1]+=1
  if r['merged_hit']=='0':remaining.append(r['bin'])
save('trap_sampling_audit.md','# Audit cg_trap_context 215/220\n\n'+table(['Coverpoint/cross','Hit','Total'],[[k,*v] for k,v in sorted(counts.items())])+'\nCó 200 bin scratch: 66 pattern + 2 CSR + 132 cross. Một test lặp ghi/readback mscratch và sscratch với 0, all-ones, 64 walking-one có thể chạm đủ 200 bin; số test ít không đồng nghĩa ít bin.\n\nCollector: src/cov/trap_cov.sv:59–94, 140–170. Scratch sample khi CSR hợp lệ, không illegal, không read, địa chỉ 0x340/0x140. Giá trị lấy từ cif.csr.wval: đây là quan sát thao tác ghi, không phải tự nó xác nhận readback. Test có csrr/bne riêng để kiểm tra. Context sample kiểm tra epc/cause/tval sau trap; delegation là quan sát destination. Chưa chứng minh độc lập toàn bộ correctness của tín hiệu cif hoặc cross lowering trong Verilator. Không dùng 97.73% để signoff trap.\n\n'+table(['Bin còn thiếu'],[[x] for x in remaining]))
# Preserve external referenced sources as well as the original in-tree archive.
snap=out/'external_sources';snap.mkdir(exist_ok=True);origins=[]
sources={P.Path(r['source']) for r in arch}
for name in ['fl_mapping.json','fl_holes_mapping.json','fl_vm_mapping.json']:
 mp=root/'tools/e1_directed_starter'/name;d=json.loads(mp.read_text());sources.update(P.Path(r['path']) for r in d.get('sources',[]))
sources.update((cva/'src/cov').glob('*.sv'));sources.add(cva/'corev_apu/tb/rvfi_tracer.sv');sources.add(cva/'tests/round1e/cva6_verilator_bridge.py')
for src in sorted(sources):
 if src.is_file():
  dst=snap/(sha(src)[:12]+'_'+src.name);shutil.copy2(src,dst);origins.append(dict(origin=str(src),snapshot=str(dst.relative_to(out)),sha256=sha(dst)))
save('external_sources.json',json.dumps(origins,indent=2))
toolsnap=out/'fusiondv_sources';toolsnap.mkdir(exist_ok=True)
for n in ['cva6_orchestrator_v116.py','cva6_qwen_compact_v116.py','cva6_generators_v116.py','fusiondv_experience_memory_v1.py','cva6_feedback_plan_v115.py','cva6_state_proxy_v120.py','cva6_differential_gate.py']:
 shutil.copy2(root/'tools'/n,toolsnap/n)
save('fusiondv_audit.md','# FusionDV thực tế\n\n'+table(['Phần','Kết quả kiểm tra'],[['DATA','DRVFuzz profile DRVFUZZ_CVA6_RV64_PROVEN'],['SEQUENCE','Cascade profile CASCADE_CVA6_HANDOFF_V117; mã hiện tại đã thay profile PyFlow cũ trong README'],['FORMAL/STATE','CVA6_JALR_PROXY_BMC_V120, proxy branch_unit JALR; không phải full-core BMC'],['Điều phối','cva6_orchestrator_v116.py: collect memory → retrieve candidates → Qwen JSON action_id/reason/first_check → provenance/allowlist → generate → DUT → coverage feedback → memory/ledger → next plan'],['Kinh nghiệm','compact_experience/recent_measured_outcomes/latest_verified_feedback/pending bins; một phần lịch sử được rút gọn, không tự hiểu hết mọi tài liệu'],['Reward/training','Không thấy cập nhật trọng số/optimizer trong đường chạy này. Feedback và lựa chọn vòng sau là cơ chế bên ngoài model; không phải tự động reinforcement learning'],['Baseline','Orchestrator cố định official 506/2275 và round1g report. Chưa bind E0 856 hoặc E1 1240; chưa thể gọi là E2/E3 hợp lệ'],['Windows Ollama','Process ollama.exe và ollama app.exe; /api/tags trả qwen3:4b-instruct, 4B Q4_K_M'],['Port','Windows localhost:11434 là HTTP Ollama. WSL localhost:11434 không kết nối. Code hiện gọi PowerShell Windows bridge để POST /api/chat'],['RTL port','Log Verilator có Listening on port ngẫu nhiên; harness có JTAG remote bitbang; không nhầm với cổng Ollama. Không bật JTAG trong replay'],['Giới hạn','Exact operand/sequence targeting chưa được chứng minh; không đảm bảo hit; E1 directed gain không phải Agent gain']])+'\nAgent run logs: agent_smoke.log và agent_smoke_retry.log; xem daily_status.md cho kết quả cuối. Các source được snapshot trong fusiondv_sources/.\n')
trace=json.loads((out/'trace_results.json').read_text())
save('mismatch_analysis.md','# Phân tích mismatch\n\n'+table(['Test','Quan sát','Diễn giải và giới hạn'],[['csr_000_csrrw','PC 0x80000046, csrr misa: RTL 0x800000000014112f, Spike 0x800000000014112d','XOR=0x2 (misa B). Replay Spike dùng --isa=rv64gc. Khác cấu hình/advertised extension cần đồng bộ, chưa kết luận lỗi RTL; không mask bỏ mismatch.'],['fl_vm_001_sfence_mapping','PC 0x8000017c: RTL 0x1122334455667788, Spike 0x6677889911223344','Tương ứng before_fence_0: sau đổi PTE nhưng chưa sfence. Assembly cho phép cả old/new trước fence, nên trace có thể khác dù self-check hợp lệ. Cần comparator theo contract/phase hoặc test xác định; không tự resync và báo PASS.'],['fl_vm_002_ad_data_fault_retry','303/303 commit khớp đến tohost','PC/opcode/privilege/GPR/FPR khớp; không có đầy đủ CSR/PTE/trap records để khẳng định toàn bộ equivalence'],['Kết thúc trace','RTL có thể retire thêm vòng lặp sau tohost','Comparator dừng tại successful tohost store 0x80004000 cho cả hai; giữ nguyên raw logs. Không bỏ lệnh ở giữa bài.']]))
save('README.md',f'''# Bằng chứng E0/E1 và kiểm tra FusionDV — 30/10/2026

Thư mục WSL: `{out}`.

| Nội dung | Kết quả |
| --- | --- |
| E0 cố định | 856/2275 = 37.63%; PyFlow subset + Architectural + directed Atomic/LRSC |
| E0+E1 logical union | 1240/2275 = 54.51%; +384, còn 1035; RTL observed |
| Backup | source_and_runs.tar.gz; archive.sha256 đã kiểm tra OK |
| Toàn bộ file gốc | original_files.sha256; không chỉnh sửa E0/E1 cũ |
| Trace | 4 saved ELF replay; xem trace_diff_report.md và mismatch_analysis.md |
| Coverage nhóm | coverage_by_group.md: đủ 38 nhóm |
| Test và SHA256 | test_inventory.md + test_inventory.json; Architectural inventory riêng |
| Nguồn ngoài archive | external_sources.json + external_sources/: .S upstream, FL/Testplan/Matrix và collector snapshots |
| Agent | fusiondv_audit.md + agent_smoke*.log; baseline legacy chưa đồng bộ E0 |

Đọc `explanation_vi.md` để hiểu cách làm và `daily_status.md` để báo mentor. `reproduce.sh` chứa lệnh chạy lại chính xác, tạo thư mục mới. Không dùng số coverage làm functional signoff. Không gửi email cho mentor trong phiên này.
''')
save('explanation_vi.md','''# Giải thích cách làm

Python chọn một kịch bản có chủ đích theo tham số/seed rồi viết assembly `.S`. GCC dịch thành ELF. Cùng ELF chạy riêng trên Spike và CVA6 Verilator. Assembly chứa kiểm tra: thực hiện thao tác, đọc kết quả, so với expected, nhảy fail khi sai, ghi tohost khi kết thúc. Runner lưu assembly, ELF, commands, seed, SHA256, logs và coverage. Seed chỉ giúp tái lập generator; cần lưu phiên bản tool và source để tái lập toàn bộ.

| Mức bằng chứng | Nó chứng minh gì? | Chưa chứng minh gì? |
| --- | --- | --- |
| Bin hit | Collector SystemVerilog gọi sample đúng predicate và counter >0 trong .dat | Mọi yêu cầu của feature đều đúng |
| Test PASS | Các điều kiện tự kiểm tra trong bài đều vượt qua | Self-check không có lỗi hoặc không bỏ sót |
| Dual self-check | Cùng ELF tự kiểm tra qua trên cả RTL và Spike | Hai luồng lệnh/kết quả giống nhau |
| Trace match scoped | Chuỗi PC/opcode/privilege/GPR/FPR khớp trong phạm vi đã nêu | Full CSR, PTE, memory/trap equivalence và functional signoff |

Tự code test có thể sai. Guard hiện có: hai simulator độc lập, ELF/tohost validation, hash sources, expected constants, kiểm tra native coverage schema. Bổ sung cần thiết: review expected theo spec/FL, negative test cố ý làm sai để chắc self-check bắt được, kiểm tra collector/sampling, cấu hình ISS giống DUT, không bỏ mismatch và không coi exit0 là equivalence. Chưa chạy negative mutation của tất cả self-check trong phiên này.

Qwen là model ra quyết định, Ollama là chương trình phục vụ model trên Windows. FusionDV ở WSL đưa JSON tóm tắt coverage thiếu, backend được phép, feedback và kinh nghiệm vào prompt. Model trả một action; Python kiểm tra và thực thi. Trọng số model không tự được cộng/trừ hay học thêm qua mỗi lần chạy. Nếu muốn reward: cần định nghĩa reward ngoài model, thí dụ số bin mới đo được trên thời gian, phạt lỗi/timeout, rồi lưu history cho policy. Chất lượng Qwen 4B phải đo bằng benchmark cùng ngân sách; một response hợp lệ chưa chứng minh quyết định tốt.

Directed tests giúp mở các cơ chế khó và kiểm tra hạ tầng. FusionDV tiếp tục tìm phối hợp operand/sequence/state, chọn backend theo lỗ hổng và phản hồi. Không có ngưỡng 50% bắt buộc mới chạy được Agent và không có bảo đảm đóng đủ coverage. Phải xét reachable/unsupported bins và chất lượng collector.

So sánh khoa học E2/E3: cùng snapshot E0 856/2275, cùng ISA/config, seeds/budget, oracle và merge policy; nhiều repetitions. Tiếp tục closure thực dụng: có thể lấy logical observed 1240/2275 làm starting state, nhưng gắn nhãn phạm vi và không trộn với baseline của benchmark. Orchestrator legacy 506 phải được chuyển sang baseline mới bằng cấu hình/provenance rõ ràng trước campaign chính thức.

Bước tiếp theo: đồng bộ ISA/misa và phân loại mismatch SFENCE có chủ đích; giữ trace gate; chuyển baseline orchestrator; chạy pilot ngắn rồi E2/E3. +384 bin directed hiện có không được ghi thành cải thiện của Agent.
''')
# Snapshot the actual scripts used, making reruns independent of Windows mirror.
for n in ['evidence_audit.py','replay_trace.py','finish_evidence.py']:
 shutil.copy2(P.Path(__file__).parent/n,out/n)
save('reproduce.sh',f'''#!/usr/bin/env bash
set -euo pipefail
cd "$HOME/fusiondv-cva6-integration-v110"
evidence="{out}"
sha256sum -c "$evidence/archive.sha256"
sha256sum -c "$evidence/original_files.sha256" > "$evidence/integrity_recheck_$(date -u +%Y%m%dT%H%M%SZ).log"
rerun="$PWD/experiments/e1_evidence/replay_$(date -u +%Y%m%dT%H%M%SZ)_$$"
mkdir -p "$rerun"
for pair in \\
 E1_20261029T092618_867398_seed20261029/memory_000_8b \\
 E1_20261029T092618_867398_seed20261029/csr_000_csrrw \\
 E1_20261029T173946_515543_seed20261033/fl_vm_001_sfence_mapping \\
 E1_20261029T173946_515543_seed20261033/fl_vm_002_ad_data_fault_retry; do
 name="${{pair##*/}}"
 "$HOME/riscv-tools/dvvenv/bin/python" "$evidence/replay_trace.py" --elf "$PWD/experiments/e1_python_directed/$pair/$name.elf" --out "$rerun/$name"
done
echo "$rerun"
# New E1 generation (optional; outputs go to a NEW directory, no merge):
# "$HOME/riscv-tools/dvvenv/bin/python" tools/e1_directed_starter/run_e1.py --families fl_vm --count 4 --seed 20261033 --execute --output-root "$rerun/generated"
# Agent legacy smoke only; not E2/E3 fair comparison:
# python3 tools/cva6_orchestrator_v116.py --execute --round round30manual_$(date +%s) --timeout 90 --max-cycles 30000 --llm-timeout 180
''')
print('Enriched reports:',out)
