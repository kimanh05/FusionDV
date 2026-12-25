from pathlib import Path
import csv,json,hashlib,collections,datetime
P=Path('/home/kiman/fusiondv-cva6-integration-v110'); O=P/'reports/mentor_coverage_20261102'
if O.exists(): O=O.with_name(O.name+'_'+datetime.datetime.now().strftime('%H%M%S'))
O.mkdir()
def rows(p):
 with (P/p).open() as f:return list(csv.DictReader(f,delimiter='\t'))
S='reports/strict_reaudit_20261101T101727Z'; M='reports/semantic_scoped_20261102T053123Z'
r=rows(S+'/final_bins.tsv'); s=rows(M+'/bins.tsv'); raw=rows('reports/branch_a_stage8_20261101/audit_merged_bins.tsv')
R={x['bin']:x for x in r}; U={x['bin']:x for x in s}
assert len(R)==len(U)==2275 and R.keys()==U.keys()
assert all(int(x['strict_after'])==int(U[b]['strict_only']) for b,x in R.items())
assert {x['bin'] for x in raw}==R.keys()
assert all(int(x['union_hit'])==int(R[x['bin']]['raw_snapshot']) for x in raw)
reg=json.loads((P/'reports/coverage_bin_register_20261101/bin_register.json').read_text())
B={x['bin']:x for x in reg['items']}; A={x['bin']:x for x in rows('reports/branch_a_stage8_20261101/remaining_bins_actions.tsv')}
assert set(B)=={b for b in R if R[b]['raw_snapshot']=='0'}
groups=collections.defaultdict(list)
for b in R:groups[b.split('.')[0]].append(b)
out=[]; detail=[]
for g,bs in sorted(groups.items()):
 n=len(bs); rh=sum(int(R[b]['raw_snapshot']) for b in bs); ph=sum(int(U[b]['combined_union']) for b in bs)
 missing=[b for b in bs if R[b]['raw_snapshot']=='0']; pm=[b for b in bs if U[b]['combined_union']=='0']
 reps=list(dict.fromkeys(missing[:2]+[b for b in pm if b not in missing][:1]))
 causes=[]
 for b in missing:
  x=B[b]; a=A.get(b,{})
  reason=x.get('reason_vi','')+' '+a.get('reason','')
  evidence=x.get('sampler_location','')
  if evidence and ':' in evidence:
   fp,ln=evidence.rsplit(':',1)
   if Path(fp).exists() and ln.isdigit():
    lines=Path(fp).read_text().splitlines(); excerpt=' | '.join(lines[max(0,int(ln)-2):int(ln)+2])
   else:excerpt='Không truy cập được vị trí source'
  else:excerpt=''
  ac=x.get('action_class','TARGETED_REVIEW')
  if ac=='MODEL_OR_NA': cat='coverage model/cross ignores hoặc config NA; xem rule'
  elif ac in ('REFERENCE_GAP','DEBUG_ENVIRONMENT','MONITOR_GAP','CUSTOM_ISA_ENVIRONMENT'):cat='environment/harness/monitor/reference'
  elif ac in ('MAP_APPLICABILITY','PMP_CONFIG_REVIEW','DUT_OR_ISA_CONFIG'):cat='unsupported/config/NA cần xác minh; chưa kết luận'
  else:cat='ứng viên chưa test đủ; feasibility chưa chứng minh'
  detail.append(dict(group=g,bin=b,raw_hit=0,pass_gated_hit=U[b]['combined_union'],category=cat,action_class=ac,rule=a.get('rule',''),reason=reason,known_issue=x.get('known_issue_or_candidate',''),evidence=evidence,source_excerpt=excerpt,next_action=x.get('next_action_vi','')))
  text=ac+': '+reason+' ['+evidence+']'
  if not any(c.startswith(ac+':') for c in causes):causes.append(text)
 out.append(dict(group=g,total=n,raw_hit=rh,raw_unhit=n-rh,strict_hit=sum(int(R[b]['strict_after']) for b in bs),pass_gated_hit=ph,pass_gated_unhit=n-ph,representative_unhit='; '.join(reps) or 'Không có',plausible_causes='; '.join(causes) or ('Raw đủ; thiếu bằng chứng gate cho một số bin: xem bin_membership.tsv' if ph<n else 'Không còn bin unhit ở hai tập này')))
