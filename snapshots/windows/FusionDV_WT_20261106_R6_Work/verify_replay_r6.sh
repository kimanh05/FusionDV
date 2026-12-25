#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
verification="$here/${FUSIONDV_R6_VERIFY_DIR:-r6-live-verification}"
exec 9>"$verification/verification.lock"
flock -n 9
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
fresh=$(cat "$verification/fresh_path.txt")
[[ "$fresh" == /tmp/fusiondv-r6-fresh-* ]]
cd "$fresh"
flags=(--post-r3 --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 --wt-evidence wt_evidence.json)
providers=(deterministic windows-ollama)
if [[ ${1:-} == --deterministic-only ]]; then
    providers=(deterministic)
fi
for provider in "${providers[@]}"; do
    bash run.sh campaign "${flags[@]}" --provider "$provider" --out "runs/r6-$provider" --resume
done
repeat=$(mktemp -d "$fresh/runs/repro-XXXXXX")
bash run.sh campaign "${flags[@]}" --provider deterministic --out "$repeat/run"
PYTHONPATH="$here" python3 - "$repeat/run" <<'PY'
import json
from pathlib import Path
import sys
from r6_replay_identity import load_image_sha256

def semantic(path):
    summary = json.loads((path / "summary.json").read_text())
    keys = ("status", "gate", "action", "native_sha256",
            "observed_delta", "validated_delta", "directed_replay", "commits")
    return (summary["denominator"], summary["baseline"], summary["final"],
            [{**{k: row.get(k) for k in keys},
              "load_image_sha256": load_image_sha256(
                  path / f"round1wt_{row['round']}/generator/generated/program.elf")}
             for row in summary["rounds"]])

first = semantic(Path("runs/r6-deterministic"))
repeat = semantic(Path(sys.argv[1]))
assert first == repeat, (first, repeat)
assert len(first[-1]) == 2 and all(r["gate"] == "PASS_SCOPED" for r in first[-1]), first
print("Deterministic replay matches load image/native SHA and strict coverage outcomes.")
PY
if [[ ${#providers[@]} == 2 ]]; then
    tamper=$(mktemp -d "$fresh/runs/tamper-XXXXXX")
    cp -a runs/r6-deterministic/. "$tamper"/
    printf ' ' >> "$tamper/round1wt_2/native_bins.json"
    if bash run.sh campaign "${flags[@]}" --provider deterministic --out "$tamper" --resume > "$tamper/tamper.log" 2>&1; then
        echo "Resume accepted tampered native evidence" >&2
        exit 1
    fi
    grep -q "Resume evidence mismatch" "$tamper/tamper.log"
    echo "Tampered native evidence rejected."
    echo "Both resumes verified."
fi

