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
print(f'WT checkpoint: {len(obs)} observed, {len(val)} validated / {len(scope)} applicable')
for goal, action in w.ACTIONS.items():
    try:
        w.state.preflight(wt=True) if goal == 'STATE' else w.generators.preflight(action)
        print(f'{goal} preflight available')
    except Exception as exc:
        print(f'{goal} preflight unavailable: {exc}')
PY
python3 - <<'PY2'
import sys
sys.path.insert(0, 'fusiondv-cva6-integration-v110/tools')
import cva6_state_proxy_v120 as state
for target in state.PROPERTIES:
    try:
        state.preflight(wt=True, target=target)
        print(f'STATE target available: {target}')
    except ValueError as exc:
        print(f'STATE target unavailable: {target}: {exc}')
PY2
