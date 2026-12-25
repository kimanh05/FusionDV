set -eu
d=/tmp/fusiondv-r2-dqbiil/release
t="$d/fusiondv-cva6-integration-v110/tools"
sed 's/\r$//' FusionDV_WT_20261106_R2/scenario_wt_r2.py > "$t/scenario_wt_r2.py"
cd "$d"
python3 "$t/scenario_wt_r2.py" runs/escalation-scenario runs/auto-r2
cat runs/escalation-scenario/scenario.json
