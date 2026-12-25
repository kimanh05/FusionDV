#!/usr/bin/env bash
# Build a release candidate ZIP outside the work tree. This publishes nothing and changes no release.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
target=${1:?usage: package_r7.sh <output.zip>}
test ! -e "$target"
cd "$root"
python3 -B check_r7_offline.py >/dev/null
find . -type f -not -path './.venv/*' -not -path './r7/build/src-*' -not -path './r7/corpus/*' \
  -not -path './r7/audit/*' -not -path '*/__pycache__/*' -not -name SHA256SUMS -print0 |
  sort -z | xargs -0 sha256sum > SHA256SUMS
zip -q -r -y "$target" . -x './.venv/*' './r7/build/src-*' './r7/corpus/*' './r7/audit/*' '*/__pycache__/*'
sha256sum "$target"
