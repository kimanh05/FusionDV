set -eu
r=/tmp/fusiondv-r2-dqbiil/release
c=~/riscv-tools/cva6-pulp-v1.0.0
grep -n -A28 -B4 'pmp_access_t' "$c/core/include/riscv.sv" | head -42
head -75 "$c/vendor/pulp-platform/common_cells/src/lzc.sv"
head -20 "$r"/evidence/agent-final-beq/round1wt_1/trace_rvfi_hart_00.dasm
cat "$r"/fusiondv-cva6-integration-v110/tools/fusiondv_release_paths.py
