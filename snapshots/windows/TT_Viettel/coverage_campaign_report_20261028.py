from pathlib import Path
import json,csv,hashlib,re,shutil,collections,itertools
R=Path.home()/'fusiondv-cva6-integration-v110';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
O=sorted((R/'experiments').glob('coverage_campaign_merge_*'))[-1]
def save(n,x):(O/n).write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):
    return {x.rsplit("' ",1)[0].split('\x01h\x02')[1]:int(x.rsplit("' ",1)[1]) for x in p.read_text().splitlines()[1:] if x}
summary=json.loads((O/'summary.json').read_text());inv=list(csv.DictReader((O/'native_dat_inventory.csv').open()))
extra=[]
for row in inv:
    p=Path(row['path']);s=str(p)
    if '/logs/round1' in s and '/round1g/' not in s and row['parse']=='NATIVE_COVERGROUP':
        log=None
        if '/round1d/coverage/' in s:log=p.parent.parent/(p.stem+'_dut.log')
        elif p.name=='coverage_pyflow_arithmetic_0.dat':log=p.parent/'pyflow_arithmetic_0_dut.log'
        elif p.name=='coverage_drvfuzz.dat':log=p.parent/'drvfuzz_dut.log'
        text=log.read_text(errors='replace') if log and log.exists() else ''
        dev=sorted(set(re.findall(r'DEV_\d+_\w+',text)))
        extra.append(dict(coverage=s,hit=row['hit'],log=str(log) if log else '',deviations=dev,official=False,reason='BUG_OBSERVED; no waiver' if dev else 'Historical aggregate/snapshot or insufficient validated testcase provenance'))
save('historical_random_candidates.json',extra)
prov=json.loads((O/'round1g_provenance.json').read_text());base=read(C/'logs/round1g/coverage_round1g_merged.dat');bs={k for k,v in base.items() if v>0}
candidates=[Path(x['path']) for x in inv if '/logs/round1' in x['path'] and x['parse']=='NATIVE_COVERGROUP' and 'coverage_round1g_merged' not in x['path']]
matches=[]
data={str(p):read(p) for p in candidates}
for p,q in itertools.combinations(candidates,2):
    a=data[str(p)];b=data[str(q)]
    if {k for k in a if a[k]>0 or b[k]>0}==bs:
        matches.append(dict(a=str(p),b=str(q),same_hit_set=True,exact_counts=all(a[k]+b[k]==base[k] for k in base)))
prov['two_input_reconstruction_candidates']=matches
rd=read(C/'logs/round1d/coverage_round1d_merged.dat');df=read(C/'logs/round1f/coverage_drvfuzz.dat');rf=read(C/'logs/round1f/coverage_round1f_merged.dat')
prov['round1f_reconstruction']=dict(round1d_hit=sum(v>0 for v in rd.values()),drvfuzz_hit=sum(v>0 for v in df.values()),round1f_hit=sum(v>0 for v in rf.values()),exact_counts_round1d_plus_drvfuzz=all(rd[k]+df[k]==rf[k] for k in rf))
save('round1g_provenance.json',prov)
obj=json.loads((R/'experiments/atomic_arch_20261027/native_object_provenance.json').read_text())
objectcheck={p:Path(p).exists() and sha(Path(p))==h for p,h in obj.items()}
assert all(objectcheck.values());save('native_object_hash_recheck.json',objectcheck)
evidence=O/'model_evidence';evidence.mkdir(exist_ok=True)
for p in [C/'work-ver-cov/Variane_testharness__verFiles.dat',C/'src/cov/cva6_cov_pkg.sv',C/'src/cov/cva6_cov_defines.svh',C/'src/cov/cva6_cov.f',C/'src/cov/config/cv64a6_imafdc_sv39_pmp16_config_pkg.sv',R/'experiments/atomic_arch_20261027/configuration.json',R/'experiments/benchmark_v121/e0_riscvdv_v124/manifest.json',C/'logs/round1g/bridge/agent_coverage_input.json',C/'logs/round1d/regression_summary.csv']:
    if p.exists():shutil.copy2(p,evidence/p.name)
