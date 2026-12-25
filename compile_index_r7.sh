#!/usr/bin/env bash
# Rebuild the evidence index from what the release ships, twice, and report what cannot be rebuilt.
# The original R6 index also read the R5 ZIP and a work folder that are no longer available.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
archive=${1:?usage: compile_index_r7.sh <FusionDV_Mentor_..._R6.zip> [output-dir]}
out=${2:-$root/r7/index}
mkdir -p "$out"
for n in 1 2; do
  rm -f "$out/index_$n.json"
  python3 -B "$root/fusiondv-cva6-integration-v110/tools/cva6_wt_evidence.py" --inputs "$root/evidence/r6/inputs" \
    --inventory "$root/evidence/r5/hole_inventory.json" --archive "$archive" --output "$out/index_$n.json"
done
cmp "$out/index_1.json" "$out/index_2.json"
python3 -B "$root/r7/tools/index_diff.py" "$root/wt_evidence.json" "$out/index_1.json"
