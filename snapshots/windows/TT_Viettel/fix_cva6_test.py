from pathlib import Path
import shutil,hashlib,json
R=Path('/home/kiman/fusiondv-cva6-integration-v110');p=R/'tools/test_cva6_orchestrator_regression.py';b=R/'backups/candidate_state_20261025T131949Z';shutil.copy2(p,b/p.name)
m=json.loads((b/'manifest.json').read_text());m[str(p.relative_to(R))]=hashlib.sha256(p.read_bytes()).hexdigest();(b/'manifest.json').write_text(json.dumps(m,indent=2))
s=p.read_text().replace('def choose(reportpath,context,feedback,out,stem,*args):','def choose(reportpath,context,feedback,out,stem,*args,pending=None,requested_goal="AUTO"):');p.write_text(s)
