set -eu
cd /tmp/fusiondv-r2-dqbiil/release
python3 - <<'PY'
import json
from collections import Counter
from pathlib import Path
for i in [1,7,10]:
 p=Path(f'runs/auto-r2/round1wt_{i}')
 a=json.loads((p/'backend_status.json').read_text())
 b=json.loads((p/'selector_context.json').read_text())
 print(i,a['actions'],[(k['id'],k['missing_bin_count'],k['stalled']) for k in b['candidates']],(p/'escalation.json').read_text())
 if i==1:
  print(Counter(k.split('.')[0] for k in a['bmc_unsupported_remaining']))
  print(*(k for k in a['bmc_unsupported_remaining'] if k.startswith(('cg_rv64i_alu','cg_m','cg_rv64i_int'))),sep='\n')
PY
cat runs/auto-r2/{campaign,resume}.exit
