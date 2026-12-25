"""Audit campaign statuses, merge only validated tests, and export reviewable evidence."""
from pathlib import Path
import json,re,csv,hashlib,subprocess,importlib.util,collections,difflib,shutil,tarfile,struct
O=Path.home()/'fusiondv-cva6-integration-v110/experiments/atomic_arch_20261027';R=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
DEST=Path(__file__).resolve().parent/'Atomic_Architectural_20261027'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,x):p.write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n')
def main():
    import fcntl
    lock=(R/'.fusiondv-dut-worker.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    if len(json.loads((O/'results.json').read_text()))!=len(json.loads((O/'inventory.json').read_text())):raise RuntimeError('Campaign is incomplete')
    DEST.mkdir(exist_ok=True)
    spec=importlib.util.spec_from_file_location('bridge',R/'tests/round1e/cva6_verilator_bridge.py');bridge=importlib.util.module_from_spec(spec);spec.loader.exec_module(bridge)
    results=json.loads((O/'results.json').read_text());before=bridge.read_covergroups(R/'logs/round1g/coverage_round1g_merged.dat');cumulative={k:0 for k in before};valid=[];seen=set();sources=set()
    canonical={ (x.get('source_sha256'),x.get('gcc_opts')):i for i,x in enumerate(results) if x['status']!='DUPLICATE_TESTLIST_ENTRY' }
    later_valid_sources={x.get('source_sha256'):i for i,x in enumerate(results) if x['status']=='PASS' or x.get('compile',{}).get('returncode')==0}
    for result_index,result in enumerate(results):
        d=O/'tests'/result['name'];log=(d/'dut.log').read_text(errors='replace') if (d/'dut.log').exists() else ''
        deviations=sorted(set(re.findall(r'\[CVA6_COV\]\[DEVIATION\] (DEV_\w+) #',log)));result['observed_deviations']=deviations
        sourcekey=(result.get('source_sha256'),result.get('gcc_opts'))
        duplicate=canonical[sourcekey]!=result_index
        sources.add(sourcekey)
        if result['status']=='TIMEOUT' and 'cycles=200000' in log:result['reason']='DUT reached the enforced 200000-cycle limit without valid completion'
        if deviations:
            result['signature_validation_status']=result['status'];result.update(status='BUG_OBSERVED',reason='Native monitor reported '+', '.join(deviations)+'; no waiver',coverage_merge='EXCLUDED_BUG')
        if duplicate:result.update(status='DUPLICATE_TESTLIST_ENTRY',reason='Duplicate ASM/config; only the canonical completed replay contributes. Earlier repeated output path is excluded.',coverage_merge='DEDUPLICATED_ASM')
        if result['status']=='BUILD_ERROR' and later_valid_sources.get(result.get('source_sha256'),-1)>result_index:result.update(status='SUPERSEDED_CONFIGURATION',reason='Undefined-FLEN preflight replaced by a later run with DUT FLEN=64. Initial compile log retained; no DUT outcome claimed for this preflight.',coverage_merge='EXCLUDED_PREFLIGHT')
        if result['status']=='PASS' and result['elf_sha256'] not in seen:
            if sha(d/'test.elf')!=result['elf_sha256'] or sha(d/'trace_rvfi_hart_00.dasm')!=result['trace_sha256']:raise RuntimeError('ELF or trace evidence hash mismatch: '+result['name'])
            cov=d/'logs/round1b/coverage_smoke.dat';bins=bridge.read_covergroups(cov)
            result['new_bins_campaign']=[k for k in bins if bins[k]>0 and cumulative[k]==0]
            for k in bins:cumulative[k]+=bins[k]
            valid.append(cov);seen.add(result['elf_sha256']);result['coverage_merge']='INCLUDED'
            with (d/'bins.csv').open('w') as f:
                w=csv.writer(f);w.writerow(['bin','count','status']);w.writerows((k,v,'HIT' if v else 'MISS') for k,v in sorted(bins.items()))
        save(d/'result.json',result)
        src=Path(result['source'])
        if src.exists() and sha(src)==result.get('source_sha256') and src.resolve()!=(d/'source.S').resolve():shutil.copy2(src,d/'source.S')
        if (d/'test.elf').exists() and not duplicate:
            binary=(d/'test.elf').read_bytes();result['elf_entry']=hex(struct.unpack_from('<Q',binary,24)[0])
            nm=subprocess.check_output(['riscv64-unknown-elf-nm',str(d/'test.elf')],text=True)
            result['symbol_addresses']={name:hex(int(addr,16)) for addr,name in re.findall(r'^([0-9a-f]+) . (tohost|begin_signature|end_signature)$',nm,re.M)}
            save(d/'result.json',result)
    save(O/'results.json',results)
    merger=Path.home()/'riscv-tools/tools/verilator-v5.052/bin/verilator_coverage'
    with (O/'native_merge_validated.log').open('w') as f:subprocess.run([str(merger),'--write',str(O/'validated_only_merged.dat'),*map(str,valid)],stdout=f,stderr=subprocess.STDOUT,check=True)
    if bridge.read_covergroups(O/'validated_only_merged.dat')!=cumulative:raise RuntimeError('Native merge differs from per-test sum')
    baseline_paths=[R/'logs/round1g/coverage_round1g_merged.dat']
    with (O/'native_merge_historical.log').open('w') as f:subprocess.run([str(merger),'--write',str(O/'historical_plus_validated_merged.dat'),*map(str,baseline_paths+valid)],stdout=f,stderr=subprocess.STDOUT,check=True)
    historical=bridge.read_covergroups(O/'historical_plus_validated_merged.dat')
    status=dict(collections.Counter(x['status'] for x in results));hit=sum(v>0 for v in cumulative.values());new=sum(cumulative[k]>0 and before[k]==0 for k in before)
    atomic=[x for x in results if x['group']=='A' and x.get('origin') is None];supplemental=[x for x in results if x.get('origin')]
    summary={'total':len(results),'statuses':status,'architectural_atomic':dict(collections.Counter(x['status'] for x in atomic)),'supplemental_lrsc':dict(collections.Counter(x['status'] for x in supplemental)),'validated_only_raw_hit':hit,'total_bins':len(cumulative),'validated_only_percent':100*hit/len(cumulative),'new_over_historical_round1g':new,'historical_plus_validated_hit':sum(v>0 for v in historical.values()),'historical_plus_validated_percent':100*sum(v>0 for v in historical.values())/len(historical),'historical_baseline_not_revalidated':True,'raw_target_above_50_percent_met':hit/len(cumulative)>0.5,'waivers':0,'protected_native_binary_unchanged':sha(R/'work-ver-cov/Variane_testharness')==(O/'protected_binary.sha256').read_text().split()[0]}
    save(O/'summary_final.json',summary)
    summary['unique_input_configurations']=len(canonical)
    logical={x['source_sha256']:x for x in results if x['status'] not in ('DUPLICATE_TESTLIST_ENTRY','SUPERSEDED_CONFIGURATION')}
    summary['logical_tests']=len(logical);summary['logical_statuses']=dict(collections.Counter(x['status'] for x in logical.values()))
    summary['native_dut_attempts_including_duplicate']=sum('dut' in x for x in results)
    summary['source_scope']='Provided target testlist, missing standard RV64 I/M/A/F/D/C sources, and supplemental Atomic tests'
    if (O/'dv_single_run/result.json').exists():summary['riscvdv_single_program']=json.loads((O/'dv_single_run/result.json').read_text())
    save(O/'summary_final.json',summary)
    groups=collections.defaultdict(lambda:[0,0,0])
    with (O/'cumulative_bins.csv').open('w') as f:
        w=csv.writer(f);w.writerow(['covergroup','bin_name','validated_hits','HIT_MISS','historical_round1g_hits','new_over_historical'])
        for k,v in sorted(cumulative.items()):
            group=k.split('.')[0];groups[group][0]+=v>0;groups[group][1]+=1;groups[group][2]+=v>0 and before[k]==0
            w.writerow([group,k,v,'HIT' if v else 'MISS',before[k],v>0 and before[k]==0])
    with (O/'covergroups.csv').open('w') as f:
        w=csv.writer(f);w.writerow(['covergroup','HIT','TOTAL','MISS','percent','new_over_historical']);w.writerows([k,v[0],v[1],v[1]-v[0],100*v[0]/v[1],v[2]] for k,v in sorted(groups.items()))
    with (O/'test_inventory_results.csv').open('w') as f:
        w=csv.writer(f);w.writerow(['test','group','status','reason','seed','ASM_SHA256','ELF_SHA256','retired','AMO_LR_SC_retired','signature_match','cycles','Spike_returncode','DUT_returncode','coverage_merge','observed_deviations'])
        w.writerows([x['name'],x['group'],x['status'],x.get('reason'),x['seed'],x.get('source_sha256'),x.get('elf_sha256'),x.get('retired'),x.get('atomic_retired'),x.get('signature_match'),x.get('cycles'),x.get('reference',{}).get('returncode'),x.get('dut',{}).get('returncode'),x['coverage_merge'],','.join(x['observed_deviations'])] for x in results)
    locations={'riscv_instr.py':R/'verif/sim/dv/pygen/pygen_src/isa/riscv_instr.py','riscv_amo_instr_lib.py':R/'verif/sim/dv/pygen/pygen_src/riscv_amo_instr_lib.py','riscv_asm_program_gen.py':R/'verif/sim/dv/pygen/pygen_src/riscv_asm_program_gen.py','riscv_instr_stream.py':R/'verif/sim/dv/pygen/pygen_src/riscv_instr_stream.py','riscv_instr_base_test.py':R/'verif/sim/dv/pygen/pygen_src/test/riscv_instr_base_test.py'}
    patch=''
    for name,p in locations.items():
        original=O/'backups'/name
        patch+=''.join(difflib.unified_diff(original.read_text().splitlines(True),p.read_text().splitlines(True),fromfile='before/'+name,tofile='after/'+name))
    (O/'generator_changes.patch').write_text(patch)
    change_manifest={name:{'source':str(p),'backup':str(O/'backups'/name),'before_sha256':sha(O/'backups'/name),'after_sha256':sha(p)} for name,p in locations.items()}
    save(O/'generator_changes_manifest.json',change_manifest)
    subprocess.run([__import__('sys').executable,str(Path(__file__).resolve().parent/'atomic_arch_triage.py')],stdout=subprocess.DEVNULL,check=True)
    for name in ('summary_final.json','results.json','test_inventory_results.csv','cumulative_bins.csv','covergroups.csv','configuration.json','inventory.json','generator_changes.patch','generator_changes_manifest.json','native_merge_validated.log','native_merge_historical.log','environment.json','seed_replay.json','failure_triage.json'):
        shutil.copy2(O/name,DEST/name)
    dv=json.loads((O/'dv_focused_run/result.json').read_text());shutil.copy2(O/'dv_focused_run/result.json',DEST/'riscvdv_focused_result.json')
    single=summary.get('riscvdv_single_program',{})
    if single:shutil.copy2(O/'dv_single_run/result.json',DEST/'riscvdv_single_program_result.json')
    groups_text='\n'.join(f'| {k} | {v[0]}/{v[1]} | {100*v[0]/v[1]:.2f}% | {v[2]} |' for k,v in sorted(groups.items()))
    issues='\n'.join(f"- `{x['name']}`: **{x['status']}** — {x.get('reason','')}" for x in results if x['status']!='PASS') or '- Không có bài architectural lỗi trong phạm vi chạy này.'
    report=f'''# Kiểm chứng Atomic và Architectural CVA6 — 27/10/2026 (Asia/Saigon)

Đã xử lý tuần tự **{summary['logical_tests']} bài riêng**, kết quả theo source: **{summary['logical_statuses']}**. Có {len(results)} lượt/cấu hình trong inventory, bao gồm lượt lặp và preflight build thiếu FLEN được giữ để truy vết. Đây là kết quả của ELF, binary và cấu hình được lưu trong hồ sơ; không phải tuyên bố chứng nhận RISC-V compliance toàn diện.

## Kết quả chính

- Architectural Atomic upstream: {len(atomic)} bài, {dict(collections.Counter(x['status'] for x in atomic))}; có retire Atomic và signature SRAM khớp Spike.
- Directed Atomic/LRSC bổ sung: {dict(collections.Counter(x['status'] for x in supplemental))}. Cây suite upstream hiện có 18 AMO, không có source LR/SC; bài bổ sung không được gắn nhãn upstream. Bài ordering/alias retire 80 lệnh: 72 biến thể AMO .w/.d với aq/rl/aqrl và 8 SC không LR. Đây là kiểm tra một hart, không phải litmus kiểm chứng mô hình bộ nhớ đa hart.
- RISC-V DV tập trung: {dv['status']}; {dv['atomic_retired']} Atomic, {dv['lr_retired']} LR, {dv['sc_retired']} SC. {dv.get('atomic_writeback_records_dut')} kết quả ghi thanh ghi Atomic khớp Spike: {dv.get('atomic_writeback_match')}. Monitor quan sát DEV_074_ECALL_TVAL; không waiver và không merge coverage của bài này.
- RISC-V DV `riscv_amo_test` gốc đã thực sự thử nhiều lần. Sau sửa Python 3.12 và lỗi AMO, lần `amo_gen_retry8` lỗi solver ở luồng load/store phụ. Profile có ràng buộc đã sinh hết 5 subprogram rồi lỗi `callstack_gen` chưa được khởi tạo ở bước nối call stack; không tạo ASM cuối, vẫn là GENERATOR_ERROR.
- Profile DV một chương trình, seed 20261026: **{single.get('status','NOT_RUN')}**, {single.get('atomic_retired')} Atomic, {single.get('lr_retired')} LR và {single.get('sc_retired')} SC. Toàn bộ snapshot dữ liệu/stack khớp Spike: **{single.get('signature_match')}**. Chỉ thêm symbol signature tuyệt đối vào ELF; đã kiểm tra mọi segment nạp vào bộ nhớ không đổi. Vẫn ghi nhận DEV_074_ECALL_TVAL nên không gán PASS, không merge coverage. Các profile một chương trình được ghi riêng, không thay thế test gốc 5 subprogram.
- 20 source RV64 I/F bị thiếu trong testlist đã được bổ sung. Preflight F ban đầu thiếu FLEN; đã chạy lại với FLEN=64 đúng DUT, giữ log cũ riêng dưới trạng thái SUPERSEDED_CONFIGURATION.
- Replay seed 20261026 cho profile một chương trình tạo ASM và mọi segment nạp vào bộ nhớ giống hệt. ELF nguyên file có metadata khác; lưu cả hai hash ELF và hash binary nạp, không đếm thành hai chương trình khác nhau.

## Coverage thực và giới hạn

- Chỉ các bài PASS và không có deviation mới được merge, dedup ELF SHA256; lưu cả SHA256 ASM/source để truy vết. {hit}/{len(cumulative)} raw HIT = **{100*hit/len(cumulative):.2f}%**, {new} bin mới so với Round1G lịch sử.
- Round1G lịch sử + bài mới: {summary['historical_plus_validated_hit']}/{len(cumulative)} = {summary['historical_plus_validated_percent']:.2f}%. Baseline cũ chưa được tái kiểm chứng; con số này không đồng nghĩa toàn bộ đã được xác nhận correctness trong campaign mới.
- Mục tiêu >50% raw HIT: **{'đạt' if summary['raw_target_above_50_percent_met'] else 'CHƯA đạt'}**. Không loại bin, không waiver; giữ đủ 38 covergroup và 2.275 bin.
- Merge bằng native `verilator_coverage` 5.052; kiểm tra kết quả native bằng tổng per-test. Tên từng bin, HIT/MISS và số lần hit nằm trong `cumulative_bins.csv`; mỗi test có `bins.csv` riêng.

## Cơ chế kiểm chứng và harness

- Giữ nguyên `work-ver-cov/Variane_testharness`; hash đối chiếu cuối: {summary['protected_native_binary_unchanged']}. Không sửa experiments benchmark_v121–v127.
- Harness phụ `Variane_native_signature` liên kết trực tiếp các object RTL và runtime của `work-ver-cov`, không biên dịch lại RTL. Khác biệt harness: khởi tạo xác định, seed cố định, giới hạn chu kỳ thực, báo trạng thái dtm/jtag/exit_o, đọc signature trực tiếp SRAM và ghi native coverage sau final.
- Nạp từng đoạn ELF với đúng địa chỉ/độ dài thay cho yêu cầu đọc gần 16 MiB qua memif. Pilot amoadd.w đã retire 133 Atomic trên binary native gốc; SRAM dump từ harness chẩn đoán và các lần chạy harness phụ đối chiếu khớp Spike. Dữ liệu RVFI không đủ để suy signature AMO nên không dùng suy diễn semantics làm oracle.
- PASS đòi hỏi thực thi sau reset, chu kỳ >10, retired tohost=1, signature có ghi và khớp toàn bộ Spike, harness hoàn tất thành công; bài Atomic phải có opcode 0x2f retire. Monitor có deviation sẽ chặn PASS cuối.
- Hiện tượng SUCCESS sau 10 chu kỳ trong lịch sử không được chấp nhận. Không xác định chắc nguyên nhân duy nhất từ log lịch sử; lần đo mới lưu riêng `dtm_done`, `jtag_done`, `exit_o`. Đường báo thành công chung và thiếu kiểm tra giới hạn chu kỳ của harness cũ đã được khắc phục trong bản phụ; không sửa binary gốc.
- Spike ISA: `rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei`. Native RTL object được tái sử dụng từ bản build sẵn; không có khẳng định rằng mọi source hiện tại được build lại hoặc đã được chứng nhận.

## Các trạng thái chưa đạt

{issues}

## Covergroup

| Covergroup | HIT/TOTAL | Raw % | Bin mới so với lịch sử |
|---|---:|---:|---:|
{groups_text}

## Hồ sơ

- `test_inventory_results.csv`: từng bài, trạng thái, lý do, seed, hash, retire, signature, chu kỳ và merge.
- `results.json`, `configuration.json`: lệnh chạy, thời gian, mã trả về, symbol và hash binary.
- `cumulative_bins.csv`, `covergroups.csv`: đủ tên bin và covergroup HIT/MISS.
- `generator_changes.patch` và thư mục backups trong gói evidence: thay đổi có thể review/hoàn nguyên.
- WSL: `{O}`. Mỗi test giữ ELF, compile log, DUT log, trace, signature DUT/Spike, coverage native và result JSON.
'''
    (O/'REPORT_VI.md').write_text(report);(DEST/'REPORT_VI.md').write_text(report)
    (O/'COMPLETE').write_text('All planned tests finished; audited native merge and evidence export completed.\n')
    reproduction=O/'reproduction';reproduction.mkdir(exist_ok=True)
    for pattern in ('atomic*.py','atomic*.S','atomic*.yaml'):
        for p in Path(__file__).resolve().parent.glob(pattern):shutil.copy2(p,reproduction/p.name)
    save(O/'native_object_provenance.json',{str(p):sha(p) for p in [R/'work-ver-cov/Variane_testharness',R/'work-ver-cov/Variane_testharness__ALL.a',*sorted((R/'work-ver-cov').glob('*.o'))]})
    with tarfile.open(DEST/'evidence.tar.gz','w:gz') as tar:tar.add(O,arcname='atomic_arch_20261027')
    save(DEST/'export_manifest.json',{p.name:sha(p) for p in DEST.iterdir() if p.is_file() and p.name!='export_manifest.json'})
    print(json.dumps(summary,indent=2),flush=True)
if __name__=='__main__':main()