command=(C/'work-ver-cov/Variane_testharness__verFiles.dat').read_text().splitlines()[1]
flags={n:bool(re.search(r'(?:\+define\+|-D)'+n+r'(?:\W|$)',command)) for n in ['CVA6_COV_ARIANE_SOC_MAP','CVA6_COV_SPEC_STRICT','CVA6_COV_KEEP_NA']}
save('model_flags.json',dict(recorded_build_flags=flags,raw_universe=2275,fingerprint=summary['fingerprint'],same_native_metadata_all_merge_inputs=True,native_objects_rehashed=len(objectcheck),limitations='Recorded build command and retained object hashes establish continuity; source files alone do not prove original binary compile environment. No rebuild performed.'))
rows=list(csv.DictReader((O/'official_validated_bins.csv').open()))
with (O/'official_missing_bins.csv').open('w',newline='') as f:
    w=csv.DictWriter(f,fieldnames=['covergroup','bin','status','reachability']);w.writeheader()
    for x in rows:
        if x['merged_status']=='MISS':w.writerow(dict(covergroup=x['covergroup'],bin=x['bin'],status='MISS',reachability='NOT_PROVEN; review model/config/stimulus; no automatic unreachable exclusion'))
groups=list(csv.DictReader((O/'official_validated_covergroups.csv').open()))
table=['| Tập baseline + 201 Architectural PASS | Baseline HIT | Arch HIT | Giao | Arch mới | Tổng /2275 | % | Thiếu tới 1138 |','|---|---:|---:|---:|---:|---:|---:|---:|']
for name,x in summary['scenarios'].items():
    table.append(f"| {name} | {x['baseline_hit']} | 661 | {x['intersection']} | {x['new_unique_architectural']} | {x['merged_hit']} | {x['percent']:.4f} | {x['missing_to_1138']} |")
