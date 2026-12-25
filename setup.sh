#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd "$root"
sha256sum -c --quiet SHA256SUMS
if ! command -v riscv64-unknown-elf-gcc >/dev/null || ! command -v riscv64-unknown-elf-readelf >/dev/null; then
  echo 'Install gcc-riscv64-unknown-elf and binutils-riscv64-unknown-elf first.' >&2
  exit 2
fi
python3 fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py --help
python3 - <<'PY'
import sys
sys.path.insert(0, 'fusiondv-cva6-integration-v110/tools')
import cva6_campaign_wt as w
_, scope, obs, val = w.checkpoint(False)
for binary, pin in w.REPLAY_SHA.items():
    if w.sha(binary) != pin:
        raise SystemExit(f'Runtime SHA mismatch: {binary}')
print(f'WT Stage F checkpoint: {len(obs)} observed, {len(val)} validated / {len(scope)} applicable')
import cva6_hole_analysis as analysis
print(f'WT R3 checkpoint: {len(analysis.baseline()[3])} validated')
print(f'WT R6 checkpoint (--post-r6): {len(analysis.baseline_r6()[3])} validated')
print(f'WT R7 audited checkpoint (--post-r7): {len(analysis.baseline_r7()[3])} proven')
for goal, action in w.ACTIONS.items():
    try:
        w.state.preflight(wt=True) if goal == 'STATE' else w.generators.preflight(action, wt_data=(goal == "DATA"))
        print(f'{goal} preflight available')
    except Exception as exc:
        print(f'{goal} preflight unavailable: {exc}')
PY
