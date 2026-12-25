exec(open('/dev/stdin').read()) if False else None
from pathlib import Path
import csv,json,hashlib,collections
P=Path('/home/kiman/fusiondv-cva6-integration-v110');O=P/'reports/mentor_coverage_20261102'
def read(p):return list(csv.DictReader(p.open(),delimiter='\t'))
bins=read(O/'bin_membership.tsv');issues=json.loads((P/'reports/mentor_issues/register.json').read_text())['items'];checks=[]
for x in issues:
 for e in x.get('evidence',[]):
  f=Path(e['run'])/'comparison.json'
  checks.append(dict(issue=x['id'],file=str(f),exists=f.exists(),hash_matches=hashlib.sha256(f.read_bytes()).hexdigest()==e['comparison_sha256'] if f.exists() else False))
assert all(c['exists'] and c['hash_matches'] for c in checks)
(O/'issue_evidence_verification.json').write_text(json.dumps(checks,indent=2))
with (O/'pass_gated_unhit.tsv').open('w') as f:
 w=csv.DictWriter(f,fieldnames=['bin','raw_snapshot','strict','semantic','pass_gated','status'],delimiter='\t');w.writeheader()
 for b in bins:
  if b['pass_gated']=='0':w.writerow(dict(b,status='Raw đã thấy nhưng chưa có bằng chứng gate cho bin này; không suy RTL bug' if b['raw_snapshot']=='1' else 'Raw chưa thấy; xem raw_unhit_triage.tsv'))
tri=read(O/'raw_unhit_triage.tsv'); counts=collections.Counter(x['action_class'] for x in tri)
with (O/'REPORT_VI.md').open('a') as f:
 f.write('\n\n## Kiểm tra bổ sung\n\nĐã kiểm SHA256 toàn bộ '+str(len(checks))+' comparison.json theo issue register: đều khớp; chỉ xác thực bằng chứng đã lưu, không tái chạy mô phỏng. Chi tiết issue_evidence_verification.json.\n\n')
 f.write('Phân loại 759 raw MISS theo action_class của register (không phải số bug): '+str(dict(counts))+'. Còn 120 bin raw HIT nhưng chưa đạt gate; pass_gated_unhit.tsv liệt kê đủ 878 bin chưa đạt gate.\n\n')
 f.write('MONITOR_FENCEI_VISIBILITY là bằng chứng lịch sử của run cũ; replay mới đã hit cg_fence.cp_fencei_visibility.new_instruction_observed_after_fence. Không ghi issue này như mọi run hiện tại đều MISS. Cần so điều kiện giữa hai run để xác định phần monitor còn phải sửa.\n')
msg=(O/'MENTOR_MESSAGE_VI.md').read_text().replace('Trong đó 1397 bin','Tập strict ∪ semantic-scoped có 1397 bin')
(O/'MENTOR_MESSAGE_VI.md').write_text(msg)
print('Verified',len(checks),'issue evidence hashes; pass-gated unhit',sum(b['pass_gated']=='0' for b in bins));print(counts)
