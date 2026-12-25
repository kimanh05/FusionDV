#!/usr/bin/env bash
set -euo pipefail
if [ -d /proc/333528 ] && grep -zq 'FusionDV_Mentor_20261106_Agent_BMC_WT.zip' /proc/333528/cmdline; then
  kill 333528
fi
d=$(mktemp -d /tmp/fusiondv-r2-XXXXXX)
echo "$d"
cp FusionDV_Agent_WT_20261106/FusionDV_Mentor_20261106_Agent_BMC_WT.zip "$d/base.zip"
unzip -q "$d/base.zip" -d "$d/release"
ln -s ~/riscv-tools/oss-cad-suite "$d/release/riscv-tools/oss-cad-suite"
cd "$d/release"
bash setup.sh
mkdir -p runs
bash run.sh campaign --provider windows-ollama --rounds 8 --plateau 8 --seconds 900 --timeout 90 --llm-timeout 70 --agent-retries 0 --agent-fallback ranked --out runs/auto-baseline
bash run.sh campaign --resume --provider windows-ollama --rounds 8 --plateau 8 --seconds 900 --timeout 90 --llm-timeout 70 --agent-retries 0 --agent-fallback ranked --out runs/auto-baseline
