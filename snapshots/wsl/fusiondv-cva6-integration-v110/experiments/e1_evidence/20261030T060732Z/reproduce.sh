#!/usr/bin/env bash
set -euo pipefail
cd "$HOME/fusiondv-cva6-integration-v110"
evidence="/home/kiman/fusiondv-cva6-integration-v110/experiments/e1_evidence/20261030T060732Z"
sha256sum -c "$evidence/archive.sha256"
sha256sum -c "$evidence/original_files.sha256" > "$evidence/integrity_recheck_$(date -u +%Y%m%dT%H%M%SZ).log"
rerun="$PWD/experiments/e1_evidence/replay_$(date -u +%Y%m%dT%H%M%SZ)_$$"
mkdir -p "$rerun"
for pair in \
 E1_20261029T092618_867398_seed20261029/memory_000_8b \
 E1_20261029T092618_867398_seed20261029/csr_000_csrrw \
 E1_20261029T173946_515543_seed20261033/fl_vm_001_sfence_mapping \
 E1_20261029T173946_515543_seed20261033/fl_vm_002_ad_data_fault_retry; do
 name="${pair##*/}"
 "$HOME/riscv-tools/dvvenv/bin/python" "$evidence/replay_trace.py" --elf "$PWD/experiments/e1_python_directed/$pair/$name.elf" --out "$rerun/$name"
done
echo "$rerun"
# New E1 generation (optional; outputs go to a NEW directory, no merge):
# "$HOME/riscv-tools/dvvenv/bin/python" tools/e1_directed_starter/run_e1.py --families fl_vm --count 4 --seed 20261033 --execute --output-root "$rerun/generated"
# Agent legacy smoke only; not E2/E3 fair comparison:
# python3 tools/cva6_orchestrator_v116.py --execute --round round30manual_$(date +%s) --timeout 90 --max-cycles 30000 --llm-timeout 180
