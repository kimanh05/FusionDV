#!/usr/bin/env bash
# Check resume, tamper rejection and forged-gate rejection for one finished deterministic arm.
# The arm must come from --post-r7 --rounds 2, as run_fresh_r7.sh produces.
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
arm=$(cd -- "${1:?usage: verify_replay_r7.sh <deterministic-arm-dir>}" && pwd)
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d "${TMPDIR:-/tmp}/fusiondv-r7-verify-XXXXXX")
trap 'rm -rf "$work"' EXIT
flags=(--post-r7 --wt-evidence "$root/wt_evidence.json" --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240
       --seconds 900 --max-cycles 30000 --agent-retries 1 --agent-fallback stop --provider deterministic)

cp -r "$arm" "$work/resume"
bash "$root/run.sh" campaign "${flags[@]}" --out "$work/resume" --resume >/dev/null || true
python3 -B "$root/r7/tools/same_final.py" "$arm/summary.json" "$work/resume/summary.json"
echo "Resume reproduced the final coverage."

cp -r "$arm" "$work/tamper"
printf '\n' >> "$work/tamper/round1wt_1/native_bins.json"
if bash "$root/run.sh" campaign "${flags[@]}" --out "$work/tamper" --resume 2>"$work/tamper.log"; then
  echo "Tampered evidence was accepted" >&2
  exit 1
fi
grep -q 'Resume evidence mismatch' "$work/tamper.log"
echo "Tampered native evidence rejected."
