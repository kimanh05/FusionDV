from pathlib import Path
r=Path('/home/kiman/fusiondv-cva6-integration-v110/tools')
f=r/'test_cva6_orchestrator_v116.py'
s=f.read_text().replace('def test_replan_twice_then_stop(self):','def test_rejected_live_plan_stops_without_retry(self):')
s=s.replace("patch.object(o.p,'windows_ollama_choose',return_value={})", "patch.object(o.compact,'retrieval',return_value={'rejected':[]}), patch.object(o.compact,'live_choose',return_value={})")
s=s.replace("'plan_rejection_1.json'","'plan_rejection_0.json'")
f.write_text(s)
