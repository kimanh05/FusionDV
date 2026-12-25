import pathlib as P,json,csv,collections,hashlib,shutil,ast,re
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110');O=R/'reports/trace_evidence_followup_20261102';runs=json.loads((O/'run_evidence.json').read_text());missing=json.loads((O/'missing_bins.json').read_text());replays=json.loads((O/'replay_results.json').read_text())
inputs=json.loads((O/'inputs_sha256.json').read_text());sha=lambda p:hashlib.sha256(P.Path(p).read_bytes()).hexdigest()
def write(name,rows):
 with (O/name).open('w',newline='') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter='\t');w.writeheader();w.writerows(rows)
def js(v):return json.dumps(v,ensure_ascii=False,separators=(',',':'))
rows=[];edges=[]
for bn in missing:
 historical=[x for x in runs if bn in x['bins'] and x['historical_raw_source']];other=[x for x in runs if bn in x['bins'] and not x['historical_raw_source']];rr=[x for x in replays if x['original_run'] in {z['run'] for z in historical}]
 statuses=collections.Counter(x['status'] for x in historical);primary=next((x for x in historical if x['status']!='MISSING_TRACE_EVIDENCE'),historical[0] if historical else other[0]);category='MISSING_VERIFIED_RAW_PROVENANCE' if not historical else ('NO_PAIRED_TRACE' if all(x['status']=='MISSING_TRACE_EVIDENCE' for x in historical) else 'RUN_MISMATCH_OR_FAILURE_NOT_BIN_CAUSAL')
 if rr:category='REPLAY_REJECTED' if not any(x['pass_scoped'] and bn in x['native_hits'] for x in rr) else 'NEW_PASS'
 action='Cần trace Spike cùng ELF; không gọi bin FAIL.' if category=='NO_PAIRED_TRACE' else 'Đọc first mismatch ở mức run; chưa chứng minh bin gây mismatch.'
 if bn.startswith('cg_debug.'):
  action='Cần test debug chủ đích với DMI stimulus/reference phù hợp; giữ debug bật; không dùng debug_disable để đóng bin debug.'
 if rr:action='Giữ coverage ngoài gate; xử lý first mismatch và deviation bằng reproducer riêng, không sửa expected/RTL/test gốc.'
 row=dict(bin=bn,group=bn.split('.')[0],category=category,historical_source_count=len(historical),historical_statuses=js(statuses),original_test=primary['run'],seed=primary['seed'],elf=primary['elf'],raw_coverage=primary['coverage'],original_status=primary.get('original_status',''),first_mismatch=js(primary.get('first_mismatch')),first_tohost=js(primary.get('first_tohost')),run_deviations=js(primary.get('rtl_deviations',[])),replays=js([dict(seed=x['seed'],run=x['run'],pass_scoped=x['pass_scoped'],hit=bn in x['native_hits'],checks=x['checks'],first_mismatch=x['first_mismatch'],first_tohost=x['first_tohost']) for x in rr]),bin_cause_proven=False,action=action);rows.append(row)
 for x in historical+other:edges.append(dict(bin=bn,run=x['run'],seed=x['seed'],coverage=x['coverage'],historical_raw_source=x['historical_raw_source'],status=x['status'],first_mismatch=js(x.get('first_mismatch')),first_tohost=js(x.get('first_tohost')),elf=x['elf'],deviations=js(x.get('rtl_deviations',[]))))
write('per_bin.tsv',rows);write('bin_run_edges.tsv',edges)
groups=[]
membership=list(csv.DictReader((R/'reports/mentor_coverage_20261102/bin_membership.tsv').read_text().splitlines(),delimiter='\t'))
for g in sorted({x['bin'].split('.')[0] for x in membership}):
 m=[x for x in membership if x['bin'].startswith(g+'.')];v=[x for x in rows if x['group']==g];groups.append(dict(group=g,total=len(m),raw_hit=sum(int(x['raw_snapshot']) for x in m),prior_gated_hit=sum(int(x['pass_gated']) for x in m),raw_hit_not_gated=len(v),no_paired_trace=sum(x['category']=='NO_PAIRED_TRACE' for x in v),run_mismatch_or_failure=sum(x['category']=='RUN_MISMATCH_OR_FAILURE_NOT_BIN_CAUSAL' for x in v),replay_rejected=sum(x['category']=='REPLAY_REJECTED' for x in v),missing_provenance=sum(x['category']=='MISSING_VERIFIED_RAW_PROVENANCE' for x in v),proven_bin_rtl_failure=0))
