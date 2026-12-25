#!/usr/bin/env bash
# Run regression, then deterministic and Claude arms from the audited R7 checkpoint on the R7 DUT.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd "$root"
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
out=${1:-$root/runs/fresh-r7-$(date +%Y%m%d-%H%M%S)}
mkdir -p "$out"
(cd fusiondv-cva6-integration-v110/tools && python3 -m unittest discover -p 'test_*.py') 2>&1 | tee "$out/regression.log" | tail -3
flags=(--post-r7 --wt-evidence "$root/wt_evidence.json" --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240
       --seconds 900 --max-cycles 30000 --agent-retries 1 --agent-fallback stop)
bash run.sh campaign "${flags[@]}" --provider deterministic --out "$out/deterministic" || true
bash run.sh campaign "${flags[@]}" --out "$out/claude" || true
python3 -B r7/tools/arm_summary.py "$out/deterministic" "$out/claude"
