#!/usr/bin/env bash
set -euo pipefail

cd "$HOME/fusiondv-cva6-integration-v110"

ROOT="experiments/benchmark_v126"
PRE="$ROOT/e4_preflight"
MAIN="$ROOT/e4_main"

echo "=== WAITING FOR E0-v125 ==="

while ps -p 113315 -o args= 2>/dev/null | grep -q 'cva6_e0_queue_v125.py'; do
    sleep 30
done

# Check that no known earlier campaign is still running.
if pgrep -af 'cva6_e0_v125.py|cva6_benchmark_v121.py|queue_fusion_e5_v122.py' \
    > "$ROOT/conflicts.txt"; then
    echo "ERROR: Previous benchmark process still active."
    cat "$ROOT/conflicts.txt"
    exit 1
fi

python3 - <<'PY_CHECK'
import json
from pathlib import Path

root = Path("experiments/benchmark_v121/e0_official_v125")
state = json.loads((root / "queue_state.json").read_text())

if state.get("status") != "FINISHED":
    raise SystemExit(
        "E0 queue did not finish normally: "
        + str(state.get("status"))
    )

if not (root / "summary.json").is_file():
    raise SystemExit("E0 summary.json missing")

print("E0 queue finished; resource check passed.")
PY_CHECK

echo "=== E4-v126 PREFLIGHT: 2 TESTS ==="

python3 tools/cva6_benchmark_v126.py \
    --out "$PRE" \
    --arms E4 \
    --tests 2 \
    --seconds 1 \
    --trials 1 \
    --timeout 180 \
    > "$ROOT/e4_preflight.log" 2>&1

python3 - <<'PY_CHECK'
import json
from pathlib import Path

root = Path("experiments/benchmark_v126/e4_preflight")
path = root / "results.json"

if not path.is_file():
    raise SystemExit("PREFLIGHT FAILED: results.json missing")

rows = json.loads(path.read_text()).get("rows", [])
rows = [r for r in rows if r.get("arm") == "E4"]

print("Preflight attempts:", len(rows))

for row in rows:
    print(
        "Attempt:", row.get("attempt"),
        "Action:", row.get("action"),
        "Error:", row.get("error")
    )

valid = (
    len(rows) == 2
    and all(
        r.get("error") is None
        and r.get("dut_result")
        and Path(r["dut_result"]).is_file()
        for r in rows
    )
)

if not valid:
    raise SystemExit(
        "PREFLIGHT FAILED: inspect e4_preflight.log"
    )

print("PREFLIGHT PASSED: 2 DUT results recorded")
PY_CHECK

echo "=== E4-v126 MAIN: 30 TESTS ==="

python3 tools/cva6_benchmark_v126.py \
    --out "$MAIN" \
    --arms E4 \
    --tests 30 \
    --seconds 1 \
    --trials 1 \
    --timeout 180 \
    > "$ROOT/e4_main.log" 2>&1

echo "=== E4-v126 CAMPAIGN RETURNED ==="

python3 tools/analyze_fusion_benchmark_v123.py \
    --root "$MAIN"

echo "=== QUEUE FINISHED ==="
