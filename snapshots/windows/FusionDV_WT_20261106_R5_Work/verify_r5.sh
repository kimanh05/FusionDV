#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export PYTHONPATH=fusiondv-cva6-integration-v110/tools
scratch=$(mktemp -d)
trap 'rmdir "$scratch" 2>/dev/null || true' EXIT
bash setup.sh
python3 -m unittest test_cva6_hole_analysis test_cva6_campaign_wt test_cva6_agent
bash run.sh audit-capabilities --preflight --output "$scratch/inventory.json" --tsv "$scratch/inventory.tsv" > "$scratch/summary.json"
cmp "$scratch/inventory.json" evidence/r5/hole_inventory.json
cmp "$scratch/inventory.tsv" evidence/r5/hole_inventory.tsv
cmp "$scratch/summary.json" evidence/r5/audit_summary.json

campaign() {
  bash run.sh campaign --post-r3 --provider "$1" --rounds 4 --plateau 0 --timeout 90 --seconds 900 --out "$2" --resume
}
for provider in windows-ollama deterministic; do
  cp -a "evidence/r5/$provider" "$scratch/$provider"
  campaign "$provider" "$scratch/$provider" > "$scratch/$provider.resume.log"
done
python3 - "$scratch" <<'PY'
import json, sys
from pathlib import Path
from cva6_campaign_wt import checkpoint

assert tuple(map(len, checkpoint(True)[1:])) == (2213, 1554, 1189)
for provider in ("windows-ollama", "deterministic"):
    directory = Path("evidence/r5") / provider
    archived = json.loads((directory / "summary.json").read_text())
    resumed = json.loads((Path(sys.argv[1]) / provider / "summary.json").read_text())
    assert archived["baseline"] == [1664, 1621] and archived["denominator"] == 2020
    assert len(archived["rounds"]) == 4
    assert archived["rounds"] == resumed["rounds"] and archived["final"] == resumed["final"]
    for index, row in enumerate(archived["rounds"], 1):
        assert row["selected_by"] == provider and row["gate"] == "PASS_SCOPED"
        context = json.loads((directory / f"round1wt_{index}/selector_context.json").read_text())
        assert len(context["candidates"]) >= 2
        assert len(context["recent_outcomes"]) == min(index - 1, 3)
    print(provider, archived["baseline"], "->", archived["final"], "resume identical")
PY

trace="$scratch/windows-ollama/round1wt_1/trace_rvfi_hart_00.dasm"
test -s "$trace"
printf '\n' >> "$trace"
if campaign windows-ollama "$scratch/windows-ollama" > "$scratch/tamper.log" 2>&1; then
  echo 'ERROR: resume accepted a modified RVFI trace' >&2
  exit 1
fi
grep -q 'Resume evidence mismatch' "$scratch/tamper.log"
echo 'Modified RVFI trace rejected. Fresh extraction verified.'
