set -eu
d=/tmp/fusiondv-r2-dqbiil/release
cd "$d"
python3 - <<'PY'
import json
from pathlib import Path
for name in ('runs/auto-baseline','runs/auto-r2','evidence/agent-release-data'):
 p=Path(name)
 if not (p/'summary.json').exists(): continue
 s=json.loads((p/'summary.json').read_text())
 print(name,s['baseline'],s.get('final'),s['stop'])
 for r in s['rounds']:
  f=p/f"round1wt_{r['round']}"/"decision_0_metrics.json"
  m=json.loads(f.read_text()) if f.exists() else {}
  print(r['round'], r.get('action'), r.get('selected_by'), r.get('gate'), r.get('commits'), r.get('seconds'), len(r.get('observed_delta',[])),len(r.get('validated_delta',[])), m.get('usage'), m.get('seconds'),r.get('error'))
PY
grep -inE '\b(trap|exception|interrupt)\b' evidence/agent-release-data/round1wt_1/{spike.log,trace_rvfi_hart_00.dasm} | head -12
find evidence/agent-release-data/round1wt_1 -iname '*trace*' -o -iname '*spike*'