def tsv(name,data):
 with (O/name).open('w') as f:
  w=csv.DictWriter(f,fieldnames=list(data[0]),delimiter='\t');w.writeheader();w.writerows(data)
tsv('covergroups.tsv',out);tsv('raw_unhit_triage.tsv',detail)
tsv('bin_membership.tsv',[dict(bin=b,raw_snapshot=R[b]['raw_snapshot'],strict=R[b]['strict_after'],semantic=U[b]['semantic_scoped'],pass_gated=U[b]['combined_union']) for b in sorted(R)])
assert [sum(x[k] for x in out) for k in ('total','raw_hit','raw_unhit','strict_hit','pass_gated_hit','pass_gated_unhit')]==[2275,1516,759,1195,1397,878]
outside=[b for b in R if U[b]['combined_union']=='1' and R[b]['raw_snapshot']=='0']
gap=[b for b in R if U[b]['combined_union']=='0' and R[b]['raw_snapshot']=='1']
issues=json.loads((P/'reports/mentor_issues/register.json').read_text())['items']
expected={ 'KNOWN_COV-042':'MRET về privilege thấp hơn M phải clear MPRV; cần kiểm revision ISA/RVH.', 'KNOWN_COV-017_071':'LR là load: misaligned/access/page fault tương ứng cause 4/5/13.', 'KNOWN_COV-060':'LR kiểm quyền đọc; SC/AMO kiểm quyền tương ứng store/AMO.', 'KNOWN_COV-074':'xtval phụ thuộc loại trap và implementation; illegal instruction có thể chứa instruction bits hoặc 0. Cần xác định trap cụ thể trước khi gọi sai ISA.', 'KNOWN_COV-082':'Debug entry không phải machine trap; kiểm mepc/mcause không bị cập nhật bởi chính debug entry.', 'KNOWN_COV-083':'dcsr.prv là WARL; giá trị 2 reserved trên M/S/U, cần đọc lại giá trị hợp lệ.', 'KNOWN_COV-084':'Quyền truy cập debug region phụ thuộc Debug Spec/platform map/PMP; chưa đủ để kết luận bằng base ISA.', 'KNOWN_COV-044':'ISA cho phép vectored BASE có ràng buộc alignment chặt hơn; không bắt buộc mọi implementation căn 256B. Cần contract dự án.', 'KNOWN_COV-065':'Sv39 noncanonical VA phải gây page fault cho loại access tương ứng; kiểm đường load/store và privilege/satp.' }
ir=[]
for x in issues:
 ev=x.get('evidence',[]); files=[]
 for e in ev:
  d=Path(e['run']); fs=list(d.glob('*comparison*.json'))+list(d.glob('*result*.json'))
  files.extend(str(p) for p in fs)
  assert d.exists(),d
 if x['id'].startswith('KNOWN_'):status='Mentor-reported; chưa có reproducer trong register; chưa xác nhận mismatch ở lượt này';action='Giữ OPEN; tạo directed reproducer, lưu cause/tval/CSR trước-sau và pin config/spec; chưa waiver.'
 elif x['id'].startswith('CAND_'):status='Có mismatch/run failure lưu trên đĩa; nghi vấn RTL/config, chưa xác nhận root cause';action='Giữ REVIEW_REQUIRED; cô lập reproducer, kiểm config/reference và waveform trước khi chốt RTL bug.'
 elif x['id'].startswith('MONITOR'):status='Coverage/monitor issue; functional trace có thể PASS';action='Review sampler; giữ native MISS, không tự cộng HIT.'
 else:status='Reference/config/capability gap; chưa kết luận lỗi RTL';action='Pin reference có capability tương ứng hoặc oracle riêng được review; không ép expected.'
 ir.append(dict(issue_id=x['id'],feature=x['title'],observed=x['observed'],expected=expected.get(x['id'],x['expected']),evidence_status=status,evidence_files='; '.join(files) or ('; '.join(e['run'] for e in ev) if ev else 'Không có run evidence trong register'),source='; '.join(x.get('source_locations',[])),recommendation=action,note=x.get('note','')))
