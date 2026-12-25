import json,difflib,hashlib,shutil,sys
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');b=R/'backups/candidate_state_20261025T131949Z';o=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8';m=json.loads((b/'manifest.json').read_text());parts=[]
for name,digest in m.items():
 old=b/Path(name).name;assert hashlib.sha256(old.read_bytes()).hexdigest()==digest
 parts+=list(difflib.unified_diff(old.read_text().splitlines(True),(R/name).read_text().splitlines(True),fromfile='backup/'+name,tofile=name))
(o/'changes.patch').write_text(''.join(parts))
new=['tools/test_cva6_candidate_state.py'];(o/'changed_file_hashes.json').write_text(json.dumps({n:hashlib.sha256((R/n).read_bytes()).hexdigest() for n in list(m)+new},indent=2))
# Keep the audit-only scripts with their evidence; they never enter planner executable profiles.
for name in ['audit_cva6_collect.py','compare_cva6_trace.py','fp_cva6_analysis.py']:
 p=Path('/mnt/c/Users/kiman/OneDrive/Tài liệu/ChatGPT/TT Viettel')/name;shutil.copy2(p,o/name)
print('backup hashes verified; diff and current source hashes saved')
