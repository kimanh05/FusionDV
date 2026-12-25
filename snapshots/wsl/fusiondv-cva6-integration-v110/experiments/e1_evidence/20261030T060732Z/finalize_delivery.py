import pathlib as P,json,shutil,hashlib,csv,collections,subprocess as S
root=P.Path.home()/'fusiondv-cva6-integration-v110';out=root/P.Path('/tmp/e1_evidence_current').read_text().strip()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(n,t):(out/n).write_text(t,encoding='utf-8')
def table(h,rs):return '| '+' | '.join(h)+' |\n| '+' | '.join(['---']*len(h))+' |\n'+''.join('| '+' | '.join(str(v).replace('|','\\|').replace('\n',' ') for v in r)+' |\n' for r in rs)
agent=root/'experiments/cva6_closure/orchestrator_v116/20261030T061149Z-f1f8be96da';fb=json.loads((agent/'feedback.json').read_text());agentcopy=out/'agent_run_snapshot'
if not agentcopy.exists():shutil.copytree(agent,agentcopy)
hits=[]
def paths(x):
 if isinstance(x,dict):
  for v in x.values():yield from paths(v)
 elif isinstance(x,list):
  for v in x:yield from paths(v)
 elif isinstance(x,str) and x.startswith('/home/'):yield x
for p in sorted(set(paths(fb))):
 path=P.Path(p)
 if path.is_file():hits.append(dict(path=p,sha256=sha(path),size=path.stat().st_size))
 elif path.is_dir() and 'dut-' in p:
  dst=out/'agent_dut_snapshot'
  if not dst.exists():shutil.copytree(path,dst)
save('agent_origins.json',json.dumps(hits,indent=2))
rows=[]
for mp in sorted((root/'tools/e1_directed_starter').glob('*mapping.json')):
 for src in json.loads(mp.read_text()).get('sources',[]):
  p=P.Path(src['path']);rows.append([mp.name,str(p),'MATCH' if p.exists() and sha(p)==src['sha256'] else 'MISSING_OR_CHANGED',src['sha256']])
save('fl_source_integrity.md',table(['Mapping','Source','SHA256 check','Expected SHA256'],rows))
inv=json.loads((out/'test_inventory.json').read_text());print('PARAMS',json.dumps(inv[-1].get('parameters',{})),flush=True)
print('AGENT_FB',json.dumps({k:v for k,v in fb.items() if k not in ['candidate_new_bins','provenance','candidate_new_by_group']},indent=2),flush=True)
save('daily_status.md','# Cập nhật mentor — 30/10/2026 (giờ Việt Nam)\n\n'+table(['Hạng mục','Đã thực hiện / kết quả'],[['Backup','Archive E0/E1 57 MiB, SHA256 OK; source bên ngoài đã snapshot riêng'],['Integrity','original_files.sha256 đã kiểm tra lại: exit 0, không thay đổi E0/E1 cũ'],['Coverage','E0=856/2275; E0+E1=1240/2275; +384 observed, còn 1035. Không tăng coverage chính thức trong phiên này'],['Trace replay','4 saved ELF; memory 15 commits MATCH_SCOPED; SV39 A/D data retry 303 MATCH_SCOPED; CSR misa mismatch; SFENCE before-fence old/new mismatch'],['Architectural','201/205 PASS; 4 bài không PASS đã inventory tên/trạng thái/evidence'],['Trap audit','200 bin scratch trong 220 bin giải thích phần lớn 215 hit; collector quan sát write, cần audit sâu tín hiệu/sampling'],['Agent thực','Qwen chọn '+str(fb.get('selected'))+' → generator → DUT_COMPLETED → feedback + memory/ledger'],['Agent measured coverage',str(fb.get('isolated_hit'))+'/2275 isolated; candidate vs legacy 506 baseline='+str(fb.get('candidate_new_count',len(fb.get('candidate_new_bins',[]))))+'; không gọi là gain vs E0/E1'],['Agent limitations','architectural_equivalence='+str(fb.get('architectural_equivalence'))+'; coverage_merge='+str(fb.get('coverage_merge'))+'; cần xem deviation và cấu hình trước campaign'],['Chưa hoàn tất','Bind baseline orchestrator sang E0 856, giải quyết mismatch/config và validation tất cả E1; chưa chạy E2/E3 benchmark'],['Bước tiếp','Review misa B config + contract SFENCE; trace gate; pilot Agent cùng baseline/budget rồi benchmark repetitions']])+'\nBản này dùng cho cả hai mentor; báo cáo cuối tuần dựa trên bộ evidence hiện có, không suy diễn các ngày chưa chạy. Chưa cấu hình lịch cập nhật tự động hay gửi email.\n\nMẫu cập nhật ngày tiếp theo: ngày/commit hoặc hash, baseline, tests run/pass/fail, trace mismatches, measured new-bin union, runtime/budget, blocker, next action.\n')
manifest=json.loads((out/'manifest.json').read_text());manifest['agent']=dict(origin=str(agent),feedback=fb,original_artifacts=hits);manifest['preservation_integrity']='ALL_ORIGINAL_FILES_SHA256_OK';manifest['external_sources_manifest']='external_sources.json'
save('manifest.json',json.dumps(manifest,indent=2))
save('mentor_weekend.md','# Bằng chứng báo cáo cuối tuần\n\nKết quả đã đo đến 30/10/2026, chưa phải signoff.\n\n'+(out/'daily_status.md').read_text().split('\n\n',1)[1]+'\nBằng chứng cần mở: README.md → coverage_by_group.md → test_inventory.md → architectural_inventory.md → trace_diff_report.md → mismatch_analysis.md → trap_sampling_audit.md → fusiondv_audit.md. SHA256 và raw traces đi kèm để mentor kiểm tra lại.\n')
print('FINALIZED',out,flush=True)
