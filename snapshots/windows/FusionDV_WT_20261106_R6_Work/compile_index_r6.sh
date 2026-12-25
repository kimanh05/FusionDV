#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
r5="$here/../FusionDV_WT_20261106_R5_Work"
archive="$r5/FusionDV_Mentor_20261106_Agent_BMC_WT_R5.zip"
tool="$here/fusiondv-cva6-integration-v110/tools/cva6_wt_evidence.py"
history=(--history-root "$here/..")
if [[ -d /tmp/fusiondv-r5-work-uka5m6/evidence ]]; then
    history+=(--history-root /tmp/fusiondv-r5-work-uka5m6)
fi
scratch=$(mktemp -d /tmp/fusiondv-r6-index-XXXXXX)
for output in first.json second.json; do
    python3 "$tool" --inputs "$here/inputs" --archive "$archive" \
        --inventory "$r5/evidence/r5/hole_inventory.json" "${history[@]}" --output "$scratch/$output"
done
cmp "$scratch/first.json" "$scratch/second.json"
cmp "$scratch/first.json" "$here/wt_evidence.json"
(cd "$here"; sha256sum -c wt_evidence.json.sha256)

