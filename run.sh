#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
py=python3
if [ -x "$root/.venv/bin/python" ]; then py="$root/.venv/bin/python"; fi
exec "$py" "$root/fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py" "$@"
