set -euo pipefail
d=/tmp/fusiondv-r2-dqbiil/release
t="$d/fusiondv-cva6-integration-v110/tools"
for name in cva6_campaign_wt.py cva6_agent.py cva6_pmp_formal.py cva6_state_proxy_v120.py; do
  sed 's/\r$//' "FusionDV_WT_20261106_R2/$name" > "$t/$name"
done
cd "$d"
args=(campaign --provider windows-ollama --rounds 10 --plateau 8 --seconds 900 --timeout 90 --llm-timeout 70 --agent-retries 0 --agent-fallback ranked --out runs/auto-r2)
rc=0
bash run.sh "${args[@]}" || rc=$?
echo "$rc" > runs/auto-r2/campaign.exit
rc=0
bash run.sh "${args[@]}" --resume || rc=$?
echo "$rc" > runs/auto-r2/resume.exit
