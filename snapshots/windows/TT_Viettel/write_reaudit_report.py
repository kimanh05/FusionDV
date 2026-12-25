import pathlib as P,json,csv,re,hashlib,shutil,zipfile
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/strict_reaudit_20261101T101727Z';OLD=R/'reports/spike_coverage_audit_20261101T094632Z'
s=json.loads((O/'final_summary.json').read_text());rows=json.loads((O/'final_results.json').read_text());old=json.loads((OLD/'results.json').read_text());reg=json.loads((O/'negative_regressions_final.json').read_text());groups=[]
for r in rows:
 d=P.Path(r['original_run']);orig=next(x for x in old if x['run']==str(d));rt=d/('trace_rvfi_hart_00.dasm' if r['kind']=='A' else 'rtl/trace_rvfi_hart_00.dasm');txt=rt.read_text();sp=(d/'spike.log').read_text();raw=d/('trace_hart_0.dasm' if r['kind']=='A' else 'rtl/trace_hart_0.dasm')
 firstdebug=re.search(r'^2 0x0*800 \(',txt,re.M);context=txt[max(0,firstdebug.start()-230):firstdebug.start()+450] if firstdebug else ''
 rawfirst=next((line for line in raw.read_text().splitlines() if re.search(r'\b0x800 D ',line)),None) if raw.exists() else None
 if r['kind']=='A':category='HARNESS_DTM_EXTERNAL_DEBUG' if r['scoped_pass'] else 'DEBUG_PRESENT_REPLAY_NOT_VALIDATED'
 elif d.name=='csr_000_csrrw':category='REFERENCE_ISA_MISA_B_PROFILE' if r['scoped_pass'] else 'MISA_UNRESOLVED'
 elif 'scratch_misaligned' in d.name:category='COUNTER_VALUE_NONDETERMINISM_STRICT_REJECT'
 elif 'sfence_mapping' in d.name:category='PRE_FENCE_TRANSLATION_REFERENCE_DISSIMILARITY_STRICT_REJECT'
 else:category='HARNESS_DTM_EXTERNAL_DEBUG' if r['scoped_pass'] else 'UNRESOLVED'
 mismatch=orig.get('first_mismatch');spi=mismatch.get('spike') if mismatch else None
 intercepted=next((line for line in sp.splitlines() if spi and re.search('0x%016x'%spi[0],line) and not re.search(r'core\s+0:\s+[0-3] ',line)),None)
 groups.append(dict(kind=r['kind'],original_run=str(d),classification=category,original_first_mismatch=mismatch,first_debug_cycle_line=rawfirst,rvfi_debug_context=context,interrupted_spike_instruction=intercepted,replay_pass=r['scoped_pass'],replay_first_mismatch=r['first_mismatch']))
