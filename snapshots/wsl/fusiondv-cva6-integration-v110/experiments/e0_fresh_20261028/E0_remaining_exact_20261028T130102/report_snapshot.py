import json, collections, shutil, subprocess, hashlib
from pathlib import Path
E=Path('/home/kiman/fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028')
O=sorted(E.glob('E0_remaining_exact_*'))[-1]
rows=json.loads((O/'inventory.json').read_text())
for r in rows:
    p=Path(r['path']); logs=[]
    for f in p.rglob('*.log'):
        text=f.read_text(errors='replace')
        lines=[line for line in text.splitlines() if any(s in line for s in ['Error','Exception','ERROR','FAILED','SUCCESS','Traceback','TEST GENERATION DONE'])]
        if lines: logs.append(dict(path=str(f),evidence=lines[-8:]))
    r['diagnostics']=logs
snapshot={}
for p in ['/home/kiman/riscv-tools/cva6-pulp-v1.0.0','/home/kiman/riscv-tools/cva6-pulp-v1.0.0/verif/sim/dv','/home/kiman/fusiondv-cva6-integration-v110']:
    snapshot[p]={key:subprocess.run(['git','-C',p,*args],capture_output=True,text=True).stdout for key,args in [('head',['rev-parse','HEAD']),('status',['status','--short','--untracked-files=no']),('diff',['diff','--no-ext-diff'])]}
(O/'source_snapshot.json').write_text(json.dumps(snapshot,indent=2))
(O/'diagnostics.json').write_text(json.dumps(rows,indent=2))
counts=collections.Counter(r['status'] for r in rows)
lines=['# Fresh E0 — batch cấu hình gốc còn lại','',f'Thư mục: {O}', '', 'Baseline giữ nguyên: **856/2.275 (37,63%)**. Không merge coverage mới; không dùng dữ liệu Round1G.','',f'Trạng thái hiện tại: {dict(counts)}','', '| Lớp | Iteration | Seed | Kết quả | Bước |', '|---|---:|---:|---|---|']
lines += [f"|{r['test']}|{r['iteration']}|{r['seed']}|{r['status']}|{r.get('stage','')}|" for r in rows]
lines += ['', '## Phạm vi và giới hạn', '', 'Giữ nguyên gen_opts, gcc_opts và số iterations của testlist gốc; mỗi iteration được tách riêng với seed xác định. Hai entry iterations=0 không được bật. Không sửa RTL hoặc generator. Mỗi child giới hạn 2 CPU affinity, nice 10 và 3 GiB bộ nhớ địa chỉ. Generation timeout 180 giây; compile 120 giây; RTL 120 giây và 500.000 cycles. TIMEOUT là giới hạn lượt chạy, không phải kết luận lỗi DUT.', '', 'RTL_COMPLETED_VALIDATION_PENDING chỉ xác nhận chương trình đến tohost SUCCESS; chưa phải PASS đối chiếu Spike. Coverage được giữ riêng từng lượt và không tự merge.', '', '## Thứ tự xử lý tiếp', '', '1. Các lớp sinh/compile thành công: kiểm tra ELF/trace, chạy Spike bằng cấu hình phù hợp và đối chiếu; chỉ xem xét merge sau kiểm chứng.', '2. Generation TIMEOUT có log tiến triển: tăng ngân sách theo từng lớp, giữ nguyên cấu hình; lưu lượt retry mới và seed rõ ràng.', '3. Lỗi compile/generator: xem diagnostics.json, phân biệt lỗi hạ tầng và thiếu hỗ trợ; không thay bằng directed test.', '4. PMP/invalid CSR/MMU: kiểm tra hỗ trợ PyFlow và ISA/privilege, không coi chương trình chạy tới tohost là đủ kiểm chứng mục đích test.', '5. Ebreak Debug cần debug stimulus; Full Interrupt cần IRQ stimulus native. Không tiếp tục build IRQ harness bằng phỏng đoán.', '6. SFENCE: support_sfence=0, cần generator hỗ trợ đúng test; không dùng targeted coverage-hole tests trong E0.', '', 'Inventory đang chạy không có nghĩa là baseline đã hoàn tất. Xem complete.json để biết batch đã đánh giá hết hay chưa.']
(O/'REPORT_VI.md').write_text('\n'.join(lines))
local=Path('/mnt/c/Users/kiman/.codex/.chatgpt-projects/g-p-6a7a9101167881918027b8a06c030ae6/e0_run_report');local.mkdir(exist_ok=True)
for name in ['inventory.csv','inventory.json','coverage_delta.json','manifest.json','diagnostics.json','REPORT_VI.md','complete.json']:
    if (O/name).exists():shutil.copy2(O/name,local/name)
print(json.dumps(dict(directory=str(O),counts=counts),ensure_ascii=False))
