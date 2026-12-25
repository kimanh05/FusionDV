#!/usr/bin/env bash
set -eu
c=~/riscv-tools/cva6-pulp-v1.0.0
ls "$c/core/pmp/src"
cat "$c/core/pmp/src/pmp.sv"
b=/tmp/fusiondv-agent-bmc-release-JmD2FF/riscv-tools/cva6-pulp-v1.0.0
find "$b" -iname '*coverage*' | head -25
grep -RinE 'cp_pmp_permission_scenario|cp_.*wfi' "$b" --include='*.sv' --include='*.svh' | cut -c1-250 | head -30