(O/'root_causes.json').write_text(json.dumps(groups,indent=2))
with (O/'classification.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['kind','original_run','classification','strict_pass','debug_cycle','interrupted_instruction']);w.writerows([g['kind'],g['original_run'],g['classification'],g['replay_pass'],g['first_debug_cycle_line'],g['interrupted_spike_instruction']] for g in groups)
table='\n'.join('| %s | %s/%s | %s | %s/%s | %s |'%(k,s['counts'][k]['original_pass'],s['counts'][k]['original_total'],s['counts'][k]['recovered'],s['counts'][k]['final_pass'],s['counts'][k]['original_total'],s['counts'][k]['unique_bins']) for k in ['A','E1','E0'])
statuses='\n'.join('| %02d | %s | `%s/%s` | %s | %s |'%(i,r['kind'],P.Path(r['original_run']).parent.name,P.Path(r['original_run']).name,'PASS_SCOPED' if r['scoped_pass'] else 'REJECT',('Spike B+Zbc riêng' if r.get('reference_profile') else ', '.join(k for k,v in r['checks'].items() if not v) or 'debug_disable; giữ mọi commit')) for i,r in enumerate(rows))
rejects='\n'.join('- `%s`: `%s`; first tohost %s; first mismatch `%s`.'%(r['original_run'],','.join(k for k,v in r['checks'].items() if not v),r['first_tohost'],json.dumps(r['first_mismatch'])) for r in rows if not r['scoped_pass'])
retry=[r for r in rows if 'prior_attempt' in r]
report=f'''# Điều tra và replay strict-scoped CVA6–Spike — 01/11/2026

## Kết quả thực tế

Đã kiểm tra lại và replay **31 Assembly + 15 E1 chưa đạt**, dùng nguyên ELF đã lưu và xác minh SHA; không tái sinh test. Runner/audit mới nằm riêng trong `{O}`. Các file gốc, baseline E0/E1, expected, RTL, known issues và reference logs cũ được giữ nguyên.

| Chỉ số | Trước | Sau |
|---|---:|---:|
| Raw observed snapshot | 1516/2275 (66,64%) | 1516/2275 (66,64%), giữ riêng |
| Historical PC-filter snapshot | 1199/2275 (52,70%) | Giữ nguyên số lịch sử; không dùng thay strict |
| Strict-scoped validated unique | 750/2275 (32,97%) | **{s['strict_after']}/2275 ({s['strict_percent']}%)** |
| Bin unique bổ sung có bằng chứng | — | **{s['new_unique']}** |
| Full architectural accepted | 0 | **0**, không promote signoff |

Union sau audit có {s['strict_in_raw']} bin thuộc raw snapshot, {s['strict_outside_raw']} bin nằm ngoài snapshot. Không giả định replay có cùng coverage với lượt cũ: mỗi lượt debug-disabled dùng native coverage **mới của chính lượt PASS**. Nếu có bin ngoài raw snapshot, chỉ số raw 1516 vẫn là snapshot lịch sử; không đổi nó ngầm thành union mọi replay.

| Nguồn | Strict cũ | Khôi phục từ nhóm chưa đạt | Strict cuối | Unique bin riêng nguồn |
|---|---:|---:|---:|---:|
{table}

Không cộng các unique bin riêng nguồn trực tiếp: chúng giao nhau. `final_bins.tsv` lưu membership từng tập trên đúng 2275 tên bin. FAIL, timeout và FCVT NV quarantine không được cộng. Bin đã có chứng cứ PASS khác vẫn được giữ nhờ chứng cứ PASS ấy.

## 31 Assembly: debug thật từ môi trường, không phải commit giả để lọc bỏ

Kiểm tra đồng loạt: 31/31 first mismatch đều là RTL mode 2 PC 0x800; 0/31 opcode Spike bị ngắt là EBREAK/C.EBREAK. First debug cycle trong tracer thứ hai nằm từ 508 đến 743 (sau delay 500), chi tiết từng run ở classification.tsv. Toàn bộ 31 trace cũ có commit privilege 2 ở vùng debug trước **first tohost**; không phải sự kiện sau termination. Parser strict giữ chúng và do đó từ chối đúng. `classification.tsv` và `root_causes.json` liệt kê từng run, first divergence, cửa sổ RVFI, dòng cycle từ tracer thứ hai và lệnh Spike tại PC bị ngắt.

Ví dụ `m_ext_semantics`: last program commit PC `0x8000015c`, cycle 497. RVFI ghi `exception @ 0x80000160`, rồi mode 2 PC `0x800`, opcode `0x00c0006f`; Spike ở PC `0x80000160`, opcode `0x10fe0e13`, x28=`0x6dcba9876543210f`. Tracer chu kỳ độc lập ghi debug entry cycle 509. Lệnh bị ngắt là lệnh ALU bình thường, không phải EBREAK. Parser cũ xóa PC thấp nên đã che mất luồng debug.

Bằng chứng nguồn (bản sao có SHA trong `source_evidence/`):

- `ariane_testharness.sv:161`: mặc định debug_enable=1 khi không có plusarg debug_disable. Các command receipts Assembly/E1 cũ không truyền plusarg này.
- `ariane_testharness.sv:239–250`: `DmiDelCycles=500`; debug_req_core được mở sau counter delay và bị gate về 0 khi debug_disable được bật.
- `SimDTM.cc`: debug_tick tạo đối tượng dtm_t và gọi dtm->tick. `fesvr/dtm.cc:99–115` ghi DMCONTROL HALTREQ; producer_thread gọi halt(0), get_xlen(), resume(0) trong khởi tạo; reset có fence_i/halt-resume và cập nhật DPC.
- `csr_regfile.sv:1921` xử lý DEBUG_REQUEST riêng với breakpoint/illegal/interrupt thông thường.
- `rvfi_tracer.sv`: dòng commit chỉ được in từ rvfi_i.valid. Do đó các dòng debug trong RVFI trace là commit DUT có thực trong môi trường này, không phải text được parser tự chèn. Dòng exception dùng case cause 0–7, không có default; chữ trống/stale không đủ để suy ra illegal instruction.

Can thiệp kiểm chứng duy nhất cho nhóm debug là thêm **`+debug_disable=1`** vào lệnh RTL của runner mới; không chỉnh RTL, opcode, GPR, privilege hay ELF. Spike command/profile của nhóm này giữ nguyên. So toàn bộ ordered PC/opcode/privilege/GPR/FPR từ entry đến first tohost. Đây là sửa cấu hình harness cho phép so ISA không có external halt không được kích thích tương ứng ở Spike; không phải waiver debug ISA. Không dùng replay này để tuyên bố debug subsystem đã được kiểm chứng.

Kết quả từng ca nằm ở bảng dưới. Ca nào chưa PASS hoặc timeout vẫn không có validated coverage. Có {len(retry)} ca được retry với giới hạn 90 giây sau attempt đầu 45 giây; attempt đầu và trace/coverage thiếu vẫn giữ nguyên trong `replays/`, attempt sau trong `retries/`. Không lấy coverage từ attempt timeout.

Chưa có waveform raw RVFI signal arrays/DMI transaction dump trong bằng chứng lịch sử. Kết luận nguyên nhân dựa trên hai tracer, nguồn harness/DTM, command receipt và can thiệp debug_disable; không giả vờ có waveform cause/dcsr mà log không lưu. Không phát hiện thêm genuine ISA divergence của Assembly trong các ca replay đã PASS.

## 15 E1: xử lý riêng ba loại sai khác

### Misa — 3 ca, sai profile reference có thể khôi phục bằng ELF cũ

First mismatch cũ PC `0x80000046`, opcode `0x30102ff3`, privilege 3, x31 RTL=`0x800000000014112f`, Spike=`0x800000000014112d`: chênh bit 1 (B). `csr_regfile.sv:278–291` tạo IsaCode từ RVB<<1; cấu hình cv64a6_imafdc_sv39 đặt CVA6ConfigBExtEn=1. Reference cũ chạy `rv64gc`, không khai báo B.

Đã thử `rv64gcb_zbc` với binary Spike cũ `cva6-pulp-v2/tools/spike/bin/spike`; cả ba bị từ chối với rc=255, Unsupported extension b. Không tính các lượt này. `misa_profiles/` giữ nguyên logs thất bại. Parser source v2 có all_subsets `mafdqchpv`, phù hợp lỗi binary; không suy khả năng của nó từ một source Spike khác.

Có binary khác sẵn trên máy `/home/kiman/riscv-tools/install/bin/spike`; không build/cài thêm. Dùng profile mới công khai **rv64gcb_zbc** dựa trên RVB DUT; source tương ứng có B=(Zba,Zbb,Zbs) và Zbc riêng. Cả ba ELF nguyên SHA chạy rc=0, first tohost=1, x31 khớp RTL và toàn bộ ordered trace khớp. Không ghi đè misa bằng parameter, không mask CSR, không sửa expected hoặc reference log cũ.

`misa_modern/*/result.json` lưu command exact, SHA binary/ELF/reference log, SHA RTL gốc; khi tổng hợp còn đối chiếu reference mới với **RTL replay mới** và coverage mới của chính replay. Kết quả profile rv64gc cũ vẫn là mismatch. Phạm vi phục hồi là các opcode/CSR trace của ba test này, không tuyên bố Spike mới tương đương CVA6 trên mọi extension hoặc thay baseline reference toàn dự án.

### Scratch/misaligned — 2 ca: counter nondeterminism, strict REJECT

First filtered mismatch lịch sử tại PC `0x80000068`, opcode `0xb00022f3` (`csrr t0,mcycle`), x5 RTL=2223, Spike=930. Source test ghi rõ “explicit machine counter stimuli, no timing equality”: đọc mcycle hai lần cách 16 nop và kiểm tăng, tiếp đến minstret. Chu kỳ RTL đo thời gian pipeline, Spike là mô hình instruction; debug lịch sử còn làm tăng chênh lệch.

Replay mới sau tắt debug vẫn lệch tại index 924, PC 0x80000068, opcode 0xb00022f3: x5 RTL=1668, Spike=930 ở cả hai lượt; first tohost=[1,1]. Tắt debug không làm clock chu kỳ bằng instruction-count. Kết quả replay và first values mới nằm dưới; không mask counter hoặc thay expected để ép strict PASS. Việc hai self-check đều PASS không đủ cho exact ordered gate. Muốn khôi phục cần test ELF khác đóng băng/ghi counter một cách được ISA hỗ trợ hoặc gate nondeterministic relational riêng được chứng minh, có taint/dataflow và kiểm điều kiện; không áp dụng waiver trong audit này. Không quy mismatch counter đầu tiên thành lỗi scratch CSR/misaligned của DUT.

### SFENCE mapping — 1 ca: hai hành vi được chính test chấp nhận trước fence, strict REJECT

First historical filtered mismatch PC `0x8000017c`, opcode `0x000a3383`, privilege 3, x7 RTL=`0x1122334455667788`, Spike=`0x6677889911223344`. Spike log xác định label **before_fence_0**, không phải load new_0 sau SFENCE. Test vừa đổi PTE A→B và mới `fence rw,rw`; chưa SFENCE.VMA. Nó chủ động chấp nhận **cả trang cũ lẫn trang mới** qua `beq t2,s10,before_ok_0; bne t2,s11,fail`. Nhánh/trace vì thế cũng có thể khác.

Đây là reference dissimilarity ở cửa sổ dịch địa chỉ trước fence theo thiết kế testcase, không phải byte swap/endian: hai số chính là payload page A và page B. Sau SFENCE, source bắt buộc đọc page B. Đã đối chiếu trực tiếp cả bốn label new_0/new_1/new_2/new_3 trong trace gốc: RTL và Spike đều đọc đúng page B; cả bốn old_N đều đọc đúng page A. sfence_diagnostic.json lưu PC/opcode/privilege/GPR từng load, SHA ELF và traces. Đây là kiểm tra chẩn đoán, không thay strict gate. Audit exact strict hiện không được phép bỏ load/branch trước fence, do đó vẫn REJECT toàn run, không cộng native hits dù self-check PASS. Không sửa expected để lựa chọn một đường. Bước sau nên kiểm chứng relational translation oracle theo các mốc SFENCE và từng access sau fence; chưa có full memory/PTE oracle nên không signoff ở đây.

### 9 E1 còn lại

Đây là nhóm trước đây chỉ match sau lọc PC thấp: delegation, F32 payload/nanbox, PA56/PMP8, SATP WARL, A/D data/fetch retry. Được replay với ELF gốc và debug_disable theo cùng gate, không kế thừa PASS từ phép lọc PC. Xem trạng thái và bằng chứng từng run dưới đây.

## Gate, termination và negative regression

Parser strict được lấy nguyên hàm parse đã audit bằng AST, không chạy top-level script audit cũ. Nó bắt đầu tại entry 0x80000000, giữ mọi commit sau entry kể cả PC thấp, chuẩn hóa compressed opcode 16 bit và x0 theo ISA; dừng tại **first store có data tới tohost**, bất kể 0, FAIL hay PASS. Tất cả A/E1 có symbol tohost=0x80004000 đã được audit trước và SHA ELF không đổi.

Nguồn rvfi_tracer kết thúc khi mem_paddr=TOHOST_ADDR và mem_wdata bit0=1; end_of_test dùng low32 và harness hiển thị SUCCESS (tohost=0) cho giá trị giao thức 1. Vì log SUCCESS chỉ là trạng thái exit đã dịch giao thức, gate vẫn kiểm first store data=1 ở cả hai trace; không chỉ grep SUCCESS. Tracer in mem_addr nhưng kiểm mem_paddr: audit này kiểm stream ở phạm vi test tohost M-mode identity; không tuyên bố giải quyết mọi tohost qua alias VM/AMO ngoài định dạng đã audit.

Gate mới còn siết zero_monitors: phải có summary và tất cả summary đều 0, không chỉ tìm một summary 0; negative regression xác nhận summary 0 rồi summary 1 vẫn bị loại. Gate còn yêu cầu both exit0, trace không rỗng và ordered equality, RTL SUCCESS, zero deviation summary và không DEV events, native coverage đủ đúng universe 2275, ELF exact. Profile khác được ghi rõ bằng chứng riêng. `negative_regressions_final.json`: **{len(reg)} checks PASS**, gồm FAIL→PASS vẫn FAIL, zero→PASS dừng ở zero, thiếu tohost bị loại, giữ debug commit, sai PC/opcode/privilege/GPR/FPR/length bị loại, từng failed gate không thể promote. Reproducer FCVT.W.D(-2^31) vẫn quarantine: x6 fflags RTL=0x10/Spike=0, first tohost RTL=3/Spike=1. Không sửa code/test known issue đó.

Đã xác minh lại SHA của **{s['original_input_files_verified']} input files** trong manifest lịch sử và replay/source/binary liên quan, không có input thay đổi. `verified_inputs_sha256.json` là manifest; `output_sha256.json` kiểm outputs. E0 201 PASS kế thừa bằng chứng audit gốc sau kiểm SHA, không chạy lại E0. Giới hạn provenance E0 runner+checkpoint vẫn giữ như báo cáo trước; không tự nâng lên command receipt độc lập.

## Trạng thái chính xác của 46 testcase được yêu cầu

| ID | Nhóm | Run gốc | Trạng thái cuối | Ghi chú |
|---:|---|---|---|---|
{statuses}

### Ca cuối cùng chưa đạt

{rejects or 'Không còn ca chưa đạt trong nhóm replay.'}

## Lệnh, đường dẫn và tái lập

Đã chạy WSL python3 các script mới `strict_reaudit.py`, `misa_probe.py`, `misa_modern_probe.py`, `finalize_reaudit.py`, `write_reaudit_report.py`; bản sao exact trong `tool/`. Script replay đầu tạo audit mới theo timestamp, không ghi đè audit cũ. Script tổng hợp/probe trỏ audit cụ thể để tránh nhầm dữ liệu.

Mỗi `replays/<ID>/result.json` chứa command arrays thực tế, return codes, durations, SHA ELF và checks. Ví dụ cặp cơ bản:

```text
/home/kiman/riscv-tools/cva6-pulp-v2/tools/spike/bin/spike -l --log-commits --isa=rv64gc <ELF_goc>
/home/kiman/riscv-tools/cva6-pulp-v1.0.0/work-ver-cov/Variane_testharness --max-cycles=200000 <ELF_goc> +tohost_addr=80004000 +debug_disable=1
```

Các test có param/profile cũ giữ nguyên command arrays đã lưu, không suy mọi testcase chỉ rv64gc. ELF/trace/log/native coverage của attempt mới ở cùng run directory; `elf.disasm` ghi disassembly ELF exact, `original_context.json` giữ divergence cũ. Profile B dùng binary install/bin/spike như phần misa. Mỗi engine attempt đầu timeout 45 giây, retry cần thiết 90 giây; timeout không PASS. Các diagnostic profile B cũ giới hạn 30 giây và rc255 được bảo tồn.

Tệp tổng hợp chuẩn cuối: `final_summary.json`, `final_results.json`, `final_runs.tsv`, `final_bins.tsv`. `summary.json/results.json/runs.tsv/bins.tsv` là checkpoint vòng đầu trước retry và trước profile misa, **không nhầm với kết quả cuối**. `classification.tsv/root_causes.json` phân loại từng ca; `negative_regressions_final.json` kiểm rejection; `source_evidence/` là nguồn đã đọc. Thư mục WSL: `{O}`.

## Việc tiếp theo theo ưu tiên

1. Giữ harness ISA-diff mặc định debug_disable trong runner mới đã chứng minh; nếu cần debug verification phải xây kịch bản DTM/reference/monitor đồng bộ riêng. Không dùng lọc PC để báo PASS. Chưa chỉnh runner cũ theo yêu cầu bảo tồn.
2. Hai scratch counter và SFENCE trước fence giữ strict REJECT. Thiết kế oracle hợp lệ cho nondeterministic behavior riêng, hoặc test deterministic mới ngoài baseline; không promote 3 run theo self-check đơn thuần.
3. Profile B đã chứng minh đủ cho ba CSR ELF; pin binary/source/ISA profile cho replay tương lai và kiểm cấu hình extension toàn hệ trước khi đổi reference chính thức. Chưa có cơ sở thay profile của toàn bộ E0/E1.
4. Quarantine FCVT NV còn nguyên, cần root cause rounding/exception riêng. Không cộng coverage từ ca FAIL đó.
5. Full signoff cần ordered CSR side effects, memory writes/state, PTE A/D, trap cause/tval và expected configuration. Hiện gate chỉ PC/opcode/priv/GPR/FPR+selfcheck/monitors/provenance; **full accepted vẫn 0**.
6. Khi pipeline đúng đã ổn định mới mở rộng stimulus. Raw 1516 là observed snapshot, validated {s['strict_after']} là tập có chứng cứ của audit này; không báo 66,64% như đã đạt strict gate.
'''
(O/'REPORT_VI.md').write_text(report)
(O/'tool/write_reaudit_report.py').write_bytes(P.Path(__file__).read_bytes())
outmanifest={str(p.relative_to(O)):hashlib.sha256(p.read_bytes()).hexdigest() for p in O.rglob('*') if p.is_file() and p.name!='output_sha256.json'};(O/'output_sha256.json').write_text(json.dumps(outmanifest,indent=2))
dest=P.Path('/mnt/c/Users/kiman/OneDrive/Tài liệu/ChatGPT/TT Viettel')/O.name;dest.mkdir(exist_ok=True)
for name in ['REPORT_VI.md','final_summary.json','final_results.json','final_runs.tsv','final_bins.tsv','classification.tsv','root_causes.json','negative_regressions_final.json','verified_inputs_sha256.json','output_sha256.json']:shutil.copy2(O/name,dest/name)
with zipfile.ZipFile(dest/'new_audit_evidence.zip','w',zipfile.ZIP_DEFLATED) as z:
 for p in O.rglob('*'):
  if p.is_file():z.write(p,str(p.relative_to(O)))
print('REPORT',O/'REPORT_VI.md');print('LOCAL',dest);print(json.dumps(s,indent=2))