gt=['| Covergroup | HIT | MISS | Tổng | % |','|---|---:|---:|---:|---:|']
for g in groups:gt.append(f"| {g['covergroup']} | {g['merged_hit']} | {g['miss']} | {g['total']} | {float(g['percent']):.2f} |")
report='''# Merge coverage toàn campaign — 28/10/2026, Asia/Saigon

Kết quả chính thức hợp lệ hiện là **661/2275 = 29.0549%**, gồm 201 test Architectural/Atomic PASS được kiểm chứng lại. **Chưa có test constrained-random đủ điều kiện PASS** trong các baseline kiểm kê; phần đóng góp constrained-random hợp lệ là 0 bin. Đây là kết quả kiểm toán dữ liệu đã có, không phải campaign constrained-random hợp lệ đã hoàn thành. Còn **477 bin mới** để đạt tối thiểu 1138/2275 (>50%). Không waiver, không bỏ bin khỏi mẫu số.

## Các phép merge đã thực hiện

'''+ '\n'.join(table)+'''

- `official_validated`: chỉ PASS; 0 test E0 được chấp nhận. Giao 0, Architectural mới 661 so với baseline hợp lệ rỗng. Số 0 không có nghĩa constrained-random chưa từng chạy hoặc không có raw observation.
- `historical_round1g`: 506 raw HIT lịch sử; giao 392, Architectural thêm 269, tổng 775 (34.0659%). **INCOMPLETE PROVENANCE**, không được gọi là constrained-random chính thức hoặc riscv-dv-only. Metadata native tương thích không thay thế bằng chứng đúng đắn từng testcase.
- `e0_observational_4`: RISC-V DV/PyFlow v124, 100 test, seed 260126–260225; baseline 430, giao 373, Architectural thêm 288, tổng 718 (31.5604%).
- `e0_observational_1`: v125 profile CSR, 238 test hoàn tất; baseline 447, giao 390, Architectural thêm 271, tổng 718.
- `e0_all_observational`: 338 test E0 hoàn tất, union riêng E0 449, giao 392, Architectural thêm 269, tổng 718. Đây chỉ là đối chiếu số quan sát, **không được nhập vào số chính thức**: cả 338 log đều có deviation (bao gồm DEV_074_ECALL_TVAL) và không có kiểm chứng signature/trace với Spike. Các general/memory/control v125 có 3 measurement lỗi, không có coverage hợp lệ; không merge.

## Kiểm kê và tiêu chí

Đã kiểm kê 800 tệp `.dat` trong cả repo FusionDV và CVA6: 783 tệp native covergroup cùng universe 2275, 17 tệp khác (ví dụ dữ liệu công cụ/build) không phải coverage campaign. Danh sách đầy đủ kèm hash, raw HIT, vai trò và lỗi parse nằm ở `native_dat_inventory.csv`. Không cộng các snapshot `preexisting`, aggregate, dữ liệu replay hoặc arm E1–E5 vào baseline constrained-random. E0 thật được chứng minh qua manifest chipsalliance/riscv-dv, generation command, ASM/ELF, trace và coverage per-test.

`experiments/e0_riscvdv/preflight_amo` chỉ có đầu ra generator chưa tạo test hoàn chỉnh. `benchmark_v121/e0_riscvdv_v124` có 100 test; `e0_official_v125/csr` có 238 test; 3 profile khác lỗi. Hai profile DV Atomic trong `atomic_arch_20261027` có BUG_OBSERVED nên cũng không nhập. Round1c/1d/1f là dữ liệu lịch sử khác; các per-test arithmetic Round1d có DEV_074_ECALL_TVAL dù regression từng ghi Simulation PASS. Chi tiết loại trừ nằm ở `historical_random_candidates.json`; từ PASS lịch sử không được nâng thành PASS hợp lệ.

Mỗi Architectural PASS được kiểm tra lại SHA256 ASM, ELF, RVFI trace; returncode DUT/Spike; cycles >10; retirement và tohost=1; signature SRAM DUT khớp Spike; không deviation. 224 record cũ gồm 201 PASS, 1 TIMEOUT, 1 BUG_OBSERVED, 1 SIGNATURE_MISMATCH, 1 BUILD_ERROR, 1 duplicate, 18 cấu hình preflight superseded; chỉ 201 PASS được merge. Dedup theo seed+ASM+ELF; các seed ASM/ELF E0 trùng bị loại. Số raw HIT được tính bằng tập tên bin có count>0, không cộng số HIT giữa các test.

Tất cả merge chạy bằng `verilator_coverage` 5.052. Mỗi output được so sánh **đúng từng count** với tổng per-test từ parser bridge CVA6, đồng thời kiểm tra tập HIT bằng parser độc lập. Mọi input merge khớp đầy đủ 2275 bin và metadata native (không chỉ tên bin). Object RTL/archive và binary gốc được rehash với manifest cũ, đều khớp. E0 dùng binary gốc, Architectural dùng harness signature liên kết cùng RTL object; khác harness ảnh hưởng stimulus, không làm thay đổi định nghĩa bin. Giữ nguyên toàn bộ kết quả cũ; `input_preservation.json` xác nhận hash 800 input `.dat` không đổi.

## Provenance Round1G

Baseline: `~/riscv-tools/cva6-pulp-v1.0.0/logs/round1g/coverage_round1g_merged.dat`, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. Bridge lịch sử ghi trước 489, sau 506, mới 17 và known deviation DEV_074_ECALL_TVAL. Hai tệp preexisting và pyflow tại Round1G mỗi tệp 321 HIT, không tự tái dựng được baseline 506. `round1g_provenance.json` ghi các cặp lịch sử có cùng tập HIT hoặc count; ngay cả khi tái dựng số học được, vẫn thiếu manifest toàn bộ testcase/seed/oracle hợp lệ. Giữ nhãn INCOMPLETE_PROVENANCE.

## Model Viettel và DUT open-source

Đây là DUT open-source CVA6 pulp-v1.0.0 với collector theo CVA6_Coverage_Matrix_v2.1/VtCPU; không phải chứng nhận RTL Viettel. Build command lưu `--coverage-user`; không thấy define CVA6_COV_SPEC_STRICT, CVA6_COV_ARIANE_SOC_MAP, CVA6_COV_KEEP_NA. Source mặc định: SPEC_STRICT=0 (scenario coverage), map VtCPU (UART 0x10020000, RAM size 0x10000000); map Ariane thay thế dùng UART 0x10000000, RAM size 0x40000000. Vì vậy raw HIT không đồng nghĩa mọi nghĩa vụ Viettel đã đúng trên SoC open-source. DEV_074 ghi ECALL xtval=0x73 thay vì 0; không waiver. KEEP_NA mặc định tắt/ignore_bins theo model; báo cáo vẫn giữ nguyên universe native 2275 đã đo, không tự đổi mẫu số. Config source lưu PMP16; không dùng source hiện tại để khẳng định binary đã được build lại. Evidence và flags nằm trong `model_evidence/`, `model_flags.json`, `native_object_hash_recheck.json`.

## Per-covergroup của tập chính thức

'''+ '\n'.join(gt)+'''

## Hồ sơ và bin chưa đạt

- `official_validated_bins.csv`: đủ 2275 bin, baseline/Architectural/merged count, HIT/MISS, intersection và bin mới.
- `official_missing_bins.csv`: 1614 bin MISS chính thức. Không suy MISS thành unreachable.
- `*_covergroups.csv`, `*_bins.csv`: chi tiết riêng từng phép merge lịch sử/E0 quan sát.
- `bin_source_test_seed.csv`: mỗi bin HIT ánh xạ về campaign/test/seed/ASM/ELF hash/coverage path; tên campaign phân biệt hợp lệ và quan sát. Nguồn lịch sử Round1G chỉ truy tới aggregate, thiếu đầy đủ per-test.
- `architectural_tests.csv`, `constrained_random_tests.csv`: trạng thái và lý do đưa vào/loại; JSON/ELF/trace/signature nguyên bản giữ tại đường dẫn WSL trong các bảng.
- `summary.json`, `e0_validation_summary.json`, native `.dat` và `*_native.log`: số tổng và bằng chứng merge.

Chưa thể công bố campaign constrained-random + Architectural PASS hoàn chỉnh từ evidence này. Để có số đó cần test constrained-random không BUG_OBSERVED và kiểm chứng oracle đầy đủ; số lịch sử 775 hoặc E0 quan sát 718 không thay thế điều kiện này. Không chạy thêm DUT/generator hoặc sửa RTL trong tác vụ kiểm kê/merge.
'''
report=report.replace('## Model Viettel và DUT open-source','Đã tái dựng **đúng từng count**: Round1G = Round1F merged (489 HIT) + pyflow compressed (321 HIT); Round1F = Round1D merged (387 HIT) + drvfuzz (367 HIT). Như vậy baseline 506 là aggregate nhiều nguồn; không có cơ sở gọi là riscv-dv-only. Chứng minh số học này không bổ sung oracle hoặc xác nhận PASS cho các lượt lịch sử.\n\n## Model Viettel và DUT open-source')
(O/'REPORT_VI.md').write_text(report)
shutil.copy2(__file__,O/Path(__file__).name)
save('export_manifest.json',{str(p.relative_to(O)):sha(p) for p in O.rglob('*') if p.is_file() and p.name!='export_manifest.json'})
export=Path((O/'EXPORT_LOCATION.txt').read_text());shutil.copytree(O,export,dirs_exist_ok=True)
print(json.dumps(dict(wsl=str(O),export=str(export),report=str(export/'REPORT_VI.md'),provenance_pair_matches=len(matches),all_objects_match=True),indent=2))
