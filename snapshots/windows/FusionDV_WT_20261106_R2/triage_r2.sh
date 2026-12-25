set -euo pipefail
cd /tmp/fusiondv-r2-dqbiil/release
cp -a runs/wall-r2 runs/wall-tamper
printf '\nTampered RVFI fixture\n' >> runs/wall-tamper/round1wt_1/trace_rvfi_hart_00.dasm
rc=0
bash run.sh campaign --provider deterministic --rounds 4 --plateau 0 --seconds 1 --timeout 90   --out runs/wall-tamper --resume > runs/resume-tamper.log 2>&1 || rc=$?
test "$rc" -ne 0
grep 'Resume evidence mismatch' runs/resume-tamper.log
{
  grep -inE '\b(trap|exception|interrupt)\b' runs/data-r2/round1wt_1/{spike.log,trace_rvfi_hart_00.dasm} | head -15 || true
  grep -inE '\b(trap|exception|interrupt)\b' /tmp/fusiondv-agent-W8F6HI/evidence/agent-release-data/round1wt_1/{spike.log,trace_rvfi_hart_00.dasm} | head -15 || true
} | tee runs/gate-triage.log
python3 - <<'PY'
import json
from pathlib import Path
for p in sorted(Path('runs').glob('*/summary.json')):
 if p.parent.name == 'wall-tamper': continue
 s=json.loads(p.read_text())
 print(p.parent.name, len(s['rounds']),s['stop'],s.get('final'),s.get('seconds'))
 for r in s['rounds']:
  print(r['round'], r.get('action'),r.get('gate'),r.get('commits'), r.get('validated_delta'),r.get('error'))
PY
