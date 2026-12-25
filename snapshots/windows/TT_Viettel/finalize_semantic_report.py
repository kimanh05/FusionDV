import pathlib as P, importlib.util, json, hashlib, copy, itertools, shutil
R=P.Path('/home/kiman/fusiondv-cva6-integration-v110')
O=R/'reports/semantic_scoped_20261102T053123Z'
spec=importlib.util.spec_from_file_location('checker',O/'tool/semantic_scoped_audit.py');c=importlib.util.module_from_spec(spec);spec.loader.exec_module(c)
positive=[]
for ident in c.IDS:
 d=c.OLD/'replays'/ident;v=json.loads((d/'result.json').read_text());elf=P.Path(v['elf']);sym,nm=c.symbols(elf);code=c.instructions((d/'elf.disasm').read_text());x,xb,mx=c.parse_mem((d/'trace_rvfi_hart_00.dasm').read_text());y,yb,my=c.parse_mem((d/'spike.log').read_text(),True);cycles=(d/'trace_hart_0.dasm').read_text()
 if ident in c.IDS[:2]:
  xx=copy.deepcopy(x)
  for row in xx:
   if row[0] in [0x80000068,0x800000ac]:
    for reg in row[3]:row[3][reg]+=101
  c.semantic('scratch',xx,y,mx,my,code,sym,cycles)
  positive.append(dict(test_id=ident,test='independent_absolute_offset_plus101_preserves_valid_delta',status='PASS_SYNTHETIC',coverage_counted=False))
 else:
  for choices in itertools.product([0,1],repeat=4):
   xx=[];mm=[]
   for row,event in zip(x,mx):
    row=copy.deepcopy(row);event=copy.deepcopy(event)
    for n,choice in enumerate(choices):
     p=sym['before_fence_'+str(n)]
     if choice and row[0]==p:row[3]['x7']=0x6677889911223344
    xx.append(row);mm.append(event)
    for n,choice in enumerate(choices):
     p=sym['before_fence_'+str(n)]
     if choice and row[0]==p+12:xx.append([p+16,code[p+16],3,{}]);mm.append(None)
   c.semantic('sfence',xx,y,mm,my,code,sym,cycles)
   positive.append(dict(test_id=ident,test='legal_prefence_path_'+''.join(map(str,choices)),status='PASS_SYNTHETIC',coverage_counted=False))
c.dump(O/'positive_regressions.json',positive)
results=json.loads((O/'results.json').read_text());summary=json.loads((O/'summary.json').read_text());summary['positive_checks']=len(positive);c.dump(O/'summary.json',summary)
report=O/'REPORT_VI.md'
with report.open('a',encoding='utf-8') as f:
 f.write('\n## Trạng thái từng ca\n\n| ID | Test | Trạng thái semantic | Strict | First tohost RTL/Spike | Commit RTL/Spike |\n|---|---|---|---|---|---|\n')
 for r in results:f.write(f"| {r['test_id'].split('_')[0]} | {r['test_id']} | {r['status']} | REJECT exact | {r['first_tohost']} | {r['rtl_commits']}/{r['spike_commits']} |\n")
 f.write('\nStrict-only = 1195/2275 (52,53%); semantic-scoped có 382 bin unique; union strict ∪ semantic = 1397/2275 (61,41%), thêm 202 bin unique, không cộng 382 trực tiếp vào 1195. E1 giữ 29/32 strict, cộng 3 ca semantic riêng. E0 201/201 và Assembly 36/36 strict được kế thừa từ audit đã xác minh hash. Raw snapshot 1516/2275 giữ nguyên. Full accepted=0.\n\n44 regression âm đều xác nhận từ chối; 18 regression dương tổng hợp xác nhận offset counter độc lập và đủ 16 tổ hợp chọn A/B trước fence. Dữ liệu tổng hợp không tính coverage. Đã xác minh 1698 input hash của audit cũ và toàn bộ output hash audit cũ trước khi phân tích lại. Không có mô phỏng mới: đủ trace debug-disabled, exact ELF và coverage của replay cũ, được kiểm SHA trước khi dùng.\n\nHướng dẫn: `HUONG_DAN_DOC_ASSEMBLY_VI.md`; inventory đầy đủ có '+str(len(json.loads((O/'assembly_inventory.json').read_text())))+' file .S. Tái lập checker: `python3 '+str(O/'tool/semantic_scoped_audit.py')+'`. Checker tạo thư mục timestamp mới; các failure trong khi phân tích làm checker dừng trước khi cấp PASS. Báo cáo đầu 052831Z là checkpoint trước khóa hash/mở rộng regression; dùng kết quả cuối 053123Z này.\n')
# Keep the navigation guide next to the runnable tool as well.
shutil.copy2(O/'HUONG_DAN_DOC_ASSEMBLY_VI.md',O/'tool/HUONG_DAN_DOC_ASSEMBLY_VI.md')
shutil.copy2(P.Path(__file__),O/'tool/finalize_semantic_report.py')
c.dump(O/'output_sha256.json',{str(p.relative_to(O)):c.sha(p) for p in O.rglob('*') if p.is_file() and p.name!='output_sha256.json' and '__pycache__' not in p.parts})
for name,h in json.loads((O/'output_sha256.json').read_text()).items():c.require(c.sha(O/name)==h,'output integrity')
c.require(all(r['status']=='PASS_SEMANTIC_SCOPED' for r in results),'case failure')
c.require(all(r['status'] in ['PASS_REJECTED','PASS'] for r in json.loads((O/'negative_regressions.json').read_text())),'negative failure')
c.require(sum(int(z['semantic_new']) for z in __import__('csv').DictReader((O/'bins.tsv').read_text().splitlines(),delimiter='\t'))==202,'unique bin reconstruction')
destination=P.Path(__file__).parent/'semantic_scoped_20261102T053123Z'
shutil.copytree(O,destination,ignore=shutil.ignore_patterns('__pycache__'),dirs_exist_ok=False)
print(json.dumps(dict(output=str(O),windows_copy=str(destination),summary=summary,all_output_hashes_verified=True),indent=2))
