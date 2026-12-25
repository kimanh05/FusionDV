set -euo pipefail
d=/tmp/fusiondv-r2-dqbiil/release
t="$d/fusiondv-cva6-integration-v110/tools"
sed 's/\r$//' FusionDV_WT_20261106_R2/test_cva6_wt_r2.py > "$t/test_cva6_wt_r2.py"
cd "$t"
FUSIONDV_PMP_EVIDENCE="$d/runs" python3 -m unittest -v  test_cva6_agent test_cva6_campaign_wt test_cva6_compact_v116 test_cva6_orchestrator_regression  test_cva6_deviation test_cva6_candidate_state test_cva6_differential_gate test_cva6_wt_r2  > "$d/runs/r2-tests.log" 2>&1 || { tail -65 "$d/runs/r2-tests.log"; exit 1; }
tail -5 "$d/runs/r2-tests.log"
cd "$d"
bash run.sh smoke --provider deterministic --goal STATE --state-target cg_rv64i_ctrl.cross_branch_opcode_taken.BEQ_x_taken --timeout 90 --out runs/beq-r2
bash run.sh smoke --provider deterministic --goal STATE --state-target cg_rv64i_ctrl.cp_jalr_preclear_bit0.preclear_bit0_0 --timeout 90 --out runs/jalr-r2
bash run.sh smoke --provider deterministic --goal DATA --timeout 90 --out runs/data-r2
bash run.sh smoke --provider deterministic --goal SEQUENCE --timeout 90 --out runs/sequence-r2
bash run.sh campaign --provider deterministic --rounds 4 --plateau 0 --seconds 1 --timeout 90 --out runs/wall-r2
bash run.sh campaign --provider deterministic --rounds 4 --plateau 0 --seconds 1 --timeout 90 --out runs/wall-r2 --resume