tsv('known_issues.tsv',ir)
def table(data,keys):
 def clean(v):return str(v).replace('|','/').replace('\n',' ')
 return '| '+' | '.join(keys)+' |\n|'+ '|'.join(['---']*len(keys))+'|\n'+'\n'.join('| '+' | '.join(clean(x[k]) for k in keys)+' |' for x in data)
tab=table(out,['group','total','raw_hit','raw_unhit','pass_gated_hit','pass_gated_unhit'])
head='''# BÁO CÁO MENTOR — Coverage CVA6, 02/11/2026

Raw snapshot: **1516/2275 = 66,64%**, unhit **759**. Strict: **1195/2275 = 52,53%**. Strict ∪ semantic-scoped: **1397/2275 = 61,41%**, unhit **878**. Semantic có 382 bin, chỉ thêm 202 bin unique vào strict. Full architectural accepted = **0**; chưa full signoff. Pass-gated trong báo cáo nghĩa là tập union theo gate/phạm vi hiện có, không phải toàn bộ ISA/memory/CSR/trap đã được kiểm chứng.

Nguồn chính: strict_reaudit_20261101T101727Z/final_bins.tsv, final_runs.tsv, REPORT_VI.md, final_summary.json; semantic_scoped_20261102T053123Z/bins.tsv, summary.json, manifest.json, REPORT_VI.md. Đã join bằng tên bin đầy đủ, kiểm universe trùng nhau và không trùng tên; đối chiếu mọi bit raw với branch_a_stage8_20261101/audit_merged_bins.tsv. Không suy raw từ tỷ lệ tổng.

## Từng covergroup

'''
text=head+tab+'\n\nTỔNG: 2275 | raw hit 1516 | raw unhit 759 | pass-gated hit 1397 | pass-gated unhit 878.\n'
text+=f'\nCó {len(groups)} covergroup; {sum(x["raw_unhit"]>0 for x in out)} nhóm raw chưa đủ. Union có {len(outside)} bin ngoài raw snapshot và raw có {len(gap)} bin chưa đạt gate; không lấy 1516−1397 làm số bin raw bị loại. Tên bin đầy đủ: bin_membership.tsv.\n'
text+='\n## Bin chưa hit và nguyên nhân có thể\n\nUnhit không đồng nghĩa RTL bug. raw_unhit_triage.tsv giữ từng bin, rule, source excerpt, issue liên quan và hành động. Phân loại kế thừa có kiểm tra nguồn, không phải chứng minh reachability. TARGETED_REVIEW chỉ là ứng viên test thêm, chưa được khẳng định feasible; known issue mapping không tự chứng minh bug gây MISS. Không giảm denominator cho NA/ignore.\n'
for x in out:
 text+='\n### '+x['group']+'\n\n- Ví dụ unhit (raw hoặc pass-gated): `'+x['representative_unhit']+'`\n- Nguyên nhân/giới hạn bằng chứng: '+x['plausible_causes']+'\n'