assert sum(x['total'] for x in groups)==2275 and len(rows)==120 and len({x['bin'] for x in rows})==120
write('covergroups.tsv',groups)
prior={x['bin'] for x in membership if x['pass_gated']=='1'};new=set()
for x in replays:
 if x['pass_scoped']:new.update(x['native_hits'])
assert new <= {x['bin'] for x in membership};union=prior|new
write('updated_bin_membership.tsv',[dict(**x,new_replay_pass=int(x['bin'] in new),updated_gated=int(x['bin'] in union)) for x in membership])
verified={p:sha(p)==h for p,h in inputs.items()};assert all(verified.values());(O/'input_verification.json').write_text(json.dumps(dict(count=len(verified),all_unchanged=True),indent=2))
for p in ['debug_cov.sv','ariane_testharness.sv']:
 candidates=list(P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0').glob('src/cov/'+p)) if p=='debug_cov.sv' else list(P.Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0').glob('corev_apu/tb/'+p))
 for q in candidates:inputs[str(q)]=sha(q);shutil.copy2(q,O/q.name)
(O/'inputs_sha256.json').write_text(json.dumps(inputs,indent=2))
summary=dict(universe=2275,groups=38,raw_snapshot=1516,prior_gated=1397,new_unique=len(new-prior),updated_gated=len(union),raw_hit_not_gated=120,categories=collections.Counter(x['category'] for x in rows),historical_sources=len({x['run'] for x in runs if x['historical_raw_source']}),replay_count=len(replays),replay_pass=sum(x['pass_scoped'] for x in replays),proven_bin_rtl_failures=0)
(O/'summary.json').write_text(json.dumps(summary,indent=2))
table='\n'.join('| {group} | {raw_hit_not_gated} | {no_paired_trace} | {run_mismatch_or_failure} | {replay_rejected} |'.format(**x) for x in groups if x['raw_hit_not_gated'])
replaytable='\n'.join('| %s | %s | %s | `%s` |'%(x['seed'],x['first_tohost'],','.join(k for k,v in x['checks'].items() if not v),js(x['first_mismatch'])) for x in replays)
report=f'''# Điều tra trace từng bin raw HIT chưa có PASS — 02/11/2026

Đã truy đủ 120/120 bin về coverage per-run. Nguồn historical raw được phân biệt với run ứng viên ngoài snapshot: SHA của e0_baseline_manifest.json/input_files được kiểm, cùng kết quả audit A/E1/E0 cũ. bin_run_edges.tsv giữ mọi cạnh bin→run tìm thấy, không dùng các run ngoài snapshot để nhận là nguồn gốc raw. per_bin.tsv có đúng một dòng cho mỗi bin, seed, ELF khi tìm được, status, first mismatch, deviation và action. Có thể có nhiều nguồn cho một bin; original_test là nguồn đại diện, không phải nguồn duy nhất.

Raw lịch sử giữ 1516/2275 = 66,64%; prior strict∪semantic giữ 1397/2275 = 61,41%; replay thêm {len(new-prior)} bin unique. Updated union {len(union)}/2275. Không sửa RTL/sampler/test/baseline/known issues. FCVT.W.D(-2^31) NV tiếp tục quarantine; không có waiver mới. Không tuyên bố full architectural signoff.

| Nhóm | Raw HIT chưa gate | Chưa có trace đôi | Run mismatch/failure | Có replay bị loại |
|---|---:|---:|---:|---:|
{table}

Các cột là phân loại độc quyền theo thứ tự có replay, có paired trace, thiếu paired trace. “Có replay bị loại” chỉ nói run không đủ gate, không chứng minh bin sai RTL. proven_bin_rtl_failure = 0 nghĩa chưa chứng minh nguyên nhân ở mức bin trong vòng này; không phủ nhận known issues. Các failure/mismatch/timeout/thiếu termination có thể đồng thời tồn tại giữa các nguồn của cùng bin, xem đầy đủ cạnh thay vì suy từ nguồn đại diện.

## Replay mới bằng ELF cũ

Ba test FP random seed 2026105131/32/33, nguyên ELF .o và SHA từ elf.sha256. Đây là test không chủ đích debug; command mới +debug_disable=1. Spike install/bin/spike, --isa=rv64gcb_zbc tương ứng profile B/Zbc đã dùng audit trước. Không tái sinh hoặc sửa assembly. ELF tohost lấy bằng nm: không giả định 0x80004000 (FP này là 0x80005000). Giữ mọi commit kể cả debug PC thấp đến FIRST tohost; so PC/opcode/priv/GPR/FPR bằng parser strict cũ. Không thêm semantic allowlist hay chỉnh checker nền; không bỏ mismatch. Command, return code, binary/ELF/log SHA, checks và coverage mới trong replays/*/result.json.

| Seed | First tohost RTL/Spike | Gate không đạt | First mismatch |
|---|---|---|---|
{replaytable}

Mọi native hit của run bị loại không được cộng. DEV_074_ECALL_TVAL là sự kiện monitor theo contract của dự án; không tự suy nó là nguyên nhân first trace mismatch, không gán mọi bin FP thành RTL bug. Theo dõi riêng first mismatch, self-check và monitor.

### Phân tích first mismatch đã thực hiện

fp_first_mismatch_analysis.json và replays/*/elf.disasm lưu toán hạng hai bên trước first mismatch, lệnh và ngữ cảnh. Seed 2026105131: PC 0x80000408, opcode 0x5a0670d3, FSQRT.D f1,f12; f12 hai bên cùng 0x00007fefffffffff. Test đã ghi frm=4 bằng CSRWI ở PC 0x80000256; rm=7 chọn dynamic RMM. RTL f1=0x1fd69f345147cf7b, Spike=0x1fd69f345147cf7c. Phép kiểm phân số nhị phân chính xác chứng minh hai kết quả kề nhau, căn nằm giữa hai kết quả và trên midpoint; kết quả gần nhất RMM là phía Spike (không phải tie). Đây là sai lệch trace có expected độc lập, chưa xác định tầng RTL/FPU gây sai.

Seed 2026105132: PC 0x80000538, FSQRT.S f9,f2, f2=0x00007ff800000000. Seed 2026105133: PC 0x800006c6, FSQRT.S f14,f30, f30=0x0000fff000000000. Cả hai nguồn upper32 không bằng 0xffffffff nên không phải single hợp lệ NaN-boxed. RTL cho 0xffffffff00000000 (single +zero), Spike cho 0xffffffff7fc00000 (canonical NaN). Đây không chỉ là khác payload NaN. ISA D yêu cầu thao tác narrow coi input boxing sai là canonical NaN; F mặc định trả canonical NaN. Nguồn chính thức: https://riscv.github.io/riscv-unified-db/manual/html/isa/isa_20240411/chapters/d-st-ext.html và https://docs.riscv.org/reference/isa/unpriv/f-st-ext.html. Không thêm allowlist cho hai sai lệch này. Chưa có waveform hoặc reproducer rút gọn mới để xác định logic gốc; giữ trạng thái confirmed trace mismatch, suspected FPU/boxing behavior.

95 bin thuộc phân loại replay_rejected là bin có raw HIT ở ít nhất một nguồn lịch sử được replay; không có nghĩa 95 bin đều HIT lại trong replay, hay đều gây FSQRT sai. Trường hit trong per_bin.tsv/replays ghi riêng coverage mới. 23 bin còn thiếu paired trace theo phân loại ưu tiên này; 2 bin chỉ có run mismatch/failure khác. Tất cả 120 bin đều có provenance raw đã xác minh, không có bin thiếu nguồn historical.

## Debug và mô hình coverage

cg_debug có raw 11/40 nhưng gated 0/40. Trace mode 2 ở 0x800 trong test ISA thường là bằng chứng divergence/debug entry; bằng chứng DTM ở audit strict cũ còn giữ trong latest_audit. Không coi mọi debug entry là lỗi RTL. debug_cov.sv cho thấy external_halt/prior_priv/DCSR/DPC/DRET có thể được kích bởi DTM khởi tạo. Một số bin region fault/saved-state có fallback scenario-mode khi !SPEC_STRICT và phát DEV; HIT tên fault không tự chứng minh CPU đã fault đúng. Đã lưu bản nguồn debug_cov.sv. Test debug thật cần stimulus DMI và oracle phù hợp, tuyệt đối không tắt debug để đóng các bin này.

## Ưu tiên xử lý

1. FP: tách first divergence của ba replay thành reproducer nhỏ mới; đối chiếu operands/FPR/fflags từ source và disassembly; giữ ELF gốc. Không che mismatch bằng waiver.
2. Các bin chỉ có coverage raw chưa paired trace: chạy đúng ELF/seed, lưu symbol tohost, native coverage của cùng run, monitor và compare receipt. Không gọi nhóm này FAIL.
3. Debug: xây ca debug chủ đích, kiểm halt/resume/DCSR/DPC và prior privilege cùng stimulus reference; giữ bộ non-debug riêng.
4. Bin còn mismatch ở run khác: ưu tiên ALU/memory/exception, giữ first mismatch và termination riêng; chưa có instruction-to-bin sampling timestamp nên chưa kết luận causal ở mức bin.

## Giới hạn và tái lập

Quét coverage_smoke.dat dưới experiments; không quét mọi archive nén hoặc ngoài cây này. Thiếu ELF hoặc seed thì ghi rõ, không đoán. Không có timestamp sample-to-commit để chứng minh bin xuất hiện trước mismatch: provenance hiện ở mức run. Parser chỉ kiểm phần trace có định dạng audit; không chứng minh CSR/memory ẩn toàn hệ. Không có checker change nên không tạo waiver/regression mới; parser cũ được tái sử dụng nguyên hàm AST. Hash toàn bộ input đã đọc được kiểm lại cuối vòng. updated_bin_membership.tsv giữ raw, strict, semantic, prior gate và new gate riêng trên đúng 2275 tên bin. source script được sao vào tool/; output_sha256.json khóa báo cáo/log.
'''
(O/'REPORT_VI.md').write_text(report)
message=f'Em đã truy đủ 120 bin raw HIT chưa có bằng chứng PASS về coverage từng run và chạy lại 3 ELF FP nguyên seed/SHA. Có {summary["categories"].get("NO_PAIRED_TRACE",0)} bin chỉ có nguồn raw thiếu trace đôi theo phân loại hiện tại; các bin còn lại có mismatch/failure ở run hoặc replay chưa đạt gate, chưa thể gọi là lỗi RTL từng bin. Chưa thêm bin PASS: functional coverage lịch sử 66,64%, coverage từ testcase PASS checker 61,41%. Nhóm ưu tiên là FP misc/arith/conversion và debug; debug raw có thể do DTM, cần test chủ đích. Báo cáo kèm bảng 120 bin, mọi bin–run, first mismatch và hướng xử lý.'
(O/'MENTOR_MESSAGE_VI.md').write_text(message+'\n')
(O/'tool').mkdir(exist_ok=True)
for name in ['trace_followup.py','replay_followup.py','inspect_fp_followup.py','finalize_followup.py']:shutil.copy2(P.Path(__file__).parent/name,O/'tool'/name)
(O/'output_sha256.json').write_text(json.dumps({str(p.relative_to(O)):sha(p) for p in O.rglob('*') if p.is_file() and p.name!='output_sha256.json'},indent=2))
print(json.dumps(summary,indent=2));print(table);print(replaytable)
