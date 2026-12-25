#!/usr/bin/env bash
# FusionDV R6 takeover campaign. Release code unmodified; sequential; 1 thread per tool.
set -u
R=$HOME/fusiondv-r6-20261106; O=$R/runs/takeover-20261106/campaign; cd "$R"; mkdir -p "$O"
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
EVI=(--post-r3 --wt-evidence "$R/wt_evidence.json" --rounds 3 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 --max-cycles 30000 --agent-retries 1 --agent-fallback stop)
PRO=(--post-r3 --rounds 4 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 --max-cycles 30000 --agent-retries 1 --agent-fallback stop)
run(){ name=$1; shift; echo "=== $name start $(date -Is) $(free -m | awk 'NR==2{print "availMB="$7}')"; /usr/bin/time -v bash run.sh campaign "$@" --out "$O/$name" > "$O/$name.console.log" 2>&1; rc=$?; echo "=== $name end $(date -Is) rc=$rc"; }
run A_wtevi_det  "${EVI[@]}" --provider deterministic
run A_wtevi_qwen "${EVI[@]}" --provider windows-ollama
run B_profile_det  "${PRO[@]}" --provider deterministic
run B_profile_qwen "${PRO[@]}" --provider windows-ollama
echo ALL_DONE