text+='\n## Known issues và việc cần làm\n\nKhông chạy mô phỏng mới trong lượt này. Mismatch có log lưu là bằng chứng lịch sử, không phải đã reproduce lại hôm nay. Chín mục KNOWN_* có nguồn mentor-reported trong experiments/cva6_closure/known_issues_v1.json, mapped_bin_ids rỗng và chưa waiver. FCVT NV giữ quarantine, không cộng coverage từ run FAIL.\n\n'+table(ir,['issue_id','feature','observed','expected','evidence_status','evidence_files','recommendation'])
text+='\n\n## Đối chiếu tài liệu và giới hạn\n\n- reports/remaining_bins_audit_20261101 dùng 1514/2275, unhit 761 (cg_csr 44); snapshot stage8 đang báo dùng 1516/2275, unhit 759 (cg_csr 42). Không dùng tổng triage cũ cho bảng mới.\n- Đã đọc feature_list.tsv, testplan.tsv và collector README: testplan ghi cv64a6_sc_imafdc_sv39_wb, two-way issue, trong khi collector source superscalar_cov.sv ghi ISSUE_WIDTH=1 và issue_2 NA. README collector cũng nêu PMP16 tùy chọn, config gốc 8 PMP. Đây là khác biệt contract/config phải chốt với build thực, không gọi core bug hoặc tự loại bin.\n- Collector README nói 38 covergroup ở source; bảng này chỉ đếm universe 2275 được các audit pin. E1_covergroups.csv 26/10 là summary lịch sử riêng, không phải union raw stage8.\n- Gate strict so ordered PC/opcode/privilege/GPR/FPR cùng selfcheck/monitors/provenance; semantic chỉ allowlist 3 ca counter/SFENCE. Chưa có full oracle CSR side effects/memory/PTE/trap toàn hệ.\n- 31 Assembly mismatch debug được audit quy về external halt của harness, replay debug_disable PASS; không dùng để tuyên bố debug subsystem đúng. mcycle khác nhau và old/new mapping trước SFENCE không tự là RTL bug.\n- TSV group có đầy đủ nguyên nhân; bin_membership.tsv liệt kê cả 2275 tên và hai trạng thái để tra mọi bin chưa hit.\n'
(O/'REPORT_VI.md').write_text(text)
brief='Anh ơi, em đã đối chiếu đủ '+str(len(groups))+' covergroup, tổng 2275 bin. Collector ghi nhận 1516 bin (66,64%), còn 759 chưa hit. Trong đó 1397 bin (61,41%) có bằng chứng đạt gate strict hoặc semantic-scoped; strict riêng là 1195 (52,53%). Đây chưa phải full signoff.\n\n'
for g in ['cg_perf','cg_memory_map','cg_compressed','cg_csr','cg_debug','cg_fence_t']:
 x=next(x for x in out if x['group']==g);brief+=f'- {g}: raw {x["raw_hit"]}/{x["total"]}, còn {x["raw_unhit"]}; đạt gate {x["pass_gated_hit"]}/{x["total"]}, còn {x["pass_gated_unhit"]}.\n'
brief+='\nCác bin chưa hit gồm cả ignore/NA, khác cấu hình, thiếu stimulus hoặc hạn chế môi trường/monitor; em chưa quy thành bug RTL. FCVT.W.D(-2^31) có mismatch fflags lưu lại (RTL NV=1, Spike NV=0), đang quarantine và chờ root-cause review. COV-042, COV-017/071, COV-060 và các issue Debug vẫn ghi mentor-reported, chưa có reproducer trong register. Em gửi kèm bảng từng nhóm, danh sách từng bin chưa hit và trạng thái/hành động cho mỗi issue.'
(O/'MENTOR_MESSAGE_VI.md').write_text(brief)
sources=[P/(S+'/final_bins.tsv'),P/(S+'/final_runs.tsv'),P/(S+'/REPORT_VI.md'),P/(S+'/final_summary.json'),P/(M+'/bins.tsv'),P/(M+'/summary.json'),P/'reports/coverage_bin_register_20261101/bin_register.json',P/'reports/mentor_issues/register.json']
(O/'source_sha256.json').write_text(json.dumps({str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources},indent=2))
print(str(O));print(tab);print('outside_raw',outside);print('raw_without_gate',len(gap));print(brief)
