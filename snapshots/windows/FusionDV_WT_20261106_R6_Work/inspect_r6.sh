#!/usr/bin/env bash
set -euo pipefail
for path in /tmp/fusiondv-r6-fresh-*/runs/r6-*/round1wt_*; do
    [[ -d "$path" ]] || continue
    echo "$path"
    for f in "$path"/decision_[0-9]_metrics.json "$path"/feedback.json; do
        [[ -f "$f" ]] && head -n 12 "$f"
    done
    for f in "$path"/decision_*_bridge_metrics.json; do
        [[ -f "$f" ]] && cat "$f"
    done
done
true

