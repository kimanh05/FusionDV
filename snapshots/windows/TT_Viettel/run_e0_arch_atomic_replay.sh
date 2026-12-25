#!/usr/bin/env bash
set -euo pipefail
SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$HOME/fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1"
PY="$HOME/riscv-tools/dvvenv/bin/python"
test -x "$PY" || { echo "Missing Python: $PY"; exit 1; }
mkdir -p "$ROOT"
exec 9>"$ROOT/.launcher.lock"
flock -n 9 || { echo "This E0 campaign launcher is already running."; exit 1; }
mkdir -p "$ROOT/code_v1"
for name in e0_arch_atomic_replay.py atomic_arch_campaign.py atomic_lrsc_directed.S atomic_ordering_supplement.py atomic_arch_diagnostic.py atomic_native_signature_build.py; do
    test -f "$SOURCE_DIR/$name" || { echo "Missing source: $SOURCE_DIR/$name"; exit 1; }
    if test -e "$ROOT/code_v1/$name"; then
        cmp -s "$SOURCE_DIR/$name" "$ROOT/code_v1/$name" || {
            echo "STOP: source changed since installation: $name"; exit 1;
        }
    else
        cp -- "$SOURCE_DIR/$name" "$ROOT/code_v1/$name"
    fi
done
"$PY" -c 'import ast,sys,yaml; from pathlib import Path; ast.parse(Path(sys.argv[1]).read_text())' "$ROOT/code_v1/e0_arch_atomic_replay.py"
printf '\n=== E0 fresh architectural/atomic start or resume: %s ===\n' "$(date -Is)" >>"$ROOT/driver.log"
nohup "$PY" -u "$ROOT/code_v1/e0_arch_atomic_replay.py" >>"$ROOT/driver.log" 2>&1 </dev/null &
pid=$!
printf '%s\n' "$pid" >"$ROOT/driver.pid"
echo "Started PID $pid; WSL must remain running."
echo "Log: $ROOT/driver.log"
sleep 2
tail -n 25 "$ROOT/driver.log"
if ! kill -0 "$pid" 2>/dev/null; then
    echo "Process exited; inspect driver.log and summary.json (if present)."
fi
