#!/usr/bin/env bash
# Write SHA256SUMS for the R7 work tree. Rebuildable sources (r7/build/src-*) and the SDK venv are left out;
# r7/build/build_dut.sh and r7/build/patches rebuild the DUT from the pinned host tree.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cd "$root"
find . -type f -not -path './.venv/*' -not -path './r7/build/src-*' -not -path '*/__pycache__/*' \
  -not -name SHA256SUMS -not -name '*.pyc' -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS
wc -l < SHA256SUMS
