set -euo pipefail
cd /tmp/fusiondv-r2-dqbiil/release
cp -a runs/wall-r2 runs/wall-interrupted-r2
mv runs/wall-interrupted-r2/round1wt_1/feedback.json runs/wall-interrupted-r2/feedback-before-interruption.json
bash run.sh campaign --provider deterministic --rounds 4 --plateau 0 --seconds 1 --timeout 90 --out runs/wall-interrupted-r2 --resume
python3 - <<'PY'
import json
from pathlib import Path
root=Path('runs/wall-interrupted-r2')
archived=list(root.glob('interrupted-round1wt_1-*'))
s=json.loads((root/'summary.json').read_text())
assert len(archived)==1 and s['stop']=='WALL_BUDGET' and len(s['rounds'])==1
assert s['rounds'][0]['gate']=='PASS_SCOPED'
print('Incomplete round archived and replayed:',archived[0].name)
print('Replacement replay',s['rounds'][0]['commits'],s['rounds'][0]['gate'])
PY
