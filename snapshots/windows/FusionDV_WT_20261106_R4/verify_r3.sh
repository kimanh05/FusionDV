#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
bash setup.sh
for mode in smoke campaign benchmark; do
  bash run.sh "$mode" --help >/dev/null
  echo "CLI help passed: $mode"
done
export PYTHONPATH="$PWD/fusiondv-cva6-integration-v110/tools"
export FUSIONDV_PMP_EVIDENCE="$PWD/evidence/r2"
export FUSIONDV_FP_CAST_EVIDENCE="$PWD/evidence/r3/fp-cast-final/round1wt_1"
python3 -m unittest test_cva6_wt_r2 test_cva6_wt_r3 test_cva6_campaign_wt test_cva6_agent \
  test_cva6_candidate_state test_cva6_state_v120 test_cva6_orchestrator_regression test_cva6_differential_gate
python3 - <<'PY'
import json
from pathlib import Path
import cva6_campaign_wt as w
from cva6_audit_wt_r3 import r2_checkpoint
_, scope, obs, val, credits = r2_checkpoint(Path('evidence/r2/auto-r2'))
assert (len(scope), len(obs), len(val)) == (2020, 1664, 1619)
assert set(credits) == set(json.loads(Path('evidence/r3_seed/r2_validated_delta.json').read_text()))
assert w.sha(Path('evidence/E0_frozen.dat')) == '0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836'
assert w.sha(Path('evidence/blind_c70_inputs.zip')) == w.C70_SHA
assert w.sha(Path('evidence/C70_traditional_20261105.zip')) == '424154eaf2ba02e9466ee815d4e4a8f76ef90d72d49d4f21ff059d27f821bafc'
for target in w.state.PROPERTIES:
    w.state.preflight(wt=True, target=target)
    print('STATE preflight', target)
w.generators.preflight(w.DATA, wt_data=True)
print('Post-R2 checkpoint and separate WT DATA profile verified.')
PY

tmp=$(mktemp -d /tmp/fusiondv-r3-audit-check-XXXXXX)
python3 fusiondv-cva6-integration-v110/tools/cva6_audit_wt_r3.py \
  evidence/r2/auto-r2 evidence/r3_audit_reports evidence/E0_frozen.dat "$tmp/audit" \
  --prior-audit evidence/r3_audit_inputs/audit_280_final.tsv >"$tmp/audit.log"
for report in missing_validated.tsv data_family_provenance.tsv directed_exact_credit.tsv summary.json; do
  cmp "$tmp/audit/$report" "evidence/r3/audit-final/$report"
done
echo 'Portable source audit reproduced all 401 exact WT rows.'
