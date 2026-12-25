#!/usr/bin/env bash
set -eu
c=~/riscv-tools/cva6-pulp-v1.0.0
sed -n '55,100p' "$c/src/cov/pmp_cov.sv"
grep -RinE 'LR_Ronly_allow|LD_Ronly|pmp_permission_scenario' "$c/src/cov" | head -35
find "$c" -name lzc.sv | head
ls /tmp/fusiondv-r2-dqbiil/release/riscv-tools/cva6-pulp-v1.0.0/{core,src/cov}
