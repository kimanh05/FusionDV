#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
exec python3 "$root/fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py" "$@"
