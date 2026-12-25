from pathlib import Path
import shutil,json,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110');p=R/'tools/test_cva6_sequence_v116.py';b=R/'backups/candidate_state_20261025T131949Z';shutil.copy2(p,b/p.name);m=json.loads((b/'manifest.json').read_text());m[str(p.relative_to(R))]=hashlib.sha256(p.read_bytes()).hexdigest();(b/'manifest.json').write_text(json.dumps(m,indent=2))
s=p.read_text().replace("llm_model=compact.MODEL)","llm_model=compact.MODEL,requested_goal='SEQUENCE')").replace("feedback_sha256=compact.digest(o.latest_feedback(o.p.DEFAULT_CVA6,report)))", "feedback_sha256=compact.digest(o.latest_feedback(o.p.DEFAULT_CVA6,report)),requested_goal='SEQUENCE')");p.write_text(s)
